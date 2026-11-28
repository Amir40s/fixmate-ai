import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailsBottomBar extends StatelessWidget {
  final VoidCallback onAddToCart;
  final bool isInStock;

  const ProductDetailsBottomBar({
    super.key,
    required this.onAddToCart,
    required this.isInStock,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
      color: AppColors.scaffold,
      child: AppButton(
        text: isInStock ? 'Add to Cart' : 'Out of Stock',
        onPressed: isInStock ? onAddToCart : null,
        height: 56.h,
        backgroundColor: AppColors.agua,
        foregroundColor: AppColors.scaffold,
      ),
    );
  }
}
