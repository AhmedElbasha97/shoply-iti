// lib/features/cart/presentation/cubit/cart_state.dart
import '../../data/models/cart_item.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  CartLoaded(this.items);

  double get total => items.fold(0.0, (s, item) => s + item.price * item.quantity);
}

class CartError extends CartState {
  final String message;
  CartError(this.message);
}
