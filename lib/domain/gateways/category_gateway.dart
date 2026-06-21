import '../entities/category.dart';

abstract class CategoryGateway {
  /// Returns all categories. Categories are few by nature so no pagination is needed.
  Future<List<Category>> findAll();

  Future<Category?> findById(String id);

  /// Creates or updates a category (upsert by id).
  Future<void> save(Category category);

  Future<void> delete(String id);
}
