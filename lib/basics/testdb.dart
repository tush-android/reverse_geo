import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class Testdb {
  static Database? _db;
  static Future<Database> getDatabase() async {
    if (_db != null) return _db!;
    String path = join(await getDatabasesPath(), 'user_info.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute('''
          CREATE TABLE users1(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            age INTEGER NOT NULL
            )''');
      },
    );
    return _db!;
  }

  static Future<void> insertdata(String name, int age) async {
    final db = await getDatabase();
    await db.insert('users1', {'name': name, 'age': age});
  }

  static Future<List<Map<String, dynamic>>> getData() async {
    final db = await getDatabase();
    return await db.query('users1');
  }

  static Future<void> deleteuser(int id) async {
    final db = await getDatabase();
    await db.delete('users1', where: 'id = ?', whereArgs: [id]);
  }

  static Future<void> updateuser(int id, String name, int age) async {
    final db = await getDatabase();
    await db.update('users1', {'name': name, 'age': age},
        where: 'id = ?', whereArgs: [id]);
  }
  //use static because of use accss theme directly without creating an object of the class.
}
