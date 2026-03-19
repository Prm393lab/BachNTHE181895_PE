import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item_model.dart';
import '../repositories/cart_repository.dart';
import '../states/cart_state.dart';

final cartViewModelProvider =
    StateNotifierProvider<CartViewModel, CartState>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return CartViewModel(repository);
});

class CartViewModel extends StateNotifier<CartState> {
  final CartRepository _repository;

  CartViewModel(this._repository)
      : super(const CartState(items: [], isLoading: true)) {
    loadItems();
  }

  Future<void> loadItems() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final items = await _repository.getCartItems();
      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> increment(CartItemModel item) async {
    final newQty = item.quantity + 1;
    await _repository.updateQuantity(item, newQty);
    _updateItemInState(item.id!, newQty);
  }

  Future<void> decrement(CartItemModel item) async {
    if (item.quantity <= 1) return;
    final newQty = item.quantity - 1;
    await _repository.updateQuantity(item, newQty);
    _updateItemInState(item.id!, newQty);
  }

  Future<void> removeItem(int id) async {
    await _repository.removeItem(id);
    state = state.copyWith(
      items: state.items.where((i) => i.id != id).toList(),
    );
  }

  void _updateItemInState(int id, int newQty) {
    state = state.copyWith(
      items: state.items
          .map((i) => i.id == id ? i.copyWith(quantity: newQty) : i)
          .toList(),
    );
  }
}
