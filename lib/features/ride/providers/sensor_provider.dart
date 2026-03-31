import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:drive_data/core/sensors/gps_service.dart';
import 'package:drive_data/core/sensors/imu_service.dart';
import 'package:drive_data/core/sensors/sensor_fusion.dart';
import 'package:drive_data/core/sensors/sensor_models.dart';

part 'sensor_provider.g.dart'; // GENERATED CODE - run build_runner

// ---------------------------------------------------------------------------
// Low-level service providers
// ---------------------------------------------------------------------------

/// Provides the app-wide [GpsService] instance.
/// Override at [ProviderScope] root with a [GeolocatorGpsService].
@Riverpod(keepAlive: true)
GpsService gpsService(GpsServiceRef ref) {
  throw UnimplementedError(
    'gpsServiceProvider must be overridden in ProviderScope.',
  );
}

/// Provides the app-wide [ImuService] instance.
/// Override at [ProviderScope] root with a [SensorPlusImuService].
@Riverpod(keepAlive: true)
ImuService imuService(ImuServiceRef ref) {
  throw UnimplementedError(
    'imuServiceProvider must be overridden in ProviderScope.',
  );
}

// ---------------------------------------------------------------------------
// Fused reading stream
// ---------------------------------------------------------------------------

/// Broadcasts fused GPS + IMU data as a [FusedReading] stream.
///
/// Starts the underlying sensor services on first listen and stops them when
/// the last subscriber cancels (auto-dispose). Falls back to [FusedReading.zero]
/// on any stream error so consumers always have a valid value.
@riverpod
Stream<FusedReading> fusedReading(FusedReadingRef ref) async* {
  final GpsService gps = ref.read(gpsServiceProvider);
  final ImuService imu = ref.read(imuServiceProvider);

  await gps.start();
  await imu.start();

  final SensorFusion fusion = SensorFusion(
    gpsStream: gps.readings,
    imuStream: imu.readings,
  );

  ref.onDispose(() {
    fusion.dispose();
    gps.stop();
    imu.stop();
  });

  yield* fusion.start().handleError((_) {});
}

// ---------------------------------------------------------------------------
// Derived scalar providers
// ---------------------------------------------------------------------------

/// Current speed in km/h derived from the latest [FusedReading].
@riverpod
double currentSpeed(CurrentSpeedRef ref) {
  return ref
      .watch(fusedReadingProvider)
      .whenData((r) => r.speedKmh)
      .valueOrNull ?? 0.0;
}

/// Current lean angle in degrees derived from the latest [FusedReading].
/// Negative = left lean, positive = right lean.
@riverpod
double currentLean(CurrentLeanRef ref) {
  return ref
      .watch(fusedReadingProvider)
      .whenData((r) => r.leanAngleDeg)
      .valueOrNull ?? 0.0;
}

/// Combined G-force magnitude derived from the latest [FusedReading].
@riverpod
double currentGForce(CurrentGForceRef ref) {
  return ref
      .watch(fusedReadingProvider)
      .whenData((r) => r.totalGForce)
      .valueOrNull ?? 0.0;
}
