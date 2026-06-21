import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/delete_task_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeTaskGateway gateway;
  late DeleteTaskUseCase useCase;

  setUp(() {
    gateway = FakeTaskGateway();
    useCase = DeleteTaskUseCase(gateway);
  });

  Task makeTask(String id) => Task(
        id: id,
        title: 'Task $id',
        isCompleted: false,
        createdAt: DateTime(2024),
      );

  group('DeleteTaskUseCase', () {
    test('removes the task with the given id', () async {
      gateway.seed([makeTask('task-1'), makeTask('task-2')]);
      await useCase('task-1');
      expect(gateway.store.length, 1);
      expect(gateway.store.first.id, 'task-2');
    });

    test('does nothing when task does not exist', () async {
      gateway.seed([makeTask('task-1')]);
      await expectLater(useCase('nonexistent'), completes);
      expect(gateway.store.length, 1);
    });

    test('does nothing when store is empty', () async {
      await expectLater(useCase('any-id'), completes);
    });

    test('removes only the target task, leaving others intact', () async {
      gateway.seed([makeTask('a'), makeTask('b'), makeTask('c')]);
      await useCase('b');
      final ids = gateway.store.map((t) => t.id).toList();
      expect(ids, containsAll(['a', 'c']));
      expect(ids, isNot(contains('b')));
    });
  });
}
