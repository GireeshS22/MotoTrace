import 'dart:async';
import 'dart:math' as math;

import '../utils/math_utils.dart';
import '../utils/unit_converter.dart';
import 'sensor_models.dart';

/// Fuses [GpsReading] and [ImuReading] streams into a [FusedReading] stream.
///
/// The primary computation path:
///   1. GPS speed and heading are the ground-truth velocity inputs.
///   2. Lean angle is calculated from centripetal physics (Method A).
///   3. Longitudinal G is derived from speed delta over time.
///   4. All output values are low-pass filtered before emission.
///
/// Processing runs on the calling isolate. The caller is responsible for
/// spawning this inside a compute isolate if UI isolation is required.
class SensorFusion {
  SensorFusion({
    required Stream<GpsReading> gpsStream,
    required Stream<ImuReading> imuStream,
    this.leanAlpha = 0.3,
    this.gForceAlpha = 0.5,
    this.minSpeedMsForLean = 2.0,
    this.gpsValidAccuracyThresholdM = 20.0,
  })  : _gpsStream = gpsStream,
        _imuStream = imuStream;

  final Stream<GpsReading> _gpsStream;
  final Stream<ImuReading> _imuStream;

  /// Low-pass smoothing factor for lean angle (0 = no update, 1 = raw).
  final double leanAlpha;

  /// Low-pass smoothing factor for G-force values (0 = no update, 1 = raw).
  final double gForceAlpha;

  /// Minimum GPS speed (m/s) below which lean angle is forced to 0°.
  /// Avoids noise from near-zero heading-rate divisions at standstill.
  final double minSpeedMsForLean;

  /// GPS horizontal accuracy threshold (metres) above which [isGpsValid] = false.
  final double gpsValidAccuracyThresholdM;

  // ── Internal state ────────────────────────────────────────────────────────

  GpsReading? _previousGps;
  ImuReading? _latestImu;

  double _smoothedLeanDeg = 0.0;
  double _smoothedLongG = 0.0;
  double _smoothedLatG = 0.0;

  StreamController<FusedReading>? _outputController;
  StreamSubscription<GpsReading>? _gpsSub;
  StreamSubscription<ImuReading>? _imuSub;

  // ── Public API ────────────────────────────────────────────────────────────

  /// Starts the fusion pipeline and returns the [FusedReading] broadcast stream.
  ///
  /// Call [dispose] to cancel subscriptions and close the stream.
  Stream<FusedReading> start() {
    _outputController ??=
        StreamController<FusedReading>.broadcast(onCancel: dispose);

    // IMU subscription only caches the latest reading for pitch extraction.
    _imuSub = _imuStream.listen(
      (ImuReading imu) => _latestImu = imu,
      onError: _onImuError,
      cancelOnError: false,
    );

    // GPS drives the fusion tick.
    _gpsSub = _gpsStream.listen(
      _onGps,
      onError: _onGpsError,
      cancelOnError: false,
    );

    return _outputController!.stream;
  }

  /// Cancels all subscriptions and closes the output stream.
  void dispose() {
    _gpsSub?.cancel();
    _imuSub?.cancel();
    _gpsSub = null;
    _imuSub = null;
    _outputController?.close();
    _outputController = null;
  }

  // ── Core fusion logic ─────────────────────────────────────────────────────

