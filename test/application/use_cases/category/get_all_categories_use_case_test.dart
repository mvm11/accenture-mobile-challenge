import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/get_all_categories_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeCategoryGateway gateway;
  late GetAllCategoriesUseCase useCase;

  setUp(() {
    gateway = FakeCategoryGateway();
    useCase = GetAllCategoriesUseCase(gateway);
  });

  group('GetAllCategoriesUseCase', () {
    test('returns empty list when no categories exist', () async {
      final result = await useCase();
      expect(result, isEmpty);
    });

    test('returns all categories from the gateway', () async {
      gateway.seed([
        const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
        const Category(id: 'cat-2', name: 'Personal', colorHex: '#00FF00'),
      ]);
      final result = await useCase();
      expect(result.length, 2);
    });

    test('returns categories in the same order as the gateway', () async {
      final categories = [
        const Category(id: 'cat-1', name: 'Alpha', colorHex: '#111'),
        const Category(id: 'cat-2', name: 'Beta', colorHex: '#222'),
        const Category(id: 'cat-3', name: 'Gamma', colorHex: '#333'),
      ];
      gateway.seed(categories);
      final result = await useCase();
      expect(result.map((c) => c.id).toList(), ['cat-1', 'cat-2', 'cat-3']);
    });

    test('returns Category instances', () async {
      gateway.seed([
        const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
      ]);
      final result = await useCase();
      expect(result.first, isA<Category>());
    });
  });
}
