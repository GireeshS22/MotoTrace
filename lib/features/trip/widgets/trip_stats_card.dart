import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/utils/formatters.dart';
import 'package:drive_data/core/widgets/data_tile.dart';

/// Summary card showing the six key trip metrics in a 2-column grid.
///
/// Layout:
///   DISTANCE   | AVG SPEED
///   MAX SPEED  | MOVING TIME
///   ASCENT     | TOTAL TIME
///
/// Intended for the post-ride summary screen.
/// No sensor access — all data passed as constructor params.
class TripStatsCard extends StatelessWidget {
  const TripStatsCard({
    super.key,
    required this.distanceMeters,
    required this.movingSeconds,
    required this.totalSeconds,
    required this.maxSpeedKmh,
    required this.avgSpeedKmh,
    required this.totalAscentM,
  });

  final double distanceMeters;
  final int movingSeconds;
  final int totalSeconds;
  final double maxSpeedKmh;
  final double avgSpeedKmh;
  final double totalAscentM;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.divider, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row 1: Distance | Avg Speed
          DataTileRow(
            left: DataTile(
              label: 'Distance',
              value: Formatters.distanceKm(distanceMeters),
              unit: 'km',
            ),
            right: DataTile(
              label: 'Avg Speed',
              value: Formatters.speed(avgSpeedKmh),
              unit: 'km/h',
            ),
          ),

          // Row 2: Max Speed | Moving Time
          DataTileRow(
            left: DataTile(
              label: 'Max Speed',
              value: Formatters.speed(maxSpeedKmh),
              unit: 'km/h',
            ),
            right: DataTile(
              label: 'Moving Time',
              value: Formatters.rideTimer(movingSeconds),
            ),
          ),

          // Row 3: Ascent | Total Time
          DataTileRow(
            left: DataTile(
              label: 'Ascent',
              value: Formatters.altitude(totalAscentM),
            ),
            right: DataTile(
              label: 'Total Time',
              value: Formatters.rideTimer(totalSeconds),
              valueColor: AppColors.dataTextDim,
            ),
          ),
        ],
      ),
    );
  }
}
