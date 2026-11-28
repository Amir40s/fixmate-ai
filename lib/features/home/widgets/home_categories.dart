import 'package:fixmate_ai/core/enums/problem_category.dart';
import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/home/widgets/home_category_item.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeCategories extends StatelessWidget {
  const HomeCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      _CategoryData(
        'Home',
        Assets.icons.homeProblem,
        AppColors.agua,
        ProblemCategory.home,
      ),
      _CategoryData(
        'Phone',
        Assets.icons.phone,
        AppColors.purple,
        ProblemCategory.phone,
      ),
      _CategoryData(
        'Cars',
        Assets.icons.car,
        AppColors.orange,
        ProblemCategory.cars,
      ),
      _CategoryData(
        'Computer',
        Assets.icons.computer,
        AppColors.skyBlue,
        ProblemCategory.computer,
      ),
      _CategoryData(
        'DIY',
        Assets.icons.tools,
        AppColors.orange,
        ProblemCategory.diy,
      ),
      _CategoryData(
        'Document',
        Assets.icons.document,
        AppColors.skyBlue,
        ProblemCategory.document,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppText(
          'Categories',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        Gap(12.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 8.w,
            mainAxisSpacing: 10.h,
            mainAxisExtent: 76.h,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            return HomeCategoryItem(
              icon: category.icon,
              label: category.label,
              iconColor: category.color,
              onTap: () => context.pushNamed(
                RouteNames.scanProblem,
                extra: category.category,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _CategoryData {
  final String label;
  final String icon;
  final Color color;
  final ProblemCategory category;

  const _CategoryData(this.label, this.icon, this.color, this.category);
}
