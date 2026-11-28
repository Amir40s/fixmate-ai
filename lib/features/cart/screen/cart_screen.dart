import 'package:fixmate_ai/core/widgets/app_button.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/cart/widgets/cart_item_card.dart';
import 'package:fixmate_ai/features/cart/widgets/cart_order_summary.dart';
import 'package:fixmate_ai/features/marketplace/controller/marketplace_controller.dart';
import 'package:fixmate_ai/features/marketplace/data/marketplace_dummy_data.dart';
import 'package:fixmate_ai/features/marketplace/models/marketplace_product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  static const double shippingCost = 4.99;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(marketplaceControllerProvider);
    final controller = ref.read(marketplaceControllerProvider.notifier);

    final cartProducts = <MarketplaceProduct>[];

    for (final product in MarketplaceData.products) {
      final quantity = state.cartItems.where((id) => id == product.id).length;
      if (quantity > 0) cartProducts.add(product);
    }

    final subtotal = cartProducts.fold<double>(0, (total, product) {
      final quantity = state.cartItems.where((id) => id == product.id).length;
      final price =
          double.tryParse(product.price.replaceAll(RegExp(r'[^0-9.]'), '')) ??
          0;

      return total + (price * quantity);
    });
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back_rounded, size: 22.sp),
        ),
        centerTitle: true,
        title: const AppText(
          'My Cart',
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: cartProducts.isEmpty
          ? const _EmptyCart()
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                    itemCount: cartProducts.length,
                    separatorBuilder: (_, _) => Gap(12.h),
                    itemBuilder: (context, index) {
                      final product = cartProducts[index];
                      final quantity = state.cartItems
                          .where((id) => id == product.id)
                          .length;

                      return CartItemCard(
                        product: product,
                        quantity: quantity,
                        onIncrease: () => controller.addToCart(product.id),
                        onDecrease: () => controller.removeFromCart(product.id),
                        onRemove: () {
                          while (controller.isInCart(product.id)) {
                            controller.removeFromCart(product.id);
                          }
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 20.h),
                  child: Column(
                    children: [
                      CartOrderSummary(
                        subtotal: subtotal,
                        shipping: shippingCost,
                      ),
                      Gap(18.h),
                      AppButton(
                        text: 'Proceed to Checkout',
                        onPressed: () {
                          //? Checkout flow will be connected next.
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 65.sp,
              color: colors.onSurfaceVariant,
            ),
            Gap(16.h),
            const AppText(
              'Your cart is empty',
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
            Gap(8.h),
            AppText(
              'Add products to your cart and they will appear here.',
              fontSize: 12,
              color: colors.onSurfaceVariant,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
