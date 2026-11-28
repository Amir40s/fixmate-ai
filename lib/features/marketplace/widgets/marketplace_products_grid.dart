import 'package:fixmate_ai/core/routes/app_routes.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/marketplace/models/marketplace_product.dart';
import 'package:fixmate_ai/features/marketplace/widgets/marketplace_product_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MarketplaceProductsGrid extends StatelessWidget {
  final List<MarketplaceProduct> products;
  final bool Function(String) isInCart;
  final ValueChanged<String> onCartTap;

  const MarketplaceProductsGrid({
    super.key,
    required this.products,
    required this.isInCart,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.search_off_rounded,
                size: 40.r,
                color: AppColors.textSecondary,
              ),
              Gap(12.h),
              const AppText(
                'No products found',
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        mainAxisExtent: 180.h,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return InkWell(
          onTap: () => context.pushNamed(
            RouteNames.productDetails,
            pathParameters: {'id': product.id},
          ),
          child: MarketplaceProductCard(
            product: product,
            isInCart: isInCart(product.id),
            onCartTap: () => onCartTap(product.id),
          ),
        );
      },
    );
  }
}
