// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'splits_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$splitsHash() => r'fbec6f7472a2274f6af2aa3351820906262e34a5';

/// Holds all completed [SplitResult]s for the current ride, in order.
/// Starts empty; grows as splits complete.
///
/// Copied from [Splits].
@ProviderFor(Splits)
final splitsProvider = NotifierProvider<Splits, List<SplitResult>>.internal(
  Splits.new,
  name: r'splitsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$splitsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Splits = Notifier<List<SplitResult>>;
String _$splitDistanceHash() => r'21fe8cd6629c25ecaea39a7b9e3f4b2e938c8dde';

/// Target distance per split in metres.
/// Default 1000 = 1 KM.  User can change to 500, 2000, 5000, etc.
///
/// Copied from [SplitDistance].
@ProviderFor(SplitDistance)
final splitDistanceProvider = NotifierProvider<SplitDistance, double>.internal(
  SplitDistance.new,
  name: r'splitDistanceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$splitDistanceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SplitDistance = Notifier<double>;
String _$activeSplitFlashHash() => r'89cba5a041c9129f594788ae47276ce28912d64d';

/// Holds the most recent [SplitResult] for a 10-second flash overlay.
/// Automatically clears itself after the timer expires.
///
/// Copied from [ActiveSplitFlash].
@ProviderFor(ActiveSplitFlash)
final activeSplitFlashProvider =
    NotifierProvider<ActiveSplitFlash, SplitResult?>.internal(
  ActiveSplitFlash.new,
  name: r'activeSplitFlashProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$activeSplitFlashHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ActiveSplitFlash = Notifier<SplitResult?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
