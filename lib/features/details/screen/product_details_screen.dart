import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/details/controller/product_details_controller.dart';
import 'package:fixmate_ai/features/details/widgets/product_details_bottom_bar.dart';
import 'package:fixmate_ai/features/details/widgets/product_image_gallery.dart';
import 'package:fixmate_ai/features/details/widgets/product_quantity_selector.dart';
import 'package:fixmate_ai/features/marketplace/controller/marketplace_controller.dart';
import 'package:fixmate_ai/features/marketplace/data/marketplace_dummy_data.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  final String id;

  const ProductDetailsScreen({super.key, required this.id});

  @override
  ConsumerState<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  int _currentImage = 0;

  @override
  Widget build(BuildContext context) {
    final product = MarketplaceData.products.cast<dynamic>().firstWhere(
      (product) => product.id == widget.id,
      orElse: () => null,
    );

    if (product == null) {
      return const Scaffold(
        backgroundColor: AppColors.scaffold,
        body: Center(
          child: AppText('Product not found', color: AppColors.textSecondary),
        ),
      );
    }

    final detailsState = ref.watch(productDetailsControllerProvider);
    final detailsController = ref.read(
      productDetailsControllerProvider.notifier,
    );

    final images = product.galleryImages;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.scaffold,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.textPrimary,
          ),
        ),
        title: const AppText(
          'Product Details',
          fontSize: 16,
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImageGallery(
              images: images,
              currentIndex: _currentImage,
              onChanged: (index) {
                setState(() => _currentImage = index);
              },
            ),
            Gap(22.h),
            AppText(
              product.name,
              fontSize: 20,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            Gap(5.h),
            AppText(
              product.subtitle,
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
            Gap(20.h),
            const Divider(color: AppColors.card, height: 1),
            Gap(18.h),
            Row(
              children: [
                AppText(
                  product.price,
                  fontSize: 22,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
                if (product.oldPrice != null) ...[
                  Gap(10.w),
                  AppText(
                    product.oldPrice!,
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ],
                const Spacer(),
                AppText(
                  product.inStock ? 'In Stock' : 'Out of Stock',
                  fontSize: 12,
                  color: product.inStock ? AppColors.agua : AppColors.error,
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
            Gap(20.h),
            Row(
              children: [
                const AppText(
                  'Quantity',
                  fontSize: 13,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
                const Spacer(),
                ProductQuantitySelector(
                  quantity: detailsState.quantity,
                  onDecrease: detailsController.decrease,
                  onIncrease: detailsController.increase,
                ),
              ],
            ),
            Gap(18.h),
            const Divider(color: AppColors.card, height: 1),
            Gap(18.h),
            const AppText(
              'Product Details',
              fontSize: 14,
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            Gap(10.h),
            AppText(
              product.description.isNotEmpty
                  ? product.description
                  : product.subtitle,
              fontSize: 12,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
            Gap(30.h),
          ],
        ),
      ),
      bottomNavigationBar: ProductDetailsBottomBar(
        isInStock: product.inStock,
        onAddToCart: () {
          final cartController = ref.read(
            marketplaceControllerProvider.notifier,
          );

          for (var i = 0; i < detailsState.quantity; i++) {
            cartController.addToCart(product.id);
          }

          detailsController.reset();
        },
      ),
    );
  }
}
