import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../utils/formatters.dart';

/// Manages the persistent "ride in progress" notification.
///
/// On Android this is a high-priority ongoing notification that keeps the
/// app's foreground service visible to the user and appears on the lock screen.
/// On iOS it is a regular notification (iOS does not support ongoing
/// notifications in the same way).
class RideNotificationService {
  RideNotificationService._();

  static final instance = RideNotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  static const int _notificationId = 42;
  static const String _channelId = 'drivedata_ride';
  static const String _channelName = 'Ride Recording';
  static const String _channelDesc =
      'Shown while a ride is being recorded in the background';

  // ---------------------------------------------------------------------------
  // Initialization — call once from main() before runApp
  // ---------------------------------------------------------------------------

  Future<void> initialize() async {
    if (_initialized) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    await _plugin.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
    );

    // Create Android notification channel.
    // defaultImportance = shows on lock screen.
    // Sound and vibration disabled so it doesn't interrupt the rider.
    const channel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDesc,
      importance: Importance.defaultImportance,
      playSound: false,
      enableVibration: false,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    _initialized = true;
  }

  // ---------------------------------------------------------------------------
  // Show / update the ride notification
  // ---------------------------------------------------------------------------

  Future<void> showRideNotification({
    required double distance,
    required int elapsedSeconds,
    required double speedKmh,
    required bool isPaused,
  }) async {
    if (!_initialized) return;

    final distStr = '${Formatters.distanceKm(distance)} km';
    final timeStr = Formatters.rideTimer(elapsedSeconds);
    final speedStr = isPaused
        ? 'Paused'
        : '${Formatters.speed(speedKmh)} km/h';

    final body = '$distStr • $timeStr • $speedStr';
    final title = isPaused ? 'DriveData — Paused' : 'DriveData — Recording';

    final androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,           // non-dismissible while ride is active
      autoCancel: false,
      showWhen: false,
      icon: '@mipmap/ic_launcher',
      // Keep notification visible on lock screen
      visibility: NotificationVisibility.public,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: false,
      presentBadge: false,
      presentSound: false,
    );

    await _plugin.show(
      _notificationId,
      title,
      body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
    );
  }

  // ---------------------------------------------------------------------------
  // Cancel
  // ---------------------------------------------------------------------------

  Future<void> cancelRideNotification() async {
    if (!_initialized) return;
    await _plugin.cancel(_notificationId);
  }

  // ---------------------------------------------------------------------------
  // Request permission (Android 13+)
  // ---------------------------------------------------------------------------

  Future<void> requestPermission() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      await _plugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.requestNotificationsPermission();
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      await _plugin
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(alert: true, badge: false, sound: false);
    }
  }
}
