import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';

/// Real-time X-Y traction circle dot with a fading trail.
///
/// - Circular boundary rings at 0.5 g, 1.0 g, 1.5 g.
/// - Cross-hairs dividing the four quadrants.
/// - Live dot colored by magnitude: green <0.5 g, yellow 0.5–1 g, red >1 g.
/// - Fading trail of last 20 positions (decreasing opacity, oldest first).
///
/// [longG] — longitudinal G (Y axis, positive = up = accelerating).
/// [latG]  — lateral G (X axis, positive = right).
/// [maxG]  — axis limit in G; default 1.5.
/// [trail] — recent positions as (latG, longG) Offsets, newest last.
///
/// Pure [CustomPainter] — no sensor access.
class GForceDot extends StatelessWidget {
  const GForceDot({
    super.key,
    required this.longG,
    required this.latG,
    this.maxG = 1.5,
    this.trail = const [],
  });

  final double longG;
  final double latG;
  final double maxG;

  /// Recent readings as (latG, longG) Offsets, newest last. Up to 20 used.
  final List<Offset> trail;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _GForceDotPainter(
          longG: longG,
          latG: latG,
          maxG: maxG,
          trail: trail.length > 20 ? trail.sublist(trail.length - 20) : trail,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------

class _GForceDotPainter extends CustomPainter {
  const _GForceDotPainter({
    required this.longG,
    required this.latG,
    required this.maxG,
    required this.trail,
  });

  final double longG;
  final double latG;
  final double maxG;
  final List<Offset> trail;

  static const _ringGs = [0.5, 1.0, 1.5];
  static const _dotRadius = 7.0;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = math.min(cx, cy) - 8;

    // --- Rings ---
    final ringPaint = Paint()
      ..color = AppColors.divider
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (final g in _ringGs) {
      final r = (g / maxG) * radius;
      canvas.drawCircle(Offset(cx, cy), r, ringPaint);
    }

    // --- Outer limit ring (filled for clipping visual) ---
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = AppColors.surface.withOpacity(0.0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // --- Ring labels ---
    for (final g in _ringGs) {
      final r = (g / maxG) * radius;
      _drawRingLabel(canvas, '${g}g', Offset(cx + r + 2, cy - 10));
    }

    // --- Cross-hairs ---
    final hairPaint = Paint()
      ..color = AppColors.labelText.withOpacity(0.4)
      ..strokeWidth = 1.0;

    canvas.drawLine(Offset(cx - radius, cy), Offset(cx + radius, cy), hairPaint);
    canvas.drawLine(Offset(cx, cy - radius), Offset(cx, cy + radius), hairPaint);

    // --- Trail ---
    final n = trail.length;
    for (int i = 0; i < n; i++) {
      final opacity = (i + 1) / n * 0.6; // oldest = dim, newest = brighter
      final p = _toCanvas(trail[i].dx, trail[i].dy, cx, cy, radius);
      canvas.drawCircle(
        p,
        3.0,
        Paint()
          ..color = AppColors.gaugeNormal.withOpacity(opacity)
          ..style = PaintingStyle.fill,
      );
    }

    // --- Live dot ---
    final dotPos = _toCanvas(latG, longG, cx, cy, radius);
    final magnitude = math.sqrt(longG * longG + latG * latG);
    final dotColor = _colorForMagnitude(magnitude);

    // Glow
    canvas.drawCircle(
      dotPos,
      _dotRadius + 4,
      Paint()
        ..color = dotColor.withOpacity(0.25)
        ..style = PaintingStyle.fill,
    );

    // Dot fill
    canvas.drawCircle(
      dotPos,
      _dotRadius,
      Paint()
        ..color = dotColor
        ..style = PaintingStyle.fill,
    );

    // Dot border
    canvas.drawCircle(
      dotPos,
      _dotRadius,
      Paint()
        ..color = Colors.white.withOpacity(0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  /// Map (latG, longG) into canvas coordinates.
  /// latG → X axis (right = positive), longG → Y axis (up = positive).
  Offset _toCanvas(double lat, double lon, double cx, double cy, double r) {
    final x = cx + (lat / maxG) * r;
    final y = cy - (lon / maxG) * r; // flip Y: up = positive
    return Offset(x, y);
  }

  Color _colorForMagnitude(double g) {
    if (g < 0.5) return AppColors.faster;         // green
    if (g < 1.0) return AppColors.caution;         // yellow
    return AppColors.slower;                        // red
  }

  void _drawRingLabel(Canvas canvas, String text, Offset position) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.labelS.copyWith(
          color: AppColors.labelText.withOpacity(0.7),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, position);
  }

  @override
  bool shouldRepaint(_GForceDotPainter old) =>
      old.longG != longG ||
      old.latG != latG ||
      old.maxG != maxG ||
      old.trail != trail;
}
