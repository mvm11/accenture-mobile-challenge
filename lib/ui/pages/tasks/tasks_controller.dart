// ignore_for_file: prefer_initializing_formals
import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:accenture_mobile_challenge/application/use_cases/category/get_all_categories_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/delete_task_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_tasks_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/save_task_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/toggle_task_completion_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';

class TasksController extends ChangeNotifier {
  final GetTasksUseCase _getTasks;
  final SaveTaskUseCase _saveTask;
  final DeleteTaskUseCase _deleteTask;
  final ToggleTaskCompletionUseCase _toggleCompletion;
  final GetAllCategoriesUseCase _getAllCategories;

  TasksController({
    required GetTasksUseCase getTasks,
    required SaveTaskUseCase saveTask,
    required DeleteTaskUseCase deleteTask,
    required ToggleTaskCompletionUseCase toggleCompletion,
    required GetAllCategoriesUseCase getAllCategories,
  }) : _getTasks = getTasks,
       _saveTask = saveTask,
       _deleteTask = deleteTask,
       _toggleCompletion = toggleCompletion,
       _getAllCategories = getAllCategories;

  static const int _pageSize = 20;

  List<Task> _tasks = [];
  List<Category> _categories = [];
  String? _selectedCategoryId;
  int _page = 0;
  bool _hasMore = true;
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  List<Category> get categories => _categories;
  Map<String, Category> get categoriesById => {
    for (final c in _categories) c.id: c,
  };
  String? get selectedCategoryId => _selectedCategoryId;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;

  Future<void> init() async {
    await Future.wait([_loadCategories(), _resetAndFetch()]);
  }

  Future<void> initForCategory(String categoryId) async {
    _selectedCategoryId = categoryId;
    await Future.wait([_loadCategories(), _resetAndFetch()]);
  }

  Future<void> _loadCategories() async {
    _categories = await _getAllCategories();
    notifyListeners();
  }

  void selectCategory(String? categoryId) {
    if (_selectedCategoryId == categoryId) return;
    _selectedCategoryId = categoryId;
    _resetAndFetch();
  }

  Future<void> refresh() => _resetAndFetch();

  Future<void> loadMore() async {
    if (_isLoading || !_hasMore) return;
    await _fetchPage();
  }

  Future<void> _resetAndFetch() async {
    _tasks = [];
    _page = 0;
    _hasMore = true;
    _error = null;
    _isLoading = true;
    notifyListeners();
    await _fetchPage();
  }

  Future<void> _fetchPage() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _getTasks(
        page: _page,
        pageSize: _pageSize,
        categoryId: _selectedCategoryId,
      );
      _tasks = [..._tasks, ...result.items];
      _hasMore = result.hasNextPage;
      _page++;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveTask({
    String? id,
    required String title,
    String? description,
    String? categoryId,
  }) async {
    await _saveTask(
      id: id,
      title: title,
      description: description,
      categoryId: categoryId,
    );
    await _resetAndFetch();
  }

  Future<void> toggleCompletion(String taskId) async {
    // Optimistic update: flip locally so the UI responds instantly.
    final index = _tasks.indexWhere((t) => t.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      notifyListeners();
    }
    await _toggleCompletion(taskId);
  }

  Future<void> deleteTask(String taskId) async {
    // Optimistic: remove from local list immediately.
    _tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
    await _deleteTask(taskId);
  }
}
