import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/shift_light_bar.dart';
import '../../lean/providers/lean_provider.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../speedometer/providers/speed_provider.dart';
import '../../splits/providers/splits_provider.dart';
import '../../trip/providers/trip_provider.dart';
import '../widgets/split_layout.dart';
import '../widgets/map_panel.dart';
import '../widgets/data_panel.dart';
import '../widgets/ride_control_bar.dart';

/// Main screen — split layout with map + data panel.
/// Allows landscape rotation while active; re-locks to portrait on dispose.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  LayoutMode _layoutMode = LayoutMode.split6535;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final speedStats = ref.watch(speedStatsProvider);
    final speedNorm = (speedStats.currentKmh / 260.0).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            return orientation == Orientation.landscape
                ? _buildLandscape(speedNorm)
                : _buildPortrait(speedNorm);
          },
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Portrait — original layout unchanged
  // ---------------------------------------------------------------------------

  Widget _buildPortrait(double speedNorm) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          child: ShiftLightBar(value: speedNorm),
        ),
        _LayoutToggleBar(
          current: _layoutMode,
          onChanged: (mode) => setState(() => _layoutMode = mode),
        ),
        Expanded(
          child: SplitLayout(
            mode: _layoutMode,
            mapPanel: const MapPanel(),
            dataPanel: const DataPanel(),
          ),
        ),
        const RideControlBar(),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Landscape — map on top, compact data strip below
  // ---------------------------------------------------------------------------

  Widget _buildLandscape(double speedNorm) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          child: ShiftLightBar(value: speedNorm),
        ),
        _LayoutToggleBar(
          current: _layoutMode,
          onChanged: (mode) => setState(() => _layoutMode = mode),
        ),
        Expanded(
          child: switch (_layoutMode) {
            LayoutMode.fullData => const DataPanel(),
            _ => const MapPanel(),
          },
        ),
        // Compact data strip — shown in all modes except full-map / full-data
        if (_layoutMode != LayoutMode.fullMap &&
            _layoutMode != LayoutMode.fullData)
          const _LandscapeDataStrip(),
        const RideControlBar(),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Landscape data strip
// ---------------------------------------------------------------------------

/// Compact fixed-height row of key metrics shown below the map in landscape.
/// Replaces the scrollable DataPanel — shows only the most riding-critical info.
class _LandscapeDataStrip extends ConsumerWidget {
  const _LandscapeDataStrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fused = ref.watch(fusedReadingProvider).valueOrNull;
    final speedStats = ref.watch(speedStatsProvider);
    final leanState = ref.watch(leanProvider);
    final tripState = ref.watch(tripProvider);
    final splits = ref.watch(splitsProvider);

    final lastSplit = splits.isNotEmpty ? splits.last : null;

    return Container(
      height: 76,
      color: AppColors.surface,
      child: Row(
        children: [
          _LandscapeTile(
            label: 'SPEED',
            value: Formatters.speed(fused?.speedKmh ?? 0),
            unit: 'km/h',
            sub: 'MAX ${Formatters.speed(speedStats.maxKmh)}',
            valueColor: _speedColor(fused?.speedKmh ?? 0),
          ),
          _vDivider(),
          _LandscapeTile(
            label: 'LEAN',
            value: Formatters.leanAngle(leanState.currentDeg),
            sub:
                'L ${Formatters.angle(leanState.maxLeftDeg)}  R ${Formatters.angle(leanState.maxRightDeg)}',
            valueColor: _leanColor(leanState.currentDeg.abs()),
          ),
          _vDivider(),
          _LandscapeTile(
            label: 'DISTANCE',
            value: Formatters.distanceKm(tripState.distanceMeters),
            unit: 'km',
            sub: Formatters.rideTimer(tripState.movingTimeSeconds),
          ),
          _vDivider(),
          _LandscapeTile(
            label: lastSplit != null ? 'SPLIT #${lastSplit.splitNumber}' : 'SPLIT',
            value: lastSplit != null
                ? Formatters.splitTime(lastSplit.durationMs)
                : '—',
            sub: lastSplit?.deltaMs != null
                ? Formatters.splitDelta(lastSplit!.deltaMs!)
                : '—',
            subColor: lastSplit?.deltaMs != null
                ? (lastSplit!.isFasterThanPrevious
                    ? AppColors.faster
                    : AppColors.slower)
                : AppColors.dataTextDim,
          ),
        ],
      ),
    );
  }

  Widget _vDivider() =>
      Container(width: 1, color: AppColors.divider);

  Color _speedColor(double kmh) {
    if (kmh > 160) return AppColors.gaugeDanger;
    if (kmh > 100) return AppColors.gaugeWarn;
    return AppColors.dataText;
  }

  Color _leanColor(double deg) {
    if (deg > 45) return AppColors.slower;
    if (deg > 30) return AppColors.caution;
    return AppColors.dataText;
  }
}

// ---------------------------------------------------------------------------
// Landscape tile
// ---------------------------------------------------------------------------

class _LandscapeTile extends StatelessWidget {
  const _LandscapeTile({
    required this.label,
    required this.value,
    this.unit,
    this.sub,
    this.valueColor,
    this.subColor,
  });

  final String label;
  final String value;
  final String? unit;
  final String? sub;
  final Color? valueColor;
  final Color? subColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.labelS),
            const SizedBox(height: 2),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: AppTextStyles.valueM.copyWith(
                    color: valueColor ?? AppColors.dataText,
                  ),
                ),
                if (unit != null) ...[
                  const SizedBox(width: 3),
                  Text(unit!, style: AppTextStyles.labelS),
                ],
              ],
            ),
            if (sub != null)
              Text(
                sub!,
                style: AppTextStyles.labelS.copyWith(
                  color: subColor ?? AppColors.dataTextDim,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Layout toggle bar (unchanged)
// ---------------------------------------------------------------------------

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
