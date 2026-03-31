import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Reusable MotoGP-style arc gauge painter.
/// Used by speedometer, lean angle, and any other arc-style gauge.
class GaugeArcPainter extends CustomPainter {
  const GaugeArcPainter({
    required this.value,        // current value (0.0 to 1.0 normalized)
    required this.sweepAngle,   // total arc in radians (e.g. 240° = 4.19 rad)
    required this.startAngle,   // start angle in radians (0 = right, pi/2 = bottom)
    this.trackColor = const Color(0xFF222222),
    this.fillColor = AppColors.gaugeNormal,
    this.trackWidth = 8.0,
    this.fillWidth = 8.0,
    this.segments,              // optional color segments [{at: 0.7, color: yellow}, ...]
  });

  final double value;
  final double sweepAngle;
  final double startAngle;
  final Color trackColor;
  final Color fillColor;
  final double trackWidth;
  final double fillWidth;
  final List<GaugeSegment>? segments;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) / 2) - fillWidth;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = trackWidth
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = fillWidth
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Draw track (background arc)
    canvas.drawArc(rect, startAngle, sweepAngle, false, trackPaint);

    // Determine fill color (use segments if provided)
    Color activeFill = fillColor;
    if (segments != null) {
      for (final seg in segments!.reversed) {
        if (value >= seg.at) {
          activeFill = seg.color;
          break;
        }
      }
    }
    fillPaint.color = activeFill;

    // Draw filled arc
    final filledSweep = sweepAngle * value.clamp(0.0, 1.0);
    if (filledSweep > 0) {
      canvas.drawArc(rect, startAngle, filledSweep, false, fillPaint);
    }
  }

  @override
  bool shouldRepaint(GaugeArcPainter old) =>
      old.value != value || old.fillColor != fillColor;
}

class GaugeSegment {
  const GaugeSegment({required this.at, required this.color});
  final double at;    // normalized threshold (0.0–1.0)
  final Color color;
}

/// Standard speed gauge segments matching MotoGP color bands.
const List<GaugeSegment> speedGaugeSegments = [
  GaugeSegment(at: 0.0, color: AppColors.gaugeNormal),
  GaugeSegment(at: 0.7, color: AppColors.gaugeWarn),
  GaugeSegment(at: 0.9, color: AppColors.gaugeDanger),
];
