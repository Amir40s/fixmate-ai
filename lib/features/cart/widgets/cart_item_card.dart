import 'package:cached_network_image/cached_network_image.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/marketplace/models/marketplace_product.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class CartItemCard extends StatelessWidget {
  final MarketplaceProduct product;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  const CartItemCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: CachedNetworkImage(
              imageUrl: product.imageUrl,
              width: 62.w,
              height: 62.h,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 62.w,
                height: 62.h,
                color: colors.surfaceContainerHighest,
                child: const Icon(Icons.image_outlined),
              ),
              errorWidget: (context, url, error) => Container(
                width: 62.w,
                height: 62.h,
                color: colors.surfaceContainerHighest,
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            ),
          ),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  product.name,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                AppText(
                  product.subtitle,
                  fontSize: 9,
                  color: colors.onSurfaceVariant,
                ),
                Gap(5.h),
                AppText(
                  '\$${(double.tryParse(product.price) ?? 0.0).toStringAsFixed(2)}',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
          ),
          Gap(6.w),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: onRemove,
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 17.sp,
                  color: colors.onSurfaceVariant,
                ),
              ),
              Gap(12.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _QuantityButton(icon: Icons.remove, onTap: onDecrease),
                    SizedBox(
                      width: 22.w,
                      child: Center(
                        child: AppText(
                          '$quantity',
                          fontSize: 11,
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    _QuantityButton(icon: Icons.add, onTap: onIncrease),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, size: 13.sp),
    );
  }
}
