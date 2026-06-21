import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';
import 'package:uuid/uuid.dart';

class SaveTaskUseCase {
  final TaskGateway _gateway;
  final Uuid _uuid;

  SaveTaskUseCase(this._gateway, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  /// Creates a new task when [id] is null, updates the existing one otherwise.
  ///
  /// When updating, [isCompleted] and [createdAt] are preserved from the stored
  /// task so this use case cannot accidentally reset completion state.
  Future<void> call({
    String? id,
    required String title,
    String? description,
    String? categoryId,
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) throw ArgumentError('Task title cannot be empty');

    final existing = id != null ? await _gateway.findById(id) : null;

    final task = Task(
      id: id ?? _uuid.v4(),
      title: trimmedTitle,
      description: description?.trim().isNotEmpty == true
          ? description!.trim()
          : null,
      isCompleted: existing?.isCompleted ?? false,
      categoryId: categoryId,
      createdAt: existing?.createdAt ?? DateTime.now(),
    );

    await _gateway.save(task);
  }
}
