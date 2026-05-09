import 'dart:collection';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:drive_data/core/sensors/sensor_models.dart';
import 'package:drive_data/features/ride/providers/sensor_provider.dart';
import 'package:drive_data/features/ride/providers/ride_provider.dart';
import 'package:drive_data/features/ride/models/ride_state.dart';

part 'speed_provider.g.dart'; // GENERATED CODE - run build_runner

// ---------------------------------------------------------------------------
// State value object
// ---------------------------------------------------------------------------

/// Immutable snapshot of speed statistics for the current (or last) ride.
class SpeedStatsData {
  const SpeedStatsData({
    this.currentKmh = 0.0,
    this.maxKmh = 0.0,
    this.avgKmh = 0.0,
    this.movingAvg5minKmh = 0.0,
  });

  final double currentKmh;
  final double maxKmh;
  final double avgKmh;

  /// Rolling average of the last 5 minutes of readings.
  final double movingAvg5minKmh;

  SpeedStatsData copyWith({
    double? currentKmh,
    double? maxKmh,
    double? avgKmh,
    double? movingAvg5minKmh,
  }) {
    return SpeedStatsData(
      currentKmh: currentKmh ?? this.currentKmh,
      maxKmh: maxKmh ?? this.maxKmh,
      avgKmh: avgKmh ?? this.avgKmh,
      movingAvg5minKmh: movingAvg5minKmh ?? this.movingAvg5minKmh,
    );
  }
}

// ---------------------------------------------------------------------------
// Notifier  (provider name → speedStatsProvider)
// ---------------------------------------------------------------------------

/// Tracks per-session speed statistics, updating on every [FusedReading].
///
/// [maxKmh] and [avgKmh] reset automatically when a new ride starts.
/// [movingAvg5minKmh] is the mean over the last 300 GPS-tick samples
/// (approximately 5 minutes at ~1 Hz GPS rate).
@Riverpod(keepAlive: true)
class SpeedStats extends _$SpeedStats {
  static const int _movingWindowSize = 300; // ~5 min at 1 Hz GPS

  // Cumulative totals for overall average (reset on new ride)
  double _speedSumKmh = 0.0;
  int _speedSampleCount = 0;

  // Sliding window for 5-minute moving average
  final Queue<double> _movingWindow = Queue<double>();

  String? _lastSessionId;

  @override
  SpeedStatsData build() {
    // Detect new sessions without triggering rebuild on every ride state change.
    _checkSessionReset(ref.read(rideProvider).sessionId);
    ref.listen<ActiveRideState>(rideProvider, (_, rideState) {
      _checkSessionReset(rideState.sessionId);
    });

    // Subscribe to sensor stream for live updates.
    ref.listen<AsyncValue<FusedReading>>(
      fusedReadingProvider,
      (_, next) => next.whenData(_onReading),
    );

    return const SpeedStatsData();
  }

  // ---------------------------------------------------------------------------
  // Private helpers
  // ---------------------------------------------------------------------------

  void _checkSessionReset(String? sessionId) {
    if (sessionId != null && sessionId != _lastSessionId) {
      // New ride started — reset accumulators.
      _speedSumKmh = 0.0;
      _speedSampleCount = 0;
      _movingWindow.clear();
      _lastSessionId = sessionId;
    }
  }

  void _onReading(FusedReading reading) {
    final double kmh = reading.speedKmh;

    // Update overall average accumulators.
    _speedSumKmh += kmh;
    _speedSampleCount++;
    final double avg = _speedSumKmh / _speedSampleCount;

    // Update moving window.
    _movingWindow.addLast(kmh);
    if (_movingWindow.length > _movingWindowSize) {
      _movingWindow.removeFirst();
    }
    final double movingAvg = _movingWindow.isEmpty
        ? 0.0
        : _movingWindow.reduce((a, b) => a + b) / _movingWindow.length;

    state = SpeedStatsData(
      currentKmh: kmh,
      maxKmh: kmh > state.maxKmh ? kmh : state.maxKmh,
      avgKmh: avg,
      movingAvg5minKmh: movingAvg,
    );
  }
}
