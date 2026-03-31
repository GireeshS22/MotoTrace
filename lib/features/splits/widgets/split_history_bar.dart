import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:drive_data/core/models/split_result.dart';
import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';

/// Mini bar chart of the last N splits.
///
/// Each bar's height is proportional to its duration.
/// Bars below the session average are green; bars above are red.
/// The split time is printed above each bar.
///
/// Pure canvas drawing via [CustomPainter]. No sensor access.
class SplitHistoryBar extends StatelessWidget {
  const SplitHistoryBar({
    super.key,
    required this.splits,
    this.maxVisible = 8,
  });

  final List<SplitResult> splits;

  /// Maximum number of splits shown. Most recent [maxVisible] splits are used.
  final int maxVisible;

  @override
  Widget build(BuildContext context) {
    if (splits.isEmpty) {
      return const SizedBox.shrink();
    }

    final visible =
        splits.length > maxVisible ? splits.sublist(splits.length - maxVisible) : splits;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: constraints.maxWidth,
          height: constraints.maxHeight.isFinite ? constraints.maxHeight : 120,
          child: CustomPaint(
            painter: _SplitBarPainter(splits: visible),
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------

class _SplitBarPainter extends CustomPainter {
  _SplitBarPainter({required this.splits});

  final List<SplitResult> splits;

  static const double _labelAreaHeight = 22.0;
  static const double _barGap = 4.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (splits.isEmpty) return;

    final n = splits.length;
    final barAreaHeight = size.height - _labelAreaHeight;

    // --- Compute average duration ---
    final avgMs = splits.fold<int>(0, (sum, s) => sum + s.durationMs) / n;

    // --- Find max duration for scaling ---
    final maxMs =
        splits.fold<int>(0, (max, s) => s.durationMs > max ? s.durationMs : max);

    if (maxMs == 0) return;

    final totalGap = _barGap * (n - 1);
    final barWidth = (size.width - totalGap) / n;

    for (int i = 0; i < n; i++) {
      final split = splits[i];
      final barHeight = (split.durationMs / maxMs) * barAreaHeight;
      final x = i * (barWidth + _barGap);
      final top = barAreaHeight - barHeight;

      // Color: green if at-or-below average, red if above.
      final isFast = split.durationMs <= avgMs;
      final barColor = isFast ? AppColors.faster : AppColors.slower;

      final rect = Rect.fromLTWH(x, top, barWidth, barHeight);
      final rRect =
          RRect.fromRectAndRadius(rect, const Radius.circular(3));

      canvas.drawRRect(
        rRect,
        Paint()
          ..color = barColor.withOpacity(0.85)
          ..style = PaintingStyle.fill,
      );

      // Highlight the most recent split with a border.
      if (i == n - 1) {
        canvas.drawRRect(
          rRect,
          Paint()
            ..color = AppColors.dataText.withOpacity(0.5)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
      }

      // --- Label above bar ---
      _drawLabel(
        canvas,
        Formatters.splitTime(split.durationMs),
        Offset(x + barWidth / 2, math.max(0, top - 2)),
        barColor,
      );
    }
  }

  void _drawLabel(Canvas canvas, String text, Offset center, Color color) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: AppTextStyles.labelS.copyWith(color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(center.dx - tp.width / 2, center.dy - tp.height),
    );
  }

  @override
  bool shouldRepaint(_SplitBarPainter old) => old.splits != splits;
}
