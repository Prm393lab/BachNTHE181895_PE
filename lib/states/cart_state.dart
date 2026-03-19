import '../models/cart_item_model.dart';

class CartState {
  final List<CartItemModel> items;
  final bool isLoading;
  final String? error;

  const CartState({
    required this.items,
    this.isLoading = false,
    this.error,
  });

  double get subtotal => items.fold(0, (sum, item) => sum + item.total);
  double get discount => subtotal * 0.10;
  double get total => subtotal - discount;

  CartState copyWith({
    List<CartItemModel>? items,
    bool? isLoading,
    String? error,
  }) =>
      CartState(
        items: items ?? this.items,
        isLoading: isLoading ?? this.isLoading,
        error: error ?? this.error,
      );
}
