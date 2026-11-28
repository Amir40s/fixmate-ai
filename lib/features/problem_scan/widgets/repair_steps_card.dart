import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class RepairStepsCard extends StatelessWidget {
  final List<String> steps;

  const RepairStepsCard({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppText(
            'How to Fix',
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          Gap(12.h),
          ...List.generate(
            steps.length,
            (index) => _RepairStep(number: index + 1, text: steps[index]),
          ),
        ],
      ),
    );
  }
}

class _RepairStep extends StatelessWidget {
  final int number;
  final String text;

  const _RepairStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28.r,
            height: 28.r,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.agua,
              shape: BoxShape.circle,
            ),
            child: AppText(
              '$number',
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.scaffold,
            ),
          ),
          Gap(10.w),
          Expanded(
            child: AppText(
              text,
              fontSize: 12,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
