import 'package:sqflite/sqflite.dart';

import '../../domain/entities/task.dart';
import '../../domain/gateways/task_gateway.dart';
import '../../domain/value_objects/paginated_result.dart';
import '../datasources/sqlite_database.dart';
import '../mappers/task_mapper.dart';

class TaskSqliteAdapter implements TaskGateway {
  final SqliteDatabase _source;

  TaskSqliteAdapter({SqliteDatabase? source})
    : _source = source ?? SqliteDatabase.instance;

  Future<Database> get _db async => _source.database;

  @override
  Future<PaginatedResult<Task>> findAll({
    int page = 0,
    int pageSize = 20,
    String? categoryId,
    bool? onlyCompleted,
  }) async {
    final db = await _db;
    final (where, args) = _filters(categoryId, onlyCompleted);

    final total = await count(
      categoryId: categoryId,
      onlyCompleted: onlyCompleted,
    );

    final rows = await db.query(
      'tasks',
      where: where.isEmpty ? null : where,
      whereArgs: args.isEmpty ? null : args,
      orderBy: 'created_at DESC',
      limit: pageSize,
      offset: page * pageSize,
    );

    return PaginatedResult(
      items: rows.map(TaskMapper.fromMap).toList(),
      page: page,
      pageSize: pageSize,
      totalItems: total,
    );
  }

  @override
  Future<Task?> findById(String id) async {
    final db = await _db;
    final rows = await db.query(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : TaskMapper.fromMap(rows.first);
  }

  @override
  Future<void> save(Task task) async {
    final db = await _db;
    await db.insert(
      'tasks',
      TaskMapper.toMap(task),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> delete(String id) async {
    final db = await _db;
    await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> deleteAllByCategory(String categoryId) async {
    final db = await _db;
    await db.delete('tasks', where: 'category_id = ?', whereArgs: [categoryId]);
  }

  @override
  Future<int> count({String? categoryId, bool? onlyCompleted}) async {
    final db = await _db;
    final (where, args) = _filters(categoryId, onlyCompleted);

    final sql =
        'SELECT COUNT(*) AS n FROM tasks'
        '${where.isEmpty ? '' : ' WHERE $where'}';

    final result = await db.rawQuery(sql, args.isEmpty ? null : args);
    return Sqflite.firstIntValue(result) ?? 0;
  }

  /// Builds the WHERE clause and bound arguments from optional filter values.
  (String, List<dynamic>) _filters(String? categoryId, bool? onlyCompleted) {
    final conditions = <String>[];
    final args = <dynamic>[];

    if (categoryId != null) {
      conditions.add('category_id = ?');
      args.add(categoryId);
    }

    if (onlyCompleted != null) {
      conditions.add('is_completed = ?');
      args.add(onlyCompleted ? 1 : 0);
    }

    return (conditions.join(' AND '), args);
  }
}
