// lib/services/db_helper.dart
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// Import condicional para web
// Crie um arquivo auxiliar para inicialização web: lib/services/sqflite_web_init.dart
import 'sqflite_web_init.dart' as web_init;

class DBHelper {
  static Database? _db;

  static Future<void> init() async {
    // Inicializa o backend web se disponível
    await web_init.initSqfliteWeb();

    if (_db != null) return;
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'controle_estoque.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE usuarios(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT,
          email TEXT UNIQUE,
          senha TEXT
        )
      ''');
      await db.execute('''
        CREATE TABLE produtos(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nome TEXT,
          categoria TEXT,
          quantidade INTEGER,
          preco REAL
        )
      ''');
    });
  }

  static Future<Database> get database async {
    if (_db == null) await init();
    return _db!;
  }
}
