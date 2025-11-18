// lib/features/favorite/data/favorite_repository_firestore.dart
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'models/favorite_item.dart';

class FavoriteRepository {
  final FirebaseFirestore _fire = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _userFavs(String uid) =>
      _fire.collection('users').doc(uid).collection('favorites');

  Future<void> addFavorite(FavoriteItem item) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('AUTH_REQUIRED');
    await _userFavs(user.uid).doc(item.productId.toString()).set(item.toMap());
    // _fire.collection("users").doc(user.uid).collection("favorites").doc("11").set(item.toMap());
  }

  Future<void> removeFavorite(int productId) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('AUTH_REQUIRED');
    await _userFavs(user.uid).doc(productId.toString()).delete();
    // _fire.collection("users").doc(user.uid).collection("favourites").doc("11").delete();
  }

  Future<bool> isFavorite(int productId) async {
    final user = _auth.currentUser;
    if (user == null) return false;
    final doc = await _userFavs(user.uid).doc(productId.toString()).get();
    // final data = await  _fire.collection("users").doc(user.uid).collection("favorite").doc("16").get();
    // return data.exists;
    return doc.exists;
  }

  Stream<List<FavoriteItem>> watchFavorites() {
    final user = _auth.currentUser;
    if (user == null) return Stream.value(<FavoriteItem>[]);
    return _userFavs(user.uid).snapshots().map((snap) {
      return snap.docs.map((d) => FavoriteItem.fromMap(d.data())).toList();
    });
  }
}
