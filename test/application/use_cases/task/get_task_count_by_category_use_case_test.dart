import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/get_task_count_by_category_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeTaskGateway gateway;
  late GetTaskCountByCategoryUseCase useCase;

  setUp(() {
    gateway = FakeTaskGateway();
    useCase = GetTaskCountByCategoryUseCase(gateway);
  });

  Task makeTask(String id, {required String categoryId}) => Task(
    id: id,
    title: 'Task $id',
    isCompleted: false,
    categoryId: categoryId,
    createdAt: DateTime(2024),
  );

  group('GetTaskCountByCategoryUseCase', () {
    test('returns 0 when no tasks exist for the category', () async {
      final count = await useCase('cat-1');
      expect(count, 0);
    });

    test('returns the correct count for a category', () async {
      gateway.seed([
        makeTask('1', categoryId: 'cat-a'),
        makeTask('2', categoryId: 'cat-a'),
        makeTask('3', categoryId: 'cat-b'),
      ]);
      expect(await useCase('cat-a'), 2);
      expect(await useCase('cat-b'), 1);
    });

    test(
      'returns 0 for a category with no tasks even if others exist',
      () async {
        gateway.seed([makeTask('1', categoryId: 'cat-a')]);
        expect(await useCase('cat-z'), 0);
      },
    );

    test('counts all tasks including completed ones', () async {
      gateway.seed([
        Task(
          id: '1',
          title: 'T1',
          isCompleted: false,
          categoryId: 'cat-a',
          createdAt: DateTime(2024),
        ),
        Task(
          id: '2',
          title: 'T2',
          isCompleted: true,
          categoryId: 'cat-a',
          createdAt: DateTime(2024),
        ),
      ]);
      expect(await useCase('cat-a'), 2);
    });
  });
}
