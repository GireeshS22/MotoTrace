import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the user has already completed the onboarding flow this session.
/// Intentionally NOT persisted — the safety screen must show on every launch.
final onboardingCompletedProvider = StateProvider<bool>((ref) => false);

/// Marks onboarding as complete for the current session only.
Future<void> markOnboardingComplete(WidgetRef ref) async {
  ref.read(onboardingCompletedProvider.notifier).state = true;
}
