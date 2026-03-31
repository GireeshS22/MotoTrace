import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/models/ride_session.dart';
import '../../../core/models/split_result.dart';
import '../../../core/models/telemetry_point.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../providers/ride_detail_provider.dart';
import '../widgets/speed_map.dart';
import '../../splits/widgets/split_history_bar.dart';

/// Full detail view for a single completed ride.
/// Two tabs: OVERVIEW (map + stats + chart) and SPLITS (split table).
class RideDetailScreen extends ConsumerStatefulWidget {
  const RideDetailScreen({super.key, required this.sessionId});
  final String sessionId;

  @override
  ConsumerState<RideDetailScreen> createState() => _RideDetailScreenState();
}

class _RideDetailScreenState extends ConsumerState<RideDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  double _splitDistanceMeters = 1000.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(rideDetailProvider(widget.sessionId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('RIDE DETAIL', style: AppTextStyles.headingM),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.iconActive),
          onPressed: () => context.pop(),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.gaugeNormal,
          indicatorWeight: 2,
          labelColor: AppColors.dataText,
          unselectedLabelColor: AppColors.iconInactive,
          labelStyle: AppTextStyles.labelM,
          tabs: const [
            Tab(text: 'OVERVIEW'),
            Tab(text: 'SPLITS'),
          ],
        ),
      ),
      body: detailAsync.when(
        data: (detail) {
          if (detail == null) {
            return Center(
              child: Text('Ride not found', style: AppTextStyles.labelL),
            );
          }
          return TabBarView(
            controller: _tabController,
            children: [
              _OverviewTab(detail: detail),
              _SplitsTab(
                telemetry: detail.telemetry,
                splitDistanceMeters: _splitDistanceMeters,
                onSplitDistanceChanged: (d) =>
                    setState(() => _splitDistanceMeters = d),
              ),
            ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.gaugeNormal),
        ),
        error: (e, _) => Center(
          child: Text('Failed to load ride', style: AppTextStyles.labelL),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tab 1: Overview
// ---------------------------------------------------------------------------

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.detail});

  final RideDetail detail;

  @override
  Widget build(BuildContext context) {
    final session = detail.session;
    final telemetry = detail.telemetry;
    final date =
        DateFormat('EEE, MMM d yyyy • HH:mm').format(session.startedAt);

    return ListView(
      children: [
        // Map
        SizedBox(
          height: 280,
          child: SpeedMap(telemetry: telemetry),
        ),

        // Speed legend
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: const SpeedLegend(),
        ),

        // Date header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(date, style: AppTextStyles.caption),
        ),

        // Stats grid
        _StatsGrid(session: session),

        // Speed chart (only if we have telemetry)
        if (telemetry.length > 1) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Text('SPEED OVER TIME', style: AppTextStyles.labelM),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              height: 160,
              child: _SpeedChart(telemetry: telemetry),
            ),
          ),
        ],

        const SizedBox(height: 32),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Tab 2: Splits
// ---------------------------------------------------------------------------

class _SplitsTab extends StatelessWidget {
  const _SplitsTab({
    required this.telemetry,
    required this.splitDistanceMeters,
    required this.onSplitDistanceChanged,
  });

  final List<TelemetryPoint> telemetry;
  final double splitDistanceMeters;
  final ValueChanged<double> onSplitDistanceChanged;

  static const _options = [500.0, 1000.0, 2000.0, 5000.0];

