// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splits_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$splitsHash() => r'52a9e660081412faf861ad741a7017f805b18aa7';

/// Holds all completed [SplitResult]s for the current ride, in order.
/// Starts empty; grows as splits complete.
///
/// Copied from [Splits].
@ProviderFor(Splits)
final splitsProvider =
    AutoDisposeNotifierProvider<Splits, List<SplitResult>>.internal(
  Splits.new,
  name: r'splitsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$splitsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Splits = AutoDisposeNotifier<List<SplitResult>>;
String _$splitDistanceHash() => r'05a133147255cd09d6fc0953f4efe6a4838d359d';

/// Target distance per split in metres.
/// Default 1000 = 1 KM.  User can change to 500, 2000, 5000, etc.
///
/// Copied from [SplitDistance].
@ProviderFor(SplitDistance)
final splitDistanceProvider =
    AutoDisposeNotifierProvider<SplitDistance, double>.internal(
  SplitDistance.new,
  name: r'splitDistanceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$splitDistanceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SplitDistance = AutoDisposeNotifier<double>;
String _$activeSplitFlashHash() => r'047831e1602d4a970f592f57a6fdeb9e7e0b3739';

/// Holds the most recent [SplitResult] for a 10-second flash overlay.
/// Automatically clears itself after the timer expires.
///
/// Copied from [ActiveSplitFlash].
@ProviderFor(ActiveSplitFlash)
final activeSplitFlashProvider =
    AutoDisposeNotifierProvider<ActiveSplitFlash, SplitResult?>.internal(
  ActiveSplitFlash.new,
  name: r'activeSplitFlashProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activeSplitFlashHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ActiveSplitFlash = AutoDisposeNotifier<SplitResult?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
