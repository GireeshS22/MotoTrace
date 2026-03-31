// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lean_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$leanHash() => r'4448dc705bfdcfcc71dbf2e45605bd3feea4c04a';

/// Tracks lean angle and session max values.
///
/// [maxLeftDeg] and [maxRightDeg] are reset whenever [reset] is called
/// (typically at ride start).
///
/// Copied from [Lean].
@ProviderFor(Lean)
final leanProvider = AutoDisposeNotifierProvider<Lean, LeanState>.internal(
  Lean.new,
  name: r'leanProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$leanHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Lean = AutoDisposeNotifier<LeanState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