  void _onGps(GpsReading gps) {
    final StreamController<FusedReading>? controller = _outputController;
    if (controller == null || controller.isClosed) return;

    final GpsReading? prev = _previousGps;

    // ── Time delta ──────────────────────────────────────────────────────────
    final double dtSeconds = prev != null
        ? gps.timestamp.difference(prev.timestamp).inMicroseconds / 1e6
        : 0.0;

    final bool hasDt = dtSeconds > 0.0;

    // ── Speed ───────────────────────────────────────────────────────────────
    final double speedMs = gps.speedMs;
    final double speedKmh = UnitConverter.msToKmh(speedMs);

    // ── Heading ─────────────────────────────────────────────────────────────
    final double headingDeg = gps.headingDeg;

    // ── Lean angle (Method A: GPS centripetal) ───────────────────────────────
    double rawLeanDeg = 0.0;

    if (hasDt && prev != null && speedMs >= minSpeedMsForLean) {
      final double headingRateDegPerS =
          MathUtils.headingDelta(prev.headingDeg, headingDeg) / dtSeconds;
      final double headingRateRadPerS =
          MathUtils.degToRad(headingRateDegPerS);

      if (headingRateRadPerS.abs() > 1e-6) {
        // Turn radius: r = v / ω  (where ω is heading rate in rad/s)
        final double turnRadiusM = speedMs / headingRateRadPerS;

        // Lean angle: θ = atan(v² / (r · g))
        // Negative sign: left turns produce negative lean (leaning left).
        const double g = 9.81;
        rawLeanDeg = MathUtils.radToDeg(
          math.atan((speedMs * speedMs) / (turnRadiusM * g)),
        );
      }
    }

    _smoothedLeanDeg = MathUtils.lowPass(
      previous: _smoothedLeanDeg,
      current: rawLeanDeg,
      alpha: leanAlpha,
    );

    // ── Longitudinal G (speed change over time) ──────────────────────────────
    double rawLongG = 0.0;

    if (hasDt && prev != null) {
      final double dv = speedMs - prev.speedMs;
      rawLongG = dv / (dtSeconds * 9.81);
    }

    _smoothedLongG = MathUtils.lowPass(
      previous: _smoothedLongG,
      current: rawLongG,
      alpha: gForceAlpha,
    );

    // ── Lateral G (centripetal) ───────────────────────────────────────────────
    double rawLatG = 0.0;

    if (hasDt && prev != null && speedMs >= minSpeedMsForLean) {
      final double headingRateDegPerS =
          MathUtils.headingDelta(prev.headingDeg, headingDeg) / dtSeconds;
      final double headingRateRadPerS =
          MathUtils.degToRad(headingRateDegPerS);

      if (headingRateRadPerS.abs() > 1e-6) {
        final double turnRadiusM = speedMs / headingRateRadPerS;
        rawLatG = (speedMs * speedMs) / (turnRadiusM * 9.81);
      }
    }

    _smoothedLatG = MathUtils.lowPass(
      previous: _smoothedLatG,
      current: rawLatG,
      alpha: gForceAlpha,
    );

    // ── Total G-force magnitude ───────────────────────────────────────────────
    final double totalG = math.sqrt(
      _smoothedLongG * _smoothedLongG + _smoothedLatG * _smoothedLatG,
    );

    // ── Pitch angle from IMU ──────────────────────────────────────────────────
    final double pitchDeg = _derivePitchDeg(_latestImu);

    // ── GPS validity ─────────────────────────────────────────────────────────
    final bool isGpsValid = gps.accuracyM <= gpsValidAccuracyThresholdM;

    // ── Emit ─────────────────────────────────────────────────────────────────
    final FusedReading fused = FusedReading(
      timestamp: gps.timestamp,
      latitude: gps.latitude,
      longitude: gps.longitude,
      speedKmh: speedKmh,
      headingDeg: headingDeg,
      altitudeM: gps.altitudeM,
      leanAngleDeg: _smoothedLeanDeg,
      pitchAngleDeg: pitchDeg,
      accelerationLongG: _smoothedLongG,
      accelerationLatG: _smoothedLatG,
      totalGForce: totalG,
      gpsAccuracyM: gps.accuracyM,
      isGpsValid: isGpsValid,
    );

    _previousGps = gps;
    controller.add(fused);
  }

  // ── Pitch derivation ──────────────────────────────────────────────────────

  /// Derives pitch angle from the latest IMU accelerometer vector.
  ///
  /// Assumes the phone is mounted roughly parallel to the motorcycle frame.
  /// Pitch = atan2(ax, √(ay² + az²))
  double _derivePitchDeg(ImuReading? imu) {
    if (imu == null) return 0.0;
    final double ax = imu.accelX;
    final double ay = imu.accelY;
    final double az = imu.accelZ;
    final double pitchRad =
        math.atan2(ax, math.sqrt(ay * ay + az * az));
    return MathUtils.radToDeg(pitchRad);
  }

  // ── Error handlers ────────────────────────────────────────────────────────

  void _onGpsError(Object error, StackTrace stackTrace) {
    assert(() {
      // ignore: avoid_print
      print('[SensorFusion] GPS stream error: $error\n$stackTrace');
      return true;
    }());
  }

  void _onImuError(Object error, StackTrace stackTrace) {
    assert(() {
      // ignore: avoid_print
      print('[SensorFusion] IMU stream error: $error\n$stackTrace');
      return true;
    }());
  }
}
