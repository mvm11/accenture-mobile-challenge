import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';

void main() {
  const category = Category(id: 'cat-1', name: 'Work', colorHex: '#FF6B6B');

  group('Category', () {
    test('stores all fields correctly', () {
      expect(category.id, 'cat-1');
      expect(category.name, 'Work');
      expect(category.colorHex, '#FF6B6B');
    });

    group('copyWith', () {
      test('updates name only', () {
        final updated = category.copyWith(name: 'Personal');
        expect(updated.name, 'Personal');
        expect(updated.id, category.id);
        expect(updated.colorHex, category.colorHex);
      });

      test('updates colorHex only', () {
        final updated = category.copyWith(colorHex: '#00FF00');
        expect(updated.colorHex, '#00FF00');
        expect(updated.id, category.id);
        expect(updated.name, category.name);
      });

      test('updates all fields', () {
        final updated = category.copyWith(
          id: 'cat-99',
          name: 'New',
          colorHex: '#000000',
        );
        expect(updated.id, 'cat-99');
        expect(updated.name, 'New');
        expect(updated.colorHex, '#000000');
      });

      test('preserves all fields when no args passed', () {
        final copy = category.copyWith();
        expect(copy.id, category.id);
        expect(copy.name, category.name);
        expect(copy.colorHex, category.colorHex);
      });
    });

    group('equality', () {
      test('same id means equal regardless of other fields', () {
        const other = Category(
          id: 'cat-1',
          name: 'Different',
          colorHex: '#000',
        );
        expect(category == other, isTrue);
      });

      test('different ids are not equal', () {
        const other = Category(id: 'cat-2', name: 'Work', colorHex: '#FF6B6B');
        expect(category == other, isFalse);
      });

      test('a category is equal to itself', () {
        expect(category == category, isTrue);
      });
    });

    group('hashCode', () {
      test('same id produces same hashCode', () {
        const other = Category(
          id: 'cat-1',
          name: 'Something else',
          colorHex: '#ABC',
        );
        expect(category.hashCode, other.hashCode);
      });

      test('different ids produce different hashCodes', () {
        const other = Category(id: 'cat-2', name: 'Work', colorHex: '#FF6B6B');
        expect(category.hashCode, isNot(other.hashCode));
      });
    });
  });
}
