// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speed_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$speedStatsHash() => r'e743e7570a976ade169ea2fb2b80b27d6dc77679';

/// Tracks per-session speed statistics, updating on every [FusedReading].
///
/// [maxKmh] and [avgKmh] reset automatically when a new ride starts.
/// [movingAvg5minKmh] is the mean over the last 300 GPS-tick samples
/// (approximately 5 minutes at ~1 Hz GPS rate).
///
/// Copied from [SpeedStats].
@ProviderFor(SpeedStats)
final speedStatsProvider =
    AutoDisposeNotifierProvider<SpeedStats, SpeedStatsData>.internal(
  SpeedStats.new,
  name: r'speedStatsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$speedStatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SpeedStats = AutoDisposeNotifier<SpeedStatsData>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
