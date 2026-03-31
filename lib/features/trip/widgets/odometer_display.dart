import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';
import 'package:drive_data/core/widgets/metric_value.dart';

/// Shows Trip A distance as the hero number, with optional Trip B below.
///
/// No sensor access — all data passed as constructor params.
class OdometerDisplay extends StatelessWidget {
  const OdometerDisplay({
    super.key,
    required this.distanceMeters,
    this.tripBMeters,
  });

  /// Primary trip distance in metres.
  final double distanceMeters;

  /// Optional secondary trip distance in metres. Hidden when null.
  final double? tripBMeters;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // --- Trip A: large hero display ---
        MetricValue(
          value: Formatters.distanceKm(distanceMeters),
          unit: 'KM',
          size: MetricSize.large,
        ),

        if (tripBMeters != null) ...[
          const SizedBox(height: 8),

          // --- Trip B: smaller, dimmed ---
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'B  ',
                style: AppTextStyles.labelM.copyWith(
                  color: AppColors.labelText,
                ),
              ),
              Text(
                '${Formatters.distanceKm(tripBMeters!)} km',
                style: AppTextStyles.valueS.copyWith(
                  color: AppColors.dataTextDim,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
