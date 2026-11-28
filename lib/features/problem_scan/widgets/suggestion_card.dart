import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/problem_scan/widgets/confidence_indicator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class SuggestionCard extends StatelessWidget {
  final String suggestion;
  final int confidence;

  const SuggestionCard({
    super.key,
    required this.suggestion,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText(
                  'Our AI Suggestion',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.agua,
                ),
                Gap(6.h),
                AppText(
                  suggestion,
                  fontSize: 12,
                  color: AppColors.textSecondary,
                  height: 1.4,
                  maxLines: 10,
                ),
              ],
            ),
          ),
          Gap(12.w),
          ConfidenceIndicator(value: confidence),
        ],
      ),
    );
  }
}
