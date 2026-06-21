import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import 'package:accenture_mobile_challenge/domain/gateways/category_gateway.dart';

class GetAllCategoriesUseCase {
  final CategoryGateway _gateway;

  GetAllCategoriesUseCase(this._gateway);

  Future<List<Category>> call() => _gateway.findAll();
}
