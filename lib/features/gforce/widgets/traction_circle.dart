import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';

/// Scatter plot of all (latG, longG) pairs recorded in the session.
///
/// Shows the accumulated usage of the grip envelope — a "heat map" of where
/// the rider has been operating during the ride.
///
/// [points] — each [Offset] is (x = latG, y = longG).
/// [maxG]   — axis limit in G; default 1.5.
///
/// Pure [CustomPainter] — no sensor access.
class TractionCircle extends StatelessWidget {
  const TractionCircle({
    super.key,
    required this.points,
    this.maxG = 1.5,
  });

  /// All (latG, longG) pairs from the session, x = latG, y = longG.
  final List<Offset> points;

  /// Axis limit in G.
  final double maxG;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: _TractionCirclePainter(points: points, maxG: maxG),
      ),
    );
  }
}

// ---------------------------------------------------------------------------

class _TractionCirclePainter extends CustomPainter {
  const _TractionCirclePainter({
    required this.points,
    required this.maxG,
  });

  final List<Offset> points;
  final double maxG;

  static const _ringGs = [0.5, 1.0, 1.5];
  static const _dotRadius = 2.5;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final radius = math.min(cx, cy) - 8;

    // --- Background fill ---
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = AppColors.surface
        ..style = PaintingStyle.fill,
    );

    // --- Rings ---
    final ringPaint = Paint()
      ..color = AppColors.divider
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (final g in _ringGs) {
      final r = (g / maxG) * radius;
      canvas.drawCircle(Offset(cx, cy), r, ringPaint);
    }

    // --- Outer boundary ---
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = AppColors.labelText.withOpacity(0.5)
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
      ..color = AppColors.labelText.withOpacity(0.35)
      ..strokeWidth = 1.0;

    canvas.drawLine(Offset(cx - radius, cy), Offset(cx + radius, cy), hairPaint);
    canvas.drawLine(Offset(cx, cy - radius), Offset(cx, cy + radius), hairPaint);

    // --- Axis labels ---
    _drawAxisLabel(canvas, 'ACCEL', Offset(cx, cy - radius - 14));
    _drawAxisLabel(canvas, 'BRAKE', Offset(cx, cy + radius + 4));
    _drawAxisLabel(canvas, 'R', Offset(cx + radius + 4, cy - 7));
    _drawAxisLabel(canvas, 'L', Offset(cx - radius - 14, cy - 7));

    // --- Scatter dots (clip to circle) ---
    canvas.save();
    final clipPath = Path()
      ..addOval(Rect.fromCircle(center: Offset(cx, cy), radius: radius));
    canvas.clipPath(clipPath);

    final dotPaint = Paint()
      ..color = AppColors.personalBest.withOpacity(0.55)
      ..style = PaintingStyle.fill;

    for (final p in points) {
      final canvasPoint = _toCanvas(p.dx, p.dy, cx, cy, radius);
      canvas.drawCircle(canvasPoint, _dotRadius, dotPaint);
    }

    canvas.restore();
  }

  Offset _toCanvas(double lat, double lon, double cx, double cy, double r) {
    final x = cx + (lat / maxG) * r;
    final y = cy - (lon / maxG) * r;
    return Offset(x, y);
  }

  void _drawRingLabel(Canvas canvas, String text, Offset position) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.labelS.copyWith(
          color: AppColors.labelText.withOpacity(0.6),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, position);
  }

  void _drawAxisLabel(Canvas canvas, String text, Offset position) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.labelS.copyWith(color: AppColors.labelText),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(position.dx - tp.width / 2, position.dy));
  }

  @override
  bool shouldRepaint(_TractionCirclePainter old) =>
      old.points != points || old.maxG != maxG;
}
