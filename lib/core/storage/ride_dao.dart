import 'package:drift/drift.dart';

import '../../core/models/geo_point.dart';
import '../../core/models/ride_session.dart';
import 'app_database.dart';

part 'ride_dao.g.dart';

@DriftAccessor(tables: [RideSessions])
class RideDao extends DatabaseAccessor<AppDatabase> with _$RideDaoMixin {
  RideDao(super.db);

  // -------------------------------------------------------------------------
  // Writes
  // -------------------------------------------------------------------------

  /// Insert a new session. Use [RideSessionsCompanion] with `.value()` syntax.
  Future<void> insertSession(RideSessionsCompanion companion) =>
      into(rideSessions).insert(companion);

  /// Update summary fields on an existing session (e.g. at ride end).
  Future<void> updateSession(RideSessionsCompanion companion) =>
      (update(rideSessions)
            ..where((tbl) => tbl.id.equals(companion.id.value)))
          .write(companion);

  /// Delete a session and all its telemetry rows.
  Future<void> deleteSession(String id) async {
    // Delete child rows first (no ON DELETE CASCADE in Drift by default).
    await (db.delete(db.telemetryPoints)
          ..where((tbl) => tbl.sessionId.equals(id)))
        .go();
    await (delete(rideSessions)..where((tbl) => tbl.id.equals(id))).go();
  }

  // -------------------------------------------------------------------------
  // Reads
  // -------------------------------------------------------------------------

  /// Stream of all sessions ordered newest-first.
  Stream<List<RideSession>> watchAllSessions() {
    return (select(rideSessions)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)]))
        .watch()
        .map((rows) => rows.map(_rowToModel).toList());
  }

  /// Single session by UUID, or null if not found.
  Future<RideSession?> getSessionById(String id) async {
    final row = await (select(rideSessions)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _rowToModel(row);
  }

  /// The currently active session (endedAt IS NULL), or null.
  Future<RideSession?> getActiveSession() async {
    final row = await (select(rideSessions)
          ..where((tbl) => tbl.endedAt.isNull()))
        .getSingleOrNull();
    return row == null ? null : _rowToModel(row);
  }

  // -------------------------------------------------------------------------
  // Mapper
  // -------------------------------------------------------------------------

  RideSession _rowToModel(RideSessionRow row) {
    GeoPoint? startPosition;
    if (row.startLat != null && row.startLng != null) {
      startPosition = GeoPoint(
        latitude: row.startLat!,
        longitude: row.startLng!,
      );
    }

    GeoPoint? endPosition;
    if (row.endLat != null && row.endLng != null) {
      endPosition = GeoPoint(
        latitude: row.endLat!,
        longitude: row.endLng!,
      );
    }

    return RideSession(
      id: row.id,
      startedAt: row.startedAt,
      endedAt: row.endedAt,
      distanceMeters: row.distanceMeters,
      movingTimeSeconds: row.movingTimeSeconds,
      totalTimeSeconds: row.totalTimeSeconds,
      maxSpeedKmh: row.maxSpeedKmh,
      avgSpeedKmh: row.avgSpeedKmh,
      maxLeanAngleDeg: row.maxLeanAngleDeg,
      maxGForce: row.maxGForce,
      totalAscentM: row.totalAscentM,
      totalDescentM: row.totalDescentM,
      startPosition: startPosition,
      endPosition: endPosition,
      notes: row.notes,
    );
  }
}
