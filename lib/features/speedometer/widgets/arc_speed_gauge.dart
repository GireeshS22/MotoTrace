import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';
import 'package:drive_data/core/widgets/gauge_arc_painter.dart';

/// MotoGP-style arc gauge for displaying vehicle speed.
///
/// The arc sweeps 240° starting from the bottom-left (210° clockwise from the
/// positive x-axis in Flutter's canvas coordinate system).
///
/// Color bands follow the [speedGaugeSegments] convention:
///   0–70 %  → cyan  (normal)
///   70–90 % → yellow (warn)
///   90–100 % → red  (danger)
///
/// The speed value is rendered in the visual centre of the arc.
class ArcSpeedGauge extends StatelessWidget {
  const ArcSpeedGauge({
    super.key,
    required this.speedKmh,
    this.maxDisplayKmh = 260.0,
    this.trackWidth = 10.0,
    this.fillWidth = 10.0,
  });

  final double speedKmh;

  /// The speed at which the arc is fully filled (100 % position).
  final double maxDisplayKmh;

  final double trackWidth;
  final double fillWidth;

  // Arc geometry constants (degrees → radians).
  // Start at bottom-left (210° from positive x-axis) sweeping clockwise.
  static const double _sweepDeg = 240.0;
  static const double _startDeg = 150.0; // 150° in standard math = bottom-left

  static double get _sweepRad => _sweepDeg * math.pi / 180.0;
  static double get _startRad => _startDeg * math.pi / 180.0;

  @override
  Widget build(BuildContext context) {
    final double normalized = (speedKmh / maxDisplayKmh).clamp(0.0, 1.0);

    return AspectRatio(
      aspectRatio: 1.0,
      child: CustomPaint(
        painter: GaugeArcPainter(
          value: normalized,
          sweepAngle: _sweepRad,
          startAngle: _startRad,
          trackWidth: trackWidth,
          fillWidth: fillWidth,
          segments: speedGaugeSegments,
        ),
        child: Center(
          child: _CenterValue(speedKmh: speedKmh),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Centre value overlay
// ---------------------------------------------------------------------------

class _CenterValue extends StatelessWidget {
  const _CenterValue({required this.speedKmh});

  final double speedKmh;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          Formatters.speed(speedKmh),
          style: AppTextStyles.displayL,
          maxLines: 1,
        ),
        const SizedBox(height: 2),
        Text(
          'KM/H',
          style: AppTextStyles.labelM.copyWith(color: AppColors.labelText),
        ),
      ],
    );
  }
}
