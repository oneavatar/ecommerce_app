import 'package:ecommerce/core/api_client.dart';
import 'package:ecommerce/data/repositories/auth_repository_impl.dart';
import 'package:ecommerce/data/repositories/cart_repository_impl.dart';
import 'package:ecommerce/data/repositories/product_repository_impl.dart';
import 'package:ecommerce/domain/repositories/cart_repository.dart';
import 'package:ecommerce/domain/repositories/product_repository.dart';
import 'package:ecommerce/domain/usecases/get_product_by_id.dart';
import 'package:ecommerce/domain/usecases/get_products.dart';
import 'package:ecommerce/domain/usecases/login_user.dart';
import 'package:ecommerce/domain/usecases/logout_user.dart';
import 'package:ecommerce/domain/usecases/manage_cart.dart';
import 'package:ecommerce/domain/usecases/signup_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ecommerce/data/datasources/local_storage_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupLocator() {
  // Core
  getIt.registerLazySingleton(() => ApiClient());

  // Firebase
  getIt.registerLazySingleton(() => FirebaseAuth.instance);

  // Auth Repository
  getIt.registerLazySingleton<AuthRepositoryImpl>(
      () => AuthRepositoryImpl(getIt<FirebaseAuth>()));

  // Product Repository
  getIt.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(getIt<ApiClient>()));



  // Local Storage
  getIt.registerLazySingleton(() => LocalStorageService());

  // Cart Repository
  getIt.registerLazySingleton<CartRepository>(
      () => CartRepositoryImpl(getIt<LocalStorageService>()));

  // Auth UseCases
  getIt.registerLazySingleton(() => SignupUser(getIt<AuthRepositoryImpl>()));
  getIt.registerLazySingleton(() => LoginUser(getIt<AuthRepositoryImpl>()));
  getIt.registerLazySingleton(() => LogoutUser(getIt<AuthRepositoryImpl>()));

  // Product UseCases
  getIt.registerLazySingleton(() => GetProducts(getIt<ProductRepository>()));
  getIt.registerLazySingleton(() => GetProductById(getIt<ProductRepository>()));

  // Cart UseCases
  getIt.registerLazySingleton(() => AddToCart(getIt<CartRepository>()));
  getIt.registerLazySingleton(() => RemoveFromCart(getIt<CartRepository>()));
  getIt.registerLazySingleton(() => GetCart(getIt<CartRepository>()));
}
