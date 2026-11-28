import 'dart:async';
import 'dart:io';

import 'package:fixmate_ai/core/enums/problem_category.dart';
import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/service/toast_service.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_button.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/problem_scan/controller/problem_scan_controller.dart';
import 'package:fixmate_ai/features/recent/controller/recent_controller.dart';
import 'package:fixmate_ai/features/recent/model/recent_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class DescribeProblemScreen extends ConsumerWidget {
  final ProblemCategory category;

  const DescribeProblemScreen({super.key, required this.category});

  Future<void> _pickImage(WidgetRef ref) async {
    final result = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (result == null) return;
    ref
        .read(problemScanControllerProvider.notifier)
        .setImage(File(result.path));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(problemScanControllerProvider);
    ref.listen<ProblemScanState>(problemScanControllerProvider, (
      previous,
      next,
    ) {
      if (next.error != null && previous?.error != next.error) {
        ToastService.error(context, message: next.error!);
      }

      if (previous?.diagnosisResult == null && next.diagnosisResult != null) {
        final result = next.diagnosisResult!;
        unawaited(
          ref
              .read(recentControllerProvider.notifier)
              .addItem(
                RecentItem(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: result.diagnosisTitle,
                  subtitle: result.diagnosisSubtitle,
                  imageUrl: '',
                  date: DateTime.now().toString().split(' ').first,
                  status: 'Completed',
                  category: category.name,
                ),
              ),
        );

        unawaited(context.pushNamed(RouteNames.diagnosisResult));
      }
    });
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AppColors.textPrimary,
            ),
          ),
          title: const AppText(
            'Describe the Problem',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText(
                  'Add a short description so AI can give\nmore accurate diagnosis',
                  fontSize: 11,
                  color: AppColors.textSecondary,
                  textAlign: TextAlign.center,
                ),
                Gap(24.h),
                InkWell(
                  borderRadius: BorderRadius.circular(16.r),
                  onTap: state.isDiagnosing ? null : () => _pickImage(ref),
                  child: Container(
                    height: 120.h,
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Row(
                      children: [
                        if (state.image != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.file(
                              state.image!,
                              width: 105.w,
                              height: 100.h,
                              fit: BoxFit.cover,
                            ),
                          )
                        else
                          Container(
                            width: 105.w,
                            height: 100.h,
                            decoration: BoxDecoration(
                              color: AppColors.scaffold,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              Icons.image_outlined,
                              size: 32.r,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        Gap(12.w),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.camera_alt_rounded,
                                size: 24.r,
                                color: AppColors.textPrimary,
                              ),
                              Gap(8.h),
                              const AppText(
                                'Add Image',
                                fontSize: 12,
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Gap(16.h),
                Container(
                  padding: EdgeInsets.all(14.r),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppText(
                        "What's the issue?",
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                      Gap(8.h),
                      TextField(
                        onChanged: ref
                            .read(problemScanControllerProvider.notifier)
                            .setDescription,
                        maxLines: 6,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12.sp,
                        ),
                        decoration: InputDecoration(
                          hintText:
                              'e.g. AC is leaking water, making noise, etc.',
                          hintStyle: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 11.sp,
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                ),
                Gap(24.h),
                AppButton(
                  text: 'Get AI Diagnosis',
                  isLoading: state.isDiagnosing,
                  onPressed: state.isDiagnosing
                      ? null
                      : () {
                          unawaited(
                            ref
                                .read(problemScanControllerProvider.notifier)
                                .diagnose(),
                          );
                        },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
