import 'package:cached_network_image/cached_network_image.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_svg.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/marketplace/models/marketplace_product.dart';
import 'package:fixmate_ai/gen/assets.gen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class MarketplaceProductCard extends StatelessWidget {
  final MarketplaceProduct product;
  final bool isInCart;
  final VoidCallback onCartTap;

  const MarketplaceProductCard({
    super.key,
    required this.product,
    required this.isInCart,
    required this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: CachedNetworkImage(
                imageUrl: product.imageUrl,
                fit: BoxFit.contain,
                placeholder: (context, url) => Center(
                  child: SizedBox(
                    width: 22.r,
                    height: 22.r,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.agua,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(
                  Icons.image_not_supported_outlined,
                  size: 30.r,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          Gap(8.h),
          AppText(
            product.name,
            fontSize: 12,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Gap(3.h),
          AppText(
            product.subtitle,
            fontSize: 9,
            color: AppColors.textSecondary,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Gap(6.h),
          Row(
            children: [
              Expanded(
                child: AppText(
                  product.price,
                  fontSize: 13,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              InkWell(
                onTap: onCartTap,
                borderRadius: BorderRadius.circular(10.r),
                child: Padding(
                  padding: EdgeInsets.all(4.r),
                  child: isInCart
                      ? Icon(
                          Icons.check_circle_rounded,
                          size: 19.r,
                          color: AppColors.agua,
                        )
                      : AppSvg(
                          asset: Assets.icons.cart,
                          width: 19.r,
                          height: 19.r,
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
