import 'package:ecommerce/domain/entities/cart_item.dart';
import 'package:ecommerce/domain/entities/product.dart';

abstract class CartRepository {
  Future<void> addToCart(Product product);
  Future<void> removeFromCart(int productId);
  Future<List<CartItem>> getCartItems();
  Future<void> clearCart();
}
