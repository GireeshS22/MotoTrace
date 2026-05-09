import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../ride/providers/ride_provider.dart';
import '../../ride/providers/sensor_provider.dart';
import '../../speedometer/providers/speed_provider.dart';
import '../../splits/providers/splits_provider.dart';
import '../../lean/providers/lean_provider.dart';
import '../../gforce/providers/gforce_provider.dart';
import '../../trip/providers/trip_provider.dart';
import '../../splits/widgets/split_flash.dart';

// Group accent colors — left border on every tile in the group
const _kSpeedColor    = Color(0xFF00BCD4); // cyan
const _kLeanColor     = Color(0xFFFFA726); // amber
const _kGforceColor   = Color(0xFFAB47BC); // purple
const _kDistanceColor = Color(0xFF66BB6A); // green

/// Non-scrollable data panel — all metrics share the available space via
/// Expanded flex so nothing overflows in portrait split or landscape full-data.
class DataPanel extends ConsumerWidget {
  const DataPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fused       = ref.watch(fusedReadingProvider).valueOrNull;
    final speedStats  = ref.watch(speedStatsProvider);
    final leanState   = ref.watch(leanProvider);
    final gforceState = ref.watch(gForceProvider);
    final tripState   = ref.watch(tripProvider);
    final rideState   = ref.watch(rideProvider);
    final splits      = ref.watch(splitsProvider);
    final flashSplit  = ref.watch(activeSplitFlashProvider);

    final lastSplit = splits.isNotEmpty ? splits.last : null;

    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          if (flashSplit != null)
            SplitFlash(
              split: flashSplit,
              onDismiss: () =>
                  ref.read(activeSplitFlashProvider.notifier).dismiss(),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── SPEED ──────────────────────────────────────────────────
                Expanded(
                  flex: 3,
                  child: _FitTile(
                    label: 'SPEED',
                    value: Formatters.speed(fused?.speedKmh ?? 0),
                    unit: 'km/h',
                    valueColor: _speedColor(fused?.speedKmh ?? 0),
                    groupColor: _kSpeedColor,
                    large: true,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(children: [
                    Expanded(
                      child: _FitTile(
                        label: 'MAX',
                        value: Formatters.speed(speedStats.maxKmh),
                        unit: 'km/h',
                        groupColor: _kSpeedColor,
                      ),
                    ),
                    _vDiv(),
                    Expanded(
                      child: _FitTile(
                        label: 'AVG',
                        value: Formatters.speed(speedStats.avgKmh),
                        unit: 'km/h',
                        groupColor: _kSpeedColor,
                      ),
                    ),
                  ]),
                ),
                _hDiv(),
                // ── LEAN ───────────────────────────────────────────────────
                Expanded(
                  flex: 3,
                  child: _FitTile(
                    label: 'LEAN',
                    value: Formatters.leanAngle(leanState.currentDeg),
                    valueColor: _leanColor(leanState.currentDeg.abs()),
                    groupColor: _kLeanColor,
                    large: true,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(children: [
                    Expanded(
                      child: _FitTile(
                        label: 'MAX L',
                        value: Formatters.angle(leanState.maxLeftDeg),
                        groupColor: _kLeanColor,
                      ),
                    ),
                    _vDiv(),
                    Expanded(
                      child: _FitTile(
                        label: 'MAX R',
                        value: Formatters.angle(leanState.maxRightDeg),
                        groupColor: _kLeanColor,
                      ),
                    ),
                  ]),
                ),
                _hDiv(),
                // ── G-FORCE ────────────────────────────────────────────────
                Expanded(
                  flex: 2,
                  child: Row(children: [
                    Expanded(
                      child: _FitTile(
                        label: 'LONG G',
                        value: Formatters.gForce(gforceState.currentLongG),
                        groupColor: _kGforceColor,
                      ),
                    ),
                    _vDiv(),
                    Expanded(
                      child: _FitTile(
                        label: 'LAT G',
                        value: Formatters.gForce(gforceState.currentLatG),
                        groupColor: _kGforceColor,
                      ),
                    ),
                  ]),
                ),
                _hDiv(),
                // ── DISTANCE ───────────────────────────────────────────────
                Expanded(
                  flex: 3,
                  child: _FitTile(
                    label: 'DISTANCE',
                    value: Formatters.distanceKm(rideState.distanceMeters),
                    unit: 'km',
                    groupColor: _kDistanceColor,
                    large: true,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Row(children: [
                    Expanded(
                      child: _FitTile(
                        label: 'MOVING',
                        value: Formatters.rideTimer(tripState.movingTimeSeconds),
                        groupColor: _kDistanceColor,
                      ),
                    ),
                    _vDiv(),
                    Expanded(
                      child: _FitTile(
                        label: 'TOTAL',
                        value: Formatters.rideTimer(tripState.totalTimeSeconds),
                        groupColor: _kDistanceColor,
                      ),
                    ),
                  ]),
                ),
                // ── SPLIT + ALTITUDE ───────────────────────────────────────
                Expanded(
                  flex: 2,
                  child: Row(children: [
                    Expanded(
                      child: _FitTile(
                        label: lastSplit != null
                            ? 'SPLIT #${lastSplit.splitNumber}'
                            : 'SPLIT',
                        value: lastSplit != null
                            ? Formatters.splitTime(lastSplit.durationMs)
                            : '—',
                        subValue: lastSplit?.deltaMs != null
                            ? Formatters.splitDelta(lastSplit!.deltaMs!)
                            : null,
                        subColor: lastSplit?.deltaMs != null
                            ? (lastSplit!.isFasterThanPrevious
                                ? AppColors.faster
                                : AppColors.slower)
                            : null,
                        groupColor: _kDistanceColor,
                      ),
                    ),
                    _vDiv(),
                    Expanded(
                      child: _FitTile(
                        label: 'ALTITUDE',
                        value: Formatters.altitude(fused?.altitudeM ?? 0),
                        groupColor: _kDistanceColor,
                      ),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _hDiv() => Container(height: 4, color: AppColors.background);
  Widget _vDiv() => Container(width: 1, color: AppColors.divider);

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
// Tile that fills whatever height Expanded gives it — no fixed minHeight.
// Value text uses FittedBox so it scales down if space is very tight.
// groupColor drives a 3px left accent border indicating the data group.
// ---------------------------------------------------------------------------

class _FitTile extends StatelessWidget {
  const _FitTile({
    required this.label,
    required this.value,
    required this.groupColor,
    this.unit,
    this.valueColor,
    this.subValue,
    this.subColor,
    this.large = false,
  });

  final String label;
  final String value;
  final Color groupColor;
  final String? unit;
  final Color? valueColor;
  final String? subValue;
  final Color? subColor;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          left: BorderSide(color: groupColor, width: 3),
          bottom: BorderSide(color: AppColors.divider, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: AppTextStyles.labelS.copyWith(color: groupColor),
            maxLines: 1,
            overflow: TextOverflow.clip,
          ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: (large
                            ? AppTextStyles.valueL
                            : AppTextStyles.valueM)
                        .copyWith(color: valueColor ?? AppColors.dataText),
                  ),
                  if (unit != null) ...[
                    const SizedBox(width: 3),
                    Text(unit!, style: AppTextStyles.labelS),
                  ],
                ],
              ),
            ),
          ),
          if (subValue != null)
            Text(
              subValue!,
              style: AppTextStyles.labelS.copyWith(
                color: subColor ?? AppColors.dataTextDim,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }
}
