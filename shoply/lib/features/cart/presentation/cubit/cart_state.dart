import '../../data/models/cart_item.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoaded extends CartState {
   List<CartItem> items;

  CartLoaded(this.items);

  double get total =>
      items.fold(0.0, (sum, item) => sum + item.price * item.quantity);
}
