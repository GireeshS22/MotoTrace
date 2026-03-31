import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Hardware availability for each sensor category.
class SensorAvailability {
  const SensorAvailability({
    required this.hasAccelerometer,
    required this.hasGyroscope,
    required this.hasMagnetometer,
  });

  final bool hasAccelerometer;
  final bool hasGyroscope;
  final bool hasMagnetometer;
}

/// Checks which IMU sensors are physically present by trying to receive
/// one reading from each stream within a short timeout.
final sensorAvailabilityProvider = FutureProvider<SensorAvailability>((ref) async {
  final results = await Future.wait([
    _checkSensor(() => accelerometerEventStream().first),
    _checkSensor(() => gyroscopeEventStream().first),
    _checkSensor(() => magnetometerEventStream().first),
  ]);

  return SensorAvailability(
    hasAccelerometer: results[0],
    hasGyroscope: results[1],
    hasMagnetometer: results[2],
  );
});

Future<bool> _checkSensor(Future<dynamic> Function() attempt) async {
  try {
    await attempt().timeout(const Duration(seconds: 3));
    return true;
  } catch (_) {
    return false;
  }
}
