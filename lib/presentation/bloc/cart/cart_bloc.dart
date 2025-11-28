import 'package:bloc/bloc.dart';
import 'package:ecommerce/domain/entities/cart_item.dart';
import 'package:ecommerce/domain/entities/product.dart';
import 'package:ecommerce/domain/usecases/manage_cart.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class LoadCart extends CartEvent {}

class AddProductToCart extends CartEvent {
  final Product product;

  const AddProductToCart(this.product);

  @override
  List<Object> get props => [product];
}

class RemoveProductFromCart extends CartEvent {
  final int productId;

  const RemoveProductFromCart(this.productId);

  @override
  List<Object> get props => [productId];
}

// States
abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final double totalPrice;

  const CartLoaded({required this.items, required this.totalPrice});

  @override
  List<Object> get props => [items, totalPrice];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object> get props => [message];
}

// Bloc
class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCart getCart;
  final AddToCart addToCart;
  final RemoveFromCart removeFromCart;

  CartBloc({
    required this.getCart,
    required this.addToCart,
    required this.removeFromCart,
  }) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddProductToCart>(_onAddProductToCart);
    on<RemoveProductFromCart>(_onRemoveProductFromCart);
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    emit(CartLoading());
    try {
      final items = await getCart();
      final total = _calculateTotal(items);
      emit(CartLoaded(items: items, totalPrice: total));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onAddProductToCart(AddProductToCart event, Emitter<CartState> emit) async {
    try {
      await addToCart(event.product);
      add(LoadCart());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> _onRemoveProductFromCart(RemoveProductFromCart event, Emitter<CartState> emit) async {
    try {
      await removeFromCart(event.productId);
      add(LoadCart());
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  double _calculateTotal(List<CartItem> items) {
    return items.fold(0, (total, item) => total + (item.product.price * item.quantity));
  }
}
