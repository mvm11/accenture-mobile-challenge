import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../../design_system/organisms/task_list.dart';
import '../../design_system/tokens/app_spacing.dart';
import '../../design_system/foundation/app_theme.dart';
import '../../design_system/tokens/app_typography.dart';
import 'tasks_controller.dart';
import 'widgets/task_form_sheet.dart';

class TasksPage extends StatefulWidget {
  final Category category;

  const TasksPage({super.key, required this.category});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TasksController>().initForCategory(widget.category.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<TasksController>();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.category.name),
            Text(
              '${ctrl.tasks.length} task${ctrl.tasks.length == 1 ? '' : 's'}',
              style: AppTypography.bodySm.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
      body: ctrl.error != null
          ? _ErrorView(
              message: ctrl.error!,
              onRetry: () => ctrl.initForCategory(widget.category.id),
            )
          : TaskList(
              tasks: ctrl.tasks,
              categoriesById: const {},
              isLoading: ctrl.isLoading,
              hasMore: ctrl.hasMore,
              onLoadMore: ctrl.loadMore,
              onToggle: (task) => ctrl.toggleCompletion(task.id),
              onDelete: (task) => _confirmDelete(context, ctrl, task.id),
              onTap: (task) => TaskFormSheet.show(context, editingTask: task),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => TaskFormSheet.show(
          context,
          preselectedCategoryId: widget.category.id,
        ),
        backgroundColor: AppFoundation.primaryAction,
        foregroundColor: Colors.white,
        tooltip: 'New task',
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    TasksController ctrl,
    String taskId,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete task'),
        content: const Text('Are you sure? This action cannot be undone.'),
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
    if (confirmed == true) ctrl.deleteTask(taskId);
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: AppSpacing.md),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.md),
            ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
