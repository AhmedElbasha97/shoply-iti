class CartItem {
  final int productId;
  final String title;
  final double price;
  final int quantity;
  final String thumbnail;

  CartItem({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.thumbnail,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'title': title,
      'price': price,
      'quantity': quantity,
      'thumbnail': thumbnail,
    };
  }

  CartItem copyWith({int? quantity}) {
    return CartItem(
      productId: productId,
      title: title,
      price: price,
      quantity: quantity ?? this.quantity,
      thumbnail: thumbnail,
    );
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productId: map['productId'],
      title: map['title'],
      price: map['price'].toDouble(),
      quantity: map['quantity'],
      thumbnail: map['thumbnail'],
    );
  }
}
