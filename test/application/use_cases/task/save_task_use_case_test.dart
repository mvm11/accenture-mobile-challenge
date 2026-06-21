import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/application/use_cases/task/save_task_use_case.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import '../../../helpers/fake_gateways.dart';

void main() {
  late FakeTaskGateway gateway;
  late SaveTaskUseCase useCase;

  setUp(() {
    gateway = FakeTaskGateway();
    useCase = SaveTaskUseCase(gateway);
  });

  final existingTask = Task(
    id: 'task-existing',
    title: 'Old title',
    description: 'Old desc',
    isCompleted: true,
    categoryId: 'cat-1',
    createdAt: DateTime(2023, 1, 1),
  );

  group('SaveTaskUseCase', () {
    group('creating new tasks (id = null)', () {
      test('saves a task with a generated id', () async {
        await useCase(title: 'Buy milk');
        expect(gateway.store.length, 1);
        expect(gateway.store.first.id, isNotEmpty);
      });

      test('saves trimmed title', () async {
        await useCase(title: '  Buy milk  ');
        expect(gateway.store.first.title, 'Buy milk');
      });

      test('defaults isCompleted to false', () async {
        await useCase(title: 'Task');
        expect(gateway.store.first.isCompleted, false);
      });

      test('sets createdAt to approximately now', () async {
        final before = DateTime.now();
        await useCase(title: 'Task');
        final after = DateTime.now();
        final saved = gateway.store.first.createdAt;
        expect(
          saved.isAfter(before.subtract(const Duration(seconds: 1))),
          isTrue,
        );
        expect(saved.isBefore(after.add(const Duration(seconds: 1))), isTrue);
      });

      test('saves description when provided', () async {
        await useCase(title: 'Task', description: 'Some note');
        expect(gateway.store.first.description, 'Some note');
      });

      test('trims description', () async {
        await useCase(title: 'Task', description: '  Some note  ');
        expect(gateway.store.first.description, 'Some note');
      });

      test('sets description to null for empty string', () async {
        await useCase(title: 'Task', description: '');
        expect(gateway.store.first.description, isNull);
      });

      test('sets description to null for whitespace-only string', () async {
        await useCase(title: 'Task', description: '   ');
        expect(gateway.store.first.description, isNull);
      });

      test('saves categoryId when provided', () async {
        await useCase(title: 'Task', categoryId: 'cat-1');
        expect(gateway.store.first.categoryId, 'cat-1');
      });

      test('sets categoryId to null when not provided', () async {
        await useCase(title: 'Task');
        expect(gateway.store.first.categoryId, isNull);
      });

      test('generates unique ids for separate calls', () async {
        await useCase(title: 'Task A');
        await useCase(title: 'Task B');
        final ids = gateway.store.map((t) => t.id).toList();
        expect(ids.toSet().length, 2);
      });
    });

    group('updating existing tasks (id != null)', () {
      setUp(() => gateway.seed([existingTask]));

      test('updates the task title', () async {
        await useCase(id: existingTask.id, title: 'New title');
        final saved = gateway.store.firstWhere((t) => t.id == existingTask.id);
        expect(saved.title, 'New title');
      });

      test('preserves isCompleted from existing task', () async {
        expect(existingTask.isCompleted, true);
        await useCase(id: existingTask.id, title: 'New title');
        final saved = gateway.store.firstWhere((t) => t.id == existingTask.id);
        expect(saved.isCompleted, true);
      });

      test('preserves createdAt from existing task', () async {
        await useCase(id: existingTask.id, title: 'New title');
        final saved = gateway.store.firstWhere((t) => t.id == existingTask.id);
        expect(saved.createdAt, existingTask.createdAt);
      });

      test('updates description', () async {
        await useCase(
          id: existingTask.id,
          title: 'Title',
          description: 'New desc',
        );
        final saved = gateway.store.firstWhere((t) => t.id == existingTask.id);
        expect(saved.description, 'New desc');
      });

      test('can clear description by passing empty string', () async {
        await useCase(id: existingTask.id, title: 'Title', description: '');
        final saved = gateway.store.firstWhere((t) => t.id == existingTask.id);
        expect(saved.description, isNull);
      });

      test('updates categoryId', () async {
        await useCase(
          id: existingTask.id,
          title: 'Title',
          categoryId: 'cat-new',
        );
        final saved = gateway.store.firstWhere((t) => t.id == existingTask.id);
        expect(saved.categoryId, 'cat-new');
      });

      test('uses provided id instead of generating new one', () async {
        await useCase(id: existingTask.id, title: 'New title');
        expect(gateway.store.where((t) => t.id == existingTask.id).length, 1);
      });
    });

    group('validation', () {
      test('throws ArgumentError for empty title', () async {
        expect(() => useCase(title: ''), throwsArgumentError);
      });

      test('throws ArgumentError for whitespace-only title', () async {
        expect(() => useCase(title: '   '), throwsArgumentError);
      });

      test('does not save when title is invalid', () async {
        try {
          await useCase(title: '');
        } catch (_) {}
        expect(gateway.store, isEmpty);
      });
    });
  });
}
