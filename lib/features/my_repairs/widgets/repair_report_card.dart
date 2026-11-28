import 'dart:io';

import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/my_repairs/controller/my_repairs_controller.dart';
import 'package:fixmate_ai/features/my_repairs/model/repair_report.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class RepairReportCard extends ConsumerWidget {
  final RepairReport report;

  const RepairReportCard({super.key, required this.report});

  bool get _hasImage =>
      report.imagePath != null && File(report.imagePath!).existsSync();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImage(),
          Gap(12.w),
          Expanded(child: _buildDetails()),
          Gap(4.w),
          _buildDeleteButton(ref),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: _hasImage
          ? Image.file(
              File(report.imagePath!),
              width: 85.w,
              height: 85.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _imagePlaceholder(),
            )
          : _imagePlaceholder(),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      width: 85.w,
      height: 85.h,
      color: AppColors.scaffold,
      alignment: Alignment.center,
      child: Icon(
        Icons.build_outlined,
        color: AppColors.textSecondary,
        size: 28.r,
      ),
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          report.diagnosisTitle,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          maxLines: 2,
        ),
        Gap(4.h),
        AppText(
          report.diagnosisSubtitle,
          fontSize: 10,
          color: AppColors.textSecondary,
          maxLines: 2,
        ),
        Gap(8.h),
        Row(
          children: [
            Icon(Icons.verified_outlined, color: AppColors.agua, size: 14.r),
            Gap(4.w),
            AppText(
              '${report.confidence}% confidence',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.agua,
            ),
          ],
        ),
        Gap(6.h),
        Row(
          children: [
            Icon(
              Icons.calendar_today_outlined,
              color: AppColors.textSecondary,
              size: 12.r,
            ),
            Gap(5.w),
            AppText(
              _formattedDate,
              fontSize: 9,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDeleteButton(WidgetRef ref) {
    return InkWell(
      onTap: () async {
        await ref
            .read(myRepairsControllerProvider.notifier)
            .deleteRepair(report.id);
      },
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: 34.r,
        height: 34.r,
        decoration: BoxDecoration(
          color: Colors.redAccent.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(10.r),
        ),
        alignment: Alignment.center,
        child: Icon(
          Icons.delete_outline_rounded,
          color: Colors.redAccent,
          size: 18.r,
        ),
      ),
    );
  }

  String get _formattedDate {
    final date = report.createdAt;
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}
