// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gpsServiceHash() => r'd939f2a56b816ca0b1f132d983810dd02b97c3a4';

/// Provides the app-wide [GpsService] instance.
/// Override at [ProviderScope] root with a [GeolocatorGpsService].
///
/// Copied from [gpsService].
@ProviderFor(gpsService)
final gpsServiceProvider = Provider<GpsService>.internal(
  gpsService,
  name: r'gpsServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$gpsServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GpsServiceRef = ProviderRef<GpsService>;
String _$imuServiceHash() => r'f993ad09ecaa7614577d50802fbd258da5eec27a';

/// Provides the app-wide [ImuService] instance.
/// Override at [ProviderScope] root with a [SensorPlusImuService].
///
/// Copied from [imuService].
@ProviderFor(imuService)
final imuServiceProvider = Provider<ImuService>.internal(
  imuService,
  name: r'imuServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$imuServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ImuServiceRef = ProviderRef<ImuService>;
String _$fusedReadingHash() => r'6c4119f9b7cd2f80583bf52393681140946c208a';

/// Broadcasts fused GPS + IMU data as a [FusedReading] stream.
///
/// Starts the underlying sensor services on first listen and stops them when
/// the last subscriber cancels (auto-dispose). Falls back to [FusedReading.zero]
/// on any stream error so consumers always have a valid value.
///
/// Copied from [fusedReading].
@ProviderFor(fusedReading)
final fusedReadingProvider = AutoDisposeStreamProvider<FusedReading>.internal(
  fusedReading,
  name: r'fusedReadingProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$fusedReadingHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FusedReadingRef = AutoDisposeStreamProviderRef<FusedReading>;
String _$currentSpeedHash() => r'601a7f41d27246ead02af4de66a3e6a92fbb6d92';

/// Current speed in km/h derived from the latest [FusedReading].
///
/// Copied from [currentSpeed].
@ProviderFor(currentSpeed)
final currentSpeedProvider = AutoDisposeProvider<double>.internal(
  currentSpeed,
  name: r'currentSpeedProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$currentSpeedHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentSpeedRef = AutoDisposeProviderRef<double>;
String _$currentLeanHash() => r'732a81775077e15c71fabfede04ae982e44257f3';

/// Current lean angle in degrees derived from the latest [FusedReading].
/// Negative = left lean, positive = right lean.
///
/// Copied from [currentLean].
@ProviderFor(currentLean)
final currentLeanProvider = AutoDisposeProvider<double>.internal(
  currentLean,
  name: r'currentLeanProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$currentLeanHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentLeanRef = AutoDisposeProviderRef<double>;
String _$currentGForceHash() => r'316f55b007d15c7d34ded907bab6f3f2e1744bac';

/// Combined G-force magnitude derived from the latest [FusedReading].
///
/// Copied from [currentGForce].
@ProviderFor(currentGForce)
final currentGForceProvider = AutoDisposeProvider<double>.internal(
  currentGForce,
  name: r'currentGForceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentGForceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentGForceRef = AutoDisposeProviderRef<double>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
