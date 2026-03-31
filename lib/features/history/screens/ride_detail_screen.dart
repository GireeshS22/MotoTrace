import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/models/ride_session.dart';
import '../../../core/models/telemetry_point.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../providers/ride_detail_provider.dart';
import '../widgets/speed_map.dart';

/// Full detail view for a single completed ride:
///   - Speed-coloured route map
///   - Key statistics grid
///   - Speed over time chart
class RideDetailScreen extends ConsumerWidget {
  const RideDetailScreen({super.key, required this.sessionId});
  final String sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(rideDetailProvider(sessionId));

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
      ),
      body: detailAsync.when(
        data: (detail) {
          if (detail == null) {
            return Center(
              child: Text('Ride not found', style: AppTextStyles.labelL),
            );
          }

          final session = detail.session;
          final telemetry = detail.telemetry;
          final date = DateFormat('EEE, MMM d yyyy • HH:mm')
              .format(session.startedAt);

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
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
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
        children: cells.map((c) => _StatCell(label: c.$1, value: c.$2)).toList(),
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

    final maxSpeed = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);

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
