import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/utils/formatters.dart';
import 'package:drive_data/core/widgets/data_tile.dart';

/// Compact horizontal strip showing AVG, MAX, and 5-minute moving average speed.
///
/// Designed to sit at the bottom of the speedometer screen. Uses [DataTile] in
/// compact mode so the tap target remains glove-friendly (≥ 56 dp height).
class SpeedStatsStrip extends StatelessWidget {
  const SpeedStatsStrip({
    super.key,
    required this.avgKmh,
    required this.maxKmh,
    required this.movingAvgKmh,
  });

  final double avgKmh;
  final double maxKmh;
  final double movingAvgKmh;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: DataTile(
              label: 'AVG',
              value: Formatters.speed(avgKmh),
              unit: 'km/h',
              compact: true,
            ),
          ),
          VerticalDivider(
            color: AppColors.divider,
            width: 1,
            thickness: 1,
          ),
          Expanded(
            child: DataTile(
              label: 'MAX',
              value: Formatters.speed(maxKmh),
              unit: 'km/h',
              compact: true,
            ),
          ),
          VerticalDivider(
            color: AppColors.divider,
            width: 1,
            thickness: 1,
          ),
          Expanded(
            child: DataTile(
              label: 'AVG 5 MIN',
              value: Formatters.speed(movingAvgKmh),
              unit: 'km/h',
              compact: true,
            ),
          ),
        ],
      ),
    );
  }
}
