import 'geo_point.dart';

/// Summary record for a completed ride session.
/// Telemetry data is stored separately in the telemetry table.
class RideSession {
  const RideSession({
    required this.id,
    required this.startedAt,
    this.endedAt,
    this.distanceMeters = 0.0,
    this.movingTimeSeconds = 0,
    this.totalTimeSeconds = 0,
    this.maxSpeedKmh = 0.0,
    this.avgSpeedKmh = 0.0,
    this.maxLeanAngleDeg = 0.0,
    this.maxGForce = 0.0,
    this.totalAscentM = 0.0,
    this.totalDescentM = 0.0,
    this.startPosition,
    this.endPosition,
    this.notes,
    this.tag,
  });

  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;

  // Distance & time
  final double distanceMeters;
  final int movingTimeSeconds;
  final int totalTimeSeconds;

  // Speed
  final double maxSpeedKmh;
  final double avgSpeedKmh;

  // Telemetry highs
  final double maxLeanAngleDeg;
  final double maxGForce;

  // Elevation
  final double totalAscentM;
  final double totalDescentM;

  // Positions
  final GeoPoint? startPosition;
  final GeoPoint? endPosition;

  final String? notes;
  final String? tag;

  bool get isActive => endedAt == null;

  double get distanceKm => distanceMeters / 1000.0;

  RideSession copyWith({
    String? id,
    DateTime? startedAt,
    DateTime? endedAt,
    double? distanceMeters,
    int? movingTimeSeconds,
    int? totalTimeSeconds,
    double? maxSpeedKmh,
    double? avgSpeedKmh,
    double? maxLeanAngleDeg,
    double? maxGForce,
    double? totalAscentM,
    double? totalDescentM,
    GeoPoint? startPosition,
    GeoPoint? endPosition,
    String? notes,
    String? tag,
  }) {
    return RideSession(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      movingTimeSeconds: movingTimeSeconds ?? this.movingTimeSeconds,
      totalTimeSeconds: totalTimeSeconds ?? this.totalTimeSeconds,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      avgSpeedKmh: avgSpeedKmh ?? this.avgSpeedKmh,
      maxLeanAngleDeg: maxLeanAngleDeg ?? this.maxLeanAngleDeg,
      maxGForce: maxGForce ?? this.maxGForce,
      totalAscentM: totalAscentM ?? this.totalAscentM,
      totalDescentM: totalDescentM ?? this.totalDescentM,
      startPosition: startPosition ?? this.startPosition,
      endPosition: endPosition ?? this.endPosition,
      notes: notes ?? this.notes,
      tag: tag ?? this.tag,
    );
  }
}
