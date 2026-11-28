import 'package:fixmate_ai/core/widgets/app_button.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingBottomBar extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback onNextPressed;
  final VoidCallback onSkipPressed;

  const OnboardingBottomBar({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onNextPressed,
    required this.onSkipPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        AppButton(
          onPressed: onNextPressed,
          text: currentPage == totalPages - 1 ? 'Get Started' : 'Next',
        ),
        if (currentPage == 0) ...[
          SizedBox(height: 8.h),
          TextButton(
            onPressed: onSkipPressed,
            child: AppText(
              'Skip',
              fontSize: 18,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
