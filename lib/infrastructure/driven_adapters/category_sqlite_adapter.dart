import 'package:sqflite/sqflite.dart';

import '../../domain/entities/category.dart';
import '../../domain/gateways/category_gateway.dart';
import '../datasources/sqlite_database.dart';
import '../mappers/category_mapper.dart';

class CategorySqliteAdapter implements CategoryGateway {
  final SqliteDatabase _source;

  CategorySqliteAdapter({SqliteDatabase? source})
      : _source = source ?? SqliteDatabase.instance;

  Future<Database> get _db async => _source.database;

  @override
  Future<List<Category>> findAll() async {
    final db = await _db;
    final rows = await db.query('categories', orderBy: 'name ASC');
    return rows.map(CategoryMapper.fromMap).toList();
  }

  @override
  Future<Category?> findById(String id) async {
    final db = await _db;
    final rows = await db.query(
      'categories',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : CategoryMapper.fromMap(rows.first);
  }

  @override
  Future<void> save(Category category) async {
    final db = await _db;
    await db.insert(
      'categories',
      CategoryMapper.toMap(category),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete('categories', where: 'id = ?', whereArgs: [id]);
  }
}
