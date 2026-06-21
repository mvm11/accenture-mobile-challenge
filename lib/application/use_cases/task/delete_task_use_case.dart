import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';

class DeleteTaskUseCase {
  final TaskGateway _gateway;

  DeleteTaskUseCase(this._gateway);

  Future<void> call(String taskId) => _gateway.delete(taskId);
}
