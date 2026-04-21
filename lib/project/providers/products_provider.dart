import 'package:flutter/material.dart';
import '../models/product.dart';
import '../repositories/product_repository.dart';

class ProductsProvider with ChangeNotifier {
  final ProductRepository repository;
  List<Product> _items = [];
  bool isLoading = false;

  ProductsProvider({required this.repository}) {
    fetchAndSetProducts();
  }

  List<Product> get items => [..._items];

  Product findById(String id) {
    return _items.firstWhere((prod) => prod.id == id);
  }

  Future<void> fetchAndSetProducts() async {
    isLoading = true;
    notifyListeners();

    _items = await repository.getProducts();

    isLoading = false;
    notifyListeners();
  }
}
