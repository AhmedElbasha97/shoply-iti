import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'core/data/datasources/storage_local_data_source.dart';
import 'app.dart';
import 'features/cart/data/models/cart_item.dart';
import 'features/favorite/data/models/favorite_item.dart';
import 'features/home/data/models/product_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'features/home/presentation/cubit/product_cubit.dart';
import 'firebase_options.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize local storage
  await StorageLocalDataSource.init();
  final storage = StorageLocalDataSource.instance;

  // Register Hive adapters

  Hive.registerAdapter(CartItemAdapter());
  Hive.registerAdapter(FavoriteItemAdapter());

  // Open Hive boxes
  await Hive.openBox<CartItem>('cart');
  await Hive.openBox<FavoriteItem>('favorites');


  runApp(EasyLocalization(
    supportedLocales: const [Locale('en'), Locale('ar')],
    path: 'assets/lang',
    fallbackLocale: const Locale('en'),
    child:MyApp(storage: storage)
  ));
}


