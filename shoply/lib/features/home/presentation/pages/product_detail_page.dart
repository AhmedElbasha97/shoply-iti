import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/data/datasources/firebase/firestore_service.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../cart/data/models/cart_item.dart';
import '../../../favorite/data/models/favorite_item.dart';
import '../../../favorite/presentaition/cubit/favorite_cubit.dart';

import '../../data/models/product_model.dart';

import 'package:firebase_auth/firebase_auth.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductModel product;
  const ProductDetailPage({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final favCub = context.read<FavoritesCubit>();
    final isFav = favCub.isFavorite(product.id??1);
    final firestore = FirestoreService();
    final user = FirebaseAuth.instance.currentUser;
    final productIdStr = product.id.toString();

    final commentCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title??""),
        actions: [
          IconButton(icon: Icon(isFav ? Icons.favorite : Icons.favorite_border), onPressed: () => favCub.toggleFavorite(FavoriteItem(productId: product.id??1, title: product.title??"", thumbnail: product.thumbnail??"", price: product.price??0.0, rating: product.rating??0.0))),
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () => Navigator.pushNamed(context, '/cart')),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: 300, child: PageView.builder(itemCount: product.images.length, itemBuilder: (_, i) => CachedNetworkImage(imageUrl: product.images[i], fit: BoxFit.cover))),
          Padding(padding: const EdgeInsets.all(12), child: Text(product.title??"", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Row(children: [const Icon(Icons.star, color: Colors.amber), Text('${product.rating}'), const Spacer(), Text('\$${product.price?.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))])),
          Padding(padding: const EdgeInsets.all(12), child: Text(( product.stock ??0)>0 ? 'In stock: ${product.stock}' : 'Out of stock', style: TextStyle(color: ( product.stock ??0)>0?Colors.green:Colors.red))),
          Padding(padding: const EdgeInsets.all(12), child: Text(product.description??"")),
          const Divider(),
          const Padding(padding: EdgeInsets.all(12), child: Text('Comments', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
          StreamBuilder<List<Map<String,dynamic>>>(
            stream: firestore.commentsStream(productIdStr),
            builder: (_, snap) {
              if (!snap.hasData) return const Center(child: CircularProgressIndicator());
              final docs = snap.data!;
              if (docs.isEmpty) return const Padding(padding: EdgeInsets.all(12), child: Text('No comments yet'));
              return Column(children: docs.map((d) => ListTile(title: Text(d['text'] ?? ''), subtitle: Text('by ${d['userEmail'] ?? 'Anonymous'}'))).toList());
            },
          ),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Row(children: [
            Expanded(child: TextField(controller: commentCtrl, decoration: const InputDecoration(hintText: 'Add a comment...'))),
            IconButton(icon: const Icon(Icons.send), onPressed: () async {
              final text = commentCtrl.text.trim();
              if (text.isEmpty) return;
              await firestore.saveComment(productIdStr, {
                'text': text,
                'timestamp': DateTime.now(),
                'userEmail': user?.email ?? 'Guest'
              });
              commentCtrl.clear();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Comment added')));
            })
          ])),
          const SizedBox(height: 20),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: ElevatedButton(onPressed: ( product.stock ??0)>0 ? () {
            context.read<CartCubit>().addToCart(CartItem(productId: product.id??1, title: product.title??"", price: product.price??0.0, quantity: 1, thumbnail: product.thumbnail??""));
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
          } : null, child: const Text('Add to cart'))),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
}
