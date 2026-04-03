import 'dart:math' as math;

import 'package:drift/drift.dart';

import 'package:drive_data/core/models/telemetry_point.dart';
import 'package:drive_data/core/storage/storage_service.dart';

import '../models/ride_state.dart';

/// Handles persistence for ride sessions and telemetry.
///
/// All database writes are fire-and-forget from the provider's perspective —
/// callers await the futures only when sequencing is required (e.g. stop).
class RideService {
  RideService(this._storage);

  final StorageService _storage;

  // ---------------------------------------------------------------------------
  // Session lifecycle
  // ---------------------------------------------------------------------------

  /// Creates a new ride session record in the database and returns its UUID.
  Future<String> startRide({String? tag}) async {
    final String id = _generateId();
    final DateTime now = DateTime.now();

    await _storage.insertSession(
      RideSessionsCompanion.insert(
        id: id,
        startedAt: now,
        tag: tag != null ? Value(tag) : const Value.absent(),
      ),
    );

    return id;
  }

  /// Writes final summary stats and marks the session as ended.
  Future<void> stopRide(String sessionId, ActiveRideState state) async {
    final DateTime now = DateTime.now();
    final int totalSeconds = state.totalTimeSeconds;
    final double avgKmh = totalSeconds > 0
        ? (state.distanceMeters / 1000.0) / (totalSeconds / 3600.0)
        : 0.0;

    await _storage.finalizeSession(
      RideSessionsCompanion(
        id: Value(sessionId),
        endedAt: Value(now),
        distanceMeters: Value(state.distanceMeters),
        movingTimeSeconds: Value(state.movingTimeSeconds),
        totalTimeSeconds: Value(totalSeconds),
        maxSpeedKmh: Value(state.maxSpeedKmh),
        avgSpeedKmh: Value(avgKmh),
        totalAscentM: Value(state.totalAscentM),
        totalDescentM: Value(state.totalDescentM),
      ),
    );
  }

  /// Periodically updates summary stats on the session record while riding.
  Future<void> updateSession(
      String sessionId, ActiveRideState state) async {
    final int totalSeconds = state.totalTimeSeconds;
    final double avgKmh = totalSeconds > 0
        ? (state.distanceMeters / 1000.0) / (totalSeconds / 3600.0)
        : 0.0;

    await _storage.finalizeSession(
      RideSessionsCompanion(
        id: Value(sessionId),
        distanceMeters: Value(state.distanceMeters),
        movingTimeSeconds: Value(state.movingTimeSeconds),
        totalTimeSeconds: Value(totalSeconds),
        maxSpeedKmh: Value(state.maxSpeedKmh),
        avgSpeedKmh: Value(avgKmh),
        totalAscentM: Value(state.totalAscentM),
        totalDescentM: Value(state.totalDescentM),
      ),
    );
  }

  /// Appends a single telemetry point for the given session.
  Future<void> recordTelemetry(
      String sessionId, TelemetryPoint point) async {
    await _storage.appendTelemetry(
      TelemetryPointsCompanion.insert(
        sessionId: sessionId,
        timestampMs: point.timestamp.millisecondsSinceEpoch,
        latitude: point.position.latitude,
        longitude: point.position.longitude,
        altitudeM: point.altitudeM,
        speedKmh: point.speedKmh,
        headingDeg: point.headingDeg,
        leanAngleDeg: point.leanAngleDeg,
        pitchAngleDeg: point.pitchAngleDeg,
        accelLongG: point.accelerationLongG,
        accelLatG: point.accelerationLatG,
        gpsAccuracyM: point.gpsAccuracyM,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // ID generation
  // ---------------------------------------------------------------------------

  /// Generates a simple unique identifier without external packages.
  /// Format: <epoch-ms>-<6-char hex random>
  static String _generateId() {
    final int epoch = DateTime.now().millisecondsSinceEpoch;
    final int rand = math.Random.secure().nextInt(0xFFFFFF);
    return '$epoch-${rand.toRadixString(16).padLeft(6, '0')}';
  }
}
