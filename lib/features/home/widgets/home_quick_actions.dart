import 'package:fixmate_ai/core/enums/problem_category.dart';
import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_svg.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _QuickActionItem(
            icon: Assets.icons.discribeProblem,
            label: 'Describe\nProblem',
            iconColor: AppColors.purple,
            onTap: () => context.pushNamed(
              RouteNames.scanProblem,
              extra: ProblemCategory.general,
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: _QuickActionItem(
            icon: Assets.icons.saved,
            label: 'Saved\nRepairs',
            iconColor: AppColors.orange,
            onTap: () => context.pushNamed(RouteNames.myRepairs),
          ),
        ),
      ],
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  final String icon;
  final String label;
  final Color iconColor;
  final VoidCallback onTap;

  const _QuickActionItem({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        height: 88.h,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.borderColor, width: 0.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppSvg(asset: icon, width: 24.r, height: 24.r, color: iconColor),
            Gap(6.h),
            AppText(
              label,
              textAlign: TextAlign.center,
              fontSize: 14,
              height: 1.2,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
