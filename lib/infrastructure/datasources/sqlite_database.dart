import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqliteDatabase {
  static const _dbName = 'todo_app.db';
  static const _dbVersion = 1;

  static final SqliteDatabase instance = SqliteDatabase._();

  Database? _db;

  SqliteDatabase._();

  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onConfigure: (db) async {
        // Enforce FK constraints so deleteAllByCategory and ON DELETE SET NULL work.
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories (
        id        TEXT PRIMARY KEY,
        name      TEXT NOT NULL,
        color_hex TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE tasks (
        id           TEXT PRIMARY KEY,
        title        TEXT NOT NULL,
        description  TEXT,
        is_completed INTEGER NOT NULL DEFAULT 0,
        category_id  TEXT,
        created_at   TEXT NOT NULL,
        FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
      )
    ''');

    // Indexes that back the two most common query filters.
    await db.execute(
      'CREATE INDEX idx_tasks_category_id  ON tasks(category_id)',
    );
    await db.execute(
      'CREATE INDEX idx_tasks_is_completed ON tasks(is_completed)',
    );
  }

  // ignore: no-empty-block
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // v2, v3 … migrations will go here in order.
  }
}
