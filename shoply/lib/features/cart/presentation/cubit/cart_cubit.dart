import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/cart_repository.dart';
import '../../data/models/cart_item.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _repo;
  StreamSubscription<List<CartItem>>? _sub;

  CartCubit(this._repo) : super(CartInitial()) {
    _start();
  }

  void _start() {
    emit(CartLoading());
    _sub?.cancel();
    _sub = _repo.watchCart().listen(
          (items) => emit(CartLoaded(items)),
      onError: (e) => emit(CartError(e.toString())),
    );
  }

  /// Adds a new item or increments quantity if it already exists.
  Future<void> addToCart(CartItem item) async {
    try {
      // Simplify: Delegate the add/update logic to the repository.
      // The repository will handle checking for existence and updating quantity.
      // Assuming 'item' passed here always has quantity >= 1 for an 'add' action.
      await _repo.addOrUpdateItem(item);
    } catch (e) {
      // Do not emit CartError here, as the stream listener will automatically
      // update the state if the operation succeeds. If it fails (e.g., AuthRequired),
      // we emit the error.
      emit(CartError(e.toString()));
    }
  }

  /// Update quantity directly
  Future<void> updateQuantity(int productId, int newQuantity) async {
    try {
      // The repository handles removal if newQuantity <= 0
      await _repo.updateQuantity(productId, newQuantity);
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  /// Remove an item completely
  Future<void> removeFromCart(int productId) async {
    try {
      await _repo.removeItem(productId);
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  /// Clear all items in the cart
  Future<void> clearCart() async {
    try {
      await _repo.clearCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  /// Get total price of all items
  double getTotal() {
    if (state is CartLoaded) {
      final items = (state as CartLoaded).items;
      return items.fold(0.0, (sum, i) => sum + (i.price * i.quantity));
    }
    return 0.0;
  }

  /// Check if a specific product is in the cart
  bool isInCart(int productId) {
    if (state is CartLoaded) {
      final items = (state as CartLoaded).items;
      return items.any((i) => i.productId == productId);
    }
    return false;
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}