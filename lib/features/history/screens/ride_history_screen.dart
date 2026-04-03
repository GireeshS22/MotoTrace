import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../tags/providers/tag_provider.dart';
import '../providers/ride_history_provider.dart';
import '../widgets/ride_card.dart';

/// Lists all completed ride sessions, newest first.
/// Toggle between ALL rides and BY TAG grouped view.
class RideHistoryScreen extends ConsumerStatefulWidget {
  const RideHistoryScreen({super.key});

  @override
  ConsumerState<RideHistoryScreen> createState() => _RideHistoryScreenState();
}

class _RideHistoryScreenState extends ConsumerState<RideHistoryScreen> {
  bool _byTag = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('PREVIOUS RIDES', style: AppTextStyles.headingM),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.iconActive),
          onPressed: () => context.pop(),
        ),
        actions: [
          _ViewToggle(
            byTag: _byTag,
            onToggle: (v) => setState(() => _byTag = v),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _byTag ? const _ByTagView() : const _AllRidesView(),
    );
  }
}

// ---------------------------------------------------------------------------
// Toggle button
// ---------------------------------------------------------------------------

class _ViewToggle extends StatelessWidget {
  const _ViewToggle({required this.byTag, required this.onToggle});
  final bool byTag;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Tab(label: 'ALL', active: !byTag, onTap: () => onToggle(false)),
          _Tab(
              label: 'BY TAG', active: byTag, onTap: () => onToggle(true)),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab(
      {required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active ? AppColors.gaugeNormal : Colors.transparent,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          label,
          style: AppTextStyles.labelS.copyWith(
            color: active ? AppColors.background : AppColors.iconInactive,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// All rides view
// ---------------------------------------------------------------------------

class _AllRidesView extends ConsumerWidget {
  const _AllRidesView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ridesAsync = ref.watch(rideHistoryProvider);

    return ridesAsync.when(
      data: (rides) {
        final completed = rides.where((r) => !r.isActive).toList();
        if (completed.isEmpty) return const _EmptyState();

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: completed.length,
          itemBuilder: (context, index) {
            final session = completed[index];
            return Dismissible(
              key: ValueKey(session.id),
              direction: DismissDirection.endToStart,
              background: _DeleteBackground(),
              confirmDismiss: (_) => _confirmDelete(context),
              onDismissed: (_) => deleteRide(ref, session.id),
              child: RideCard(
                session: session,
                onTap: () => context.push('/history/${session.id}'),
              ),
            );
          },
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(color: AppColors.gaugeNormal),
      ),
      error: (e, _) => Center(
        child: Text('Error loading rides', style: AppTextStyles.labelL),
      ),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete this ride?', style: AppTextStyles.headingM),
        content: Text(
          'All data for this ride will be permanently removed.',
          style: AppTextStyles.labelL.copyWith(color: AppColors.dataTextDim),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('CANCEL', style: AppTextStyles.labelM),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(
              'DELETE',
              style: AppTextStyles.labelM.copyWith(color: AppColors.recording),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// By tag view
// ---------------------------------------------------------------------------

class _ByTagView extends ConsumerWidget {
  const _ByTagView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(tagsListProvider);
    final ridesAsync = ref.watch(rideHistoryProvider);

    return tagsAsync.when(
      data: (tags) {
        final rides = ridesAsync.valueOrNull ?? [];

        if (tags.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.label_outline,
                    size: 56, color: AppColors.iconInactive),
                const SizedBox(height: 16),
                Text('No tagged rides yet', style: AppTextStyles.headingM),
                const SizedBox(height: 8),
                Text(
                  'Tag a ride when you start it\nto compare against your history.',
                  style: AppTextStyles.labelL
                      .copyWith(color: AppColors.dataTextDim),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: tags.length,
          itemBuilder: (context, index) {
            final tag = tags[index];
            final tagRides =
                rides.where((r) => r.tag == tag && !r.isActive).toList();
            return _TagGroupCard(
              tag: tag,
              rideCount: tagRides.length,
              rides: tagRides,
              onTap: () => context.push('/tags/$tag'),
            );
          },
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(color: AppColors.gaugeNormal),
      ),
      error: (e, _) => Center(
        child: Text('Error loading tags', style: AppTextStyles.labelL),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tag group card
// ---------------------------------------------------------------------------

class _TagGroupCard extends StatelessWidget {
  const _TagGroupCard({
    required this.tag,
    required this.rideCount,
    required this.rides,
    required this.onTap,
  });
  final String tag;
  final int rideCount;
  final List rides;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Compute quick averages inline for the card.
    double totalDist = 0;
    double totalSpeed = 0;
    for (final r in rides) {
      totalDist += (r.distanceMeters as double);
      totalSpeed += (r.avgSpeedKmh as double);
    }
    final avgDist = rideCount > 0 ? totalDist / rideCount : 0.0;
    final avgSpeed = rideCount > 0 ? totalSpeed / rideCount : 0.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          children: [
            const Icon(Icons.label, size: 20, color: AppColors.gaugeNormal),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tag, style: AppTextStyles.headingM),
                  const SizedBox(height: 4),
                  Text(
                    '$rideCount ${rideCount == 1 ? 'ride' : 'rides'} · '
                    '${Formatters.distanceKm(avgDist)} km avg · '
                    '${Formatters.speed(avgSpeed)} km/h avg',
                    style: AppTextStyles.labelM
                        .copyWith(color: AppColors.dataTextDim),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right,
                color: AppColors.iconInactive, size: 20),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared widgets
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.route, size: 64, color: AppColors.iconInactive),
          const SizedBox(height: 20),
          Text('No rides yet', style: AppTextStyles.headingM),
          const SizedBox(height: 8),
          Text(
            'Start your first ride to see it here.',
            style: AppTextStyles.labelL.copyWith(color: AppColors.dataTextDim),
          ),
        ],
      ),
    );
  }
}

class _DeleteBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.recording.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.delete_outline, color: AppColors.recording),
    );
  }
}
