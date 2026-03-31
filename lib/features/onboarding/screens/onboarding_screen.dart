import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../providers/onboarding_provider.dart';

/// Two-page onboarding flow shown on first launch.
/// The user must tap through both pages before reaching the home screen.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _complete() async {
    await markOnboardingComplete(ref);
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (i) => setState(() => _currentPage = i),
                children: const [
                  _WelcomePage(),
                  _DisclaimerPage(),
                ],
              ),
            ),

            // Dot indicator
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(2, (i) {
                  final active = i == _currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 20 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: active
                          ? AppColors.gaugeNormal
                          : AppColors.iconInactive,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  );
                }),
              ),
            ),

            // Action button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: _currentPage == 0
                    ? _OutlinedBtn(label: 'NEXT', onTap: _nextPage)
                    : _FilledBtn(
                        label: 'I UNDERSTAND, LET\'S RIDE',
                        onTap: _complete,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page 1: Welcome
// ---------------------------------------------------------------------------

class _WelcomePage extends StatelessWidget {
  const _WelcomePage();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.speed,
            size: 72,
            color: AppColors.gaugeNormal,
          ),
          const SizedBox(height: 24),
          Text(
            'DRIVEDATA',
            style: AppTextStyles.headingL.copyWith(
              fontSize: 28,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your motorcycle ride companion',
            style: AppTextStyles.labelL.copyWith(
              color: AppColors.dataTextDim,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          _FeatureRow(
            icon: Icons.map,
            text: 'Live GPS map with breadcrumb trail',
          ),
          const SizedBox(height: 16),
          _FeatureRow(
            icon: Icons.speed,
            text: 'Real-time speed, lean angle & G-force',
          ),
          const SizedBox(height: 16),
          _FeatureRow(
            icon: Icons.timer,
            text: 'KM splits with time deltas',
          ),
          const SizedBox(height: 16),
          _FeatureRow(
            icon: Icons.history,
            text: 'Full ride history stored on your phone',
          ),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.gaugeNormal),
        const SizedBox(width: 16),
        Expanded(
          child: Text(text, style: AppTextStyles.labelL),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Page 2: Safety Disclaimer
// ---------------------------------------------------------------------------

class _DisclaimerPage extends StatelessWidget {
  const _DisclaimerPage();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.caution.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.caution, width: 2),
            ),
            child: const Icon(
              Icons.security,
              size: 36,
              color: AppColors.caution,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'RIDE SAFE',
            style: AppTextStyles.headingL.copyWith(
              color: AppColors.caution,
              letterSpacing: 4,
            ),
          ),
          const SizedBox(height: 32),
          _DisclaimerItem(
            icon: Icons.sports_motorsports,
            text:
                'Always wear a helmet and adequate safety gear before every ride.',
          ),
          const SizedBox(height: 16),
          _DisclaimerItem(
            icon: Icons.phone_locked,
            text:
                'Do not interact with your phone while riding. Mount your device securely.',
          ),
          const SizedBox(height: 16),
          _DisclaimerItem(
            icon: Icons.info_outline,
            text:
                'This app is for informational purposes only. Ride within your limits and obey all traffic laws.',
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.divider),
            ),
            child: Text(
              'By proceeding, you acknowledge these safety guidelines.',
              style: AppTextStyles.labelM.copyWith(
                color: AppColors.dataTextDim,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class _DisclaimerItem extends StatelessWidget {
  const _DisclaimerItem({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.caution),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.labelL.copyWith(height: 1.5),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Button variants
// ---------------------------------------------------------------------------

class _OutlinedBtn extends StatelessWidget {
  const _OutlinedBtn({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.gaugeNormal),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(label, style: AppTextStyles.headingM),
      ),
    );
  }
}

class _FilledBtn extends StatelessWidget {
  const _FilledBtn({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.gaugeNormal,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTextStyles.headingM.copyWith(color: AppColors.background),
        ),
      ),
    );
  }
}
