import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/providers/onboarding_provider.dart';
import 'features/onboarding/screens/onboarding_screen.dart';
import 'features/home/screens/home_hub_screen.dart';
import 'features/ride/screens/active_ride_screen.dart';
import 'features/dashboard/screens/dashboard_screen.dart';
import 'features/history/screens/ride_history_screen.dart';
import 'features/history/screens/ride_detail_screen.dart';
import 'features/settings/screens/settings_screen.dart';
import 'features/tags/screens/tag_stats_screen.dart';

class DriveDataApp extends ConsumerStatefulWidget {
  const DriveDataApp({super.key, required this.onboardingCompleted});

  /// Seeded from SharedPreferences before runApp.
  final bool onboardingCompleted;

  @override
  ConsumerState<DriveDataApp> createState() => _DriveDataAppState();
}

class _DriveDataAppState extends ConsumerState<DriveDataApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();

    _router = GoRouter(
      initialLocation:
          widget.onboardingCompleted ? '/home' : '/onboarding',
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (_, __) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/home',
          builder: (_, __) => const HomeHubScreen(),
        ),
        GoRoute(
          path: '/ride',
          builder: (_, __) => const ActiveRideScreen(),
          routes: [
            GoRoute(
              path: 'dashboard',
              builder: (_, __) => const DashboardScreen(),
            ),
          ],
        ),
        GoRoute(
          path: '/history',
          builder: (_, __) => const RideHistoryScreen(),
          routes: [
            GoRoute(
              path: ':id',
              builder: (_, state) => RideDetailScreen(
                sessionId: state.pathParameters['id']!,
              ),
            ),
          ],
        ),
        GoRoute(
          path: '/settings',
          builder: (_, __) => const SettingsScreen(),
        ),
        GoRoute(
          path: '/tags/:name',
          builder: (_, state) => TagStatsScreen(
            tag: state.pathParameters['name']!,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'DriveData',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: _router,
    );
  }
}
