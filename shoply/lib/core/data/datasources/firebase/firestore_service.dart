import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> saveCartItem(String uid, Map<String, dynamic> item) async {
    await _db.collection('users').doc(uid).collection('cart').doc(item['productId'].toString()).set(item);
  }

  Future<void> removeCartItem(String uid, String productId) async {
    await _db.collection('users').doc(uid).collection('cart').doc(productId).delete();
  }

  Stream<List<Map<String, dynamic>>> cartStream(String uid) {
    return _db.collection('users').doc(uid).collection('cart').snapshots().map((s) => s.docs.map((d) => d.data()).toList());
  }

  Future<void> saveComment(String productId, Map<String, dynamic> comment) async {
    await _db.collection('products').doc(productId).collection('comments').add(comment);
  }

  Stream<List<Map<String, dynamic>>> commentsStream(String productId) {
    return _db.collection('products').doc(productId).collection('comments').orderBy('timestamp', descending: true).snapshots().map((s) => s.docs.map((d) => d.data()).toList());
  }
}
