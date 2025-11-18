import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'core/data/datasources/api_service.dart';
import 'core/presentation/cubit/localization_cubit.dart';
import 'core/data/datasources/storage_local_data_source.dart';
import 'core/config/app_theme.dart';
import 'core/presentation/cubit/theme_cubit.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/cart/data/cart_repository.dart';
import 'features/cart/data/models/cart_item.dart';
import 'features/cart/presentation/cubit/cart_cubit.dart';
import 'features/favorite/data/favorite_repository.dart';
import 'features/favorite/data/models/favorite_item.dart';
import 'features/favorite/presentaition/cubit/favorite_cubit.dart';
import 'features/home/data/datasources/product_remote_data_source.dart';
import 'features/home/data/models/product_model.dart';
import 'features/home/data/repositories/product_repository.dart';
import 'features/home/presentation/cubit/product_cubit.dart';
import 'features/splash/presentation/pages/splash_page.dart';

class MyApp extends StatelessWidget {
  final StorageLocalDataSource storage;

  const MyApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {

    final api = ApiService();
    final FavoriteRepository favRepo = FavoriteRepository();
    final CartRepository cartRepo = CartRepository();
    final remote = ProductRemoteDataSource(api);

    final productRepo = ProductRepository(remote,);

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => AuthCubit()),

            BlocProvider(create: (_) => LocalizationCubit(storage)..loadLocale()),
            BlocProvider(create: (_) => ThemeCubit(storage)..loadTheme()), // ✅ Added
            BlocProvider(create: (_) =>
            ProductCubit(productRepo)
              ..fetchProducts()),
            BlocProvider(create: (_) => CartCubit(cartRepo)),
            BlocProvider(create: (_) => FavoriteCubit(favRepo)),

          ],
          child:BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Shoply',
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                theme: AppTheme.lightTheme(context.locale),
                darkTheme: AppTheme.darkTheme(context.locale),
                themeMode: themeMode,
                home: const SplashScreen(),
              );
            },
          ),
        );
      },
    );
  }
}