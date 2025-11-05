// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.
import 'package:flutter_test/flutter_test.dart';
import 'package:shoply/app.dart';
import 'package:shoply/core/data/datasources/storage_local_data_source.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive/hive.dart';
import 'package:shoply/features/cart/data/models/cart_item.dart';
import 'package:shoply/features/home/data/models/product_model.dart';

void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive for tests
  await Hive.initFlutter();

  Hive.registerAdapter(CartItemAdapter());

  await Hive.openBox<CartItem>('cart');

  // Initialize StorageLocalDataSource for test
  await StorageLocalDataSource.init();
  final storage = StorageLocalDataSource.instance;

  testWidgets('App renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(storage: storage));

    // add your tests here
    expect(find.text('ElRayan Shopping'), findsOneWidget);
  });
}
