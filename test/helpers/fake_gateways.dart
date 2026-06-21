import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import 'package:accenture_mobile_challenge/domain/gateways/category_gateway.dart';
import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';
import 'package:accenture_mobile_challenge/domain/value_objects/paginated_result.dart';

class FakeCategoryGateway implements CategoryGateway {
  final List<Category> _store = [];
  Exception? _findAllError;

  void seed(List<Category> categories) {
    _store
      ..clear()
      ..addAll(categories);
  }

  void throwOnFindAll(Exception error) => _findAllError = error;

  List<Category> get store => List.unmodifiable(_store);

  @override
  Future<List<Category>> findAll() async {
    if (_findAllError != null) throw _findAllError!;
    return List.of(_store);
  }

  @override
  Future<Category?> findById(String id) async =>
      _store.where((c) => c.id == id).firstOrNull;

  @override
  Future<void> save(Category category) async {
    _store.removeWhere((c) => c.id == category.id);
    _store.add(category);
  }

  @override
  Future<void> delete(String id) async =>
      _store.removeWhere((c) => c.id == id);
}

class FakeTaskGateway implements TaskGateway {
  final List<Task> _store = [];

  void seed(List<Task> tasks) {
    _store
      ..clear()
      ..addAll(tasks);
  }

  List<Task> get store => List.unmodifiable(_store);

  @override
  Future<PaginatedResult<Task>> findAll({
    int page = 0,
    int pageSize = 20,
    String? categoryId,
    bool? onlyCompleted,
  }) async {
    final filtered = _store.where((t) {
      if (categoryId != null && t.categoryId != categoryId) return false;
      if (onlyCompleted != null && t.isCompleted != onlyCompleted) return false;
      return true;
    }).toList();

    final total = filtered.length;
    final start = page * pageSize;
    final end = (start + pageSize).clamp(0, total);
    final items = start < total ? filtered.sublist(start, end) : <Task>[];

    return PaginatedResult(
      items: items,
      page: page,
      pageSize: pageSize,
      totalItems: total,
    );
  }

  @override
  Future<Task?> findById(String id) async =>
      _store.where((t) => t.id == id).firstOrNull;

  @override
  Future<void> save(Task task) async {
    _store.removeWhere((t) => t.id == task.id);
    _store.add(task);
  }

  @override
  Future<void> delete(String id) async =>
      _store.removeWhere((t) => t.id == id);

  @override
  Future<void> deleteAllByCategory(String categoryId) async =>
      _store.removeWhere((t) => t.categoryId == categoryId);

  @override
  Future<int> count({String? categoryId, bool? onlyCompleted}) async {
    return _store.where((t) {
      if (categoryId != null && t.categoryId != categoryId) return false;
      if (onlyCompleted != null && t.isCompleted != onlyCompleted) return false;
      return true;
    }).length;
  }
}
