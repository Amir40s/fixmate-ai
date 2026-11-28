import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_svg.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppBottomNavBar extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppBottomNavBar({super.key, required this.navigationShell});

  static final _items = [
    _NavItem(icon: Assets.icons.home, label: 'Home'),
    _NavItem(icon: Assets.icons.market, label: 'Market'),
    _NavItem(icon: Assets.icons.recent, label: 'Recent'),
    _NavItem(icon: Assets.icons.setting, label: 'Setting'),
  ];

  @override
  Widget build(BuildContext context) {
    const backgroundColor = AppColors.scaffold;
    const activeColor = AppColors.agua;
    const inactiveColor = AppColors.textSecondary;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35.r),
          topRight: Radius.circular(35.r),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 20.r,
            spreadRadius: 2.r,
            offset: Offset(0, -6.h),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: List.generate(_items.length, (index) {
              final isSelected = navigationShell.currentIndex == index;
              final item = _items[index];

              return Expanded(
                child: InkWell(
                  onTap: () => navigationShell.goBranch(
                    index,
                    initialLocation: index == navigationShell.currentIndex,
                  ),
                  borderRadius: BorderRadius.circular(20.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppSvg(
                          asset: item.icon,
                          width: 28.r,
                          height: 28.r,
                          color: isSelected ? activeColor : inactiveColor,
                        ),
                        Gap(8.h),
                        Text(
                          item.label,
                          style: TextStyle(
                            color: isSelected ? activeColor : inactiveColor,
                            fontSize: 15.sp,
                            fontWeight: isSelected
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final String icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}
