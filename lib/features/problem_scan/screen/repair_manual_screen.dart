import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class RepairManualScreen extends StatelessWidget {
  final String markdown;

  const RepairManualScreen({super.key, required this.markdown});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Repair Manual')),
      body: SafeArea(
        child: Markdown(
          data: markdown,
          padding: EdgeInsets.all(16.r),
          selectable: true,
          shrinkWrap: true,
          styleSheet: MarkdownStyleSheet(
            p: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.sp,
              height: 1.6,
            ),
            h1: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22.sp,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
            h2: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
            h3: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
            h4: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
            ),
            h5: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
            ),
            h6: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
            strong: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            em: const TextStyle(
              color: AppColors.textPrimary,
              fontStyle: FontStyle.italic,
            ),
            a: const TextStyle(
              color: AppColors.primary,
              decoration: TextDecoration.underline,
            ),
            listBullet: TextStyle(color: AppColors.purple, fontSize: 12.sp),
            blockquote: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.sp,
              height: 1.6,
            ),
            blockquoteDecoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(8.r),
              border: Border(
                left: BorderSide(color: AppColors.primary, width: 3.w),
              ),
            ),
            blockquotePadding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            code: TextStyle(
              color: AppColors.primary,
              fontSize: 11.sp,
              backgroundColor: AppColors.card,
              fontFamily: 'monospace',
            ),
            codeblockDecoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(10.r),
            ),
            codeblockPadding: EdgeInsets.all(12.r),
            horizontalRuleDecoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.textSecondary.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
            ),
            tableHead: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            tableBody: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11.sp,
            ),
            tableBorder: TableBorder.all(
              color: AppColors.textSecondary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            tableCellsPadding: EdgeInsets.all(8.r),
            tableColumnWidth: const FlexColumnWidth(),
          ),
        ),
      ),
    );
  }
}
