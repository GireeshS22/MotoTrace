import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'app.dart';
import 'core/sensors/gps_service.dart';
import 'core/sensors/imu_service.dart';
import 'core/services/ride_notification_service.dart';
import 'core/storage/app_database.dart';
import 'core/storage/storage_service.dart';
import 'features/ride/providers/ride_provider.dart';
import 'features/ride/providers/sensor_provider.dart';

/// Global instances — single instances shared across the app.
late final AppDatabase appDatabase;
late final StorageService storageService;
late final GeolocatorGpsService gpsService;
late final SensorPlusImuService imuService;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait for consistent riding ergonomics
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Full-screen immersive: hide status bar and navigation bar
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // Initialize services
  appDatabase = AppDatabase();
  storageService = StorageService(appDatabase);
  gpsService = GeolocatorGpsService();
  imuService = SensorPlusImuService();

  // Initialize notification service and request permission
  await RideNotificationService.instance.initialize();
  await RideNotificationService.instance.requestPermission();

  // Keep screen on by default — overridden by settings
  await WakelockPlus.enable();

  runApp(
    ProviderScope(
      overrides: [
        storageServiceProvider.overrideWithValue(storageService),
        gpsServiceProvider.overrideWithValue(gpsService),
        imuServiceProvider.overrideWithValue(imuService),
      ],
      // Safety/onboarding screen always shows on fresh launch — not persisted
      child: const MotoTraceApp(onboardingCompleted: false),
    ),
  );
}
