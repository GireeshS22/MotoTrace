import 'package:flutter/material.dart';

import 'package:drive_data/core/models/split_result.dart';
import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';

/// Shows the current in-progress split elapsed time (counting up) or the
/// most recently completed split time.
///
/// All data is passed as constructor parameters — no sensor access here.
class SplitDisplay extends StatelessWidget {
  const SplitDisplay({
    super.key,
    required this.distanceMeters,
    required this.splitDistanceM,
    this.elapsedMs = 0,
    this.currentSplit,
  });

  /// The most recently completed split, or null if none has completed yet.
  final SplitResult? currentSplit;

  /// Distance already covered inside the current (in-progress) split, in m.
  final double distanceMeters;

  /// Configured split distance (e.g. 1000 for 1 KM splits).
  final double splitDistanceM;

  /// Elapsed milliseconds inside the current split (counting up in real time).
  final int elapsedMs;

  @override
  Widget build(BuildContext context) {
    final splitNumber =
        currentSplit != null ? currentSplit!.splitNumber + 1 : 1;
    final progress =
        (distanceMeters / splitDistanceM).clamp(0.0, 1.0);
    final distanceLabel = _splitLabel(splitDistanceM);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // --- Primary: elapsed / last split time ---
        Text(
          Formatters.splitTime(elapsedMs),
          style: AppTextStyles.displayM.copyWith(color: AppColors.dataText),
        ),

        const SizedBox(height: 4),

        // --- Split number + distance label ---
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '#$splitNumber',
              style: AppTextStyles.valueM.copyWith(color: AppColors.dataText),
            ),
            const SizedBox(width: 8),
            Text(
              distanceLabel,
              style: AppTextStyles.labelL.copyWith(color: AppColors.labelText),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // --- Progress bar ---
        LayoutBuilder(
          builder: (context, constraints) {
            return _SplitProgressBar(
              progress: progress,
              width: constraints.maxWidth,
            );
          },
        ),
      ],
    );
  }

  String _splitLabel(double meters) {
    if (meters >= 1000) {
      final km = (meters / 1000).toStringAsFixed(
        meters % 1000 == 0 ? 0 : 1,
      );
      return '$km KM';
    }
    return '${meters.toStringAsFixed(0)} M';
  }
}

// ---------------------------------------------------------------------------

class _SplitProgressBar extends StatelessWidget {
  const _SplitProgressBar({required this.progress, required this.width});

  final double progress;
  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: 4,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: Stack(
          children: [
            // Track
            Container(color: AppColors.surfaceElevated),
            // Fill
            FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.gaugeNormal,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
