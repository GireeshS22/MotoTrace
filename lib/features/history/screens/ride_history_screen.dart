import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../providers/ride_history_provider.dart';
import '../widgets/ride_card.dart';

/// Lists all completed ride sessions, newest first.
class RideHistoryScreen extends ConsumerWidget {
  const RideHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ridesAsync = ref.watch(rideHistoryProvider);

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
      ),
      body: ridesAsync.when(
        data: (rides) {
          // Filter to only completed rides (endedAt != null)
          final completed = rides.where((r) => !r.isActive).toList();

          if (completed.isEmpty) {
            return const _EmptyState();
          }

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
