import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_svg.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MarketAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int cartCount;
  final VoidCallback onCartTap;

  const MarketAppBar({
    super.key,
    required this.cartCount,
    required this.onCartTap,
  });

  @override
  Size get preferredSize => Size.fromHeight(90.h);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: SizedBox(
        height: 53.h,
        width: 148.w,
        child: Image.asset(Assets.images.fixmateOboardTopBanner.path),
      ),
      actionsPadding: EdgeInsets.only(right: 12.w),
      actions: [
        Padding(
          padding: EdgeInsets.only(right: 4.w),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: onCartTap,
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                icon: AppSvg(
                  asset: Assets.icons.cart,
                  width: 22.r,
                  height: 22.r,
                ),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: EdgeInsets.all(5.r),
                    decoration: const BoxDecoration(
                      color: AppColors.agua,
                      shape: BoxShape.circle,
                    ),
                    child: AppText(
                      '$cartCount',
                      fontSize: 9,
                      color: AppColors.scaffold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
