import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../design_system/organisms/category_list.dart';
import '../../design_system/foundation/app_theme.dart';
import 'categories_controller.dart';
import 'widgets/category_form_sheet.dart';
import '../tasks/tasks_page.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoriesController>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<CategoriesController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: CategoryList(
        categories: ctrl.categories,
        taskCounts: ctrl.taskCounts,
        isLoading: ctrl.isLoading,
        onEdit: (cat) => CategoryFormSheet.show(context, editingCategory: cat),
        onDelete: (cat) => _confirmDelete(context, ctrl, cat.id, cat.name),
        onViewTasks: (cat) async {
          await Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => TasksPage(category: cat)));
          if (context.mounted) ctrl.load();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => CategoryFormSheet.show(context),
        backgroundColor: AppFoundation.primaryAction,
        foregroundColor: Colors.white,
        tooltip: 'New category',
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    CategoriesController ctrl,
    String categoryId,
    String categoryName,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete category'),
        content: Text(
          'Delete "$categoryName"?\n\nTasks assigned to this category will become uncategorized.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppFoundation.destructiveAction,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ctrl.deleteCategory(categoryId);
    }
  }
}
