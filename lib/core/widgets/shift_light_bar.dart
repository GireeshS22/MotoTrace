import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// MotoGP-style LED shift light bar at the top of the screen.
/// Fills green → yellow → red as value increases.
class ShiftLightBar extends StatelessWidget {
  const ShiftLightBar({
    super.key,
    required this.value,     // normalized 0.0–1.0
    this.segmentCount = 12,
    this.height = 6.0,
  });

  final double value;
  final int segmentCount;
  final double height;

  @override
  Widget build(BuildContext context) {
    final lit = (value.clamp(0.0, 1.0) * segmentCount).round();
    return Row(
      children: List.generate(segmentCount, (i) {
        final isLit = i < lit;
        final normalized = i / segmentCount;
        final color = isLit
            ? _segmentColor(normalized)
            : AppColors.divider;
        return Expanded(
          child: Container(
            height: height,
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  Color _segmentColor(double normalized) {
    if (normalized < 0.6) return AppColors.faster;         // green
    if (normalized < 0.85) return AppColors.caution;       // yellow
    return AppColors.slower;                                // red
  }
}
