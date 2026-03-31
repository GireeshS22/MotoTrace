import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/data_tile.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../ride/providers/ride_provider.dart';
import '../../ride/models/ride_state.dart';
import '../../speedometer/providers/speed_provider.dart';
import '../../splits/providers/splits_provider.dart';
import '../../lean/providers/lean_provider.dart';
import '../../gforce/providers/gforce_provider.dart';
import '../../trip/providers/trip_provider.dart';
import '../../splits/widgets/split_flash.dart';

/// Scrollable data panel shown in the split layout.
/// Stacks all live data metrics vertically.
class DataPanel extends ConsumerWidget {
  const DataPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rideState = ref.watch(rideProvider);
    final fused = ref.watch(fusedReadingProvider).valueOrNull;
    final speedStats = ref.watch(speedStatsProvider);
    final leanState = ref.watch(leanProvider);
    final gforceState = ref.watch(gForceProvider);
    final tripState = ref.watch(tripProvider);
    final splits = ref.watch(splitsProvider);
    final flashSplit = ref.watch(activeSplitFlashProvider);

    final isRecording = rideState.status == RideStatus.recording;

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          // Split flash overlay — sits at top of data panel
          if (flashSplit != null)
            SplitFlash(
              split: flashSplit,
              onDismiss: () =>
                  ref.read(activeSplitFlashProvider.notifier).dismiss(),
            ),

          // Scrollable data
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Speed
                DataTile(
                  label: 'SPEED',
                  value: Formatters.speed(fused?.speedKmh ?? 0),
                  unit: 'km/h',
                  valueColor: _speedColor(fused?.speedKmh ?? 0),
                ),

                DataTileRow(
                  left: DataTile(
                    label: 'MAX',
                    value: Formatters.speed(speedStats.maxKmh),
                    unit: 'km/h',
                    compact: true,
                  ),
                  right: DataTile(
                    label: 'AVG',
                    value: Formatters.speed(speedStats.avgKmh),
                    unit: 'km/h',
                    compact: true,
                  ),
                ),

                const _Divider(),

                // Lean angle
                DataTile(
                  label: 'LEAN',
                  value: Formatters.leanAngle(leanState.currentDeg),
                  valueColor: _leanColor(leanState.currentDeg.abs()),
                ),
                DataTileRow(
                  left: DataTile(
                    label: 'MAX LEFT',
                    value: Formatters.angle(leanState.maxLeftDeg),
                    compact: true,
                  ),
                  right: DataTile(
                    label: 'MAX RIGHT',
                    value: Formatters.angle(leanState.maxRightDeg),
                    compact: true,
                  ),
                ),

                const _Divider(),

                // G-Force
                DataTileRow(
                  left: DataTile(
                    label: 'LONG G',
                    value: Formatters.gForce(gforceState.currentLongG),
                    compact: true,
                  ),
                  right: DataTile(
                    label: 'LAT G',
                    value: Formatters.gForce(gforceState.currentLatG),
                    compact: true,
                  ),
                ),
                DataTile(
                  label: 'MAX G',
                  value: Formatters.gForce(gforceState.maxTotalG),
                  compact: true,
                ),

                const _Divider(),

                // Splits
                if (splits.isNotEmpty) ...[
                  DataTile(
                    label: 'LAST SPLIT',
                    value: Formatters.splitTime(splits.last.durationMs),
                  ),
                  if (splits.last.deltaMs != null)
                    DataTile(
                      label: 'SPLIT DELTA',
                      value: Formatters.splitDelta(splits.last.deltaMs!),
                      valueColor: splits.last.isFasterThanPrevious
                          ? AppColors.faster
                          : AppColors.slower,
                      compact: true,
                    ),
                  const _Divider(),
                ],

                // Trip
                DataTile(
                  label: 'DISTANCE',
                  value: Formatters.distanceKm(tripState.distanceMeters),
                  unit: 'km',
                ),
                DataTileRow(
                  left: DataTile(
                    label: 'MOVING',
                    value: Formatters.rideTimer(tripState.movingTimeSeconds),
                    compact: true,
                  ),
                  right: DataTile(
                    label: 'TOTAL',
                    value: Formatters.rideTimer(tripState.totalTimeSeconds),
                    compact: true,
                  ),
                ),

                const _Divider(),

                // Elevation
                DataTileRow(
                  left: DataTile(
                    label: 'ALTITUDE',
                    value: Formatters.altitude(
                        fused?.altitudeM ?? 0),
                    compact: true,
                  ),
                  right: DataTile(
                    label: 'ASCENT',
                    value: Formatters.altitude(tripState.totalAscentM),
                    compact: true,
                  ),
                ),

                const SizedBox(height: 80), // breathing room above control bar
              ],
            ),
          ),
        ],
      ),
    );
  }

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

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(height: 4, color: AppColors.background);
  }
}
