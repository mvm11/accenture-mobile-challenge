import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../../../design_system/atoms/app_button.dart';
import '../../../design_system/atoms/app_text_field.dart';
import '../../../design_system/foundation/app_theme.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/tokens/app_typography.dart';
import '../../../helpers/color_helper.dart';
import '../tasks_controller.dart';

class TaskFormSheet extends StatefulWidget {
  final Task? editingTask;
  final String? preselectedCategoryId;

  const TaskFormSheet({
    super.key,
    this.editingTask,
    this.preselectedCategoryId,
  });

  static Future<void> show(
    BuildContext context, {
    Task? editingTask,
    String? preselectedCategoryId,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.radiusLg),
        ),
      ),
      builder: (_) => TaskFormSheet(
        editingTask: editingTask,
        preselectedCategoryId: preselectedCategoryId,
      ),
    );
  }

  @override
  State<TaskFormSheet> createState() => _TaskFormSheetState();
}

class _TaskFormSheetState extends State<TaskFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descriptionCtrl;
  String? _selectedCategoryId;
  bool _categoryError = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.editingTask?.title);
    _descriptionCtrl = TextEditingController(
      text: widget.editingTask?.description,
    );
    _selectedCategoryId =
        widget.editingTask?.categoryId ?? widget.preselectedCategoryId;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final formValid = _formKey.currentState!.validate();
    final categoryValid = _selectedCategoryId != null;

    setState(() => _categoryError = !categoryValid);

    if (!formValid || !categoryValid) return;

    setState(() => _isSaving = true);

    try {
      await context.read<TasksController>().saveTask(
        id: widget.editingTask?.id,
        title: _titleCtrl.text,
        description: _descriptionCtrl.text.trim().isEmpty
            ? null
            : _descriptionCtrl.text.trim(),
        categoryId: _selectedCategoryId!,
      );
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<TasksController>().categories;
    final mediaQuery = MediaQuery.of(context);
    final bottomPadding =
        mediaQuery.viewInsets.bottom + mediaQuery.padding.bottom;
    final isEditing = widget.editingTask != null;
    final hasNoCategories = categories.isEmpty;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md + bottomPadding,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  isEditing ? 'Edit task' : 'New task',
                  style: AppTypography.headlineSm.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            if (hasNoCategories) ...[
              _NoCategoriesBanner(),
              const SizedBox(height: AppSpacing.md),
            ] else ...[
              AppTextField(
                label: 'Title',
                hint: 'What do you need to do?',
                controller: _titleCtrl,
                autofocus: true,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                label: 'Description (optional)',
                hint: 'Add more details...',
                controller: _descriptionCtrl,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.md),
              _CategorySelectorField(
                categories: categories,
                selectedId: _selectedCategoryId,
                hasError: _categoryError,
                onSelected: (id) => setState(() {
                  _selectedCategoryId = id;
                  if (id != null) _categoryError = false;
                }),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: isEditing ? 'Save changes' : 'Add task',
                isLoading: _isSaving,
                onPressed: _submit,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NoCategoriesBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppFoundation.primaryAction.withAlpha(15),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppFoundation.primaryAction.withAlpha(60)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            size: 20,
            color: AppFoundation.primaryAction,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'You need at least one category before adding tasks. Go to the Categories tab to create one.',
              style: AppTypography.bodySm.copyWith(
                color: AppFoundation.primaryAction,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategorySelectorField extends StatelessWidget {
  final List<Category> categories;
  final String? selectedId;
  final bool hasError;
  final ValueChanged<String?> onSelected;

  const _CategorySelectorField({
    required this.categories,
    required this.selectedId,
    required this.hasError,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Category',
              style: AppTypography.labelMd.copyWith(color: cs.onSurfaceVariant),
            ),
            Text(
              ' *',
              style: TextStyle(
                color: AppFoundation.destructiveAction,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: categories
              .map(
                (c) => _chip(
                  context: context,
                  label: c.name,
                  id: c.id,
                  color: ColorHelper.fromHex(c.colorHex),
                ),
              )
              .toList(),
        ),
        if (hasError) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Please select a category',
            style: AppTypography.bodySm.copyWith(
              color: AppFoundation.destructiveAction,
            ),
          ),
        ],
      ],
    );
  }

  Widget _chip({
    required BuildContext context,
    required String label,
    required String id,
    required Color color,
  }) {
    final cs = Theme.of(context).colorScheme;
    final isSelected = selectedId == id;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: isSelected ? color.withAlpha(30) : cs.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(
          color: isSelected ? color : cs.outline,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onSelected(id),
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          splashColor: color.withAlpha(40),
          highlightColor: color.withAlpha(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: Text(
              label,
              style: AppTypography.labelMd.copyWith(
                color: isSelected ? color : cs.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
