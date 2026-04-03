import '../../core/models/ride_session.dart';
import '../../core/models/telemetry_point.dart';
import 'app_database.dart';
import 'ride_dao.dart';
import 'telemetry_dao.dart';

export 'app_database.dart' show RideSessionsCompanion, TelemetryPointsCompanion;

/// Facade over [RideDao] and [TelemetryDao].
///
/// The rest of the app imports [StorageService] only — DAOs and the database
/// class are not imported directly by feature code.
class StorageService {
  StorageService(this._db);

  final AppDatabase _db;

  late final RideDao _rideDao = RideDao(_db);
  late final TelemetryDao _telemetryDao = TelemetryDao(_db);

  // -------------------------------------------------------------------------
  // Session operations
  // -------------------------------------------------------------------------

  /// Insert a new ride session record.
  Future<void> insertSession(RideSessionsCompanion companion) =>
      _rideDao.insertSession(companion);

  /// Write final summary stats when a ride ends (endedAt, totals, etc.).
  Future<void> finalizeSession(RideSessionsCompanion companion) =>
      _rideDao.updateSession(companion);

  /// Stream of all sessions, newest first.
  Stream<List<RideSession>> watchAllSessions() =>
      _rideDao.watchAllSessions();

  /// The session with no [endedAt], or null when no ride is in progress.
  Future<RideSession?> getActiveSession() => _rideDao.getActiveSession();

  /// Fetch a single session by UUID.
  Future<RideSession?> getSessionById(String id) =>
      _rideDao.getSessionById(id);

  /// Delete a session and all its telemetry rows.
  Future<void> deleteSession(String id) => _rideDao.deleteSession(id);

  /// Update or clear the tag on a session.
  Future<void> updateTag(String id, String? tag) =>
      _rideDao.updateTag(id, tag);

  /// Stream of distinct tag names, alphabetically sorted.
  Stream<List<String>> watchDistinctTags() => _rideDao.watchDistinctTags();

  /// Stream of completed sessions with a given tag, newest-first.
  Stream<List<RideSession>> watchSessionsByTag(String tag) =>
      _rideDao.watchSessionsByTag(tag);

  // -------------------------------------------------------------------------
  // Telemetry operations
  // -------------------------------------------------------------------------

  /// Append a single telemetry point (called at each sensor interval).
  Future<void> appendTelemetry(TelemetryPointsCompanion companion) =>
      _telemetryDao.insertPoint(companion);

  /// Bulk-append telemetry points in one transaction (used for buffered writes).
  Future<void> appendTelemetryBatch(
          List<TelemetryPointsCompanion> companions) =>
      _telemetryDao.insertBatch(companions);

  /// All telemetry for a session in chronological order.
  Future<List<TelemetryPoint>> getTelemetryForSession(String sessionId) =>
      _telemetryDao.getPointsForSession(sessionId);

  /// Live stream of telemetry — updates as new points are appended.
  Stream<List<TelemetryPoint>> watchTelemetryForSession(String sessionId) =>
      _telemetryDao.watchPointsForSession(sessionId);
}
