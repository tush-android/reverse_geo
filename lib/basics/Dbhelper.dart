import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

Database? _database;

class Dbhelper {
  Future get database async {
    if (_database != null) return _database;
    _database = await _initializeDatabase('local.db');
    return _database;
  }

  Future _initializeDatabase(String filepath) async {
    final dbpath = await getDatabasesPath();
    final path = join(dbpath, filepath);
    return await openDatabase(path, version: 1, onCreate: _createdb);
  }

  Future<void> _createdb(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        age INTEGER NOT NULL,
      )
    ''');
  }

  Future<void> insertuser(String name, int age) async {
    final db = await Dbhelper().database;
    await db.insert('users', {'name': name, 'age': age});
  }
}
