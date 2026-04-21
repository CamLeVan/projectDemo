import '../models/product.dart';
import '../services/api_service.dart';
import '../services/sqlite_service.dart';

class ProductRepository {
  final APIService apiService;
  final SqliteService sqliteService;

  ProductRepository({required this.apiService, required this.sqliteService});

  Future<List<Product>> getProducts() async {
    try {
      final cachedData = await sqliteService.getCachedProducts();
      if (cachedData.isNotEmpty) {
        return cachedData;
      }

      final remoteData = await apiService.fetchRemoteData();

      final products = remoteData.map((e) {
        return Product(
          id: e['id'].toString(),
          categoryId: e['category'] ?? 'c1',
          title: e['title'],
          description: e['description'],
          price: (e['price'] as num).toDouble(),
          imageUrl: e['thumbnail'],
        );
      }).toList();

      await sqliteService.cacheProducts(products);

      return products;
    } catch (e) {
      return fallbackProducts;
    }
  }

  List<Product> get fallbackProducts {
    return const [
      Product(
        id: 'p1',
        categoryId: 'c1',
        title: 'Eco-Friendly Water Bottle',
        description: 'Giữ nhiệt 24h, làm từ sợi tre tự nhiên.',
        price: 15.99,
        imageUrl:
            'https://images.unsplash.com/photo-1602143407151-7111542de6e8',
      ),
      Product(
        id: 'p2',
        categoryId: 'c2',
        title: 'Túi Canvas Bền Bỉ',
        description: 'Thay thế túi nilon truyền thống.',
        price: 9.99,
        imageUrl:
            'https://images.unsplash.com/photo-1597484661643-2f5fef640ddd',
      ),
    ];
  }
}
