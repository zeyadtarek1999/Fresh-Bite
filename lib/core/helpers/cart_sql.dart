import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:bakeHouse/features/home/domain/entities/products_entity.dart';

class CartDatabaseService {
  static final CartDatabaseService _instance = CartDatabaseService._internal();
  factory CartDatabaseService() => _instance;
  CartDatabaseService._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'cart.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute('''
          CREATE TABLE cart (
            id INTEGER PRIMARY KEY,
            name TEXT,
            description TEXT,
            image TEXT,
            inStock INTEGER,
            isVisible INTEGER,
            visibleTuesday INTEGER,
            price INTEGER,
            salePrice REAL,
            createdAt TEXT
            
          )
        ''');
      },
    );
  }

  Future<void> insertProduct(ProductEntity product) async {
    final db = await database;
    await db.insert(
      'cart',
      {
        'id': product.id,
        'name': product.name,
        'description': product.description,
        'image': product.image,
        'inStock': product.inStock,
        'isVisible': product.isVisible,
        'visibleTuesday': product.visibleTuesday,
        'price': product.price,
        'salePrice': product.salePrice,
        'createdAt': product.createdAt,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ProductEntity>> getAllCartProducts() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart');

    return List.generate(maps.length, (i) {
      return ProductEntity(
        id: maps[i]['id'],
        name: maps[i]['name'],
        description: maps[i]['description'],
        image: maps[i]['image'],
        inStock: maps[i]['inStock'],
        isVisible: maps[i]['isVisible'],
        visibleTuesday: maps[i]['visibleTuesday'],
        price: maps[i]['price'],
        salePrice: maps[i]['salePrice'],
        createdAt: maps[i]['createdAt'],
        categories: [], // Handle categories separately if needed
      );
    });
  }

  Future<void> deleteProduct(int id) async {
    final db = await database;
    await db.delete(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart');
  }

  Future<bool> isInCart(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
    return maps.isNotEmpty;
  }
  Future<int> getCartProductCount() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart');
    return maps.length; // Return the number of products in the cart
  }
}