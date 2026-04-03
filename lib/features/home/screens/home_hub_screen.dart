import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../ride/providers/ride_provider.dart';
import '../../tags/providers/tag_provider.dart';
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
                      'MOTOTRACE',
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
                  onTap: () => _onStartRide(context, ref),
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

  Future<void> _onStartRide(BuildContext context, WidgetRef ref) async {
    final tag = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _TagPickerSheet(),
    );
    // Returns null if dismissed (no selection) — treat as untagged.
    // Returns empty string '' when user explicitly taps "No tag".
    if (!context.mounted) return;

    final selectedTag = (tag != null && tag.isNotEmpty) ? tag : null;
    await ref.read(rideProvider.notifier).startRide(tag: selectedTag);
    if (context.mounted) context.push('/ride');
  }
}

// ---------------------------------------------------------------------------
// Tag picker bottom sheet
// ---------------------------------------------------------------------------

class _TagPickerSheet extends ConsumerStatefulWidget {
  const _TagPickerSheet();

  @override
  ConsumerState<_TagPickerSheet> createState() => _TagPickerSheetState();
}

class _TagPickerSheetState extends ConsumerState<_TagPickerSheet> {
  final _controller = TextEditingController();
  bool _showNewField = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tagsAsync = ref.watch(tagsListProvider);
    final existingTags = tagsAsync.valueOrNull ?? [];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: EdgeInsets.fromLTRB(
        24,
        16,
        24,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          Text('TAG THIS RIDE?', style: AppTextStyles.headingM),
          const SizedBox(height: 4),
          Text(
            'Tag lets you compare splits against your history on this route.',
            style: AppTextStyles.labelM.copyWith(color: AppColors.dataTextDim),
          ),
          const SizedBox(height: 16),

          // Existing tags
          if (existingTags.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tag in existingTags)
                  _TagChip(
                    label: tag,
                    onTap: () => Navigator.pop(context, tag),
                  ),
              ],
            ),
            const SizedBox(height: 12),
          ],

          // New tag input toggle
          if (_showNewField) ...[
            TextField(
              controller: _controller,
              autofocus: true,
              style: AppTextStyles.labelL,
              decoration: InputDecoration(
                hintText: 'e.g. home - office',
                hintStyle:
                    AppTextStyles.labelL.copyWith(color: AppColors.dataTextDim),
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide:
                      const BorderSide(color: AppColors.gaugeNormal),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 10),
              ),
              onSubmitted: (value) {
                final trimmed = value.trim();
                if (trimmed.isNotEmpty) Navigator.pop(context, trimmed);
              },
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: _ActionButton(
                label: 'USE THIS TAG',
                color: AppColors.gaugeNormal,
                onTap: () {
                  final trimmed = _controller.text.trim();
                  if (trimmed.isNotEmpty) Navigator.pop(context, trimmed);
                },
              ),
            ),
          ] else
            SizedBox(
              width: double.infinity,
              child: _ActionButton(
                label: '+ NEW TAG',
                color: AppColors.gaugeNormal,
                outlined: true,
                onTap: () => setState(() => _showNewField = true),
              ),
            ),

          const SizedBox(height: 8),

          // No tag
          SizedBox(
            width: double.infinity,
            child: _ActionButton(
              label: 'NO TAG — START RIDE',
              color: AppColors.faster,
              onTap: () => Navigator.pop(context, ''),
            ),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.gaugeNormal.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.gaugeNormal.withOpacity(0.4)),
        ),
        child: Text(label, style: AppTextStyles.labelL),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.color,
    required this.onTap,
    this.outlined = false,
  });
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: outlined ? Colors.transparent : color,
          border: outlined ? Border.all(color: color) : null,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTextStyles.headingM.copyWith(
            color: outlined ? color : AppColors.background,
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
