import 'package:flutter/material.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../atoms/app_empty_state.dart';
import '../molecules/category_card.dart';
import '../tokens/app_spacing.dart';

class CategoryList extends StatelessWidget {
  final List<Category> categories;
  final Map<String, int> taskCounts;
  final bool isLoading;
  final void Function(Category) onEdit;
  final void Function(Category) onDelete;
  final void Function(Category) onViewTasks;

  const CategoryList({
    super.key,
    required this.categories,
    required this.taskCounts,
    required this.isLoading,
    required this.onEdit,
    required this.onDelete,
    required this.onViewTasks,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (categories.isEmpty) {
      return const AppEmptyState(
        icon: Icons.category_outlined,
        title: 'No categories yet',
        subtitle: 'Tap the + button to create your first category',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: categories.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final cat = categories[index];
        return CategoryCard(
          key: ValueKey(cat.id),
          category: cat,
          taskCount: taskCounts[cat.id] ?? 0,
          onEdit: () => onEdit(cat),
          onDelete: () => onDelete(cat),
          onViewTasks: () => onViewTasks(cat),
        );
      },
    );
  }
}
