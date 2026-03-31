import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geolocator_android/geolocator_android.dart';
import 'package:geolocator_apple/geolocator_apple.dart';

import 'sensor_models.dart';

/// Abstract interface for GPS data providers.
/// Swap implementations without touching any consumer.
abstract class GpsService {
  Stream<GpsReading> get readings;
  Future<void> start();
  Future<void> stop();
  Future<bool> checkPermission();
}

/// Concrete GPS service backed by the `geolocator` package.
class GeolocatorGpsService implements GpsService {
  final StreamController<GpsReading> _controller =
      StreamController<GpsReading>.broadcast();

  StreamSubscription<Position>? _positionSubscription;
  bool _running = false;

  @override
  Stream<GpsReading> get readings => _controller.stream;

  @override
  Future<bool> checkPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  @override
  Future<void> start() async {
    if (_running) return;

    final bool permitted = await checkPermission();
    if (!permitted) {
      // Permission was denied — emit nothing and return silently so callers
      // can display a "no permission" state rather than crashing.
      return;
    }

    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are disabled on the device; emit nothing.
      return;
    }

    _running = true;

    final LocationSettings locationSettings = _buildLocationSettings();

    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      _onPosition,
      onError: _onError,
      cancelOnError: false,
    );
  }

  @override
  Future<void> stop() async {
    _running = false;
    await _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  /// Builds platform-appropriate location settings.
  ///
  /// Android: uses a foreground service so GPS keeps running when the screen
  /// is locked or the app is backgrounded.
  /// iOS: enables background location updates via the location background mode
  /// declared in Info.plist.
  static LocationSettings _buildLocationSettings() {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return AndroidSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 0,
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'DriveData',
          notificationText: 'Recording your ride in the background',
          enableWakeLock: true,
          notificationIcon:
              AndroidResource(name: 'ic_launcher', defType: 'mipmap'),
        ),
      );
    }

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 0,
        activityType: ActivityType.automotiveNavigation,
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
        pauseLocationUpdatesAutomatically: false,
      );
    }

    // Fallback (web, desktop, etc.)
    return const LocationSettings(
      accuracy: LocationAccuracy.bestForNavigation,
      distanceFilter: 0,
    );
  }

  void _onPosition(Position position) {
    if (_controller.isClosed) return;

    final GpsReading reading = GpsReading(
      timestamp: position.timestamp,
      latitude: position.latitude,
      longitude: position.longitude,
      altitudeM: position.altitude,
      speedMs: position.speed < 0.0 ? 0.0 : position.speed,
      headingDeg: position.heading < 0.0 ? 0.0 : position.heading,
      accuracyM: position.accuracy,
      // geolocator does not surface satellite count directly; default to 0.
      // Platform-specific subclasses can override if the value is available.
      satellites: 0,
    );

    _controller.add(reading);
  }

  void _onError(Object error, StackTrace stackTrace) {
    // Log to console in debug builds; do not rethrow so the stream stays open.
    assert(() {
      // ignore: avoid_print
      print('[GeolocatorGpsService] position error: $error\n$stackTrace');
      return true;
    }());
  }

  /// Dispose underlying resources. Call when the service is no longer needed.
  Future<void> dispose() async {
    await stop();
    await _controller.close();
  }
}
