import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item_model.dart';
import '../services/cart_service.dart';

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepository(ref.watch(cartServiceProvider));
});

class CartRepository {
  final CartService _cartService;

  CartRepository(this._cartService);

  Future<List<CartItemModel>> getCartItems() async {
    await _cartService.seedDefaultItemsIfEmpty();
    return await _cartService.getAllItems();
  }

  Future<void> updateQuantity(CartItemModel item, int newQuantity) async {
    await _cartService.updateItem(item.copyWith(quantity: newQuantity));
  }

  Future<void> removeItem(int id) async {
    await _cartService.deleteItem(id);
  }
}
