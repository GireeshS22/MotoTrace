import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../ride/providers/ride_provider.dart';
import '../providers/sensor_availability_provider.dart';
import '../widgets/sensor_status_card.dart';

/// Pre-ride hub — shown when no ride is active.
/// Displays sensor readiness and provides navigation to start or review rides.
class HomeHubScreen extends ConsumerWidget {
  const HomeHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fusedAsync = ref.watch(fusedReadingProvider);
    final sensorsAsync = ref.watch(sensorAvailabilityProvider);

    // Derive GPS status from fused reading stream
    final gpsStatus = fusedAsync.when(
      data: (fused) => fused.isGpsValid
          ? SensorCardStatus.connected
          : SensorCardStatus.searching,
      loading: () => SensorCardStatus.searching,
      error: (_, __) => SensorCardStatus.unavailable,
    );

    final gpsSubtitle = fusedAsync.when(
      data: (fused) {
        if (fused.isGpsValid) {
          return 'Locked ±${fused.gpsAccuracyM.toStringAsFixed(0)}m';
        }
        return 'Searching...';
      },
      loading: () => 'Connecting...',
      error: (_, __) => 'Unavailable',
    );

    final sensors = sensorsAsync.valueOrNull;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 8),
                child: Row(
                  children: [
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.settings, size: 22),
                      color: AppColors.iconInactive,
                      onPressed: () => context.push('/settings'),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),

              // Logo / app name
              Center(
                child: Column(
                  children: [
                    const Icon(
                      Icons.speed,
                      size: 48,
                      color: AppColors.gaugeNormal,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'DRIVEDATA',
                      style: AppTextStyles.headingL.copyWith(
                        fontSize: 22,
                        letterSpacing: 5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              Text('SENSOR STATUS', style: AppTextStyles.labelM),
              const SizedBox(height: 12),

              // GPS card — full width
              SensorStatusCard(
                icon: Icons.satellite_alt,
                label: 'GPS',
                status: gpsStatus,
                subtitle: gpsSubtitle,
              ),

              const SizedBox(height: 8),

              // IMU sensors — 2x2 grid
              Row(
                children: [
                  Expanded(
                    child: SensorStatusCard(
                      icon: Icons.smartphone,
                      label: 'Accelerometer',
                      status: sensors?.hasAccelerometer == true
                          ? SensorCardStatus.available
                          : sensors == null
                              ? SensorCardStatus.searching
                              : SensorCardStatus.unavailable,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SensorStatusCard(
                      icon: Icons.rotate_90_degrees_ccw,
                      label: 'Gyroscope',
                      status: sensors?.hasGyroscope == true
                          ? SensorCardStatus.available
                          : sensors == null
                              ? SensorCardStatus.searching
                              : SensorCardStatus.unavailable,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SensorStatusCard(
                      icon: Icons.explore,
                      label: 'Magnetometer',
                      status: sensors?.hasMagnetometer == true
                          ? SensorCardStatus.available
                          : sensors == null
                              ? SensorCardStatus.searching
                              : SensorCardStatus.unavailable,
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Placeholder — phone / battery sensor
                  Expanded(
                    child: SensorStatusCard(
                      icon: Icons.storage,
                      label: 'Local Storage',
                      status: SensorCardStatus.available,
                      subtitle: 'Phone only',
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Start Ride
              SizedBox(
                width: double.infinity,
                height: 56,
                child: _StartRideButton(
                  onTap: () async {
                    await ref.read(rideProvider.notifier).startRide();
                    if (context.mounted) context.push('/ride');
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Previous Rides
              SizedBox(
                width: double.infinity,
                height: 48,
                child: GestureDetector(
                  onTap: () => context.push('/history'),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.divider),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.history,
                          size: 18,
                          color: AppColors.iconInactive,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'PREVIOUS RIDES',
                          style: AppTextStyles.headingM.copyWith(
                            color: AppColors.dataTextDim,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StartRideButton extends StatelessWidget {
  const _StartRideButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.faster,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.fiber_manual_record,
              size: 20,
              color: AppColors.background,
            ),
            const SizedBox(width: 10),
            Text(
              'START RIDE',
              style: AppTextStyles.headingL.copyWith(
                color: AppColors.background,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
