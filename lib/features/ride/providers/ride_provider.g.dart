// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$storageServiceHash() => r'd2934a4a6ac6a3ece21998ed82d360614200e8a9';

/// See also [storageService].
@ProviderFor(storageService)
final storageServiceProvider = Provider<StorageService>.internal(
  storageService,
  name: r'storageServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$storageServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StorageServiceRef = ProviderRef<StorageService>;
String _$rideServiceHash() => r'9e62b76cccb1f009e6c01e0b3bb6e0dff784126e';

/// See also [rideService].
@ProviderFor(rideService)
final rideServiceProvider = Provider<RideService>.internal(
  rideService,
  name: r'rideServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$rideServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RideServiceRef = ProviderRef<RideService>;
String _$rideHash() => r'7ee4b30f780c89e32bb63991c266f549947fbce4';

/// Manages the full lifecycle of an active ride: start → record → stop/pause.
///
/// Consumers watch [rideProvider] to react to status changes and display
/// real-time stats. Use [ref.read(rideProvider.notifier)] to call actions.
///
/// Copied from [Ride].
@ProviderFor(Ride)
final rideProvider =
    AutoDisposeNotifierProvider<Ride, ActiveRideState>.internal(
  Ride.new,
  name: r'rideProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$rideHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Ride = AutoDisposeNotifier<ActiveRideState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
