import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/service/app_prefs.dart';
import 'package:fixmate_ai/features/onboard/controller/onboard_controller.dart';
import 'package:fixmate_ai/features/onboard/model/onboarding_model.dart';
import 'package:fixmate_ai/features/onboard/widgets/onboarding_bottom_bar.dart';
import 'package:fixmate_ai/features/onboard/widgets/onboarding_content.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;

  late final List<OnboardingModel> _pages = [
    OnboardingModel(
      title: 'Something Went',
      highlightedTitle: 'Wrong?',
      description: 'Take a photo or describe the problem and let FixMate help you understand it.',
      imagePath: Assets.images.onboard1.path,
    ),
    OnboardingModel(
      title: 'Understand the',
      highlightedTitle: 'Problem',
      description: 'FixMate AI analyzes what you show and explains possible causes in simple language.',
      imagePath: Assets.images.onboard2.path,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _nextPage(int currentPage) async {
    if (currentPage < _pages.length - 1) {
      await _pageController.animateToPage(
        currentPage + 1,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubic,
      );
      return;
    }

    await _completeOnboarding();
  }

  Future<void> _completeOnboarding() async {
    await ref.read(appPrefsProvider).setOnboardingComplete();
    if (!mounted) return;
    context.goNamed(RouteNames.home);
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = ref.watch(onboardingControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            children: [
              Gap(20.h),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _pages.length,
                  onPageChanged: (index) {
                    ref
                        .read(onboardingControllerProvider.notifier)
                        .setPage(index);
                  },
                  itemBuilder: (context, index) {
                    final page = _pages[index];

                    return OnboardingContent(
                      image: Image.asset(
                        page.imagePath,
                        fit: BoxFit.contain,
                        width: double.infinity,
                      ),
                      title: page.title,
                      highlightedTitle: page.highlightedTitle,
                      description: page.description,
                    );
                  },
                ),
              ),
              Gap(10.h),
              OnboardingBottomBar(
                currentPage: currentPage,
                totalPages: _pages.length,
                onNextPressed: () => _nextPage(currentPage),
                onSkipPressed: _completeOnboarding,
              ),
              Gap(12.h),
            ],
          ),
        ),
      ),
    );
  }
}
