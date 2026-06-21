import 'package:flutter/material.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../atoms/app_empty_state.dart';
import '../molecules/task_card.dart';
import '../tokens/app_spacing.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final Map<String, Category> categoriesById;
  final bool isLoading;
  final bool hasMore;
  final VoidCallback onLoadMore;
  final void Function(Task) onToggle;
  final void Function(Task) onDelete;
  final void Function(Task) onTap;

  const TaskList({
    super.key,
    required this.tasks,
    required this.categoriesById,
    required this.isLoading,
    required this.hasMore,
    required this.onLoadMore,
    required this.onToggle,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (!isLoading && tasks.isEmpty) {
      return const AppEmptyState(
        icon: Icons.check_box_outline_blank_rounded,
        title: 'No tasks yet',
        subtitle: 'Tap the + button to add your first task',
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollEndNotification &&
            notification.metrics.extentAfter < 200 &&
            hasMore &&
            !isLoading) {
          onLoadMore();
        }
        return false;
      },
      child: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.md),
        itemCount: tasks.length + (isLoading ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == tasks.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final task = tasks[index];
          return TaskCard(
            key: ValueKey(task.id),
            task: task,
            category: task.categoryId != null
                ? categoriesById[task.categoryId]
                : null,
            onToggle: () => onToggle(task),
            onDelete: () => onDelete(task),
            onTap: () => onTap(task),
          );
        },
      ),
    );
  }
}
