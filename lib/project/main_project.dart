import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

import 'providers/cart_provider.dart';
import 'providers/products_provider.dart';
import 'providers/orders_provider.dart';
import 'repositories/product_repository.dart';
import 'repositories/order_repository.dart';
import 'services/api_service.dart';
import 'services/sqlite_service.dart';
import 'services/notification_service.dart';

import 'screens/login_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (ctx) {
            final api = APIService();
            final sqlite = SqliteService();
            final repo = ProductRepository(
              apiService: api,
              sqliteService: sqlite,
            );
            return ProductsProvider(repository: repo);
          },
        ),
        ChangeNotifierProvider(
          create: (ctx) {
            final sqlite = SqliteService();
            final repo = OrderRepository(sqliteService: sqlite);
            return OrdersProvider(repository: repo);
          },
        ),
        ChangeNotifierProvider(create: (ctx) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Sustainable E-Commerce',
        theme: ThemeData(primarySwatch: Colors.green, fontFamily: 'Lato'),
        home: const LoginScreen(),
        routes: {
          '/products': (ctx) => const ProductListScreen(),
          '/product-detail': (ctx) => const ProductDetailScreen(),
          '/cart': (ctx) => const CartScreen(),
          '/checkout': (ctx) => const CheckoutScreen(),
        },
      ),
    );
  }
}
