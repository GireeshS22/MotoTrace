/// Result of a completed distance split.
class SplitResult {
  const SplitResult({
    required this.splitNumber,
    required this.distanceMeters,
    required this.durationMs,
    required this.completedAt,
    this.previousDurationMs,
  });

  final int splitNumber;
  final double distanceMeters;  // e.g. 1000 for 1KM split
  final int durationMs;
  final DateTime completedAt;
  final int? previousDurationMs;  // null if this is the first split

  /// Delta vs previous split in milliseconds.
  /// Negative = faster, positive = slower.
  int? get deltaMs {
    if (previousDurationMs == null) return null;
    return durationMs - previousDurationMs!;
  }

  /// True if this split is faster than the previous one.
  bool get isFasterThanPrevious {
    final delta = deltaMs;
    if (delta == null) return false;
    return delta < 0;
  }

  double get durationSeconds => durationMs / 1000.0;
  double get avgSpeedKmh =>
      (distanceMeters / 1000.0) / (durationMs / 3600000.0);

  @override
  String toString() =>
      'Split #$splitNumber: ${durationSeconds.toStringAsFixed(1)}s '
      '(${deltaMs != null ? (deltaMs! > 0 ? '+' : '') + (deltaMs! / 1000.0).toStringAsFixed(1) + 's' : 'first'})';
}
