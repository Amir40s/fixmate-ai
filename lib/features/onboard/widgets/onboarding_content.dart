import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingContent extends StatelessWidget {
  final Widget image;
  final String title;
  final String highlightedTitle;
  final String description;

  const OnboardingContent({
    super.key,
    required this.image,
    required this.title,
    required this.highlightedTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      children: [
        Expanded(flex: 6, child: Center(child: image)),
        SizedBox(height: 16.h),
        Expanded(
          flex: 4,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: '$title\n'),
                      TextSpan(
                        text: highlightedTitle,
                        style: TextStyle(color: colors.primary),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                SizedBox(height: 12.h),
                AppText(
                  description,
                  fontSize: 16,
                  color: colors.onSurfaceVariant,
                  textAlign: TextAlign.center,
                  height: 1.5,
                  maxLines: 4,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
