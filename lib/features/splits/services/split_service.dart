import 'package:drive_data/core/models/split_result.dart';

/// Tracks distance accumulation and fires splits at configurable intervals.
///
/// Call [processDistance] on every sensor update with the total accumulated
/// distance. When a split boundary is crossed, a [SplitResult] is returned.
/// All other calls return null.
///
/// Call [reset] at the start of each ride.
class SplitService {
  SplitService({this.splitDistanceMeters = 1000.0});

  /// Distance in metres at which a split is recorded. Default 1000 = 1 KM.
  double splitDistanceMeters;

  double _splitStart = 0.0;
  int _splitStartTime = 0; // epoch ms
  int _splitCount = 0;
  int? _prevDurationMs;

  bool _started = false;

  /// Process a new total distance reading.
  ///
  /// Returns a [SplitResult] the moment a split completes, otherwise null.
  /// [totalDistanceMeters] — cumulative metres since ride start.
  /// [nowMs] — current epoch milliseconds; defaults to [DateTime.now()].
  SplitResult? processDistance(
    double totalDistanceMeters, {
    int? nowMs,
  }) {
    final now = nowMs ?? DateTime.now().millisecondsSinceEpoch;

    // Initialise on first call.
    if (!_started) {
      _splitStart = totalDistanceMeters;
      _splitStartTime = now;
      _started = true;
      return null;
    }

    final distanceIntoSplit = totalDistanceMeters - _splitStart;

    if (distanceIntoSplit < splitDistanceMeters) {
      return null;
    }

    // A split has completed.
    _splitCount++;
    final durationMs = now - _splitStartTime;

    final result = SplitResult(
      splitNumber: _splitCount,
      distanceMeters: splitDistanceMeters,
      durationMs: durationMs,
      completedAt: DateTime.fromMillisecondsSinceEpoch(now),
      previousDurationMs: _prevDurationMs,
    );

    // Advance the split window. Use exact boundary to avoid drift.
    _splitStart += splitDistanceMeters;
    _splitStartTime = now;
    _prevDurationMs = durationMs;

    return result;
  }

  /// Distance already covered inside the current (in-progress) split.
  double currentSplitDistance(double totalDistanceMeters) {
    if (!_started) return 0.0;
    final d = totalDistanceMeters - _splitStart;
    return d.clamp(0.0, splitDistanceMeters);
  }

  /// Reset all state — call at ride start.
  void reset() {
    _splitStart = 0.0;
    _splitStartTime = 0;
    _splitCount = 0;
    _prevDurationMs = null;
    _started = false;
  }
}
