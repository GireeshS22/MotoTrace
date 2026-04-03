import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:drive_data/core/sensors/sensor_models.dart';
import 'package:drive_data/features/ride/providers/sensor_provider.dart';
import 'package:drive_data/features/splits/providers/splits_provider.dart';
import 'package:drive_data/features/splits/services/split_service.dart';

part 'trip_provider.g.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

@immutable
class TripState {
  const TripState({
    this.distanceMeters = 0.0,
    this.movingTimeSeconds = 0,
    this.totalTimeSeconds = 0,
    this.currentAltitudeM = 0.0,
    this.totalAscentM = 0.0,
    this.totalDescentM = 0.0,
    this.isStopped = false,
  });

  /// Accumulated GPS-derived trip distance in metres.
  final double distanceMeters;

  /// Seconds the bike was considered moving (speed >= 2 km/h).
  final int movingTimeSeconds;

  /// Total elapsed seconds since the provider last reset.
  final int totalTimeSeconds;

  /// Altitude at the most recent sensor reading.
  final double currentAltitudeM;

  /// Total elevation gained this trip, in metres.
  final double totalAscentM;

  /// Total elevation lost this trip, in metres (positive value).
  final double totalDescentM;

  /// Whether the bike is currently considered stopped.
  final bool isStopped;

  int get stoppedTimeSeconds => totalTimeSeconds - movingTimeSeconds;

  TripState copyWith({
    double? distanceMeters,
    int? movingTimeSeconds,
    int? totalTimeSeconds,
    double? currentAltitudeM,
    double? totalAscentM,
    double? totalDescentM,
    bool? isStopped,
  }) {
    return TripState(
      distanceMeters: distanceMeters ?? this.distanceMeters,
      movingTimeSeconds: movingTimeSeconds ?? this.movingTimeSeconds,
      totalTimeSeconds: totalTimeSeconds ?? this.totalTimeSeconds,
      currentAltitudeM: currentAltitudeM ?? this.currentAltitudeM,
      totalAscentM: totalAscentM ?? this.totalAscentM,
      totalDescentM: totalDescentM ?? this.totalDescentM,
      isStopped: isStopped ?? this.isStopped,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

/// Accumulates trip metrics by listening to [fusedReadingProvider].
///
/// Distance is derived from GPS displacement between successive readings.
/// Stopped detection: speed < 2 km/h for > 3 seconds resets moving timer.
/// Fires split events via [splitsProvider] and [activeSplitFlashProvider]
/// whenever a split boundary is crossed.
@Riverpod(keepAlive: true)
class Trip extends _$Trip {
  static const double _stoppedSpeedKmh = 2.0;
  static const Duration _stoppedGracePeriod = Duration(seconds: 3);

  FusedReading? _lastReading;
  DateTime? _lastUpdateTime;
  DateTime? _slowSince;

  final _splitService = SplitService();

  @override
  TripState build() {
    ref.listen<AsyncValue<FusedReading>>(fusedReadingProvider, (_, asyncReading) {
      asyncReading.whenData(_onReading);
    });

    // Keep SplitService in sync with the user's chosen split distance.
    _splitService.splitDistanceMeters = ref.read(splitDistanceProvider);
    ref.listen<double>(splitDistanceProvider, (_, meters) {
      _splitService.splitDistanceMeters = meters;
    });

    return const TripState();
  }

  void _onReading(FusedReading reading) {
    final now = reading.timestamp;
    final prev = _lastReading;
    final prevTime = _lastUpdateTime;

    if (prev == null || prevTime == null) {
      _lastReading = reading;
      _lastUpdateTime = now;
      return;
    }

    final dtSeconds = now.difference(prevTime).inMilliseconds / 1000.0;
    if (dtSeconds <= 0) return;

    // --- Distance: Haversine displacement ---
    double deltaDistance = 0.0;
    if (reading.isGpsValid) {
      deltaDistance = _haversine(prev, reading);
    }

    final newDistance = state.distanceMeters + deltaDistance;

    // --- Split detection ---
    final splitResult = _splitService.processDistance(
      newDistance,
      nowMs: now.millisecondsSinceEpoch,
    );
    if (splitResult != null) {
      ref.read(splitsProvider.notifier).addSplit(splitResult);
      ref.read(activeSplitFlashProvider.notifier).show(splitResult);
    }

    // --- Altitude change ---
    final altDelta = reading.altitudeM - prev.altitudeM;
    final newAscent =
        altDelta > 0 ? state.totalAscentM + altDelta : state.totalAscentM;
    final newDescent =
        altDelta < 0 ? state.totalDescentM + altDelta.abs() : state.totalDescentM;

    // --- Stopped detection ---
    final isMovingNow = reading.speedKmh >= _stoppedSpeedKmh;

    if (!isMovingNow) {
      _slowSince ??= now;
    } else {
      _slowSince = null;
    }

    final hasBeenStopped = _slowSince != null &&
        now.difference(_slowSince!).inSeconds >= _stoppedGracePeriod.inSeconds;

    final isStopped = !isMovingNow && hasBeenStopped;

    final movingDelta = isStopped ? 0 : dtSeconds.round();
    final totalDelta = dtSeconds.round();

    _lastReading = reading;
    _lastUpdateTime = now;

    state = state.copyWith(
      distanceMeters: newDistance,
      movingTimeSeconds: state.movingTimeSeconds + movingDelta,
      totalTimeSeconds: state.totalTimeSeconds + totalDelta,
      currentAltitudeM: reading.altitudeM,
      totalAscentM: newAscent,
      totalDescentM: newDescent,
      isStopped: isStopped,
    );
  }

  /// Haversine distance in metres between two FusedReadings.
  double _haversine(FusedReading a, FusedReading b) {
    const double earthRadius = 6371000; // metres
    final lat1 = a.latitude * math.pi / 180;
    final lat2 = b.latitude * math.pi / 180;
    final dLat = (b.latitude - a.latitude) * math.pi / 180;
    final dLon = (b.longitude - a.longitude) * math.pi / 180;

    final h = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(lat1) * math.cos(lat2) *
        math.sin(dLon / 2) * math.sin(dLon / 2);
    final c = 2 * math.atan2(math.sqrt(h), math.sqrt(1 - h));
    return earthRadius * c;
  }

  /// Reset all trip data and splits — call at the start of a new ride.
  void reset() {
    _lastReading = null;
    _lastUpdateTime = null;
    _slowSince = null;
    _splitService.reset();
    ref.read(splitsProvider.notifier).reset();
    state = const TripState();
  }
}
