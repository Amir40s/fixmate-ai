import 'package:cached_network_image/cached_network_image.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/problem_scan/model/problem_scan.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class RecentScanCard extends StatelessWidget {
  final ProblemScan scan;

  const RecentScanCard({super.key, required this.scan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: CachedNetworkImage(
              imageUrl: scan.imageUrl,
              width: 56.w,
              height: 56.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 56.w,
                height: 56.h,
                color: AppColors.scaffold,
              ),
              errorWidget: (context, url, error) => Container(
                width: 56.w,
                height: 56.h,
                color: AppColors.scaffold,
                child: Icon(
                  Icons.image_outlined,
                  color: AppColors.textSecondary,
                  size: 22.r,
                ),
              ),
            ),
          ),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  scan.title,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Gap(4.h),
                AppText(
                  scan.subtitle,
                  fontSize: 9,
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textSecondary,
            size: 22.r,
          ),
        ],
      ),
    );
  }
}
