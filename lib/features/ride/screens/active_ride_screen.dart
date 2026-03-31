import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../home/screens/home_screen.dart';
import '../models/ride_state.dart';
import '../providers/ride_provider.dart';
import '../widgets/pause_overlay.dart';

/// Wraps the split-layout ride view (HomeScreen) with:
///   - Pause overlay when ride is paused
///   - Back-button guard while a ride is active
class ActiveRideScreen extends ConsumerWidget {
  const ActiveRideScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rideState = ref.watch(rideProvider);

    return PopScope(
      canPop: rideState.isIdle,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !rideState.isIdle) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Stop or pause the ride before leaving.'),
              duration: Duration(seconds: 2),
            ),
          );
        }
      },
      child: Stack(
        children: [
          // The split-layout dashboard (map + data + controls)
          const HomeScreen(),

          // Pause overlay — visible only when ride is paused
          if (rideState.status == RideStatus.paused)
            const PauseOverlay(),
        ],
      ),
    );
  }
}
