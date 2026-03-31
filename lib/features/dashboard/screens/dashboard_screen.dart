import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/shift_light_bar.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../ride/providers/ride_provider.dart';
import '../../ride/models/ride_state.dart';
import '../../speedometer/providers/speed_provider.dart';
import '../../speedometer/widgets/digital_speed.dart';
import '../../speedometer/widgets/arc_speed_gauge.dart';
import '../../lean/providers/lean_provider.dart';
import '../../lean/widgets/lean_gauge.dart';
import '../../gforce/providers/gforce_provider.dart';
import '../../gforce/widgets/gforce_dot.dart';
import '../../splits/providers/splits_provider.dart';
import '../../splits/widgets/split_display.dart';
import '../../splits/widgets/split_flash.dart';
import '../../trip/providers/trip_provider.dart';
import '../widgets/widget_grid.dart';

/// Full-screen dashboard with configurable widget grid.
/// User can switch between preset page layouts.
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _currentPage = 0;

  final List<DashboardPage> _pages = const [
    DashboardPage(name: 'SPEED', icon: Icons.speed),
    DashboardPage(name: 'LEAN', icon: Icons.rotate_right),
    DashboardPage(name: 'G-FORCE', icon: Icons.vibration),
    DashboardPage(name: 'SPLITS', icon: Icons.timer),
    DashboardPage(name: 'RACE', icon: Icons.flag),
  ];

  @override
  Widget build(BuildContext context) {
    final speedStats = ref.watch(speedStatsProvider);
    final speedNorm = (speedStats.currentKmh / 260.0).clamp(0.0, 1.0);
    final flashSplit = ref.watch(activeSplitFlashProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Shift light bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: ShiftLightBar(value: speedNorm),
            ),

            // Page tabs
            _PageTabBar(
              pages: _pages,
              currentIndex: _currentPage,
              onPageChanged: (i) => setState(() => _currentPage = i),
            ),

            // Split flash
            if (flashSplit != null)
              SplitFlash(
                split: flashSplit,
                onDismiss: () =>
                    ref.read(activeSplitFlashProvider.notifier).dismiss(),
              ),

            // Page content
            Expanded(
              child: _buildPage(_currentPage),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(int index) {
    return switch (index) {
      0 => const _SpeedPage(),
      1 => const _LeanPage(),
      2 => const _GForcePage(),
      3 => const _SplitsPage(),
      4 => const _RacePage(),
      _ => const _SpeedPage(),
    };
  }
}

// --- Speed Page ---
class _SpeedPage extends ConsumerWidget {
  const _SpeedPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(speedStatsProvider);

    return Column(
      children: [
        Expanded(
          flex: 3,
          child: Center(
            child: ArcSpeedGauge(
              speedKmh: stats.currentKmh,
              maxDisplayKmh: 260,
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: DigitalSpeed(
            currentKmh: stats.currentKmh,
            maxKmh: stats.maxKmh,
            avgKmh: stats.avgKmh,
          ),
        ),
      ],
    );
  }
}

// --- Lean Page ---
class _LeanPage extends ConsumerWidget {
  const _LeanPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lean = ref.watch(leanProvider);

    return Column(
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LeanGauge(leanAngleDeg: lean.currentDeg),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: _BigStat(
                  label: 'MAX LEFT',
                  value: Formatters.angle(lean.maxLeftDeg),
                ),
              ),
              Container(width: 1, color: AppColors.divider),
              Expanded(
                child: _BigStat(
                  label: 'MAX RIGHT',
                  value: Formatters.angle(lean.maxRightDeg),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// --- G-Force Page ---
class _GForcePage extends ConsumerWidget {
  const _GForcePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gforce = ref.watch(gForceProvider);

    return Column(
      children: [
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: GForceDot(
              longG: gforce.currentLongG,
              latG: gforce.currentLatG,
              maxG: 1.5,
              trail: gforce.recentReadings,
            ),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                child: _BigStat(
                  label: 'LONG G',
                  value: Formatters.gForce(gforce.currentLongG),
                ),
              ),
              Container(width: 1, color: AppColors.divider),
              Expanded(
                child: _BigStat(
                  label: 'LAT G',
                  value: Formatters.gForce(gforce.currentLatG),
                ),
              ),
              Container(width: 1, color: AppColors.divider),
              Expanded(
                child: _BigStat(
                  label: 'MAX G',
                  value: Formatters.gForce(gforce.maxTotalG),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// --- Splits Page ---
class _SplitsPage extends ConsumerWidget {
  const _SplitsPage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final splits = ref.watch(splitsProvider);
    final tripState = ref.watch(tripProvider);
    final splitDistance = ref.watch(splitDistanceProvider);

    return Column(
      children: [
        Expanded(
          flex: 2,
          child: Center(
            child: SplitDisplay(
              currentSplit: splits.isNotEmpty ? splits.last : null,
              distanceMeters: tripState.distanceMeters % splitDistance,
              splitDistanceM: splitDistance,
            ),
          ),
        ),
        if (splits.length > 1)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: _SplitHistoryList(splits: splits.reversed.take(5).toList()),
            ),
          ),
      ],
    );
  }
}

class _SplitHistoryList extends StatelessWidget {
  const _SplitHistoryList({required this.splits});
  final List<dynamic> splits;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: splits.length,
      separatorBuilder: (_, __) =>
          Divider(color: AppColors.divider, height: 1),
      itemBuilder: (_, i) {
        final split = splits[i];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: [
              Text('#${split.splitNumber}', style: AppTextStyles.labelL),
              const Spacer(),
              Text(
                Formatters.splitTime(split.durationMs),
                style: AppTextStyles.valueM,
              ),
              const SizedBox(width: 12),
              if (split.deltaMs != null)
                Text(
                  Formatters.splitDelta(split.deltaMs!),
                  style: AppTextStyles.valueS.copyWith(
                    color: split.isFasterThanPrevious
                        ? AppColors.faster
                        : AppColors.slower,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// --- Race Dashboard Page (all-in-one) ---
class _RacePage extends ConsumerWidget {
  const _RacePage();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speedStats = ref.watch(speedStatsProvider);
    final lean = ref.watch(leanProvider);
    final gforce = ref.watch(gForceProvider);
    final trip = ref.watch(tripProvider);
    final splits = ref.watch(splitsProvider);

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          // Speed — hero row
          _BigStat(
            label: 'SPEED',
            value: '${Formatters.speed(speedStats.currentKmh)} km/h',
            large: true,
          ),
          const SizedBox(height: 8),
          // Secondary row: lean | gforce | split
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _BigStat(
                    label: 'LEAN',
                    value: Formatters.leanAngle(lean.currentDeg),
                  ),
                ),
                Container(width: 1, color: AppColors.divider),
                Expanded(
                  child: _BigStat(
                    label: 'G-FORCE',
                    value: Formatters.gForce(gforce.currentLongG),
                  ),
                ),
                Container(width: 1, color: AppColors.divider),
                Expanded(
                  child: _BigStat(
                    label: 'DISTANCE',
                    value: '${Formatters.distanceKm(trip.distanceMeters)} km',
                  ),
                ),
              ],
            ),
          ),
          if (splits.isNotEmpty) ...[
            const SizedBox(height: 8),
            _BigStat(
              label: 'LAST SPLIT',
              value: Formatters.splitTime(splits.last.durationMs),
            ),
          ],
        ],
      ),
    );
  }
}

class _BigStat extends StatelessWidget {
  const _BigStat({
    required this.label,
    required this.value,
    this.large = false,
  });

  final String label;
  final String value;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: AppTextStyles.labelL),
        const SizedBox(height: 4),
        Text(
          value,
          style: large ? AppTextStyles.displayM : AppTextStyles.displayS,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _PageTabBar extends StatelessWidget {
  const _PageTabBar({
    required this.pages,
    required this.currentIndex,
    required this.onPageChanged,
  });

  final List<DashboardPage> pages;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: AppColors.surface,
      child: Row(
        children: List.generate(pages.length, (i) {
          final active = i == currentIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onPageChanged(i),
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: active
                          ? AppColors.gaugeNormal
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      pages[i].icon,
                      size: 16,
                      color: active
                          ? AppColors.gaugeNormal
                          : AppColors.iconInactive,
                    ),
                    Text(
                      pages[i].name,
                      style: TextStyle(
                        fontSize: 8,
                        letterSpacing: 0.5,
                        fontWeight: FontWeight.w700,
                        color: active
                            ? AppColors.gaugeNormal
                            : AppColors.iconInactive,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class DashboardPage {
  const DashboardPage({required this.name, required this.icon});
  final String name;
  final IconData icon;
}
