import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../providers/ride_provider.dart';

/// Semi-transparent overlay shown when a ride is paused.
/// Provides Resume and End Ride actions.
class PauseOverlay extends ConsumerWidget {
  const PauseOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rideState = ref.watch(rideProvider);

    return Material(
      color: AppColors.background.withOpacity(0.88),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.pause_circle_outline,
              size: 64,
              color: AppColors.caution,
            ),
            const SizedBox(height: 16),
            Text('RIDE PAUSED', style: AppTextStyles.headingL),
            const SizedBox(height: 32),

            // Stats row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Stat(
                  label: 'TIME',
                  value: Formatters.rideTimer(rideState.totalTimeSeconds),
                ),
                const SizedBox(width: 40),
                _Stat(
                  label: 'DISTANCE',
                  value:
                      '${Formatters.distanceKm(rideState.distanceMeters)} km',
                ),
              ],
            ),

            const SizedBox(height: 48),

            // Resume button
            _OverlayButton(
              label: 'RESUME',
              color: AppColors.faster,
              icon: Icons.play_arrow,
              onTap: () => ref.read(rideProvider.notifier).resumeRide(),
            ),

            const SizedBox(height: 16),

            // End Ride button
            _OverlayButton(
              label: 'END RIDE',
              color: AppColors.recording,
              icon: Icons.stop,
              filled: false,
              onTap: () => _confirmStop(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmStop(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('End this ride?', style: AppTextStyles.headingM),
        content: Text(
          'Your ride data will be saved.',
          style: AppTextStyles.labelL.copyWith(color: AppColors.dataTextDim),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CANCEL', style: AppTextStyles.labelM),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await ref.read(rideProvider.notifier).stopRide();
              if (context.mounted) {
                _showSummary(context, ref);
              }
            },
            child: Text(
              'END RIDE',
              style:
                  AppTextStyles.labelM.copyWith(color: AppColors.recording),
            ),
          ),
        ],
      ),
    );
  }

  void _showSummary(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _RideSummarySheet(),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.valueL),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.labelM),
      ],
    );
  }
}

class _OverlayButton extends StatelessWidget {
  const _OverlayButton({
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
    this.filled = true,
  });

  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        height: 52,
        decoration: BoxDecoration(
          color: filled ? color : Colors.transparent,
          border: filled ? null : Border.all(color: color, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 20,
              color: filled ? AppColors.background : color,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.headingM.copyWith(
                color: filled ? AppColors.background : color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ride summary bottom sheet (also used from ride_control_bar)
// ---------------------------------------------------------------------------

class _RideSummarySheet extends StatelessWidget {
  const _RideSummarySheet();

  @override
  Widget build(BuildContext context) {
    return RideSummarySheet(
      onDone: () => context.go('/home'),
    );
  }
}

// Exported so ride_control_bar can use it too
class RideSummarySheet extends ConsumerWidget {
  const RideSummarySheet({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(lastRideStatsProvider);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              const Icon(Icons.check_circle, color: AppColors.faster, size: 24),
              const SizedBox(width: 10),
              Text('RIDE SAVED', style: AppTextStyles.headingM),
            ],
          ),
          const SizedBox(height: 24),

          if (stats != null) ...[
            _SummaryRow(
              label: 'Distance',
              value: '${Formatters.distanceKm(stats.distanceMeters)} km',
            ),
            _SummaryRow(
              label: 'Moving Time',
              value: Formatters.rideTimer(stats.movingTimeSeconds),
            ),
            _SummaryRow(
              label: 'Total Time',
              value: Formatters.rideTimer(stats.totalTimeSeconds),
            ),
            _SummaryRow(
              label: 'Max Speed',
              value: '${Formatters.speed(stats.maxSpeedKmh)} km/h',
            ),
            _SummaryRow(
              label: 'Elevation Gain',
              value: '${stats.totalAscentM.toStringAsFixed(0)} m',
            ),
          ] else
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'Ride data saved.',
                style: TextStyle(color: AppColors.dataTextDim),
              ),
            ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onDone,
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.gaugeNormal,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'DONE',
                      style: AppTextStyles.headingM
                          .copyWith(color: AppColors.background),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(label, style: AppTextStyles.labelL),
          const Spacer(),
          Text(value, style: AppTextStyles.valueM),
        ],
      ),
    );
  }
}
