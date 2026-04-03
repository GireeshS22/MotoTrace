/// Lifecycle states for a ride session.
enum RideStatus { idle, recording, paused }

/// Immutable snapshot of all active-ride data used by the ride provider.
class ActiveRideState {
  const ActiveRideState({
    required this.status,
    this.sessionId,
    this.startedAt,
    this.tag,
    this.distanceMeters = 0.0,
    this.movingTimeSeconds = 0,
    this.totalTimeSeconds = 0,
    this.maxSpeedKmh = 0.0,
    this.totalAscentM = 0.0,
    this.totalDescentM = 0.0,
    this.isGpsReady = false,
  });

  final RideStatus status;

  /// UUID of the persisted [RideSession]. Null when [status] is [RideStatus.idle].
  final String? sessionId;

  /// Wall-clock time when the ride was started. Null when idle.
  final DateTime? startedAt;

  /// Optional tag assigned at ride start (e.g. "home - office").
  final String? tag;

  /// Accumulated GPS-derived distance in metres.
  final double distanceMeters;

  /// Seconds the bike was moving (GPS speed > threshold).
  final int movingTimeSeconds;

  /// Total elapsed seconds since ride start, including stops and pauses.
  final int totalTimeSeconds;

  /// Peak speed recorded during this ride, in km/h.
  final double maxSpeedKmh;

  /// Total elevation gained in metres.
  final double totalAscentM;

  /// Total elevation lost in metres (stored as a positive value).
  final double totalDescentM;

  /// Whether a GPS fix of usable accuracy has been acquired.
  final bool isGpsReady;

  // ---------------------------------------------------------------------------
  // Derived helpers
  // ---------------------------------------------------------------------------

  bool get isRecording => status == RideStatus.recording;
  bool get isPaused => status == RideStatus.paused;
  bool get isIdle => status == RideStatus.idle;

  double get distanceKm => distanceMeters / 1000.0;

  // ---------------------------------------------------------------------------
  // Factories
  // ---------------------------------------------------------------------------

  /// Returns the canonical initial state — no active ride.
  factory ActiveRideState.idle() => const ActiveRideState(status: RideStatus.idle);

  // ---------------------------------------------------------------------------
  // copyWith
  // ---------------------------------------------------------------------------

  ActiveRideState copyWith({
    RideStatus? status,
    String? sessionId,
    DateTime? startedAt,
    String? tag,
    double? distanceMeters,
    int? movingTimeSeconds,
    int? totalTimeSeconds,
    double? maxSpeedKmh,
    double? totalAscentM,
    double? totalDescentM,
    bool? isGpsReady,
  }) {
    return ActiveRideState(
      status: status ?? this.status,
      sessionId: sessionId ?? this.sessionId,
      startedAt: startedAt ?? this.startedAt,
      tag: tag ?? this.tag,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      movingTimeSeconds: movingTimeSeconds ?? this.movingTimeSeconds,
      totalTimeSeconds: totalTimeSeconds ?? this.totalTimeSeconds,
      maxSpeedKmh: maxSpeedKmh ?? this.maxSpeedKmh,
      totalAscentM: totalAscentM ?? this.totalAscentM,
      totalDescentM: totalDescentM ?? this.totalDescentM,
      isGpsReady: isGpsReady ?? this.isGpsReady,
    );
  }
}
