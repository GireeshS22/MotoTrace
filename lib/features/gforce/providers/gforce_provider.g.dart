// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gforce_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$gForceHash() => r'266862d58270426da3dde0ff9a0ecc3df97e597f';

/// Tracks G-force session stats and keeps buffers for live visualisation.
///
/// [recentReadings] — rolling 60-entry buffer powering the live dot trail.
/// [sessionPoints]  — all readings this session for the traction circle.
///
/// Copied from [GForce].
@ProviderFor(GForce)
final gForceProvider =
    AutoDisposeNotifierProvider<GForce, GForceState>.internal(
  GForce.new,
  name: r'gForceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$gForceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$GForce = AutoDisposeNotifier<GForceState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
