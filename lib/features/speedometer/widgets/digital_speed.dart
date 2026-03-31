import 'package:flutter/material.dart';

import 'package:drive_data/core/theme/app_colors.dart';
import 'package:drive_data/core/theme/text_styles.dart';
import 'package:drive_data/core/utils/formatters.dart';
import 'package:drive_data/core/widgets/metric_value.dart';

/// Hero speed display for the speedometer screen.
///
/// Shows the current speed as the primary large value, the unit label, and a
/// compact row of AVG and MAX speeds below. Takes plain [double] values so it
/// is trivially testable and previewable without sensor setup.
class DigitalSpeed extends StatelessWidget {
  const DigitalSpeed({
    super.key,
    required this.currentKmh,
    required this.maxKmh,
    required this.avgKmh,
    this.useMph = false,
  });

  final double currentKmh;
  final double maxKmh;
  final double avgKmh;

  /// When true, converts all values to MPH before display.
  final bool useMph;

  @override
  Widget build(BuildContext context) {
    final double displayCurrent = useMph ? _toMph(currentKmh) : currentKmh;
    final double displayMax = useMph ? _toMph(maxKmh) : maxKmh;
    final double displayAvg = useMph ? _toMph(avgKmh) : avgKmh;
    final String unitLabel = useMph ? 'MPH' : 'KM/H';

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        MetricValue(
          value: Formatters.speed(displayCurrent),
          size: MetricSize.xlarge,
        ),
        const SizedBox(height: 4),
        Text(
          unitLabel,
          style: AppTextStyles.headingL.copyWith(color: AppColors.labelText),
        ),
        const SizedBox(height: 16),
        _SecondaryRow(
          avgValue: Formatters.speed(displayAvg),
          maxValue: Formatters.speed(displayMax),
        ),
      ],
    );
  }

  static double _toMph(double kmh) => kmh * 0.621371;
}

// ---------------------------------------------------------------------------
// Secondary stats row
// ---------------------------------------------------------------------------

class _SecondaryRow extends StatelessWidget {
  const _SecondaryRow({
    required this.avgValue,
    required this.maxValue,
  });

  final String avgValue;
  final String maxValue;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _StatChip(label: 'AVG', value: avgValue),
        const SizedBox(width: 32),
        _StatChip(label: 'MAX', value: maxValue),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.labelM),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.valueM),
      ],
    );
  }
}
