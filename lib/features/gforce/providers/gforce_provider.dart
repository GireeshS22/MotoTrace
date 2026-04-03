import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Offset;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:drive_data/core/sensors/sensor_models.dart';
import 'package:drive_data/features/ride/providers/sensor_provider.dart';

part 'gforce_provider.g.dart';

// ---------------------------------------------------------------------------
// State
// ---------------------------------------------------------------------------

@immutable
class GForceState {
  const GForceState({
    this.currentLongG = 0.0,
    this.currentLatG = 0.0,
    this.maxLongG = 0.0,
    this.maxLatG = 0.0,
    this.maxTotalG = 0.0,
    this.recentReadings = const [],
    this.sessionPoints = const [],
  });

  /// Longitudinal G — positive = accelerating, negative = braking.
  final double currentLongG;

  /// Lateral G — positive = right turn.
  final double currentLatG;

  /// Peak absolute longitudinal G this session.
  final double maxLongG;

  /// Peak absolute lateral G this session.
  final double maxLatG;

  /// Peak combined (total) G this session.
  final double maxTotalG;

  /// Rolling buffer of the last 60 readings, newest last.
  /// Each entry is (latG, longG) as an [Offset].
  final List<Offset> recentReadings;

  /// All (latG, longG) pairs from the session — for the traction circle.
  final List<Offset> sessionPoints;

  GForceState copyWith({
    double? currentLongG,
    double? currentLatG,
    double? maxLongG,
    double? maxLatG,
    double? maxTotalG,
    List<Offset>? recentReadings,
    List<Offset>? sessionPoints,
  }) {
    return GForceState(
      currentLongG: currentLongG ?? this.currentLongG,
      currentLatG: currentLatG ?? this.currentLatG,
      maxLongG: maxLongG ?? this.maxLongG,
      maxLatG: maxLatG ?? this.maxLatG,
      maxTotalG: maxTotalG ?? this.maxTotalG,
      recentReadings: recentReadings ?? this.recentReadings,
      sessionPoints: sessionPoints ?? this.sessionPoints,
    );
  }
}

// ---------------------------------------------------------------------------
// Provider
// ---------------------------------------------------------------------------

/// Tracks G-force session stats and keeps buffers for live visualisation.
///
/// [recentReadings] — rolling 60-entry buffer powering the live dot trail.
/// [sessionPoints]  — all readings this session for the traction circle.
@Riverpod(keepAlive: true)
class GForce extends _$GForce {
  static const int _bufferSize = 60;

  // Use a fixed-size queue so the hot path doesn't allocate.
  final Queue<Offset> _recent = Queue();

  @override
  GForceState build() {
    // Subscribe to sensor stream updates, unwrapping AsyncValue.
    ref.listen<AsyncValue<FusedReading>>(fusedReadingProvider, (_, asyncReading) {
      asyncReading.whenData(_onReading);
    });

    return const GForceState();
  }

  void _onReading(FusedReading reading) {
    final longG = reading.accelerationLongG;
    final latG = reading.accelerationLatG;
    final totalG = reading.totalGForce;
    final point = Offset(latG, longG);

    // Maintain rolling buffer.
    _recent.addLast(point);
    if (_recent.length > _bufferSize) _recent.removeFirst();

    final current = state;
    state = current.copyWith(
      currentLongG: longG,
      currentLatG: latG,
      maxLongG: longG.abs() > current.maxLongG ? longG.abs() : current.maxLongG,
      maxLatG: latG.abs() > current.maxLatG ? latG.abs() : current.maxLatG,
      maxTotalG: totalG > current.maxTotalG ? totalG : current.maxTotalG,
      recentReadings: List.unmodifiable(_recent),
      sessionPoints: [...current.sessionPoints, point],
    );
  }

  /// Reset all session maxima and clear point history.
  void reset() {
    _recent.clear();
    state = const GForceState();
  }
}
