import 'package:flutter/material.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../atoms/category_chip_atom.dart';
import '../foundation/app_theme.dart';
import '../tokens/app_spacing.dart';
import '../tokens/app_typography.dart';
import '../../helpers/color_helper.dart';
import '../../helpers/date_formatter.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final Category? category;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.task,
    this.category,
    required this.onToggle,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isCompleted = task.isCompleted;
    final contentColor = isCompleted ? cs.onSurfaceVariant : cs.onSurface;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Checkbox(
                value: isCompleted,
                onChanged: (_) => onToggle(),
                activeColor: AppFoundation.checkboxActive,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: AppTypography.bodyMd.copyWith(
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: cs.onSurfaceVariant,
                        color: contentColor,
                      ),
                    ),
                    if (task.description != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        task.description!,
                        style: AppTypography.bodySm.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        if (category != null) ...[
                          CategoryChipAtom(
                            name: category!.name,
                            color: ColorHelper.fromHex(category!.colorHex),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                        ],
                        Text(
                          DateFormatter.relative(task.createdAt),
                          style: AppTypography.labelSm.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                color: cs.onSurfaceVariant,
                onPressed: onDelete,
                tooltip: 'Delete task',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
