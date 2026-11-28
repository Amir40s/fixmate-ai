import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class RecentFilter extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const RecentFilter({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  static const filters = ['All', 'Completed', 'In Progress'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: filters.map((filter) {
        final isSelected = selected == filter;

        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(filter),
            child: Container(
              margin: EdgeInsets.only(right: 8.w),
              padding: EdgeInsets.symmetric(vertical: 10.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.agua : AppColors.card,
                borderRadius: BorderRadius.circular(12.r),
              ),
              alignment: Alignment.center,
              child: AppText(
                filter,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? AppColors.scaffold
                    : AppColors.textSecondary,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
