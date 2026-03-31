import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/text_styles.dart';

/// Standard data tile used in the data panel and widget grid.
/// Shows a [label] above a [value] with an optional [unit].
///
/// Designed for glove use: tap target always >= 64dp height.
class DataTile extends StatelessWidget {
  const DataTile({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.valueColor,
    this.onTap,
    this.compact = false,
    this.child,         // override value text with custom widget
  });

  final String label;
  final String value;
  final String? unit;
  final Color? valueColor;
  final VoidCallback? onTap;
  final bool compact;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: compact ? 56 : 72),
        padding: EdgeInsets.symmetric(
          horizontal: 12,
          vertical: compact ? 8 : 12,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border(
            bottom: BorderSide(color: AppColors.divider, width: 1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label.toUpperCase(), style: AppTextStyles.labelM),
            const SizedBox(height: 2),
            child ??
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      value,
                      style: (compact
                              ? AppTextStyles.valueM
                              : AppTextStyles.valueL)
                          .copyWith(
                        color: valueColor,
                      ),
                    ),
                    if (unit != null) ...[
                      const SizedBox(width: 4),
                      Text(unit!, style: AppTextStyles.labelM),
                    ],
                  ],
                ),
          ],
        ),
      ),
    );
  }
}

/// Two data tiles side by side (for compact dual display).
class DataTileRow extends StatelessWidget {
  const DataTileRow({
    super.key,
    required this.left,
    required this.right,
  });

  final DataTile left;
  final DataTile right;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(child: left),
          VerticalDivider(
            color: AppColors.divider,
            width: 1,
            thickness: 1,
          ),
          Expanded(child: right),
        ],
      ),
    );
  }
}
