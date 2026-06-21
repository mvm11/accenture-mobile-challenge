import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import 'package:accenture_mobile_challenge/infrastructure/mappers/category_mapper.dart';

void main() {
  const category = Category(id: 'cat-1', name: 'Work', colorHex: '#FF6B6B');

  const map = {'id': 'cat-1', 'name': 'Work', 'color_hex': '#FF6B6B'};

  group('CategoryMapper', () {
    group('fromMap', () {
      test('maps all fields correctly', () {
        final result = CategoryMapper.fromMap(map);
        expect(result.id, 'cat-1');
        expect(result.name, 'Work');
        expect(result.colorHex, '#FF6B6B');
      });

      test('produces a Category instance', () {
        final result = CategoryMapper.fromMap(map);
        expect(result, isA<Category>());
      });
    });

    group('toMap', () {
      test('maps all fields correctly', () {
        final result = CategoryMapper.toMap(category);
        expect(result['id'], 'cat-1');
        expect(result['name'], 'Work');
        expect(result['color_hex'], '#FF6B6B');
      });

      test('produces a map with exactly three keys', () {
        final result = CategoryMapper.toMap(category);
        expect(result.keys, containsAll(['id', 'name', 'color_hex']));
        expect(result.length, 3);
      });
    });

    group('roundtrip', () {
      test('entity → map → entity preserves all fields', () {
        final roundtripped = CategoryMapper.fromMap(
          CategoryMapper.toMap(category),
        );
        expect(roundtripped.id, category.id);
        expect(roundtripped.name, category.name);
        expect(roundtripped.colorHex, category.colorHex);
      });

      test('map → entity → map preserves all fields', () {
        final roundtripped = CategoryMapper.toMap(CategoryMapper.fromMap(map));
        expect(roundtripped['id'], map['id']);
        expect(roundtripped['name'], map['name']);
        expect(roundtripped['color_hex'], map['color_hex']);
      });
    });
  });
}
