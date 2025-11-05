import 'package:firebase_database/firebase_database.dart';

class RealtimeService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  Future<void> saveFavorite(String uid, Map<String, dynamic> item) async {
    await _db.child('users/$uid/favorites/${item['productId']}').set(item);
  }

  Future<void> removeFavorite(String uid, String productId) async {
    await _db.child('users/$uid/favorites/$productId').remove();
  }

  Stream<List<Map<String, dynamic>>> favoritesStream(String uid) {
    return _db.child('users/$uid/favorites').onValue.map((event) {
      final map = event.snapshot.value;
      if (map == null) return [];
      // map is dynamic; build list of maps
      final entries = <Map<String,dynamic>>[];
      try {
        final m = Map<String,dynamic>.from(map as Map);
        m.forEach((k,v){
          entries.add(Map<String,dynamic>.from(v as Map));
        });
      } catch (_) {}
      return entries;
    });
  }
}
