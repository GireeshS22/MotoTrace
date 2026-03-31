import 'dart:math' as math;

/// Raw GPS reading from the location provider.
class GpsReading {
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final double altitudeM;
  final double speedMs;
  final double headingDeg;
  final double accuracyM;
  final int satellites;

  const GpsReading({
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.altitudeM,
    required this.speedMs,
    required this.headingDeg,
    required this.accuracyM,
    required this.satellites,
  });
}

/// Raw IMU reading from accelerometer and gyroscope sensors.
/// Accelerometer values are in m/s². Gyroscope values are in deg/s.
class ImuReading {
  final DateTime timestamp;

  // Accelerometer (m/s²)
  final double accelX;
  final double accelY;
  final double accelZ;

  // Gyroscope (deg/s)
  final double gyroX;
  final double gyroY;
  final double gyroZ;

  const ImuReading({
    required this.timestamp,
    required this.accelX,
    required this.accelY,
    required this.accelZ,
    required this.gyroX,
    required this.gyroY,
    required this.gyroZ,
  });
}

/// Barometer reading with raw pressure and derived altitude.
class BarometerReading {
  final DateTime timestamp;
  final double pressureHPa;

  /// Altitude derived from barometric pressure using the ISA standard formula.
  final double altitudeM;

  const BarometerReading({
    required this.timestamp,
    required this.pressureHPa,
    required this.altitudeM,
  });
}

/// Fused sensor output combining GPS, IMU, and derived physics values.
/// This is the primary data class consumed by UI providers.
class FusedReading {
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final double speedKmh;
  final double headingDeg;
  final double altitudeM;

  /// Lean angle in degrees — negative = left lean, positive = right lean.
  final double leanAngleDeg;

  /// Pitch angle in degrees — positive = nose up.
  final double pitchAngleDeg;

  /// Longitudinal G-force — positive = accelerating, negative = braking.
  final double accelerationLongG;

  /// Lateral G-force — centripetal, positive = right turn.
  final double accelerationLatG;

  /// Combined G-force magnitude.
  final double totalGForce;

  /// Horizontal accuracy of the underlying GPS fix in metres.
  final double gpsAccuracyM;

  /// Whether the GPS fix is considered valid and usable.
  final bool isGpsValid;

  const FusedReading({
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.speedKmh,
    required this.headingDeg,
    required this.altitudeM,
    required this.leanAngleDeg,
    required this.pitchAngleDeg,
    required this.accelerationLongG,
    required this.accelerationLatG,
    required this.totalGForce,
    required this.gpsAccuracyM,
    required this.isGpsValid,
  });

  FusedReading copyWith({
    DateTime? timestamp,
    double? latitude,
    double? longitude,
    double? speedKmh,
    double? headingDeg,
    double? altitudeM,
    double? leanAngleDeg,
    double? pitchAngleDeg,
    double? accelerationLongG,
    double? accelerationLatG,
    double? totalGForce,
    double? gpsAccuracyM,
    bool? isGpsValid,
  }) {
    return FusedReading(
      timestamp: timestamp ?? this.timestamp,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      speedKmh: speedKmh ?? this.speedKmh,
      headingDeg: headingDeg ?? this.headingDeg,
      altitudeM: altitudeM ?? this.altitudeM,
      leanAngleDeg: leanAngleDeg ?? this.leanAngleDeg,
      pitchAngleDeg: pitchAngleDeg ?? this.pitchAngleDeg,
      accelerationLongG: accelerationLongG ?? this.accelerationLongG,
      accelerationLatG: accelerationLatG ?? this.accelerationLatG,
      totalGForce: totalGForce ?? this.totalGForce,
      gpsAccuracyM: gpsAccuracyM ?? this.gpsAccuracyM,
      isGpsValid: isGpsValid ?? this.isGpsValid,
    );
  }

  /// Returns a zero-state FusedReading suitable as an initial value.
  static FusedReading zero() {
    return FusedReading(
      timestamp: DateTime.now(),
      latitude: 0.0,
      longitude: 0.0,
      speedKmh: 0.0,
      headingDeg: 0.0,
      altitudeM: 0.0,
      leanAngleDeg: 0.0,
      pitchAngleDeg: 0.0,
      accelerationLongG: 0.0,
      accelerationLatG: 0.0,
      totalGForce: 0.0,
      gpsAccuracyM: double.infinity,
      isGpsValid: false,
    );
  }
}
