import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';

class ToggleTaskCompletionUseCase {
  final TaskGateway _gateway;

  ToggleTaskCompletionUseCase(this._gateway);

  /// Flips the completion status of the task with [taskId].
  /// Silently ignores the call if the task no longer exists.
  Future<void> call(String taskId) async {
    final task = await _gateway.findById(taskId);
    if (task == null) return;
    await _gateway.save(task.copyWith(isCompleted: !task.isCompleted));
  }
}