  @override
  Widget build(BuildContext context) {
    final splits = _computeSplits(telemetry, splitDistanceMeters);

    return ListView(
      children: [
        // Distance selector
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Row(
            children: [
              Text('SPLIT DISTANCE', style: AppTextStyles.labelS),
              const Spacer(),
              for (final d in _options) ...[
                _SplitChip(
                  label: _label(d),
                  selected: d == splitDistanceMeters,
                  onTap: () => onSplitDistanceChanged(d),
                ),
                if (d != _options.last) const SizedBox(width: 6),
              ],
            ],
          ),
        ),

        const Divider(color: AppColors.divider, height: 1),

        if (splits.isEmpty) ...[
          Padding(
            padding: const EdgeInsets.all(40),
            child: Center(
              child: Text(
                telemetry.isEmpty
                    ? 'No GPS data recorded for this ride'
                    : 'Ride is shorter than one ${_label(splitDistanceMeters)} split',
                style: AppTextStyles.labelL
                    .copyWith(color: AppColors.dataTextDim),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ] else ...[
          // Bar chart
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text('SPLIT TIMES', style: AppTextStyles.labelM),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: SizedBox(
              height: 110,
              child: SplitHistoryBar(splits: splits, maxVisible: 20),
            ),
          ),

          // Summary strip
          _SplitSummary(splits: splits),

          // Table header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Row(
              children: [
                SizedBox(
                  width: 36,
                  child: Text('#', style: AppTextStyles.labelS),
                ),
                Expanded(
                  flex: 3,
                  child: Text('TIME', style: AppTextStyles.labelS),
                ),
                Expanded(
                  flex: 3,
                  child: Text('AVG SPEED', style: AppTextStyles.labelS),
                ),
                Expanded(
                  flex: 3,
                  child: Text('DELTA', style: AppTextStyles.labelS),
                ),
              ],
            ),
          ),

          const Divider(color: AppColors.divider, height: 1),

          for (final split in splits) _SplitRow(split: split),

          const SizedBox(height: 32),
        ],
      ],
    );
  }

  static String _label(double meters) {
    if (meters >= 1000) {
      final km = (meters / 1000).toStringAsFixed(0);
      return '${km}km';
    }
    return '${meters.toStringAsFixed(0)}m';
  }

  /// Retroactively compute splits from stored telemetry using
  /// Haversine distance between consecutive GPS points.
  static List<SplitResult> _computeSplits(
    List<TelemetryPoint> telemetry,
    double splitDistanceMeters,
  ) {
    if (telemetry.length < 2) return [];

    final splits = <SplitResult>[];
    double cumulativeDist = 0.0;
    double splitStartDist = 0.0;
    int splitStartMs = telemetry.first.timestamp.millisecondsSinceEpoch;
    int splitCount = 0;
    int? prevDurationMs;

    for (int i = 1; i < telemetry.length; i++) {
      final prev = telemetry[i - 1];
      final curr = telemetry[i];

      final segmentM = prev.position.distanceTo(curr.position);
      cumulativeDist += segmentM;

      // A single large segment could cross multiple split boundaries.
      while (cumulativeDist - splitStartDist >= splitDistanceMeters) {
        splitCount++;

        final splitEndDist = splitStartDist + splitDistanceMeters;

        // Interpolate the exact timestamp at the split boundary.
        final distBeforeSegment = cumulativeDist - segmentM;
        final distIntoSegment = splitEndDist - distBeforeSegment;
        final fraction = segmentM > 0
            ? (distIntoSegment / segmentM).clamp(0.0, 1.0)
            : 1.0;
        final prevMs = prev.timestamp.millisecondsSinceEpoch;
        final currMs = curr.timestamp.millisecondsSinceEpoch;
        final splitTimeMs = (prevMs + (currMs - prevMs) * fraction).round();

        final durationMs = splitTimeMs - splitStartMs;

        splits.add(SplitResult(
          splitNumber: splitCount,
          distanceMeters: splitDistanceMeters,
          durationMs: durationMs,
          completedAt: DateTime.fromMillisecondsSinceEpoch(splitTimeMs),
          previousDurationMs: prevDurationMs,
        ));

        prevDurationMs = durationMs;
        splitStartDist += splitDistanceMeters;
        splitStartMs = splitTimeMs;
      }
    }

    return splits;
  }
}

// ---------------------------------------------------------------------------
// Split distance chip
// ---------------------------------------------------------------------------

class _SplitChip extends StatelessWidget {
  const _SplitChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? AppColors.gaugeNormal : AppColors.surface,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color:
                selected ? AppColors.gaugeNormal : AppColors.divider,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelS.copyWith(
            color: selected ? AppColors.background : AppColors.dataTextDim,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Split summary strip
// ---------------------------------------------------------------------------

class _SplitSummary extends StatelessWidget {
  const _SplitSummary({required this.splits});

  final List<SplitResult> splits;

  @override
  Widget build(BuildContext context) {
    final bestMs =
        splits.map((s) => s.durationMs).reduce(math.min);
    final avgMs =
        splits.fold<int>(0, (sum, s) => sum + s.durationMs) ~/ splits.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          _SummaryCell(label: 'SPLITS', value: '${splits.length}'),
          const SizedBox(width: 1),
          _SummaryCell(
              label: 'BEST', value: Formatters.splitTime(bestMs)),
          const SizedBox(width: 1),
          _SummaryCell(
              label: 'AVERAGE', value: Formatters.splitTime(avgMs)),
        ],
      ),
    );
  }
}

