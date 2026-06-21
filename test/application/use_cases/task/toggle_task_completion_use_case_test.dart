import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/toggle_task_completion_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeTaskGateway gateway;
  late ToggleTaskCompletionUseCase useCase;

  setUp(() {
    gateway = FakeTaskGateway();
    useCase = ToggleTaskCompletionUseCase(gateway);
  });

  Task makeTask(String id, {required bool completed}) => Task(
        id: id,
        title: 'Task $id',
        isCompleted: completed,
        createdAt: DateTime(2024),
      );

  group('ToggleTaskCompletionUseCase', () {
    test('flips isCompleted from false to true', () async {
      gateway.seed([makeTask('task-1', completed: false)]);
      await useCase('task-1');
      expect(gateway.store.first.isCompleted, true);
    });

    test('flips isCompleted from true to false', () async {
      gateway.seed([makeTask('task-1', completed: true)]);
      await useCase('task-1');
      expect(gateway.store.first.isCompleted, false);
    });

    test('preserves all other fields after toggle', () async {
      final original = Task(
        id: 'task-1',
        title: 'My task',
        description: 'Some note',
        isCompleted: false,
        categoryId: 'cat-1',
        createdAt: DateTime(2024, 3, 15),
      );
      gateway.seed([original]);
      await useCase('task-1');
      final saved = gateway.store.first;
      expect(saved.id, original.id);
      expect(saved.title, original.title);
      expect(saved.description, original.description);
      expect(saved.categoryId, original.categoryId);
      expect(saved.createdAt, original.createdAt);
    });

    test('silently does nothing when task does not exist', () async {
      gateway.seed([makeTask('other-task', completed: false)]);
      await useCase('nonexistent-id');
      // other task should remain unchanged
      expect(gateway.store.length, 1);
      expect(gateway.store.first.isCompleted, false);
    });

    test('does nothing when store is empty', () async {
      await expectLater(useCase('any-id'), completes);
      expect(gateway.store, isEmpty);
    });
  });
}
