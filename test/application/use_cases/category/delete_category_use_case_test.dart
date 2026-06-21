import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/delete_category_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeCategoryGateway gateway;
  late DeleteCategoryUseCase useCase;

  setUp(() {
    gateway = FakeCategoryGateway();
    useCase = DeleteCategoryUseCase(gateway);
  });

  group('DeleteCategoryUseCase', () {
    test('removes the category with the given id', () async {
      gateway.seed([
        const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
        const Category(id: 'cat-2', name: 'Personal', colorHex: '#00FF00'),
      ]);
      await useCase('cat-1');
      expect(gateway.store.length, 1);
      expect(gateway.store.first.id, 'cat-2');
    });

    test('does nothing when category does not exist', () async {
      gateway.seed([
        const Category(id: 'cat-1', name: 'Work', colorHex: '#000'),
      ]);
      await expectLater(useCase('nonexistent'), completes);
      expect(gateway.store.length, 1);
    });

    test('does nothing when store is empty', () async {
      await expectLater(useCase('any-id'), completes);
    });

    test('removes only the target category, leaving others intact', () async {
      gateway.seed([
        const Category(id: 'a', name: 'A', colorHex: '#111'),
        const Category(id: 'b', name: 'B', colorHex: '#222'),
        const Category(id: 'c', name: 'C', colorHex: '#333'),
      ]);
      await useCase('b');
      final ids = gateway.store.map((c) => c.id).toList();
      expect(ids, containsAll(['a', 'c']));
      expect(ids, isNot(contains('b')));
    });
  });
}