class _SummaryCell extends StatelessWidget {
  const _SummaryCell({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: AppColors.surface,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            Text(value, style: AppTextStyles.valueS),
            const SizedBox(height: 2),
            Text(label, style: AppTextStyles.labelS),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Split row
// ---------------------------------------------------------------------------

class _SplitRow extends StatelessWidget {
  const _SplitRow({required this.split});

  final SplitResult split;

  @override
  Widget build(BuildContext context) {
    final delta = split.deltaMs;
    final deltaColor = delta == null
        ? AppColors.dataTextDim
        : (delta <= 0 ? AppColors.faster : AppColors.slower);
    final deltaText =
        delta == null ? '—' : Formatters.splitDelta(delta);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.divider, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text(
              '${split.splitNumber}',
              style: AppTextStyles.valueS
                  .copyWith(color: AppColors.dataTextDim),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              Formatters.splitTime(split.durationMs),
              style: AppTextStyles.valueS,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              '${split.avgSpeedKmh.toStringAsFixed(1)} km/h',
              style: AppTextStyles.valueS,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              deltaText,
              style: AppTextStyles.valueS.copyWith(color: deltaColor),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Stats grid
// ---------------------------------------------------------------------------

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.session});
  final RideSession session;

  @override
  Widget build(BuildContext context) {
    final cells = [
      ('DISTANCE', '${Formatters.distanceKm(session.distanceMeters)} km'),
      ('MOVING TIME', Formatters.rideTimer(session.movingTimeSeconds)),
      ('MAX SPEED', '${Formatters.speed(session.maxSpeedKmh)} km/h'),
      ('AVG SPEED', '${Formatters.speed(session.avgSpeedKmh)} km/h'),
      ('ELEV GAIN', '${session.totalAscentM.toStringAsFixed(0)} m'),
      ('ELEV LOSS', '${session.totalDescentM.toStringAsFixed(0)} m'),
      ('MAX LEAN', Formatters.angle(session.maxLeanAngleDeg)),
      ('MAX G', Formatters.gForce(session.maxGForce)),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 1,
        crossAxisSpacing: 1,
        childAspectRatio: 3.0,
        children:
            cells.map((c) => _StatCell(label: c.$1, value: c.$2)).toList(),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          Text(label, style: AppTextStyles.labelS),
          const Spacer(),
          Text(value, style: AppTextStyles.valueS),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Speed chart (fl_chart LineChart)
// ---------------------------------------------------------------------------

class _SpeedChart extends StatelessWidget {
  const _SpeedChart({required this.telemetry});
  final List<TelemetryPoint> telemetry;

  @override
  Widget build(BuildContext context) {
    // Downsample to at most 300 points for performance
    final sampled = _downsample(telemetry, 300);

    final startMs = sampled.first.timestamp.millisecondsSinceEpoch;
    final spots = sampled.map((p) {
      final x = (p.timestamp.millisecondsSinceEpoch - startMs) / 1000.0;
      return FlSpot(x, p.speedKmh);
    }).toList();

    final maxSpeed =
        spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) => FlLine(
            color: AppColors.divider,
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              getTitlesWidget: (value, _) => Text(
                value.toStringAsFixed(0),
                style: AppTextStyles.caption,
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 22,
              interval: _xInterval(spots),
              getTitlesWidget: (value, _) => Text(
                Formatters.rideTimer(value.toInt()),
                style: AppTextStyles.caption,
              ),
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: false),
        minY: 0,
        maxY: maxSpeed * 1.1,
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.3,
            color: AppColors.gaugeNormal,
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.gaugeNormal.withOpacity(0.12),
            ),
          ),
        ],
      ),
    );
  }

  static List<TelemetryPoint> _downsample(
      List<TelemetryPoint> points, int max) {
    if (points.length <= max) return points;
    final step = points.length ~/ max;
    return [
      for (int i = 0; i < points.length; i += step) points[i],
    ];
  }

  static double _xInterval(List<FlSpot> spots) {
    if (spots.isEmpty) return 60;
    final totalSeconds = spots.last.x;
    if (totalSeconds <= 300) return 60;
    if (totalSeconds <= 1800) return 300;
    return 600;
  }
}
