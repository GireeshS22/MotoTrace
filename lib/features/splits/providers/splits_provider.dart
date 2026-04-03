import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:drive_data/core/models/split_result.dart';

part 'splits_provider.g.dart';

// ---------------------------------------------------------------------------
// Splits list
// ---------------------------------------------------------------------------

/// Holds all completed [SplitResult]s for the current ride, in order.
/// Starts empty; grows as splits complete.
@Riverpod(keepAlive: true)
class Splits extends _$Splits {
  /// Average split durations for the current tag, keyed by split number.
  /// Empty when the ride is untagged or has no history.
  Map<int, int> _tagAvgSplits = {};

  @override
  List<SplitResult> build() => const [];

  /// Append a newly completed split, injecting tag avg if available.
  void addSplit(SplitResult result) {
    final avgMs = _tagAvgSplits[result.splitNumber];
    final enriched = avgMs != null
        ? SplitResult(
            splitNumber: result.splitNumber,
            distanceMeters: result.distanceMeters,
            durationMs: result.durationMs,
            completedAt: result.completedAt,
            previousDurationMs: result.previousDurationMs,
            tagAvgDurationMs: avgMs,
          )
        : result;
    state = [...state, enriched];
  }

  /// Clear all splits — call at ride start.
  /// Pass [tagAvgSplits] to enable live comparison against tag history.
  void reset({Map<int, int> tagAvgSplits = const {}}) {
    _tagAvgSplits = tagAvgSplits;
    state = const [];
  }
}

// ---------------------------------------------------------------------------
// Split distance setting
// ---------------------------------------------------------------------------

/// Target distance per split in metres.
/// Default 1000 = 1 KM.  User can change to 500, 2000, 5000, etc.
@Riverpod(keepAlive: true)
class SplitDistance extends _$SplitDistance {
  @override
  double build() => 1000.0;

  void set(double meters) => state = meters;
}

// ---------------------------------------------------------------------------
// Active split flash
// ---------------------------------------------------------------------------

/// Holds the most recent [SplitResult] for a 10-second flash overlay.
/// Automatically clears itself after the timer expires.
@Riverpod(keepAlive: true)
class ActiveSplitFlash extends _$ActiveSplitFlash {
  Timer? _clearTimer;

  @override
  SplitResult? build() {
    ref.onDispose(() => _clearTimer?.cancel());
    return null;
  }

  /// Show the flash banner for [split]. Resets the 10-second timer.
  void show(SplitResult split) {
    _clearTimer?.cancel();
    state = split;
    _clearTimer = Timer(const Duration(seconds: 10), _clear);
  }

  /// Dismiss the banner immediately (e.g. user swipes it away).
  void dismiss() {
    _clearTimer?.cancel();
    _clear();
  }

  void _clear() {
    state = null;
  }

}
