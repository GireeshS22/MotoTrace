// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$tripHash() => r'92c14431bab8c7f2ca2eb87fd5fac2abfcdb13e9';

/// Accumulates trip metrics by listening to [fusedReadingProvider].
///
/// Distance is derived from GPS displacement between successive readings.
/// Stopped detection: speed < 2 km/h for > 3 seconds resets moving timer.
/// Fires split events via [splitsProvider] and [activeSplitFlashProvider]
/// whenever a split boundary is crossed.
///
/// Copied from [Trip].
@ProviderFor(Trip)
final tripProvider = NotifierProvider<Trip, TripState>.internal(
  Trip.new,
  name: r'tripProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$tripHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Trip = Notifier<TripState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
