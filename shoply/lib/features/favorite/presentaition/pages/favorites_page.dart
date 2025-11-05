import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shoply/features/cart/presentation/pages/cart_page.dart';
import '../../../../widgets/bottom_nav_bar.dart';
import '../../../home/presentation/pages/product_page_warpper.dart';
import '../../data/models/favorite_item.dart';
import '../cubit/favorite_cubit.dart';
import '../../../../core/utils/responsive.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final width = screenWidth(context);
    final height = screenHeight(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: const BottomNavBar( currentIndex: 2,),

        appBar: AppBar(
          title: const Text('Favorites'),
          centerTitle: true,
        ),
        body: BlocBuilder<FavoritesCubit, List<FavoriteItem>>(
          builder: (context, list) {
            if (list.isEmpty) {
              return const Center(
                child: Text(
                  'No favorites yet',
                  style: TextStyle(fontSize: 16),
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.01),
              child: ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => SizedBox(height: height * 0.01),
                itemBuilder: (_, i) {
                  final f = list[i];
                  return Container(
                    height: height * 0.12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).cardColor,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                          child: Image.network(
                            f.thumbnail,
                            width: width * 0.25,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: width * 0.04),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                f.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: height * 0.005),
                              Text(
                                '\$${f.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red, size: width * 0.06),
                          onPressed: () => context.read<FavoritesCubit>().toggleFavorite(f),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
