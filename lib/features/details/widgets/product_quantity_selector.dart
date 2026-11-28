import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductQuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  const ProductQuantitySelector({
    super.key,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.card),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onDecrease,
            child: Icon(
              Icons.remove,
              size: 18.r,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(width: 18.w),
          AppText(
            '$quantity',
            fontSize: 13,
            color: AppColors.agua,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(width: 18.w),
          InkWell(
            onTap: onIncrease,
            child: Icon(Icons.add, size: 18.r, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
