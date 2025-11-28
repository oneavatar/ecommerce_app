import 'package:ecommerce/domain/entities/cart_item.dart';
import 'package:ecommerce/domain/entities/product.dart';
import 'package:ecommerce/domain/repositories/cart_repository.dart';

class AddToCart {
  final CartRepository repository;

  AddToCart(this.repository);

  Future<void> call(Product product) async {
    return await repository.addToCart(product);
  }
}

class RemoveFromCart {
  final CartRepository repository;

  RemoveFromCart(this.repository);

  Future<void> call(int productId) async {
    return await repository.removeFromCart(productId);
  }
}

class GetCart {
  final CartRepository repository;

  GetCart(this.repository);

  Future<List<CartItem>> call() async {
    return await repository.getCartItems();
  }
}
