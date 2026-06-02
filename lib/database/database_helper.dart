import 'package:checklist/models/check_list_item.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('checklist.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        checkedAt TEXT
      )
    ''');
  }

  Future<int> createItem(ChecklistItem item) async {
    final db = await instance.database;
    return await db.insert('items', item.toMap());
  }

  Future<List<ChecklistItem>> readAllItems() async {
    final db = await instance.database;

    final result = await db.query('items');

    return result.map((json) => ChecklistItem.fromMap(json)).toList();
  }

  Future<int> updateItem(ChecklistItem item) async {
    final db = await instance.database;

    return db.update(
      'items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteItem(int id) async {
    final db = await instance.database;

    return db.delete(
      'items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
