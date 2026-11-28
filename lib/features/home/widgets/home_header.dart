import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText(
                'Find. Understand.',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              Gap(3.h),
              const AppText(
                'Fix with AI.',
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.agua,
              ),
              Gap(7.h),
              const AppText(
                'Scan a problem, get the cause,\nand follow step-by-step\nsolution',
                fontSize: 14,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
        SizedBox(
          width: 120.w,
          height: 126.h,
          child: Image.asset(Assets.images.fixRobo.path, fit: BoxFit.contain),
        ),
      ],
    );
  }
}
