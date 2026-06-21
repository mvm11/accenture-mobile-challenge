import '../entities/task.dart';
import '../value_objects/paginated_result.dart';

abstract class TaskGateway {
  /// Returns a paginated slice of tasks.
  ///
  /// [page] is zero-based. [pageSize] controls how many items per page.
  /// [categoryId] narrows results to a single category; null means all categories.
  /// [onlyCompleted] when non-null filters by completion status.
  Future<PaginatedResult<Task>> findAll({
    int page = 0,
    int pageSize = 20,
    String? categoryId,
    bool? onlyCompleted,
  });

  Future<Task?> findById(String id);

  /// Creates or updates a task (upsert by id).
  Future<void> save(Task task);

  Future<void> delete(String id);

  /// Removes all tasks that belong to [categoryId].
  /// Used when a category is deleted to keep data consistent.
  Future<void> deleteAllByCategory(String categoryId);

  /// Returns the total number of tasks matching the given filters.
  /// Used to calculate pagination metadata without loading all items.
  Future<int> count({String? categoryId, bool? onlyCompleted});
}
