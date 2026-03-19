import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/database/database_helper.dart';
import '../models/cart_item_model.dart';

final cartServiceProvider = Provider<CartService>((ref) => CartService());

class CartService {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  static const List<Map<String, dynamic>> _defaultItems = [
    {
      'name': 'iPhone 17 Pro Max',
      'price': 2541.22,
      'image_url': 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:0/q:100/plain/https://cellphones.com.vn/media/wysiwyg/Phone/Apple/iPhone-17/iphone-17-pro-16.jpg',
      'quantity': 3,
    },
    {
      'name': 'Tai nghe AirPods 4',
      'price': 759.39,
      'image_url': 'https://cdn.hoanghamobile.vn/i/previewV2/Uploads/2024/10/30/airpods-4-2_638658806841161203.png',
      'quantity': 1,
    },
    {
      'name': 'MacBook Air M4',
      'price': 1702.24,
      'image_url': 'https://cdn2.cellphones.com.vn/insecure/rs:fill:0:358/q:90/plain/https://cellphones.com.vn/media/catalog/product/t/e/text_ng_n_2__9_14.png',
      'quantity': 2,
    },
    {
      'name': 'Apple Watch Series 10',
      'price': 599.99,
      'image_url': 'https://zshop.vn/images/thumbnails/1357/1000/detailed/173/MXM23ref_FV99_VW_34FRwatch-case-46-aluminum-jetblack-nc-s10_VW_34FRwatch-face-46-aluminum-jetblack-s10_VW_34FR.jpg',
      'quantity': 2,
    },
  ];

  // Dùng khi RELEASE: chỉ seed nếu DB trống
  Future<void> seedDefaultItemsIfEmpty() async {
    final items = await getAllItems();
    if (items.isEmpty) {
      for (final item in _defaultItems) {
        await insertItem(CartItemModel.fromMap({...item, 'id': null}));
      }
    }
  }

  // Dùng khi DEV: xóa hết rồi seed lại để thấy mockdata mới
  Future<void> resetAndSeed() async {
    final db = await _dbHelper.database;
    await db.delete('cart_items');
    for (final item in _defaultItems) {
      await insertItem(CartItemModel.fromMap({...item, 'id': null}));
    }
  }

  Future<List<CartItemModel>> getAllItems() async {
    final db = await _dbHelper.database;
    final maps = await db.query('cart_items');
    return maps.map((m) => CartItemModel.fromMap(m)).toList();
  }

  Future<int> insertItem(CartItemModel item) async {
    final db = await _dbHelper.database;
    return await db.insert('cart_items', item.toMap()..remove('id'));
  }

  Future<int> updateItem(CartItemModel item) async {
    final db = await _dbHelper.database;
    return await db.update(
      'cart_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteItem(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      'cart_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}