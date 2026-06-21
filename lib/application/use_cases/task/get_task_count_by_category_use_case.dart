import 'package:accenture_mobile_challenge/domain/gateways/task_gateway.dart';

class GetTaskCountByCategoryUseCase {
  final TaskGateway _gateway;

  GetTaskCountByCategoryUseCase(this._gateway);

  Future<int> call(String categoryId) => _gateway.count(categoryId: categoryId);
}
