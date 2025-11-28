import 'package:ecommerce/core/api_client.dart';
import 'package:ecommerce/data/model/product_model.dart';
import 'package:ecommerce/domain/entities/product.dart';
import 'package:ecommerce/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ApiClient apiClient;

  ProductRepositoryImpl(this.apiClient);

  @override
  Future<List<Product>> getProducts() async {
    final response = await apiClient.getProducts();
    return response.map((json) => ProductModel.fromJson(json)).toList();
  }

  @override
  Future<Product> getProductById(int id) async {
    final response = await apiClient.getProductById(id);
    return ProductModel.fromJson(response);
  }
}
