import 'dart:async';
import 'dart:io';

import 'package:fixmate_ai/core/enums/problem_category.dart';
import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/problem_scan/controller/problem_scan_controller.dart';
import 'package:fixmate_ai/features/problem_scan/model/problem_scan.dart';
import 'package:fixmate_ai/features/problem_scan/widgets/recent_scan_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ScanProblemScreen extends ConsumerWidget {
  final ProblemCategory category;

  const ScanProblemScreen({super.key, required this.category});

  Future<void> _pickImage(
    WidgetRef ref,
    BuildContext context,
    ImageSource source,
  ) async {
    final picker = ImagePicker();
    final result = await picker.pickImage(source: source);
    if (result == null) return;

    final controller = ref.read(problemScanControllerProvider.notifier);
    controller.setCategory(category);
    controller.setImage(File(result.path));
    if (!context.mounted) return;
    unawaited(context.pushNamed(RouteNames.describeProblem, extra: category));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentScans = [
      const ProblemScan(
        id: '1',
        title: 'AC Water Leaking',
        subtitle: 'Diagnosed 2 hours ago',
        imageUrl:
            'https://images.unsplash.com/photo-1631545806609-9c3b9c3b6a1d',
        diagnosis: '',
        date: '2 hours ago',
      ),
      const ProblemScan(
        id: '2',
        title: 'Laptop Not Turning On',
        subtitle: 'Diagnosed Yesterday',
        imageUrl:
            'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed',
        diagnosis: '',
        date: 'Yesterday',
      ),
      const ProblemScan(
        id: '3',
        title: 'Washing Machine Noise',
        subtitle: 'Diagnosed 2 days ago',
        imageUrl:
            'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1',
        diagnosis: '',
        date: '2 days ago',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.textPrimary,
          ),
        ),
        title: const AppText(
          'Scan a Problem',
          fontSize: 16,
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
              _CameraCard(
                onTap: () => _pickImage(ref, context, ImageSource.camera),
              ),
              Gap(14.h),
              Row(
                children: [
                  Expanded(
                    child: _ActionTile(
                      icon: Icons.photo_library_outlined,
                      title: 'Choose from Gallery',
                      onTap: () =>
                          _pickImage(ref, context, ImageSource.gallery),
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: _ActionTile(
                      icon: Icons.add_box_outlined,
                      title: 'Describe the Problem',
                      onTap: () {
                        ref
                            .read(problemScanControllerProvider.notifier)
                            .setCategory(category);

                        unawaited(
                          context.pushNamed(
                            RouteNames.describeProblem,
                            extra: category,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              Gap(24.h),
              Row(
                children: [
                  const AppText(
                    'Recent Scans',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: const AppText(
                      'See All',
                      fontSize: 11,
                      color: AppColors.agua,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Gap(12.h),
              ...recentScans.map(
                (scan) => Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: RecentScanCard(scan: scan),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CameraCard extends StatelessWidget {
  final VoidCallback onTap;

  const _CameraCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 220.h,
        width: double.infinity,
        padding: EdgeInsets.all(18.r),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: CustomPaint(
          painter: const _CornerPainter(color: AppColors.textSecondary),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.camera_alt_rounded,
                size: 48.r,
                color: AppColors.textPrimary,
              ),
              Gap(10.h),
              const AppText(
                'Take a Photo',
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              Gap(4.h),
              const AppText(
                'Capture the issue for instant AI diagnosis',
                fontSize: 10,
                color: AppColors.textSecondary,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 64.h,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20.r, color: AppColors.textPrimary),
            Gap(5.h),
            AppText(title, fontSize: 10, color: AppColors.textPrimary),
          ],
        ),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;

  const _CornerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const length = 22.0;
    const padding = 2.0;

    canvas.drawLine(
      const Offset(padding, padding),
      const Offset(padding + length, padding),
      paint,
    );
    canvas.drawLine(
      const Offset(padding, padding),
      const Offset(padding, padding + length),
      paint,
    );

    canvas.drawLine(
      Offset(size.width - padding, padding),
      Offset(size.width - padding - length, padding),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - padding, padding),
      Offset(size.width - padding, padding + length),
      paint,
    );

    canvas.drawLine(
      Offset(padding, size.height - padding),
      Offset(padding + length, size.height - padding),
      paint,
    );
    canvas.drawLine(
      Offset(padding, size.height - padding),
      Offset(padding, size.height - padding - length),
      paint,
    );

    canvas.drawLine(
      Offset(size.width - padding, size.height - padding),
      Offset(size.width - padding - length, size.height - padding),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - padding, size.height - padding),
      Offset(size.width - padding, size.height - padding - length),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _CornerPainter oldDelegate) =>
      oldDelegate.color != color;
}
