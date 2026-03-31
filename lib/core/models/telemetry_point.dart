import 'geo_point.dart';

/// A single snapshot of all sensor data at one moment in time.
/// Written to storage at the configured telemetry interval during a ride.
class TelemetryPoint {
  const TelemetryPoint({
    required this.timestamp,
    required this.position,
    required this.speedKmh,
    required this.headingDeg,
    required this.altitudeM,
    required this.accelerationLongG,
    required this.accelerationLatG,
    required this.leanAngleDeg,
    required this.pitchAngleDeg,
    required this.gpsSatellites,
    required this.gpsAccuracyM,
  });

  final DateTime timestamp;
  final GeoPoint position;

  // GPS-derived
  final double speedKmh;
  final double headingDeg;
  final double altitudeM;
  final int gpsSatellites;
  final double gpsAccuracyM;

  // IMU-derived (sensor fusion)
  final double accelerationLongG;  // forward/backward: positive = acceleration
  final double accelerationLatG;   // left/right: positive = right
  final double leanAngleDeg;       // positive = right lean
  final double pitchAngleDeg;      // positive = nose up (wheelie)

  TelemetryPoint copyWith({
    DateTime? timestamp,
    GeoPoint? position,
    double? speedKmh,
    double? headingDeg,
    double? altitudeM,
    double? accelerationLongG,
    double? accelerationLatG,
    double? leanAngleDeg,
    double? pitchAngleDeg,
    int? gpsSatellites,
    double? gpsAccuracyM,
  }) {
    return TelemetryPoint(
      timestamp: timestamp ?? this.timestamp,
      position: position ?? this.position,
      speedKmh: speedKmh ?? this.speedKmh,
      headingDeg: headingDeg ?? this.headingDeg,
      altitudeM: altitudeM ?? this.altitudeM,
      accelerationLongG: accelerationLongG ?? this.accelerationLongG,
      accelerationLatG: accelerationLatG ?? this.accelerationLatG,
      leanAngleDeg: leanAngleDeg ?? this.leanAngleDeg,
      pitchAngleDeg: pitchAngleDeg ?? this.pitchAngleDeg,
      gpsSatellites: gpsSatellites ?? this.gpsSatellites,
      gpsAccuracyM: gpsAccuracyM ?? this.gpsAccuracyM,
    );
  }

  /// Total G-force magnitude.
  double get totalG =>
      (accelerationLongG * accelerationLongG +
              accelerationLatG * accelerationLatG)
          .abs();
}
