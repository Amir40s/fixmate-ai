import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class MarketplaceSearch extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final VoidCallback? onScanTap;

  const MarketplaceSearch({super.key, required this.onChanged, this.onScanTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            size: 22.r,
            color: AppColors.textSecondary,
          ),
          Gap(10.w),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              style: TextStyle(color: AppColors.textPrimary, fontSize: 12.sp),
              cursorColor: AppColors.agua,
              decoration: InputDecoration(
                hintText: 'Search parts, tools, accessories...',
                hintStyle: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11.sp,
                ),
                filled: false,
                fillColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          InkWell(
            onTap: onScanTap,
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsets.all(4.r),
              child: Icon(
                Icons.qr_code_scanner_rounded,
                color: AppColors.agua,
                size: 22.r,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
