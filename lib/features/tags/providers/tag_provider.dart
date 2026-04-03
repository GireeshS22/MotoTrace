import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:drive_data/core/models/ride_session.dart';
import 'package:drive_data/core/models/split_result.dart';
import 'package:drive_data/core/models/telemetry_point.dart';
import 'package:drive_data/core/storage/storage_service.dart';
import 'package:drive_data/features/ride/providers/ride_provider.dart';

// ---------------------------------------------------------------------------
// Tag list
// ---------------------------------------------------------------------------

/// Stream of all distinct tag names across all rides, alphabetically sorted.
final tagsListProvider = StreamProvider.autoDispose<List<String>>((ref) {
  final storage = ref.watch(storageServiceProvider);
  return storage.watchDistinctTags();
});

// ---------------------------------------------------------------------------
// Tag stats model
// ---------------------------------------------------------------------------

class TagStats {
  const TagStats({
    required this.tag,
    required this.rides,
    required this.avgDistanceMeters,
    required this.avgMovingTimeSeconds,
    required this.avgMaxSpeedKmh,
    required this.avgSplitMs,
    this.fastestRide,
    this.slowestRide,
  });

  final String tag;
  final List<RideSession> rides;
  final double avgDistanceMeters;
  final int avgMovingTimeSeconds;
  final double avgMaxSpeedKmh;

  /// Average duration per split number across all rides with this tag.
  final Map<int, int> avgSplitMs;

  /// Ride with the highest avgSpeedKmh.
  final RideSession? fastestRide;

  /// Ride with the lowest avgSpeedKmh (among rides with distance > 0).
  final RideSession? slowestRide;
}

// ---------------------------------------------------------------------------
// Per-tag stats provider
// ---------------------------------------------------------------------------

/// Computes [TagStats] for [tag] on demand. Loads all tagged sessions and
/// their telemetry, then averages metrics and per-split times.
final tagStatsProvider =
    FutureProvider.autoDispose.family<TagStats?, String>((ref, tag) async {
  final storage = ref.read(storageServiceProvider);

  // One-shot read of sessions for this tag.
  final rides = await storage.watchSessionsByTag(tag).first;
  if (rides.isEmpty) return null;

  // Basic metric averages.
  double totalDist = 0;
  int totalMoving = 0;
  double totalMaxSpeed = 0;

  for (final r in rides) {
    totalDist += r.distanceMeters;
    totalMoving += r.movingTimeSeconds;
    totalMaxSpeed += r.maxSpeedKmh;
  }

  final count = rides.length;

  // Fastest / slowest by avgSpeedKmh.
  final ridesWithSpeed = rides.where((r) => r.avgSpeedKmh > 0).toList();
  RideSession? fastestRide;
  RideSession? slowestRide;
  if (ridesWithSpeed.isNotEmpty) {
    fastestRide = ridesWithSpeed
        .reduce((a, b) => a.avgSpeedKmh > b.avgSpeedKmh ? a : b);
    slowestRide = ridesWithSpeed
        .reduce((a, b) => a.avgSpeedKmh < b.avgSpeedKmh ? a : b);
  }

  // Per-split averages — load telemetry for each ride.
  final splitTotals = <int, int>{};
  final splitCounts = <int, int>{};

  for (final session in rides) {
    final telemetry = await storage.getTelemetryForSession(session.id);
    if (telemetry.length < 2) continue;

    final splits = _computeSplits(telemetry, 1000.0);
    for (final split in splits) {
      splitTotals[split.splitNumber] =
          (splitTotals[split.splitNumber] ?? 0) + split.durationMs;
      splitCounts[split.splitNumber] =
          (splitCounts[split.splitNumber] ?? 0) + 1;
    }
  }

  final avgSplitMs = <int, int>{
    for (final n in splitTotals.keys)
      n: splitTotals[n]! ~/ splitCounts[n]!,
  };

  return TagStats(
    tag: tag,
    rides: rides,
    avgDistanceMeters: totalDist / count,
    avgMovingTimeSeconds: totalMoving ~/ count,
    avgMaxSpeedKmh: totalMaxSpeed / count,
    avgSplitMs: avgSplitMs,
    fastestRide: fastestRide,
    slowestRide: slowestRide,
  );
});

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

List<SplitResult> _computeSplits(
  List<TelemetryPoint> telemetry,
  double splitDistanceMeters,
) {
  if (telemetry.length < 2) return [];
  final splits = <SplitResult>[];
  double cumDist = 0.0;
  double splitStartDist = 0.0;
  int splitStartMs = telemetry.first.timestamp.millisecondsSinceEpoch;
  int splitCount = 0;

  for (int i = 1; i < telemetry.length; i++) {
    final segmentM =
        telemetry[i - 1].position.distanceTo(telemetry[i].position);
    cumDist += segmentM;

    while (cumDist - splitStartDist >= splitDistanceMeters) {
      splitCount++;
      final splitEndDist = splitStartDist + splitDistanceMeters;
      final distBeforeSegment = cumDist - segmentM;
      final distIntoSegment = splitEndDist - distBeforeSegment;
      final fraction = segmentM > 0
          ? (distIntoSegment / segmentM).clamp(0.0, 1.0)
          : 1.0;
      final prevMs = telemetry[i - 1].timestamp.millisecondsSinceEpoch;
      final currMs = telemetry[i].timestamp.millisecondsSinceEpoch;
      final splitTimeMs = (prevMs + (currMs - prevMs) * fraction).round();
      final durationMs = splitTimeMs - splitStartMs;

      splits.add(SplitResult(
        splitNumber: splitCount,
        distanceMeters: splitDistanceMeters,
        durationMs: durationMs,
        completedAt: DateTime.fromMillisecondsSinceEpoch(splitTimeMs),
      ));

      splitStartDist += splitDistanceMeters;
      splitStartMs = splitTimeMs;
    }
  }
  return splits;
}
