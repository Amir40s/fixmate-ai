import 'package:cached_network_image/cached_network_image.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/recent/model/recent_item.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class RecentItemCard extends StatelessWidget {
  final RecentItem item;
  final VoidCallback onTap;

  const RecentItemCard({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final completed = item.status == 'Completed';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.textSecondary.withValues(alpha: 0.08),
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: SizedBox(
                width: 90.w,
                height: 100.h,
                child: item.imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: item.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => _imagePlaceholder(),
                        errorWidget: (context, url, error) =>
                            _imagePlaceholder(),
                      )
                    : _imagePlaceholder(),
              ),
            ),
            Gap(14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 9.w,
                      vertical: 5.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.textSecondary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: AppText(
                      item.category,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Gap(8.h),
                  AppText(
                    item.title,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Gap(5.h),
                  AppText(
                    item.subtitle,
                    fontSize: 10,
                    color: AppColors.textSecondary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Gap(10.h),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_rounded,
                        size: 11.r,
                        color: AppColors.textSecondary,
                      ),
                      Gap(5.w),
                      Expanded(
                        child: AppText(
                          item.date,
                          fontSize: 9,
                          color: AppColors.textSecondary,
                          maxLines: 1,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: completed
                              ? Colors.green.withValues(alpha: 0.10)
                              : Colors.orange.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 5.r,
                              height: 5.r,
                              decoration: BoxDecoration(
                                color: completed ? Colors.green : Colors.orange,
                                shape: BoxShape.circle,
                              ),
                            ),
                            Gap(5.w),
                            AppText(
                              item.status,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: completed ? Colors.green : Colors.orange,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Gap(8.w),
            Container(
              width: 30.r,
              height: 30.r,
              decoration: const BoxDecoration(
                color: AppColors.scaffold,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12.r,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: AppColors.scaffold,
      alignment: Alignment.center,
      child: Icon(
        Icons.build_circle_outlined,
        color: AppColors.textSecondary.withValues(alpha: 0.6),
        size: 30.r,
      ),
    );
  }
}
