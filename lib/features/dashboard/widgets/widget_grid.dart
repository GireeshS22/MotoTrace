import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Configurable widget grid — 2, 4, or 6 cells.
/// Each cell holds a widget. Cell layout is user-configurable in settings.
class WidgetGrid extends StatelessWidget {
  const WidgetGrid({
    super.key,
    required this.cells,
    this.columns = 2,
  });

  final List<Widget> cells;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: columns,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      childAspectRatio: 1.2,
      mainAxisSpacing: 1,
      crossAxisSpacing: 1,
      children: cells.map((cell) => _GridCell(child: cell)).toList(),
    );
  }
}

class _GridCell extends StatelessWidget {
  const _GridCell({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: child,
    );
  }
}
