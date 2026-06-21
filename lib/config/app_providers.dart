import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/delete_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/get_all_categories_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/save_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/delete_task_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_tasks_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/save_task_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_task_count_by_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/toggle_task_completion_use_case.dart';
import 'package:accenture_mobile_challenge/domain/gateways/category_gateway.dart';
import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';
import 'package:accenture_mobile_challenge/infrastructure/datasources/sqlite_database.dart';
import 'package:accenture_mobile_challenge/infrastructure/driven_adapters/category_sqlite_adapter.dart';
import 'package:accenture_mobile_challenge/infrastructure/driven_adapters/task_sqlite_adapter.dart';
import 'package:accenture_mobile_challenge/infrastructure/services/remote_config_service.dart';
import 'package:accenture_mobile_challenge/ui/controllers/theme_controller.dart';
import 'package:accenture_mobile_challenge/ui/pages/categories/categories_controller.dart';
import 'package:accenture_mobile_challenge/ui/pages/tasks/tasks_controller.dart';

class AppProviders extends StatelessWidget {
  final Widget child;
  final RemoteConfigService remoteConfig;

  const AppProviders({super.key, required this.child, required this.remoteConfig});

  @override
  Widget build(BuildContext context) {
    // Infrastructure singletons — built once, reused everywhere.
    final db = SqliteDatabase.instance;
    final CategoryGateway categoryGateway = CategorySqliteAdapter(source: db);
    final TaskGateway taskGateway = TaskSqliteAdapter(source: db);

    return MultiProvider(
      providers: [
        // ── Use cases ──────────────────────────────────────────
        Provider(create: (_) => GetAllCategoriesUseCase(categoryGateway)),
        Provider(create: (_) => SaveCategoryUseCase(categoryGateway)),
        Provider(create: (_) => DeleteCategoryUseCase(categoryGateway)),
        Provider(create: (_) => GetTasksUseCase(taskGateway)),
        Provider(create: (_) => GetTaskCountByCategoryUseCase(taskGateway)),
        Provider(create: (_) => SaveTaskUseCase(taskGateway)),
        Provider(create: (_) => DeleteTaskUseCase(taskGateway)),
        Provider(create: (_) => ToggleTaskCompletionUseCase(taskGateway)),

        // ── Controllers ────────────────────────────────────────
        ChangeNotifierProvider(
          create: (_) => ThemeController(remoteConfig),
        ),
        ChangeNotifierProvider(
          create: (ctx) => CategoriesController(
            getAllCategories: ctx.read(),
            saveCategory: ctx.read(),
            deleteCategory: ctx.read(),
            getTaskCount: ctx.read(),
          ),
        ),
        ChangeNotifierProvider(
          create: (ctx) => TasksController(
            getTasks: ctx.read(),
            saveTask: ctx.read(),
            deleteTask: ctx.read(),
            toggleCompletion: ctx.read(),
            getAllCategories: ctx.read(),
          ),
        ),
      ],
      child: child,
    );
  }
}
