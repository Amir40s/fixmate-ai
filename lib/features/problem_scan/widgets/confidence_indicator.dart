import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ConfidenceIndicator extends StatelessWidget {
  final int value;

  const ConfidenceIndicator({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58.r,
      height: 58.r,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: value.clamp(0, 100) / 100,
            strokeWidth: 3.r,
            backgroundColor: AppColors.scaffold,
            color: AppColors.success,
          ),
          AppText(
            '$value%',
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ],
      ),
    );
  }
}
