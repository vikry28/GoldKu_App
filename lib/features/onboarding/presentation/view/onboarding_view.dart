import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../viewmodels/onboarding_viewmodel.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../widgets/onboarding_top_bar.dart';
import '../widgets/onboarding_bottom_area.dart';
import '../widgets/onboarding_page.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingContent {
  final String title;
  final String description;
  final String image;

  OnboardingContent({
    required this.title,
    required this.description,
    required this.image,
  });
}

class OnboardingView extends ConsumerStatefulWidget {
  const OnboardingView({super.key});

  @override
  ConsumerState<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends ConsumerState<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    await ref.read(onboardingViewModelProvider.notifier).completeOnboarding();
    if (mounted) {
      final authState = ref.read(authViewModelProvider);
      final user = authState.value;

      if (user == null) {
        context.go('/login');
      } else {
        context.go('/');
      }
    }
  }

  void _nextPage(int count) {
    if (_currentIndex < count - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _skip() {
    _completeOnboarding();
  }

  List<OnboardingContent> _getOnboardingContents(AppLocalizations l10n) {
    return [
      OnboardingContent(
        title: l10n.onboarding1Title,
        description: l10n.onboarding1Desc,
        image: AppAssets.onboarding1,
      ),
      OnboardingContent(
        title: l10n.onboarding2Title,
        description: l10n.onboarding2Desc,
        image: AppAssets.onboarding2,
      ),
      OnboardingContent(
        title: l10n.onboarding3Title,
        description: l10n.onboarding3Desc,
        image: AppAssets.onboarding3,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final contents = _getOnboardingContents(l10n);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Opacity(
              opacity: isDark ? 0.2 : 0.4,
              child: Image.asset(AppAssets.cardBackground, fit: BoxFit.cover),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                OnboardingTopBar(onSkip: _skip),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: contents.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final item = contents[index];
                      return OnboardingPage(
                        title: item.title,
                        description: item.description,
                        image: item.image,
                      );
                    },
                  ),
                ),
                OnboardingBottomArea(
                  pageController: _pageController,
                  count: contents.length,
                  currentIndex: _currentIndex,
                  onNext: () => _nextPage(contents.length),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
