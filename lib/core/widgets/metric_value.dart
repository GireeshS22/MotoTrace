import 'package:flutter/material.dart';
import '../theme/text_styles.dart';
import '../theme/app_colors.dart';

/// Large primary metric display — the number you read at a glance.
/// Used as the hero value on any single-metric screen.
class MetricValue extends StatelessWidget {
  const MetricValue({
    super.key,
    required this.value,
    this.unit,
    this.size = MetricSize.large,
    this.color,
    this.alignment = CrossAxisAlignment.center,
  });

  final String value;
  final String? unit;
  final MetricSize size;
  final Color? color;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final valueStyle = switch (size) {
      MetricSize.xlarge => AppTextStyles.displayXL,
      MetricSize.large  => AppTextStyles.displayL,
      MetricSize.medium => AppTextStyles.displayM,
      MetricSize.small  => AppTextStyles.displayS,
    };
    final unitStyle = switch (size) {
      MetricSize.xlarge || MetricSize.large => AppTextStyles.headingL,
      MetricSize.medium => AppTextStyles.headingM,
      MetricSize.small  => AppTextStyles.labelL,
    };

    return Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: valueStyle.copyWith(color: color),
          maxLines: 1,
          overflow: TextOverflow.visible,
        ),
        if (unit != null)
          Text(
            unit!.toUpperCase(),
            style: unitStyle.copyWith(color: AppColors.labelText),
          ),
      ],
    );
  }
}

enum MetricSize { xlarge, large, medium, small }
