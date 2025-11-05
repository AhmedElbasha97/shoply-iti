import 'package:circle_nav_bar/circle_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shoply/widgets/custom_text.dart';
import '../../../../widgets/bottom_nav_bar.dart';
import '../../../cart/presentation/pages/cart_page.dart';
import '../../../favorite/presentaition/pages/favorites_page.dart';
import '../../presentation/cubit/category_cubit.dart';
import 'product_grid.dart';
import '../../../../core/presentation/cubit/theme_cubit.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocBuilder<CategoryCubit, List<String>>(
      builder: (context, categories) {
        if (categories.isEmpty) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return DefaultTabController(
          length: categories.length,
          child: Scaffold(
            bottomNavigationBar: const BottomNavBar( currentIndex: 1,),
              appBar: AppBar(
              title: Text('products'.tr()),
              bottom: TabBar(isScrollable: true,
                  tabs: categories.map((c) => Tab(child:CustomText( c,style: TextStyle(fontSize: 15.sp,fontWeight: FontWeight.bold),),)).toList()),
              actions: [
                IconButton(icon: const Icon(Icons.language), onPressed: () {
                  final newLocale = context.locale.languageCode == 'en' ? const Locale('ar') : const Locale('en');
                  context.setLocale(newLocale);
                }),
                IconButton(icon: const Icon(Icons.brightness_6), onPressed: () => context.read<ThemeCubit>().toggleTheme()),
              ],
            ),
            body: TabBarView(children: categories.map((c) => ProductGrid(category: c)).toList()),
          ),
        );
      },
    );
  }
}
