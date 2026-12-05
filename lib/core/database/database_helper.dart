import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._();
  static final instance = DatabaseHelper._();

  Database? _database;

  Future<Database> get database async {
    _database ??= await _open();
    return _database!;
  }

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), 'mipeso_salud.db');
    return openDatabase(path, version: 1, onCreate: _create);
  }

  Future<void> _create(Database db, int version) async {
    await db.execute('''
      CREATE TABLE evaluations (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL,
        evaluation_type TEXT NOT NULL,
        sex TEXT,
        age TEXT,
        weight REAL,
        height REAL,
        bmi REAL,
        gestational_week INTEGER,
        pregestational_weight REAL,
        gained_weight REAL,
        result_code TEXT NOT NOT NULL,
        first_name TEXT,
        last_name TEXT,
        document_id TEXT,
        community TEXT
      )
    ''');
  }
}
