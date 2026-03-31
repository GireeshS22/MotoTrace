import 'package:drift/drift.dart';

import '../../core/models/geo_point.dart';
import '../../core/models/telemetry_point.dart';
import 'app_database.dart';

part 'telemetry_dao.g.dart';

@DriftAccessor(tables: [TelemetryPoints])
class TelemetryDao extends DatabaseAccessor<AppDatabase>
    with _$TelemetryDaoMixin {
  TelemetryDao(super.db);

  // -------------------------------------------------------------------------
  // Writes (append-only)
  // -------------------------------------------------------------------------

  /// Insert a single telemetry snapshot.
  Future<void> insertPoint(TelemetryPointsCompanion companion) =>
      into(telemetryPoints).insert(companion);

  /// Bulk-insert a batch of telemetry snapshots in a single transaction.
  Future<void> insertBatch(List<TelemetryPointsCompanion> companions) =>
      batch((b) => b.insertAll(telemetryPoints, companions));

  // -------------------------------------------------------------------------
  // Reads
  // -------------------------------------------------------------------------

  /// All points for a session ordered chronologically.
  Future<List<TelemetryPoint>> getPointsForSession(String sessionId) async {
    final rows = await (select(telemetryPoints)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.timestampMs)]))
        .get();
    return rows.map(_rowToModel).toList();
  }

  /// Live stream of points for a session — useful for the map overlay
  /// updating in real time during a ride.
  Stream<List<TelemetryPoint>> watchPointsForSession(String sessionId) {
    return (select(telemetryPoints)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.timestampMs)]))
        .watch()
        .map((rows) => rows.map(_rowToModel).toList());
  }

  /// Delete all telemetry for a session.
  Future<void> deletePointsForSession(String sessionId) =>
      (delete(telemetryPoints)
            ..where((tbl) => tbl.sessionId.equals(sessionId)))
          .go();

  /// Count of recorded points for a session.
  Future<int> getPointCount(String sessionId) async {
    final countExp = telemetryPoints.id.count();
    final query = selectOnly(telemetryPoints)
      ..addColumns([countExp])
      ..where(telemetryPoints.sessionId.equals(sessionId));
    final row = await query.getSingle();
    return row.read(countExp) ?? 0;
  }

  // -------------------------------------------------------------------------
  // Mapper
  // -------------------------------------------------------------------------

  TelemetryPoint _rowToModel(TelemetryPointRow row) {
    return TelemetryPoint(
      timestamp: DateTime.fromMillisecondsSinceEpoch(row.timestampMs),
      position: GeoPoint(
        latitude: row.latitude,
        longitude: row.longitude,
        altitude: row.altitudeM,
      ),
      speedKmh: row.speedKmh,
      headingDeg: row.headingDeg,
      altitudeM: row.altitudeM,
      accelerationLongG: row.accelLongG,
      accelerationLatG: row.accelLatG,
      leanAngleDeg: row.leanAngleDeg,
      pitchAngleDeg: row.pitchAngleDeg,
      // gpsSatellites is not stored in the DB; default to 0 on read-back.
      gpsSatellites: 0,
      gpsAccuracyM: row.gpsAccuracyM,
    );
  }
}
