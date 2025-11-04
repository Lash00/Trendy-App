import 'package:lashin/CartModel/product.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalDataBase {
  LocalDataBase._();
  static final LocalDataBase _instance = LocalDataBase._();
  factory LocalDataBase() => _instance;
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDb();
    return _database!;
  }

  Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), "CartDataBase.db");
    return await openDatabase(path, version: 2, onCreate: (db, version) {
      db.execute('''
      CREATE TABLE Cart (
        title TEXT UNIQUE,
        image TEXT,
        price REAL,
        description TEXT,
        category TEXT,
        quantity INTEGER DEFAULT 1
      )
      ''');

      db.execute('''
      CREATE TABLE Favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL UNIQUE,
        image TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT NOT NULL,
        category TEXT NOT NULL
      )
      ''');
    });
  }

  Future<bool> checkProductExists(String tableName, String productName) async {
    final db = await database;
    final result = await db.query(
      tableName,
      where: 'title = ?',
      whereArgs: [productName],
    );
    return result.isNotEmpty;
  }

  Future<void> addItem(String tableName, ProductIteam item) async {
    final db = await database;
    if (tableName == "Cart") {
      List<Map<String, dynamic>> result = await db.query(
        tableName,
        columns: ['quantity', 'price'],
        where: 'title = ?',
        whereArgs: [item.title],
      );

      if (result.isNotEmpty) {
        int currentQuantity = result.first['quantity'] as int;
        double currentPrice = item.price;

        int newQuantity = currentQuantity + 1;
        double newPrice = currentPrice + item.price;

        await updateProduct(tableName, item.title, newQuantity, newPrice);
      } else {
        await insert(tableName, item);
      }
    } else {
      if (!await checkProductExists(tableName, item.title)) {
        await insert(tableName, item);
      }
    }
    print("🔥 محاولة إضافة المنتج: ${item.title}");
    print("🔗 رابط الصورة: ${item.imgUrl}");
  }

  Future<void> insert(String tableName, ProductIteam item) async {
    Map<String, dynamic> toMap = {
      'title': item.title,
      'image': item.imgUrl,
      'price': item.price,
      'description': item.description,
      'category': item.Category,
      'quantity': item.quantity,
    };
    final db = await database;
    await db.insert(
      tableName,
      toMap,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateProduct(
      String tableName, String title, int newQuantity, double newPrice) async {
    final db = await database;
    await db.update(
      tableName,
      {
        'quantity': newQuantity,
        'price': newPrice,
      },
      where: 'title = ?',
      whereArgs: [title],
    );
  }

  Future<void> deleteProduct(String tableName, ProductIteam item) async {
    final db = await database;

    if (tableName == "Cart") {
      List<Map<String, dynamic>> result = await db.query(
        tableName,
        columns: ['quantity', 'price'],
        where: 'title = ?',
        whereArgs: [item.title],
      );

      if (result.isNotEmpty) {
        int currentQuantity = result.first['quantity'] as int;
        double originalPrice = item.price;
        double totalPrice = result.first['price'] as double;

        if (currentQuantity > 1) {
          int newQuantity = currentQuantity - 1;
          double newPrice = totalPrice - originalPrice;

          await updateProduct(tableName, item.title, newQuantity, newPrice);
        } else {
          await db
              .delete(tableName, where: 'title = ?', whereArgs: [item.title]);
        }
      }
    } else {
      await db.delete(tableName, where: 'title = ?', whereArgs: [item.title]);
    }
  }

  Future<List<ProductIteam>> getAllItems(String tableName) async {
    final db = await database;
    List<Map<String, dynamic>> products = await db.query(tableName);
    return products.map((product) => ProductIteam.fromJson(product)).toList();
  }

  Future<void> printCartItems() async {
    final db = await database;
    final items = await db.query("Cart");
    print("🛒 محتويات السلة: $items");
  }
}
