import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';
import 'package:accenture_mobile_challenge/domain/value_objects/paginated_result.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';

class GetTasksUseCase {
  final TaskGateway _gateway;

  GetTasksUseCase(this._gateway);

  Future<PaginatedResult<Task>> call({
    int page = 0,
    int pageSize = 20,
    String? categoryId,
    bool? onlyCompleted,
  }) {
    return _gateway.findAll(
      page: page,
      pageSize: pageSize,
      categoryId: categoryId,
      onlyCompleted: onlyCompleted,
    );
  }
}
