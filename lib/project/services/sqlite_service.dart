import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/product.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class SqliteService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ecoshop_advanced.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products (
        id TEXT PRIMARY KEY,
        categoryId TEXT,
        title TEXT,
        description TEXT,
        price REAL,
        imageUrl TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE orders (
        id TEXT PRIMARY KEY,
        amount REAL,
        dateTime TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE order_items (
        id TEXT PRIMARY KEY,
        orderId TEXT,
        title TEXT,
        quantity INTEGER,
        price REAL,
        FOREIGN KEY (orderId) REFERENCES orders (id) ON DELETE CASCADE
      )
    ''');
  }

  Future<void> cacheProducts(List<Product> products) async {
    final db = await database;
    await db.delete('products');
    for (var p in products) {
      await db.insert('products', {
        'id': p.id,
        'categoryId': p.categoryId,
        'title': p.title,
        'description': p.description,
        'price': p.price,
        'imageUrl': p.imageUrl,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  Future<List<Product>> getCachedProducts() async {
    final db = await database;
    final result = await db.query('products');
    return result
        .map(
          (json) => Product(
            id: json['id'] as String,
            categoryId: json['categoryId'] as String,
            title: json['title'] as String,
            description: json['description'] as String,
            price: json['price'] as double,
            imageUrl: json['imageUrl'] as String,
          ),
        )
        .toList();
  }

  Future<void> insertOrder(Order order) async {
    final db = await database;

    final batch = db.batch();

    batch.insert('orders', {
      'id': order.id,
      'amount': order.amount,
      'dateTime': order.dateTime.toIso8601String(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);

    for (var item in order.products) {
      batch.insert('order_items', {
        'id': item.id,
        'orderId': order.id,
        'title': item.title,
        'quantity': item.quantity,
        'price': item.price,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit();
  }

  Future<List<Order>> getOrdersWithDetails() async {
    final db = await database;

    final List<Map<String, dynamic>> rawData = await db.rawQuery('''
      SELECT
        o.id AS order_id, o.amount, o.dateTime,
        c.id AS item_id, c.title, c.quantity, c.price
      FROM orders o
      LEFT JOIN order_items c ON o.id = c.orderId
      ORDER BY o.dateTime DESC
    ''');

    Map<String, Order> orderMap = {};

    for (var row in rawData) {
      final oId = row['order_id'] as String;

      if (!orderMap.containsKey(oId)) {
        orderMap[oId] = Order(
          id: oId,
          amount: row['amount'] as double,
          dateTime: DateTime.parse(row['dateTime'] as String),
          products: [],
        );
      }

      if (row['item_id'] != null) {
        orderMap[oId]!.products.add(
          CartItem(
            id: row['item_id'] as String,
            title: row['title'] as String,
            quantity: row['quantity'] as int,
            price: row['price'] as double,
          ),
        );
      }
    }

    return orderMap.values.toList();
  }
}
