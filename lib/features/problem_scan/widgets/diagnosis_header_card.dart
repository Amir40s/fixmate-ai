import 'dart:io';

import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class DiagnosisHeaderCard extends StatelessWidget {
  final File? image;
  final String title;
  final String subtitle;

  const DiagnosisHeaderCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: image != null
                ? Image.file(
                    image!,
                    width: 100.w,
                    height: 100.h,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 100.w,
                    height: 100.h,
                    color: AppColors.scaffold,
                    child: Icon(
                      Icons.build_outlined,
                      color: AppColors.textSecondary,
                      size: 30.r,
                    ),
                  ),
          ),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: const AppText(
                    'Diagnosis Complete',
                    fontSize: 9,
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(8.h),
                AppText(
                  title,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  maxLines: 3,
                ),
                Gap(4.h),
                AppText(
                  subtitle,
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
