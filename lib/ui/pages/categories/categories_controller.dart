// ignore_for_file: prefer_initializing_formals
import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:accenture_mobile_challenge/application/use_cases/category/delete_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/get_all_categories_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/save_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_task_count_by_category_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';

class CategoriesController extends ChangeNotifier {
  final GetAllCategoriesUseCase _getAllCategories;
  final SaveCategoryUseCase _saveCategory;
  final DeleteCategoryUseCase _deleteCategory;
  final GetTaskCountByCategoryUseCase _getTaskCount;

  CategoriesController({
    required GetAllCategoriesUseCase getAllCategories,
    required SaveCategoryUseCase saveCategory,
    required DeleteCategoryUseCase deleteCategory,
    required GetTaskCountByCategoryUseCase getTaskCount,
  }) : _getAllCategories = getAllCategories,
       _saveCategory = saveCategory,
       _deleteCategory = deleteCategory,
       _getTaskCount = getTaskCount;

  List<Category> _categories = [];
  Map<String, int> _taskCounts = {};
  bool _isLoading = false;
  String? _error;

  List<Category> get categories => _categories;
  Map<String, int> get taskCounts => _taskCounts;
  int taskCountFor(String categoryId) => _taskCounts[categoryId] ?? 0;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _categories = await _getAllCategories();
      await _refreshTaskCounts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Called by TasksController after any task mutation to keep counts fresh.
  Future<void> refreshTaskCounts() => _refreshTaskCounts();

  Future<void> _refreshTaskCounts() async {
    if (_categories.isEmpty) return;
    final counts = await Future.wait(
      _categories.map((c) => _getTaskCount(c.id)),
    );
    _taskCounts = {
      for (var i = 0; i < _categories.length; i++) _categories[i].id: counts[i],
    };
    notifyListeners();
  }

  Future<void> saveCategory({
    String? id,
    required String name,
    required String colorHex,
  }) async {
    await _saveCategory(id: id, name: name, colorHex: colorHex);
    await load();
  }

  Future<void> deleteCategory(String id) async {
    _categories.removeWhere((c) => c.id == id);
    _taskCounts.remove(id);
    notifyListeners();
    await _deleteCategory(id);
  }
}
