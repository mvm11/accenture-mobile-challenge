import '../../domain/entities/category.dart';

class CategoryMapper {
  const CategoryMapper._();

  static Category fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: map['name'] as String,
      colorHex: map['color_hex'] as String,
    );
  }

  static Map<String, dynamic> toMap(Category category) {
    return {
      'id': category.id,
      'name': category.name,
      'color_hex': category.colorHex,
    };
  }
}
