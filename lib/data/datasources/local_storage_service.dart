import 'package:ecommerce/domain/entities/cart_item.dart';
import 'package:ecommerce/domain/entities/product.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String _cartBoxName = 'cart_box';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ProductAdapter());
    Hive.registerAdapter(RatingAdapter());
    Hive.registerAdapter(CartItemAdapter());
    await Hive.openBox<CartItem>(_cartBoxName);
  }

  Box<CartItem> get _cartBox => Hive.box<CartItem>(_cartBoxName);

  List<CartItem> getCartItems() {
    return _cartBox.values.toList();
  }

  Future<void> saveCartItem(CartItem item) async {
    // Use product ID as key to easily update/remove
    await _cartBox.put(item.product.id, item);
  }

  Future<void> removeCartItem(int productId) async {
    await _cartBox.delete(productId);
  }

  Future<void> clearCart() async {
    await _cartBox.clear();
  }
}
