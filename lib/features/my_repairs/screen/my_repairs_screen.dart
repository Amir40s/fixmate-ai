import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/my_repairs/controller/my_repairs_controller.dart';
import 'package:fixmate_ai/features/my_repairs/widgets/repair_report_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MyRepairsScreen extends ConsumerWidget {
  const MyRepairsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repairs = ref.watch(myRepairsStreamProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Repairs')),
      body: repairs.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.agua),
        ),
        error: (error, stack) => const Center(
          child: AppText(
            'Unable to load repairs.',
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: const AppText(
                  'No saved repairs yet.\nYour saved diagnoses will appear here.',
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(16.r),
            itemCount: items.length,
            separatorBuilder: (_, _) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final report = items[index];

              return InkWell(
                onTap: () => context.pushNamed(
                  RouteNames.diagnosisResult,
                  extra: report,
                ),
                borderRadius: BorderRadius.circular(16.r),
                child: RepairReportCard(report: report),
              );
            },
          );
        },
      ),
    );
  }
}
