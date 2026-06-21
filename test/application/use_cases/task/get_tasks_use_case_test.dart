import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_tasks_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import '../../../helpers/fake_gateways.dart';

Task _task(String id, {String? categoryId, bool completed = false}) => Task(
      id: id,
      title: 'Task $id',
      isCompleted: completed,
      categoryId: categoryId,
      createdAt: DateTime(2024),
    );

void main() {
  late FakeTaskGateway gateway;
  late GetTasksUseCase useCase;

  setUp(() {
    gateway = FakeTaskGateway();
    useCase = GetTasksUseCase(gateway);
  });

  group('GetTasksUseCase', () {
    test('returns empty result when no tasks exist', () async {
      final result = await useCase();
      expect(result.items, isEmpty);
      expect(result.totalItems, 0);
    });

    test('returns all tasks with default parameters', () async {
      gateway.seed([_task('1'), _task('2'), _task('3')]);
      final result = await useCase();
      expect(result.items.length, 3);
    });

    test('respects page and pageSize', () async {
      gateway.seed(List.generate(25, (i) => _task('$i')));
      final page0 = await useCase(page: 0, pageSize: 10);
      expect(page0.items.length, 10);
      expect(page0.totalItems, 25);
      expect(page0.hasNextPage, isTrue);

      final page1 = await useCase(page: 1, pageSize: 10);
      expect(page1.items.length, 10);

      final page2 = await useCase(page: 2, pageSize: 10);
      expect(page2.items.length, 5);
      expect(page2.hasNextPage, isFalse);
    });

    test('filters by categoryId', () async {
      gateway.seed([
        _task('1', categoryId: 'cat-a'),
        _task('2', categoryId: 'cat-b'),
        _task('3', categoryId: 'cat-a'),
      ]);
      final result = await useCase(categoryId: 'cat-a');
      expect(result.items.length, 2);
      expect(result.items.every((t) => t.categoryId == 'cat-a'), isTrue);
    });

    test('filters by onlyCompleted = true', () async {
      gateway.seed([
        _task('1', completed: true),
        _task('2', completed: false),
        _task('3', completed: true),
      ]);
      final result = await useCase(onlyCompleted: true);
      expect(result.items.length, 2);
      expect(result.items.every((t) => t.isCompleted), isTrue);
    });

    test('filters by onlyCompleted = false', () async {
      gateway.seed([
        _task('1', completed: true),
        _task('2', completed: false),
        _task('3', completed: false),
      ]);
      final result = await useCase(onlyCompleted: false);
      expect(result.items.length, 2);
      expect(result.items.every((t) => !t.isCompleted), isTrue);
    });

    test('combines categoryId and completion filters', () async {
      gateway.seed([
        _task('1', categoryId: 'cat-a', completed: true),
        _task('2', categoryId: 'cat-a', completed: false),
        _task('3', categoryId: 'cat-b', completed: true),
      ]);
      final result = await useCase(categoryId: 'cat-a', onlyCompleted: true);
      expect(result.items.length, 1);
      expect(result.items.first.id, '1');
    });
  });
}
