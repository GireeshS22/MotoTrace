import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'package:drive_data/core/models/geo_point.dart';
import 'package:drive_data/core/models/telemetry_point.dart';
import 'package:drive_data/core/sensors/sensor_models.dart';
import 'package:drive_data/core/storage/storage_service.dart';
import 'package:drive_data/core/services/ride_notification_service.dart';

import 'package:drive_data/features/lean/providers/lean_provider.dart';
import 'package:drive_data/features/gforce/providers/gforce_provider.dart';
import 'package:drive_data/features/trip/providers/trip_provider.dart';
import 'package:drive_data/features/splits/providers/splits_provider.dart';

import '../models/ride_state.dart';
import '../services/ride_service.dart';
import 'map_trail_provider.dart';
import 'sensor_provider.dart';

part 'ride_provider.g.dart'; // GENERATED CODE - run build_runner

// ---------------------------------------------------------------------------
// Last-completed ride stats — populated on stopRide so the summary sheet
// can display stats after state returns to idle.
// ---------------------------------------------------------------------------

final lastRideStatsProvider = StateProvider<ActiveRideState?>((ref) => null);

// ---------------------------------------------------------------------------
// StorageService provider — override at app root with the real instance.
// ---------------------------------------------------------------------------

@Riverpod(keepAlive: true)
StorageService storageService(StorageServiceRef ref) {
  throw UnimplementedError(
    'storageServiceProvider must be overridden in ProviderScope.',
  );
}

// ---------------------------------------------------------------------------
// RideService provider
// ---------------------------------------------------------------------------

@Riverpod(keepAlive: true)
RideService rideService(RideServiceRef ref) {
  return RideService(ref.read(storageServiceProvider));
}

// ---------------------------------------------------------------------------
// Ride notifier
// ---------------------------------------------------------------------------

/// Manages the full lifecycle of an active ride: start → record → stop/pause.
///
/// Consumers watch [rideProvider] to react to status changes and display
/// real-time stats. Use [ref.read(rideProvider.notifier)] to call actions.
@Riverpod(keepAlive: true)
class Ride extends _$Ride {
  static const double _movingSpeedThresholdKmh = 3.0;
  static const Duration _timerInterval = Duration(seconds: 1);
  static const Duration _dbSyncInterval = Duration(seconds: 30);

  Timer? _timer;
  Timer? _dbSyncTimer;

  double? _previousAltitudeM;

  @override
  ActiveRideState build() {
    // Use ref.listen so Riverpod tracks the dependency on fusedReadingProvider,
    // keeping it alive (GPS/IMU running) whenever this Notifier is alive.
    ref.listen<AsyncValue<FusedReading>>(
      fusedReadingProvider,
      (_, next) => next.whenData(_processSensorReading),
    );

    ref.onDispose(() {
      _timer?.cancel();
      _dbSyncTimer?.cancel();
    });
    return ActiveRideState.idle();
  }

  // ---------------------------------------------------------------------------
  // Public actions
  // ---------------------------------------------------------------------------

  /// Requests GPS permission, creates a session, and begins recording.
  Future<void> startRide() async {
    if (!state.isIdle) return;

    final bool permitted = await _requestGpsPermission();
    if (!permitted) return;

    final RideService service = ref.read(rideServiceProvider);
    final String sessionId = await service.startRide();

    await WakelockPlus.enable();

    // Reset all session providers for a fresh ride
    ref.read(tripProvider.notifier).reset();
    ref.read(leanProvider.notifier).reset();
    ref.read(gForceProvider.notifier).reset();
    ref.read(splitsProvider.notifier).reset();
    ref.read(mapTrailProvider.notifier).reset();

    _previousAltitudeM = null;

    state = ActiveRideState(
      status: RideStatus.recording,
      sessionId: sessionId,
      startedAt: DateTime.now(),
      isGpsReady: false,
    );

    _startTimer();

    // Show persistent notification
    unawaited(RideNotificationService.instance.showRideNotification(
      distance: 0,
      elapsedSeconds: 0,
      speedKmh: 0,
      isPaused: false,
    ));
  }

  /// Pauses telemetry collection without ending the session.
  void pauseRide() {
    if (!state.isRecording) return;
    _stopTimer();
    state = state.copyWith(status: RideStatus.paused);

    unawaited(RideNotificationService.instance.showRideNotification(
      distance: state.distanceMeters,
      elapsedSeconds: state.totalTimeSeconds,
      speedKmh: 0,
      isPaused: true,
    ));
  }

  /// Resumes a paused ride.
  void resumeRide() {
    if (!state.isPaused) return;
    _startTimer();
    state = state.copyWith(status: RideStatus.recording);

    unawaited(RideNotificationService.instance.showRideNotification(
      distance: state.distanceMeters,
      elapsedSeconds: state.totalTimeSeconds,
      speedKmh: 0,
      isPaused: false,
    ));
  }

