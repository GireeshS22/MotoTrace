import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/utils/formatters.dart';
import 'package:drive_data/core/widgets/data_tile.dart';

/// Displays peak lean angle for left and right sides, side-by-side.
///
/// Value color zones:
///   < 30°  — white
///   30–45° — yellow
///   > 45°  — red
///
/// No sensor access — all data passed as constructor params.
class LeanMaxDisplay extends StatelessWidget {
  const LeanMaxDisplay({
    super.key,
    required this.maxLeftDeg,
    required this.maxRightDeg,
  });

  /// Maximum lean to the left, stored as a positive value in degrees.
  final double maxLeftDeg;

  /// Maximum lean to the right, in degrees.
  final double maxRightDeg;

  @override
  Widget build(BuildContext context) {
    return DataTileRow(
      left: DataTile(
        label: 'MAX LEFT',
        value: Formatters.angle(maxLeftDeg),
        valueColor: _leanColor(maxLeftDeg),
      ),
      right: DataTile(
        label: 'MAX RIGHT',
        value: Formatters.angle(maxRightDeg),
        valueColor: _leanColor(maxRightDeg),
      ),
    );
  }

  Color _leanColor(double abs) {
    if (abs > 45) return AppColors.gaugeDanger;
    if (abs > 30) return AppColors.gaugeWarn;
    return AppColors.dataText;
  }
}
