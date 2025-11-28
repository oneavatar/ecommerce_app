import 'package:ecommerce/data/datasources/local_storage_service.dart';
import 'package:ecommerce/domain/entities/cart_item.dart';
import 'package:ecommerce/domain/entities/product.dart';
import 'package:ecommerce/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final LocalStorageService localStorageService;

  CartRepositoryImpl(this.localStorageService);

  @override
  Future<void> addToCart(Product product) async {
    final items = localStorageService.getCartItems();
    final index = items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      final updatedItem = items[index].copyWith(
        quantity: items[index].quantity + 1,
      );
      await localStorageService.saveCartItem(updatedItem);
    } else {
      await localStorageService.saveCartItem(CartItem(product: product, quantity: 1));
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
    await localStorageService.removeCartItem(productId);
  }

  @override
  Future<List<CartItem>> getCartItems() async {
    return localStorageService.getCartItems();
  }

  @override
  Future<void> clearCart() async {
    await localStorageService.clearCart();
  }
}
