import 'package:fixmate_ai/features/home/widgets/home_categories.dart';
import 'package:fixmate_ai/features/home/widgets/home_header.dart';
import 'package:fixmate_ai/features/home/widgets/home_quick_actions.dart';
import 'package:fixmate_ai/features/home/widgets/scan_problem_card.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          height: 53.h,
          width: 148.w,
          child: Image.asset(Assets.images.fixmateOboardTopBanner.path),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              Gap(18.h),
              const ScanProblemCard(),
              Gap(16.h),
              const HomeQuickActions(),
              Gap(22.h),
              const HomeCategories(),
            ],
          ),
        ),
      ),
    );
  }
}
