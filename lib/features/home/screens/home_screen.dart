import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/shift_light_bar.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../speedometer/providers/speed_provider.dart';
import '../widgets/split_layout.dart';
import '../widgets/map_panel.dart';
import '../widgets/data_panel.dart';
import '../widgets/ride_control_bar.dart';

/// Main screen — split layout with map + data panel.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  LayoutMode _layoutMode = LayoutMode.split6535;

  @override
  Widget build(BuildContext context) {
    final speedStats = ref.watch(speedStatsProvider);
    // Normalize speed for shift light: 0–260 km/h range
    final speedNorm = (speedStats.currentKmh / 260.0).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Shift light bar across top
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: ShiftLightBar(value: speedNorm),
            ),

            // Layout toggle bar
            _LayoutToggleBar(
              current: _layoutMode,
              onChanged: (mode) => setState(() => _layoutMode = mode),
            ),

            // Main split layout
            Expanded(
              child: SplitLayout(
                mode: _layoutMode,
                mapPanel: const MapPanel(),
                dataPanel: const DataPanel(),
              ),
            ),

            // Ride control bar
            const RideControlBar(),
          ],
        ),
      ),
    );
  }
}

/// Top bar for toggling layout mode.
class _LayoutToggleBar extends StatelessWidget {
  const _LayoutToggleBar({
    required this.current,
    required this.onChanged,
  });

  final LayoutMode current;
  final ValueChanged<LayoutMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      color: AppColors.surface,
      child: Row(
        children: [
          const SizedBox(width: 12),
          _ToggleBtn(
            icon: Icons.dashboard_customize,
            label: '65:35',
            active: current == LayoutMode.split6535,
            onTap: () => onChanged(LayoutMode.split6535),
          ),
          _ToggleBtn(
            icon: Icons.view_sidebar,
            label: '60:40',
            active: current == LayoutMode.split6040,
            onTap: () => onChanged(LayoutMode.split6040),
          ),
          _ToggleBtn(
            icon: Icons.map,
            label: 'MAP',
            active: current == LayoutMode.fullMap,
            onTap: () => onChanged(LayoutMode.fullMap),
          ),
          _ToggleBtn(
            icon: Icons.speed,
            label: 'DATA',
            active: current == LayoutMode.fullData,
            onTap: () => onChanged(LayoutMode.fullData),
          ),
          const Spacer(),
          // Settings
          IconButton(
            icon: const Icon(Icons.settings, size: 20),
            color: AppColors.iconInactive,
            onPressed: () => context.push('/settings'),
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
        ],
      ),
    );
  }
}

class _ToggleBtn extends StatelessWidget {
  const _ToggleBtn({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        decoration: active
            ? BoxDecoration(
                color: AppColors.gaugeNormal.withOpacity(0.15),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: AppColors.gaugeNormal.withOpacity(0.5),
                ),
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: active ? AppColors.gaugeNormal : AppColors.iconInactive,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
                color: active ? AppColors.gaugeNormal : AppColors.iconInactive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
