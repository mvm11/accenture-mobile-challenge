import 'package:accenture_mobile_challenge/domain/gateways/category_gateway.dart';

/// Deletes a category by id.
///
/// Tasks that belong to the deleted category are NOT removed — the database
/// FK (ON DELETE SET NULL) automatically uncategorizes them so the user
/// does not lose their work.
class DeleteCategoryUseCase {
  final CategoryGateway _gateway;

  DeleteCategoryUseCase(this._gateway);

  Future<void> call(String categoryId) => _gateway.delete(categoryId);
}
