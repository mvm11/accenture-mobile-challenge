import 'package:flutter/material.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../foundation/app_theme.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';
import '../../helpers/color_helper.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final int taskCount;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onViewTasks;

  const CategoryCard({
    super.key,
    required this.category,
    required this.taskCount,
    required this.onEdit,
    required this.onDelete,
    required this.onViewTasks,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = ColorHelper.fromHex(category.colorHex);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onViewTasks,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              CircleAvatar(backgroundColor: color, radius: 14),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: AppTypography.bodyMd.copyWith(color: cs.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      taskCount == 1 ? '1 task' : '$taskCount tasks',
                      style: AppTypography.bodySm.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit_outlined, size: 20),
                color: cs.onSurfaceVariant,
                onPressed: onEdit,
                tooltip: 'Edit category',
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                color: AppFoundation.destructiveAction,
                onPressed: onDelete,
                tooltip: 'Delete category',
              ),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: cs.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
