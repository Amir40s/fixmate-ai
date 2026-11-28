import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductDetailsState {
  final int quantity;

  const ProductDetailsState({this.quantity = 1});

  ProductDetailsState copyWith({int? quantity}) {
    return ProductDetailsState(quantity: quantity ?? this.quantity);
  }
}

class ProductDetailsController extends Notifier<ProductDetailsState> {
  @override
  ProductDetailsState build() => const ProductDetailsState();

  void increase() {
    state = state.copyWith(quantity: state.quantity + 1);
  }

  void decrease() {
    if (state.quantity > 1) {
      state = state.copyWith(quantity: state.quantity - 1);
    }
  }

  void reset() {
    state = const ProductDetailsState();
  }
}

final productDetailsControllerProvider =
    NotifierProvider<ProductDetailsController, ProductDetailsState>(
      ProductDetailsController.new,
    );
