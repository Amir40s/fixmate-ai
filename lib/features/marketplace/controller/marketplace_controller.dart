import 'package:fixmate_ai/features/marketplace/data/marketplace_dummy_data.dart';
import 'package:fixmate_ai/features/marketplace/models/marketplace_product.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MarketplaceState {
  final String searchQuery;
  final List<String> cartItems;

  const MarketplaceState({this.searchQuery = '', this.cartItems = const []});

  MarketplaceState copyWith({String? searchQuery, List<String>? cartItems}) {
    return MarketplaceState(
      searchQuery: searchQuery ?? this.searchQuery,
      cartItems: cartItems ?? this.cartItems,
    );
  }
}

class MarketplaceController extends Notifier<MarketplaceState> {
  @override
  MarketplaceState build() => const MarketplaceState();

  List<MarketplaceProduct> get products {
    final query = state.searchQuery.toLowerCase().trim();

    if (query.isEmpty) return MarketplaceData.products;

    return MarketplaceData.products.where((product) {
      return product.name.toLowerCase().contains(query) ||
          product.subtitle.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
    }).toList();
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void addToCart(String productId) {
    state = state.copyWith(cartItems: [...state.cartItems, productId]);
  }

  void removeFromCart(String productId) {
    final items = [...state.cartItems];
    final index = items.indexOf(productId);

    if (index == -1) return;

    items.removeAt(index);
    state = state.copyWith(cartItems: items);
  }

  bool isInCart(String productId) => state.cartItems.contains(productId);

  int get cartCount => state.cartItems.length;
}

final marketplaceControllerProvider =
    NotifierProvider<MarketplaceController, MarketplaceState>(
      MarketplaceController.new,
    );
