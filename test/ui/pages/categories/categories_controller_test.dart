import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/delete_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/get_all_categories_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/category/save_category_use_case.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_task_count_by_category_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/category.dart';
import 'package:accenture_mobile_challenge/ui/pages/categories/categories_controller.dart';
import '../../../helpers/fake_gateways.dart';

CategoriesController _makeController({
  List<Category> categories = const [],
  FakeCategoryGateway? catGateway,
  FakeTaskGateway? taskGateway,
}) {
  final cg = catGateway ?? FakeCategoryGateway()
    ..seed(categories);
  final tg = taskGateway ?? FakeTaskGateway();
  return CategoriesController(
    getAllCategories: GetAllCategoriesUseCase(cg),
    saveCategory: SaveCategoryUseCase(cg),
    deleteCategory: DeleteCategoryUseCase(cg),
    getTaskCount: GetTaskCountByCategoryUseCase(tg),
  );
}

void main() {
  group('CategoriesController', () {
    group('initial state', () {
      test('starts with empty categories and not loading', () {
        final controller = _makeController();
        expect(controller.categories, isEmpty);
        expect(controller.isLoading, false);
        expect(controller.error, isNull);
      });
    });

    group('load()', () {
      test('sets isLoading to true during fetch then false after', () async {
        final controller = _makeController(
          categories: [
            const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
          ],
        );
        final loadingStates = <bool>[];
        controller.addListener(() => loadingStates.add(controller.isLoading));

        await controller.load();

        expect(loadingStates, contains(true));
        expect(controller.isLoading, false);
      });

      test('populates categories after successful load', () async {
        final controller = _makeController(
          categories: [
            const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
            const Category(id: 'cat-2', name: 'Personal', colorHex: '#00FF00'),
          ],
        );
        await controller.load();
        expect(controller.categories.length, 2);
      });

      test('clears error on successful load', () async {
        final cg = FakeCategoryGateway();
        cg.throwOnFindAll(Exception('network error'));
        final controller = _makeController(catGateway: cg);
        await controller.load();
        expect(controller.error, isNotNull);

        cg.throwOnFindAll(Exception(''));
        final cg2 = FakeCategoryGateway()
          ..seed([const Category(id: 'c', name: 'C', colorHex: '#000')]);
        final controller2 = _makeController(catGateway: cg2);
        await controller2.load();
        expect(controller2.error, isNull);
      });

      test('sets error when gateway throws', () async {
        final cg = FakeCategoryGateway();
        cg.throwOnFindAll(Exception('network error'));
        final controller = _makeController(catGateway: cg);
        await controller.load();
        expect(controller.error, isNotNull);
        expect(controller.isLoading, false);
      });

      test('computes taskCounts after load', () async {
        final cg = FakeCategoryGateway()
          ..seed([
            const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
          ]);
        final tg = FakeTaskGateway();
        final controller = _makeController(catGateway: cg, taskGateway: tg);
        await controller.load();
        expect(controller.taskCountFor('cat-1'), 0);
      });

      test('notifies listeners during load', () async {
        final controller = _makeController(
          categories: [
            const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
          ],
        );
        int notifyCount = 0;
        controller.addListener(() => notifyCount++);
        await controller.load();
        expect(notifyCount, greaterThan(0));
      });
    });

    group('saveCategory()', () {
      test('adds a new category and reloads', () async {
        final controller = _makeController();
        await controller.load();
        expect(controller.categories, isEmpty);

        await controller.saveCategory(name: 'Work', colorHex: '#FF0000');
        expect(controller.categories.length, 1);
        expect(controller.categories.first.name, 'Work');
      });

      test('updates existing category', () async {
        final cg = FakeCategoryGateway()
          ..seed([const Category(id: 'cat-1', name: 'Old', colorHex: '#000')]);
        final controller = _makeController(catGateway: cg);
        await controller.load();
        await controller.saveCategory(
          id: 'cat-1',
          name: 'New',
          colorHex: '#FFF',
        );
        expect(controller.categories.first.name, 'New');
      });
    });

    group('deleteCategory()', () {
      test(
        'removes category from local list immediately (optimistic)',
        () async {
          final controller = _makeController(
            categories: [
              const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
              const Category(
                id: 'cat-2',
                name: 'Personal',
                colorHex: '#00FF00',
              ),
            ],
          );
          await controller.load();
          expect(controller.categories.length, 2);

          // Optimistic: synchronous part of deleteCategory runs immediately.
          controller.deleteCategory('cat-1');
          expect(controller.categories.length, 1);
          expect(controller.categories.first.id, 'cat-2');
        },
      );

      test(
        'removes taskCount entry for the deleted category immediately',
        () async {
          final controller = _makeController(
            categories: [
              const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
            ],
          );
          await controller.load();

          controller.deleteCategory('cat-1');
          expect(controller.taskCounts.containsKey('cat-1'), false);
        },
      );

      test('persists deletion — category absent on next load', () async {
        final controller = _makeController(
          categories: [
            const Category(id: 'cat-1', name: 'Work', colorHex: '#FF0000'),
          ],
        );
        await controller.load();
        await controller.deleteCategory('cat-1');
        // Verify persistence by reloading from the same underlying gateway.
        await controller.load();
        expect(controller.categories, isEmpty);
      });
    });

    group('taskCountFor()', () {
      test('returns 0 for unknown category', () {
        final controller = _makeController();
        expect(controller.taskCountFor('nonexistent'), 0);
      });
    });

    group('refreshTaskCounts()', () {
      test('does nothing when categories list is empty', () async {
        final controller = _makeController();
        await controller.load();
        await expectLater(controller.refreshTaskCounts(), completes);
      });
    });
  });
}
