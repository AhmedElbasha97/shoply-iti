import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'models/cart_item.dart';

class CartRepository {
  final FirebaseDatabase _db = FirebaseDatabase.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  DatabaseReference _userRef(String uid) => _db.ref('carts/$uid');

  /// 🔹 Watch the user's cart in real time
  Stream<List<CartItem>> watchCart() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value(<CartItem>[]);

    final ref = _userRef(user.uid);
    return ref.onValue.map((event) {
      final data = event.snapshot.value;
      if (data == null) return <CartItem>[];

      try {
        final map = Map<dynamic, dynamic>.from(data as Map);
        final items = <CartItem>[];
        map.forEach((_, value) {
          final m = Map<String, dynamic>.from(value as Map);
          items.add(CartItem.fromMap(m));
        });
        return items;
      } catch (_) {
        // If data exists but is not a proper map, reset it
        ref.remove();
        return <CartItem>[];
      }
    });
  }

  /// 🔹 Add or update an item in the user's cart
  Future<void> addOrUpdateItem(CartItem item) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('AUTH_REQUIRED');

    // Reference to the specific product in the user's cart
    final ref = _db.ref('carts/${user.uid}/${item.productId}');
    final snap = await ref.get();

    if (snap.exists && snap.value != null) {
      // **LOGIC ADDED: Item exists, calculate new quantity**
      final existing = CartItem.fromMap(Map<String, dynamic>.from(snap.value as Map));
      final newQuantity = existing.quantity + item.quantity;

      if (newQuantity <= 0) {
        // Remove item if new quantity is 0 or less
        await ref.remove();
      } else {
        // Update the quantity field
        await ref.update({'quantity': newQuantity});
      }
    } else {
      // Item does not exist, add it only if quantity > 0
      if (item.quantity > 0) {
        await ref.set(item.toMap()); // create new child node
      }
    }
  }


  /// 🔹 Update quantity directly (overwrite, not additive)
  Future<void> updateQuantity(int productId, int newQuantity) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('AUTH_REQUIRED');

    final ref = _userRef(user.uid).child(productId.toString());
    if (newQuantity <= 0) {
      await ref.remove();
    } else {
      await ref.update({'quantity': newQuantity});
    }
  }

  /// 🔹 Remove an item completely
  Future<void> removeItem(int productId) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('AUTH_REQUIRED');
    await _db.ref('carts/${user.uid}').child(productId.toString()).remove();
  }

  /// 🔹 Clear all cart items
  Future<void> clearCart() async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('AUTH_REQUIRED');
    await _userRef(user.uid).remove();
  }
}