// import 'package:fixmate_ai/core/routes/app_routes.dart';
// import 'package:fixmate_ai/core/theme/app_colors.dart';
// import 'package:fixmate_ai/core/widgets/app_text.dart';
// import 'package:fixmate_ai/features/marketplace/controller/marketplace_controller.dart';
// import 'package:fixmate_ai/features/marketplace/widgets/market_app_bar.dart';
// import 'package:fixmate_ai/features/marketplace/widgets/marketplace_header.dart';
// import 'package:fixmate_ai/features/marketplace/widgets/marketplace_products_grid.dart';
// import 'package:fixmate_ai/features/marketplace/widgets/marketplace_search.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
// import 'package:material_ui/material_ui.dart';

// class MarketplaceScreen extends ConsumerWidget {
//   const MarketplaceScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(marketplaceControllerProvider);
//     final controller = ref.read(marketplaceControllerProvider.notifier);

//     return GestureDetector(
//       onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
//       child: Scaffold(
//         appBar: MarketAppBar(
//           cartCount: state.cartItems.length,
//           onCartTap: () => context.pushNamed(RouteNames.cart),
//         ),

//         body: SafeArea(
//           child: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(horizontal: 20.w),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const MarketplaceHeader(),
//                 Gap(22.h),
//                 MarketplaceSearch(onChanged: controller.search),
//                 Gap(22.h),
//                 const AppText(
//                   'Featured Product',
//                   fontSize: 20,
//                   color: AppColors.textPrimary,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 Gap(12.h),
//                 MarketplaceProductsGrid(
//                   products: controller.products,
//                   isInCart: controller.isInCart,
//                   onCartTap: (productId) {
//                     if (controller.isInCart(productId)) {
//                       controller.removeFromCart(productId);
//                     } else {
//                       controller.addToCart(productId);
//                     }
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:material_ui/material_ui.dart';

class MarketplaceScreen extends StatelessWidget {
  const MarketplaceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.storefront_outlined, size: 60, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Coming Soon',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Marketplace is under development.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
