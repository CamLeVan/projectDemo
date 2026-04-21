import '../models/order.dart';
import '../services/sqlite_service.dart';

class OrderRepository {
  final SqliteService sqliteService;

  OrderRepository({required this.sqliteService});

  Future<void> insertOrder(Order order) async {
    await sqliteService.insertOrder(order);
  }

  Future<List<Order>> getOrders() async {
    return await sqliteService.getOrdersWithDetails();
  }
}
