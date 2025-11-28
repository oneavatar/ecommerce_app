import 'package:ecommerce/auth_checker_page.dart';
import 'package:ecommerce/core/theme/app_theme.dart';
import 'package:ecommerce/core/service_locator.dart';
import 'package:ecommerce/domain/usecases/get_products.dart';
import 'package:ecommerce/data/datasources/local_storage_service.dart';
import 'package:ecommerce/domain/usecases/manage_cart.dart';
import 'package:ecommerce/presentation/bloc/auth/auth_bloc.dart';
import 'package:ecommerce/presentation/bloc/cart/cart_bloc.dart';
import 'package:ecommerce/presentation/bloc/product/product_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  setupLocator();
  await getIt<LocalStorageService>().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => AuthBloc()),
        BlocProvider<ProductBloc>(
          create: (_) => ProductBloc(getIt<GetProducts>()),
        ),
        BlocProvider<CartBloc>(
          create: (_) => CartBloc(
            getCart: getIt<GetCart>(),
            addToCart: getIt<AddToCart>(),
            removeFromCart: getIt<RemoveFromCart>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Ecommerce App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const AuthCheckerPage(),
      ),
    );
  }
}
