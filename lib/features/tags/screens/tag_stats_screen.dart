import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/models/ride_session.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../history/widgets/ride_card.dart';
import '../providers/tag_provider.dart';

/// Shows aggregate stats and ride list for a single tag.
class TagStatsScreen extends ConsumerWidget {
  const TagStatsScreen({super.key, required this.tag});
  final String tag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(tagStatsProvider(tag));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(tag.toUpperCase(), style: AppTextStyles.headingM),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.iconActive),
          onPressed: () => context.pop(),
        ),
      ),
      body: statsAsync.when(
        data: (stats) {
          if (stats == null) {
            return Center(
              child: Text('No rides found', style: AppTextStyles.labelL),
            );
          }
          return ListView(
            children: [
              // Aggregate stats strip
              _StatsStrip(stats: stats),

              const Divider(color: AppColors.divider, height: 1),

              // Fastest / slowest highlight cards
              if (stats.fastestRide != null || stats.slowestRide != null)
                _HighlightRow(
                  fastestRide: stats.fastestRide,
                  slowestRide: stats.slowestRide,
                ),

              // Avg splits table (if available)
              if (stats.avgSplitMs.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Text('AVG SPLITS (1 KM)', style: AppTextStyles.labelM),
                ),
                _AvgSplitsTable(avgSplitMs: stats.avgSplitMs),
              ],

              // All rides list
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Text(
                  'ALL RIDES (${stats.rides.length})',
                  style: AppTextStyles.labelM,
                ),
              ),

              for (final session in stats.rides)
                RideCard(
                  session: session,
                  onTap: () => context.push('/history/${session.id}'),
                ),

              const SizedBox(height: 32),
            ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.gaugeNormal),
        ),
        error: (e, _) => Center(
          child: Text('Failed to load tag stats', style: AppTextStyles.labelL),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Stats strip
// ---------------------------------------------------------------------------

class _StatsStrip extends StatelessWidget {
  const _StatsStrip({required this.stats});
  final TagStats stats;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          _Cell(
            label: 'RIDES',
            value: '${stats.rides.length}',
          ),
          _vDiv(),
          _Cell(
            label: 'AVG DIST',
            value: '${Formatters.distanceKm(stats.avgDistanceMeters)} km',
          ),
          _vDiv(),
          _Cell(
            label: 'AVG TIME',
            value: Formatters.rideTimer(stats.avgMovingTimeSeconds),
          ),
          _vDiv(),
          _Cell(
            label: 'AVG MAX SPD',
            value: '${Formatters.speed(stats.avgMaxSpeedKmh)} km/h',
          ),
        ],
      ),
    );
  }

  Widget _vDiv() =>
      Container(width: 1, height: 40, color: AppColors.divider);
}

class _Cell extends StatelessWidget {
  const _Cell({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: AppTextStyles.valueS),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.labelS),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Fastest / slowest highlight row
// ---------------------------------------------------------------------------

class _HighlightRow extends StatelessWidget {
  const _HighlightRow({this.fastestRide, this.slowestRide});
  final RideSession? fastestRide;
  final RideSession? slowestRide;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          if (fastestRide != null)
            Expanded(
              child: _HighlightCard(
                label: 'FASTEST DAY',
                labelColor: AppColors.faster,
                session: fastestRide!,
              ),
            ),
          if (fastestRide != null && slowestRide != null)
            const SizedBox(width: 12),
          if (slowestRide != null)
            Expanded(
              child: _HighlightCard(
                label: 'SLOWEST DAY',
                labelColor: AppColors.slower,
                session: slowestRide!,
              ),
            ),
        ],
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({
    required this.label,
    required this.labelColor,
    required this.session,
  });
  final String label;
  final Color labelColor;
  final RideSession session;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('MMM d, yyyy').format(session.startedAt);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: AppTextStyles.labelS.copyWith(color: labelColor)),
          const SizedBox(height: 6),
          Text(date, style: AppTextStyles.labelM),
          const SizedBox(height: 4),
          Text(
            '${Formatters.speed(session.avgSpeedKmh)} km/h avg',
            style: AppTextStyles.valueS,
          ),
          Text(
            '${Formatters.distanceKm(session.distanceMeters)} km',
            style: AppTextStyles.labelS
                .copyWith(color: AppColors.dataTextDim),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Avg splits table
// ---------------------------------------------------------------------------

class _AvgSplitsTable extends StatelessWidget {
  const _AvgSplitsTable({required this.avgSplitMs});
  final Map<int, int> avgSplitMs;

  @override
  Widget build(BuildContext context) {
    final sorted = avgSplitMs.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    final bestMs = sorted.map((e) => e.value).reduce((a, b) => a < b ? a : b);

    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              SizedBox(
                  width: 36,
                  child: Text('#', style: AppTextStyles.labelS)),
              Expanded(
                  child: Text('AVG TIME', style: AppTextStyles.labelS)),
              Text('vs BEST', style: AppTextStyles.labelS),
            ],
          ),
        ),
        const Divider(color: AppColors.divider, height: 1),
        for (final entry in sorted)
          _AvgSplitRow(
            splitNumber: entry.key,
            durationMs: entry.value,
            bestMs: bestMs,
          ),
      ],
    );
  }
}

class _AvgSplitRow extends StatelessWidget {
  const _AvgSplitRow({
    required this.splitNumber,
    required this.durationMs,
    required this.bestMs,
  });
  final int splitNumber;
  final int durationMs;
  final int bestMs;

  @override
  Widget build(BuildContext context) {
    final deltaMs = durationMs - bestMs;
    final isBest = deltaMs == 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        border:
            Border(bottom: BorderSide(color: AppColors.divider, width: 0.5)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 36,
            child: Text(
              '$splitNumber',
              style:
                  AppTextStyles.valueS.copyWith(color: AppColors.dataTextDim),
            ),
          ),
          Expanded(
            child: Text(
              Formatters.splitTime(durationMs),
              style: AppTextStyles.valueS,
            ),
          ),
          Text(
            isBest ? 'BEST' : Formatters.splitDelta(deltaMs),
            style: AppTextStyles.valueS.copyWith(
              color: isBest ? AppColors.faster : AppColors.dataTextDim,
            ),
          ),
        ],
      ),
    );
  }
}
