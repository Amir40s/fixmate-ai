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

class ScanProblemCard extends StatelessWidget {
  const ScanProblemCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(
        RouteNames.scanProblem,
        extra: ProblemCategory.general,
      ),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.primaryButton,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            AppSvg(
              asset: Assets.icons.scanProblem,
              width: 30.r,
              height: 30.r,
              color: Colors.white,
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText(
                    'Scan a Problem',
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  Gap(3.h),
                  AppText(
                    'Take a photo and let AI diagnose it',
                    color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 10,
                  ),
                ],
              ),
            ),
            AppSvg(width: 28.w, height: 28.h, asset: Assets.icons.goNext),
          ],
        ),
      ),
    );
  }
}
