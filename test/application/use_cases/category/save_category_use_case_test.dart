import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/save_category_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeCategoryGateway gateway;
  late SaveCategoryUseCase useCase;

  setUp(() {
    gateway = FakeCategoryGateway();
    useCase = SaveCategoryUseCase(gateway);
  });

  group('SaveCategoryUseCase', () {
    group('creating new categories (id = null)', () {
      test('saves a category with a generated id', () async {
        await useCase(name: 'Work', colorHex: '#FF6B6B');
        expect(gateway.store.length, 1);
        expect(gateway.store.first.id, isNotEmpty);
      });

      test('saves trimmed name', () async {
        await useCase(name: '  Work  ', colorHex: '#FF6B6B');
        expect(gateway.store.first.name, 'Work');
      });

      test('saves the provided colorHex', () async {
        await useCase(name: 'Work', colorHex: '#FF6B6B');
        expect(gateway.store.first.colorHex, '#FF6B6B');
      });

      test('generates unique ids for separate calls', () async {
        await useCase(name: 'Cat A', colorHex: '#111111');
        await useCase(name: 'Cat B', colorHex: '#222222');
        final ids = gateway.store.map((c) => c.id).toList();
        expect(ids.toSet().length, 2);
      });
    });

    group('updating existing categories (id != null)', () {
      const existing = Category(
        id: 'cat-1',
        name: 'Old Name',
        colorHex: '#000000',
      );

      setUp(() => gateway.seed([existing]));

      test('updates name and color using provided id', () async {
        await useCase(id: 'cat-1', name: 'New Name', colorHex: '#FFFFFF');
        final saved = gateway.store.firstWhere((c) => c.id == 'cat-1');
        expect(saved.name, 'New Name');
        expect(saved.colorHex, '#FFFFFF');
      });

      test('uses the provided id rather than generating one', () async {
        await useCase(id: 'cat-1', name: 'Updated', colorHex: '#ABC');
        expect(gateway.store.where((c) => c.id == 'cat-1').length, 1);
        expect(gateway.store.length, 1);
      });

      test('trims name on update', () async {
        await useCase(id: 'cat-1', name: '  Trimmed  ', colorHex: '#000');
        final saved = gateway.store.firstWhere((c) => c.id == 'cat-1');
        expect(saved.name, 'Trimmed');
      });
    });

    group('validation', () {
      test('throws ArgumentError for empty name', () async {
        expect(
          () => useCase(name: '', colorHex: '#FF6B6B'),
          throwsArgumentError,
        );
      });

      test('throws ArgumentError for whitespace-only name', () async {
        expect(
          () => useCase(name: '   ', colorHex: '#FF6B6B'),
          throwsArgumentError,
        );
      });

      test('does not save when name is invalid', () async {
        try {
          await useCase(name: '', colorHex: '#FF6B6B');
        } catch (_) {}
        expect(gateway.store, isEmpty);
      });
    });
  });
}
