import 'dart:async';

import 'package:flutter/material.dart';

import 'package:drive_data/core/models/split_result.dart';
import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';

/// Full-width colored banner shown for 10 seconds when a split completes.
///
/// - GREEN background when the split was faster than the previous.
/// - RED background when slower.
/// - Fades out over the final 2 seconds.
/// - Calls [onDismiss] when the animation finishes or the user taps.
///
/// No sensor / provider access — all data passed as constructor params.
class SplitFlash extends StatefulWidget {
  const SplitFlash({
    super.key,
    required this.split,
    required this.onDismiss,
  });

  final SplitResult split;
  final VoidCallback onDismiss;

  @override
  State<SplitFlash> createState() => _SplitFlashState();
}

class _SplitFlashState extends State<SplitFlash>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _opacity;
  Timer? _fadeTimer;

  static const _totalDuration = Duration(seconds: 10);
  static const _fadeDuration = Duration(seconds: 2);

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      vsync: this,
      duration: _fadeDuration,
      value: 1.0,
    );

    _opacity = _fadeController.drive(
      Tween<double>(begin: 1.0, end: 0.0),
    );

    // Start the fade after (total - fade) seconds.
    final holdDuration = _totalDuration - _fadeDuration;
    _fadeTimer = Timer(holdDuration, _startFade);
  }

  void _startFade() {
    _fadeController.forward().whenComplete(widget.onDismiss);
  }

  @override
  void dispose() {
    _fadeTimer?.cancel();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final split = widget.split;
    final tagDeltaMs = split.tagDeltaMs;
    final prevDeltaMs = split.deltaMs;

    // Color is driven by tag delta if available, otherwise prev-split delta.
    final bool isFaster = tagDeltaMs != null
        ? split.isFasterThanTagAvg
        : split.isFasterThanPrevious;
    final bgColor = (tagDeltaMs != null || prevDeltaMs != null)
        ? (isFaster ? AppColors.faster : AppColors.slower)
        : AppColors.surface;

    // Text on a saturated background needs dark contrast.
    const textColor = Color(0xFF0A0A0A);

    return GestureDetector(
      onTap: widget.onDismiss,
      child: FadeTransition(
        opacity: _opacity,
        child: Container(
          width: double.infinity,
          color: bgColor,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- Primary delta (tag avg preferred over prev-split) ---
              if (tagDeltaMs != null) ...[
                Text(
                  Formatters.splitDelta(tagDeltaMs),
                  style: AppTextStyles.displayM.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'vs route avg',
                  style: AppTextStyles.labelS.copyWith(color: textColor),
                ),
              ] else if (prevDeltaMs != null)
                Text(
                  Formatters.splitDelta(prevDeltaMs),
                  style: AppTextStyles.displayM.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w800,
                  ),
                )
              else
                Text(
                  'FIRST SPLIT',
                  style: AppTextStyles.headingL.copyWith(color: textColor),
                ),

              // --- Secondary: prev-split delta (only if tag delta is primary) ---
              if (tagDeltaMs != null && prevDeltaMs != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    '${Formatters.splitDelta(prevDeltaMs)} vs prev',
                    style: AppTextStyles.labelM.copyWith(color: textColor),
                  ),
                ),

              const SizedBox(height: 6),

              // --- Split time ---
              Text(
                Formatters.splitTime(split.durationMs),
                style: AppTextStyles.valueL.copyWith(color: textColor),
              ),

              const SizedBox(height: 2),

              // --- Split number ---
              Text(
                'SPLIT #${split.splitNumber}',
                style: AppTextStyles.labelL.copyWith(color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
