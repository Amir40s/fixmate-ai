import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class MarketplaceHeader extends StatelessWidget {
  const MarketplaceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText(
                'Marketplace',
                fontSize: 20,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
              Gap(4.h),
              const AppText(
                'Genuine parts, tools and\naccessories for your appliance',
                fontSize: 11,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ],
          ),
        ),
        Image.asset(
          Assets.images.toolBox.path,
          width: 75.w,
          height: 75.h,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.handyman_outlined,
            size: 55.r,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
