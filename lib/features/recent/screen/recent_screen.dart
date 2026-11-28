import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/recent/controller/recent_controller.dart';
import 'package:fixmate_ai/features/recent/widget/recent_filter.dart';
import 'package:fixmate_ai/features/recent/widget/recent_item_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class RecentScreen extends ConsumerWidget {
  const RecentScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recentControllerProvider);
    final controller = ref.read(recentControllerProvider.notifier);
    final items = controller.filteredItems;

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText(
                  'Recent',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
                Gap(18.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.search_rounded,
                        color: AppColors.textSecondary,
                        size: 20.r,
                      ),
                      Gap(10.w),
                      Expanded(
                        child: TextField(
                          onChanged: controller.search,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 12.sp,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Search your repairs...',
                            hintStyle: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11.sp,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(16.h),
                RecentFilter(
                  selected: state.selectedFilter,
                  onChanged: controller.changeFilter,
                ),
                Gap(18.h),
                Expanded(
                  child: items.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.history_rounded,
                                size: 45.r,
                                color: AppColors.textSecondary,
                              ),
                              Gap(12.h),
                              const AppText(
                                'No recent repairs found',
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ],
                          ),
                        )
                      : ListView.separated(
                          itemCount: items.length,
                          separatorBuilder: (context, index) => Gap(12.h),
                          itemBuilder: (context, index) {
                            final item = items[index];

                            return RecentItemCard(
                              item: item,
                              onTap: () {
                                // Connect to saved diagnosis details.
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
