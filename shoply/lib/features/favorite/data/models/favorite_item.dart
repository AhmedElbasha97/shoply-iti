// lib/features/favorite/data/models/favorite_item.dart
class FavoriteItem {
  final int productId;
  final String title;
  final String thumbnail;
  final double price;

  FavoriteItem({
    required this.productId,
    required this.title,
    required this.thumbnail,
    required this.price,
  });

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'title': title,
    'thumbnail': thumbnail,
    'price': price,
  };

  factory FavoriteItem.fromMap(Map<String, dynamic> map) => FavoriteItem(
    productId: (map['productId'] as num).toInt(),
    title: map['title'] as String,
    thumbnail: map['thumbnail'] as String,
    price: (map['price'] as num).toDouble(),
  );
}
