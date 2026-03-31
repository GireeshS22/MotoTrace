import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';

/// Artificial horizon / lean angle gauge.
///
/// Aspect ratio 2:1 (wide). Tilts the horizon bar with the lean angle and
/// shows scale marks at 10°, 20°, 30°, 45° on each side.
///
/// [leanAngleDeg] — negative = left lean, positive = right lean.
///
/// Color zones:
///   < 30°  — white / cyan
///   30–45° — yellow (caution)
///   > 45°  — red   (danger)
///
/// Pure [CustomPainter] — no sensor access.
class LeanGauge extends StatelessWidget {
  const LeanGauge({super.key, required this.leanAngleDeg});

  final double leanAngleDeg;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.0,
      child: CustomPaint(
        painter: _LeanGaugePainter(leanAngleDeg: leanAngleDeg),
      ),
    );
  }
}

// ---------------------------------------------------------------------------

class _LeanGaugePainter extends CustomPainter {
  const _LeanGaugePainter({required this.leanAngleDeg});

  final double leanAngleDeg;

  static const _tickAngles = [10.0, 20.0, 30.0, 45.0];

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Color based on lean magnitude.
    final absAngle = leanAngleDeg.abs();
    final color = _leanColor(absAngle);

    // --- Background ---
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = AppColors.surface,
    );

    // --- Clip to widget bounds for aesthetics ---
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, size.height));

    // --- Scale tick marks ---
    _drawTicks(canvas, cx, cy, size);

    // --- Horizon bar (rotates with lean) ---
    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(-leanAngleDeg * math.pi / 180);

    final barHalfWidth = size.width * 0.42;
    const barHalfHeight = 3.0;

    // Sky half (above horizon)
    canvas.drawRect(
      Rect.fromLTWH(-barHalfWidth, -barHalfHeight - 24, barHalfWidth * 2, 24),
      Paint()..color = const Color(0xFF0D47A1).withOpacity(0.4),
    );

    // Ground half (below horizon)
    canvas.drawRect(
      Rect.fromLTWH(-barHalfWidth, barHalfHeight, barHalfWidth * 2, 24),
      Paint()..color = const Color(0xFF4E342E).withOpacity(0.4),
    );

    // Horizon line
    canvas.drawRect(
      Rect.fromLTWH(-barHalfWidth, -barHalfHeight, barHalfWidth * 2, barHalfHeight * 2),
      Paint()..color = color,
    );

    // End caps
    canvas.drawCircle(Offset(-barHalfWidth, 0), barHalfHeight + 2, Paint()..color = color);
    canvas.drawCircle(Offset(barHalfWidth, 0), barHalfHeight + 2, Paint()..color = color);

    canvas.restore(); // undo rotation

    // --- Centre indicator dot ---
    canvas.drawCircle(
      Offset(cx, cy),
      5,
      Paint()..color = AppColors.dataText,
    );
    canvas.drawCircle(
      Offset(cx, cy),
      3,
      Paint()..color = AppColors.background,
    );

    canvas.restore(); // undo clip

    // --- Angle text in centre ---
    _drawCentreText(canvas, cx, cy, color);
  }

  void _drawTicks(Canvas canvas, double cx, double cy, Size size) {
    final radius = size.height * 0.38;

    for (final deg in _tickAngles) {
      for (final sign in [-1.0, 1.0]) {
        final radians = sign * deg * math.pi / 180;
        // Ticks are drawn as lines radiating from the centre, at the given
        // angle from vertical (top).
        final x = cx + radius * math.sin(radians);
        final y = cy - radius * math.cos(radians);
        final innerRadius = radius - 8;
        final ix = cx + innerRadius * math.sin(radians);
        final iy = cy - innerRadius * math.cos(radians);

        canvas.drawLine(
          Offset(ix, iy),
          Offset(x, y),
          Paint()
            ..color = AppColors.labelText
            ..strokeWidth = deg == 30 || deg == 45 ? 1.5 : 1.0,
        );

        // Label the major ticks.
        if (deg == 30 || deg == 45) {
          final labelRadius = radius + 10;
          final lx = cx + labelRadius * math.sin(radians);
          final ly = cy - labelRadius * math.cos(radians);
          _drawTickLabel(canvas, '${deg.toInt()}°', Offset(lx, ly));
        }
      }
    }
  }

  void _drawCentreText(Canvas canvas, double cx, double cy, Color color) {
    final text = Formatters.leanAngle(leanAngleDeg);
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.valueS.copyWith(color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(canvas, Offset(cx - tp.width / 2, cy + 12));
  }

  void _drawTickLabel(Canvas canvas, String text, Offset center) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.labelS.copyWith(color: AppColors.labelText),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));
  }

  Color _leanColor(double abs) {
    if (abs > 45) return AppColors.gaugeDanger;
    if (abs > 30) return AppColors.gaugeWarn;
    return AppColors.gaugeNormal;
  }

  @override
  bool shouldRepaint(_LeanGaugePainter old) =>
      old.leanAngleDeg != leanAngleDeg;
}
