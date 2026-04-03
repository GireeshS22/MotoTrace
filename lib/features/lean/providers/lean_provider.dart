import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:drive_data/core/sensors/sensor_models.dart';
import 'package:drive_data/features/ride/providers/sensor_provider.dart';

part 'lean_provider.g.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

@immutable
class LeanState {
  const LeanState({
    this.currentDeg = 0.0,
    this.maxLeftDeg = 0.0,
    this.maxRightDeg = 0.0,
  });

  /// Current lean angle in degrees.
  /// Negative = leaning left, positive = leaning right.
  final double currentDeg;

  /// Maximum lean angle recorded to the left (stored as a positive value).
  final double maxLeftDeg;

  /// Maximum lean angle recorded to the right (positive value).
  final double maxRightDeg;

  bool get isLeaningLeft => currentDeg < -1.0;
  bool get isLeaningRight => currentDeg > 1.0;

  LeanState copyWith({
    double? currentDeg,
    double? maxLeftDeg,
    double? maxRightDeg,
  }) {
    return LeanState(
      currentDeg: currentDeg ?? this.currentDeg,
      maxLeftDeg: maxLeftDeg ?? this.maxLeftDeg,
      maxRightDeg: maxRightDeg ?? this.maxRightDeg,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

/// Tracks lean angle and session max values.
///
/// [maxLeftDeg] and [maxRightDeg] are reset whenever [reset] is called
/// (typically at ride start).
@Riverpod(keepAlive: true)
class Lean extends _$Lean {
  @override
  LeanState build() {
    ref.listen<AsyncValue<FusedReading>>(fusedReadingProvider, (_, asyncReading) {
      asyncReading.whenData(_onReading);
    });

    return const LeanState();
  }

  void _onReading(FusedReading reading) {
    final deg = reading.leanAngleDeg;
    final current = state;

    final newMaxLeft = deg < 0 && deg.abs() > current.maxLeftDeg
        ? deg.abs()
        : current.maxLeftDeg;

    final newMaxRight =
        deg > 0 && deg > current.maxRightDeg ? deg : current.maxRightDeg;

    state = current.copyWith(
      currentDeg: deg,
      maxLeftDeg: newMaxLeft,
      maxRightDeg: newMaxRight,
    );
  }

  /// Reset session maxima — call at ride start.
  void reset() {
    state = const LeanState();
  }
}
