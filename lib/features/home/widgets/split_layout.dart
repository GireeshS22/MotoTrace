import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Manages the split-screen layout between map and data panel.
/// Supports 65:35, 60:40, full-map, and full-data modes.
enum LayoutMode {
  split6535,   // Map 65% | Data 35%
  split6040,   // Map 60% | Data 40%
  fullMap,     // Map 100%
  fullData,    // Data 100%
}

class SplitLayout extends StatelessWidget {
  const SplitLayout({
    super.key,
    required this.mapPanel,
    required this.dataPanel,
    this.mode = LayoutMode.split6535,
    this.topBar,
  });

  final Widget mapPanel;
  final Widget dataPanel;
  final LayoutMode mode;
  final Widget? topBar;   // shift light bar sits here

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (topBar != null) topBar!,
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildBody() {
    return switch (mode) {
      LayoutMode.fullMap  => mapPanel,
      LayoutMode.fullData => dataPanel,
      LayoutMode.split6535 => _splitView(mapFlex: 65, dataFlex: 35),
      LayoutMode.split6040 => _splitView(mapFlex: 60, dataFlex: 40),
    };
  }

  Widget _splitView({required int mapFlex, required int dataFlex}) {
    return Row(
      children: [
        Expanded(flex: mapFlex, child: mapPanel),
        Container(width: 1, color: AppColors.divider),
        Expanded(flex: dataFlex, child: dataPanel),
      ],
    );
  }
}
