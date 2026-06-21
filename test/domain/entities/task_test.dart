import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';

void main() {
  final baseDate = DateTime(2024, 1, 15, 10, 0, 0);

  final task = Task(
    id: 'task-1',
    title: 'Buy groceries',
    description: 'Milk and eggs',
    isCompleted: false,
    categoryId: 'cat-1',
    createdAt: baseDate,
  );

  group('Task', () {
    test('stores all fields correctly', () {
      expect(task.id, 'task-1');
      expect(task.title, 'Buy groceries');
      expect(task.description, 'Milk and eggs');
      expect(task.isCompleted, false);
      expect(task.categoryId, 'cat-1');
      expect(task.createdAt, baseDate);
    });

    test('supports null optional fields', () {
      final minimal = Task(
        id: 'task-2',
        title: 'Minimal',
        isCompleted: true,
        createdAt: baseDate,
      );
      expect(minimal.description, isNull);
      expect(minimal.categoryId, isNull);
    });

    group('copyWith', () {
      test('returns new instance with updated title', () {
        final updated = task.copyWith(title: 'New title');
        expect(updated.title, 'New title');
        expect(updated.id, task.id);
        expect(updated.description, task.description);
        expect(updated.isCompleted, task.isCompleted);
        expect(updated.categoryId, task.categoryId);
        expect(updated.createdAt, task.createdAt);
      });

      test('returns new instance with updated isCompleted', () {
        final toggled = task.copyWith(isCompleted: true);
        expect(toggled.isCompleted, true);
        expect(toggled.title, task.title);
      });

      test('preserves original when no args passed', () {
        final copy = task.copyWith();
        expect(copy.id, task.id);
        expect(copy.title, task.title);
        expect(copy.description, task.description);
        expect(copy.isCompleted, task.isCompleted);
        expect(copy.categoryId, task.categoryId);
        expect(copy.createdAt, task.createdAt);
      });

      test('clearCategory sets categoryId to null', () {
        final cleared = task.copyWith(clearCategory: true);
        expect(cleared.categoryId, isNull);
        expect(cleared.title, task.title);
      });

      test('clearCategory takes precedence over categoryId arg', () {
        final cleared = task.copyWith(categoryId: 'cat-2', clearCategory: true);
        expect(cleared.categoryId, isNull);
      });

      test('clearDescription sets description to null', () {
        final cleared = task.copyWith(clearDescription: true);
        expect(cleared.description, isNull);
        expect(cleared.title, task.title);
      });

      test('clearDescription takes precedence over description arg', () {
        final cleared = task.copyWith(
          description: 'new desc',
          clearDescription: true,
        );
        expect(cleared.description, isNull);
      });

      test('updates multiple fields at once', () {
        final updated = task.copyWith(
          title: 'Updated',
          isCompleted: true,
          categoryId: 'cat-99',
        );
        expect(updated.title, 'Updated');
        expect(updated.isCompleted, true);
        expect(updated.categoryId, 'cat-99');
        expect(updated.id, task.id);
        expect(updated.createdAt, task.createdAt);
      });
    });

    group('equality', () {
      test('two tasks with same id are equal', () {
        final other = Task(
          id: 'task-1',
          title: 'Different title',
          isCompleted: true,
          createdAt: DateTime(2020),
        );
        expect(task == other, isTrue);
      });

      test('two tasks with different ids are not equal', () {
        final other = task.copyWith(id: 'task-999');
        expect(task == other, isFalse);
      });

      test('a task is equal to itself', () {
        expect(task == task, isTrue);
      });

      test('a task is not equal to a non-Task object', () {
        // ignore: unrelated_type_equality_checks
        expect(task == 'task-1', isFalse);
      });
    });

    group('hashCode', () {
      test('same id produces same hashCode', () {
        final other = Task(
          id: 'task-1',
          title: 'Whatever',
          isCompleted: true,
          createdAt: DateTime(2020),
        );
        expect(task.hashCode, other.hashCode);
      });

      test('different ids produce different hashCodes', () {
        final other = task.copyWith(id: 'task-999');
        expect(task.hashCode, isNot(other.hashCode));
      });
    });
  });
}
