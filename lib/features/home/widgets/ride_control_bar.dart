import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../ride/models/ride_state.dart';
import '../../ride/providers/ride_provider.dart';
import '../../ride/widgets/pause_overlay.dart';

/// Bottom bar with ride start/stop control and status indicators.
class RideControlBar extends ConsumerWidget {
  const RideControlBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rideState = ref.watch(rideProvider);

    return Container(
      height: 64,
      color: AppColors.surface,
      child: Row(
        children: [
          // Ride timer (left)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16),
              child: rideState.status == RideStatus.recording
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Formatters.rideTimer(rideState.movingTimeSeconds),
                          style: AppTextStyles.valueM,
                        ),
                        Text('MOVING', style: AppTextStyles.labelS),
                      ],
                    )
                  : Text(
                      rideState.status == RideStatus.paused
                          ? 'PAUSED'
                          : 'READY',
                      style: AppTextStyles.labelL,
                    ),
            ),
          ),

          // Main ride button (center)
          _RideButton(status: rideState.status),

          // Distance (right)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    Formatters.distanceKm(rideState.distanceMeters),
                    style: AppTextStyles.valueM,
                  ),
                  Text('KM', style: AppTextStyles.labelS),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RideButton extends ConsumerWidget {
  const _RideButton({required this.status});
  final RideStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRecording = status == RideStatus.recording;
    final isPaused = status == RideStatus.paused;

    return GestureDetector(
      onTap: () {
        final notifier = ref.read(rideProvider.notifier);
        if (isRecording) {
          notifier.pauseRide();
        } else if (isPaused) {
          notifier.resumeRide();
        } else {
          notifier.startRide();
        }
      },
      onLongPress: isRecording || isPaused
          ? () => _confirmStop(context, ref)
          : null,
      child: Container(
        width: 72,
        height: 44,
        decoration: BoxDecoration(
          color: isRecording
              ? AppColors.recording
              : isPaused
                  ? AppColors.caution
                  : AppColors.faster,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          isRecording
              ? Icons.pause
              : isPaused
                  ? Icons.play_arrow
                  : Icons.fiber_manual_record,
          color: AppColors.background,
          size: 28,
        ),
      ),
    );
  }

  void _confirmStop(BuildContext context, WidgetRef ref) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Stop Ride?', style: AppTextStyles.headingM),
        content: Text(
          'This will save and end the current ride.',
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
              'STOP',
              style: AppTextStyles.labelM.copyWith(color: AppColors.recording),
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
      builder: (ctx) => RideSummarySheet(
        onDone: () => ctx.go('/home'),
      ),
    );
  }
}
