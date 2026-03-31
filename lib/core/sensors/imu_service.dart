import 'dart:async';

import 'package:sensors_plus/sensors_plus.dart';

import 'sensor_models.dart';

/// Abstract interface for IMU (accelerometer + gyroscope) data providers.
abstract class ImuService {
  Stream<ImuReading> get readings;
  Future<void> start();
  Future<void> stop();
}

/// Concrete IMU service backed by the `sensors_plus` package.
///
/// Subscribes to both [accelerometerEventStream] and [gyroscopeEventStream]
/// at the fastest available sample rate (~100 Hz), combines the most recent
/// value from each sensor into a single [ImuReading], and emits it on every
/// accelerometer tick (the higher-frequency anchor).
class SensorPlusImuService implements ImuService {
  final StreamController<ImuReading> _controller =
      StreamController<ImuReading>.broadcast();

  StreamSubscription<AccelerometerEvent>? _accelSubscription;
  StreamSubscription<GyroscopeEvent>? _gyroSubscription;

  // Latest raw values — updated independently as each sensor fires.
  AccelerometerEvent? _latestAccel;
  GyroscopeEvent? _latestGyro;

  bool _running = false;

  @override
  Stream<ImuReading> get readings => _controller.stream;

  @override
  Future<void> start() async {
    if (_running) return;
    _running = true;

    // Gyroscope subscription — just cache the latest event.
    _gyroSubscription = gyroscopeEventStream(
      samplingPeriod: SensorInterval.fastestInterval,
    ).listen(
      (GyroscopeEvent event) {
        _latestGyro = event;
      },
      onError: _onError,
      cancelOnError: false,
    );

    // Accelerometer subscription — drives emission of combined readings.
    _accelSubscription = accelerometerEventStream(
      samplingPeriod: SensorInterval.fastestInterval,
    ).listen(
      (AccelerometerEvent event) {
        _latestAccel = event;
        _emitCombined();
      },
      onError: _onError,
      cancelOnError: false,
    );
  }

  @override
  Future<void> stop() async {
    _running = false;
    await _accelSubscription?.cancel();
    await _gyroSubscription?.cancel();
    _accelSubscription = null;
    _gyroSubscription = null;
    _latestAccel = null;
    _latestGyro = null;
  }

  void _emitCombined() {
    if (_controller.isClosed) return;

    final AccelerometerEvent? accel = _latestAccel;
    if (accel == null) return; // Nothing to emit yet.

    // Use zeros for gyro until the first gyroscope event arrives.
    final GyroscopeEvent? gyro = _latestGyro;

    // sensors_plus reports accelerometer in m/s² and gyroscope in rad/s.
    // The spec calls for gyro in deg/s, so convert here.
    const double radToDeg = 180.0 / 3.141592653589793;

    final ImuReading reading = ImuReading(
      timestamp: DateTime.now(),
      accelX: accel.x,
      accelY: accel.y,
      accelZ: accel.z,
      gyroX: gyro != null ? gyro.x * radToDeg : 0.0,
      gyroY: gyro != null ? gyro.y * radToDeg : 0.0,
      gyroZ: gyro != null ? gyro.z * radToDeg : 0.0,
    );

    _controller.add(reading);
  }

  void _onError(Object error, StackTrace stackTrace) {
    assert(() {
      // ignore: avoid_print
      print('[SensorPlusImuService] sensor error: $error\n$stackTrace');
      return true;
    }());
  }

  /// Release all resources. Call when the service is no longer needed.
  Future<void> dispose() async {
    await stop();
    await _controller.close();
  }
}
