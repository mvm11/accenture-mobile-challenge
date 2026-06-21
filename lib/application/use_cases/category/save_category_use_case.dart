import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import 'package:accenture_mobile_challenge/domain/gateways/category_gateway.dart';
import 'package:uuid/uuid.dart';

class SaveCategoryUseCase {
  final CategoryGateway _gateway;
  final Uuid _uuid;

  SaveCategoryUseCase(this._gateway, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  /// Creates a new category when [id] is null, updates the existing one otherwise.
  Future<void> call({
    String? id,
    required String name,
    required String colorHex,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Category name cannot be empty');
    }

    final category = Category(
      id: id ?? _uuid.v4(),
      name: trimmedName,
      colorHex: colorHex,
    );

    await _gateway.save(category);
  }
}
