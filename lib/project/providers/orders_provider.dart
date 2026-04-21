import 'package:flutter/material.dart';
import '../models/order.dart';
import '../repositories/order_repository.dart';

class OrdersProvider with ChangeNotifier {
  final OrderRepository repository;
  List<Order> _orders = [];

  OrdersProvider({required this.repository}) {
    fetchAndSetOrders();
  }

  List<Order> get orders => [..._orders];

  Future<void> fetchAndSetOrders() async {
    _orders = await repository.getOrders();
    notifyListeners();
  }

  Future<void> addOrder(Order order) async {
    _orders.insert(0, order);
    notifyListeners();
    await repository.insertOrder(order);
  }
}