  /// Finalizes the session and returns to idle.
  Future<void> stopRide() async {
    if (state.isIdle) return;

    final String? sessionId = state.sessionId;
    final ActiveRideState finalState = state;

    _stopTimer();

    await WakelockPlus.disable();

    // Store final stats before clearing — summary sheet reads this
    ref.read(lastRideStatsProvider.notifier).state = finalState;
    state = ActiveRideState.idle();

    // Cancel notification
    unawaited(RideNotificationService.instance.cancelRideNotification());

    if (sessionId != null) {
      await ref.read(rideServiceProvider).stopRide(sessionId, finalState);
    }
  }

  // ---------------------------------------------------------------------------
  // Internal: sensor processing
  // ---------------------------------------------------------------------------

  void _processSensorReading(FusedReading reading) {
    if (!state.isRecording) return;

    // GPS readiness
    if (!state.isGpsReady && reading.isGpsValid) {
      state = state.copyWith(isGpsReady: true);
    }

    // Moving time — only increment when GPS says we are moving
    final bool isMoving = reading.speedKmh >= _movingSpeedThresholdKmh;
    if (isMoving) {
      state = state.copyWith(
        movingTimeSeconds: state.movingTimeSeconds + 1,
      );
    }

    // Max speed
    if (reading.speedKmh > state.maxSpeedKmh) {
      state = state.copyWith(maxSpeedKmh: reading.speedKmh);
    }

    // Distance accumulation (speed × 1 s converted to metres)
    if (isMoving) {
      final double deltaM = (reading.speedKmh / 3.6); // km/h → m/s × 1 s
      state = state.copyWith(
        distanceMeters: state.distanceMeters + deltaM,
      );
    }

    // Elevation tracking
    final double? prevAlt = _previousAltitudeM;
    if (prevAlt != null && reading.isGpsValid) {
      final double deltaAlt = reading.altitudeM - prevAlt;
      if (deltaAlt > 0) {
        state = state.copyWith(
          totalAscentM: state.totalAscentM + deltaAlt,
        );
      } else if (deltaAlt < 0) {
        state = state.copyWith(
          totalDescentM: state.totalDescentM + deltaAlt.abs(),
        );
      }
    }
    _previousAltitudeM = reading.altitudeM;

    // Record telemetry point to storage whenever GPS is valid
    final String? sessionId = state.sessionId;
    if (sessionId != null && reading.isGpsValid) {
      final point = TelemetryPoint(
        timestamp: reading.timestamp,
        position: GeoPoint(
          latitude: reading.latitude,
          longitude: reading.longitude,
          altitude: reading.altitudeM,
        ),
        altitudeM: reading.altitudeM,
        speedKmh: reading.speedKmh,
        headingDeg: reading.headingDeg,
        leanAngleDeg: reading.leanAngleDeg,
        pitchAngleDeg: reading.pitchAngleDeg,
        accelerationLongG: reading.accelerationLongG,
        accelerationLatG: reading.accelerationLatG,
        gpsSatellites: 0,
        gpsAccuracyM: reading.gpsAccuracyM,
      );
      unawaited(ref.read(rideServiceProvider).recordTelemetry(sessionId, point));
    }
  }

  // ---------------------------------------------------------------------------
  // Internal: timer
  // ---------------------------------------------------------------------------

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(_timerInterval, (_) {
      if (!state.isRecording) return;
      final newSeconds = state.totalTimeSeconds + 1;
      state = state.copyWith(totalTimeSeconds: newSeconds);

      // Update notification every 3 seconds
      if (newSeconds % 3 == 0) {
        unawaited(RideNotificationService.instance.showRideNotification(
          distance: state.distanceMeters,
          elapsedSeconds: newSeconds,
          speedKmh: 0,
          isPaused: false,
        ));
      }
    });

    _dbSyncTimer?.cancel();
    _dbSyncTimer = Timer.periodic(_dbSyncInterval, (_) {
      final String? id = state.sessionId;
      if (id != null && state.isRecording) {
        ref.read(rideServiceProvider).updateSession(id, state);
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
    _dbSyncTimer?.cancel();
    _dbSyncTimer = null;
  }

  // ---------------------------------------------------------------------------
  // Internal: permissions
  // ---------------------------------------------------------------------------

  Future<bool> _requestGpsPermission() async {
    PermissionStatus status = await Permission.locationWhenInUse.status;
    if (status.isDenied) {
      status = await Permission.locationWhenInUse.request();
    }
    return status.isGranted || status.isLimited;
  }

}
