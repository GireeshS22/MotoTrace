import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';

/// Shows moving time (large, prominent) and stopped time (smaller, dimmed).
///
/// [movingSeconds] — seconds the bike was considered moving.
/// [totalSeconds]  — total elapsed seconds including stops.
///
/// No sensor access — all data passed as constructor params.
class RideTimer extends StatelessWidget {
  const RideTimer({
    super.key,
    required this.movingSeconds,
    required this.totalSeconds,
  });

  final int movingSeconds;
  final int totalSeconds;

  @override
  Widget build(BuildContext context) {
    final stoppedSeconds = (totalSeconds - movingSeconds).clamp(0, totalSeconds);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- Moving time: large, white ---
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'MOVING  ',
              style: AppTextStyles.labelM.copyWith(color: AppColors.labelText),
            ),
            Text(
              Formatters.rideTimer(movingSeconds),
              style: AppTextStyles.displayS.copyWith(color: AppColors.dataText),
            ),
          ],
        ),

        const SizedBox(height: 6),

        // --- Stopped time: smaller, dimmed ---
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'STOPPED  ',
              style: AppTextStyles.labelM.copyWith(color: AppColors.labelText),
            ),
            Text(
              Formatters.rideTimer(stoppedSeconds),
              style: AppTextStyles.valueM.copyWith(color: AppColors.dataTextDim),
            ),
          ],
        ),
      ],
    );
  }
}
