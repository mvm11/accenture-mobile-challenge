import 'package:flutter_test/flutter_test.dart';
import 'package:accenture_mobile_challenge/domain/entities/task.dart';
import 'package:accenture_mobile_challenge/infrastructure/mappers/task_mapper.dart';

void main() {
  final createdAt = DateTime.utc(2024, 3, 15, 9, 0, 0);

  final task = Task(
    id: 'task-1',
    title: 'Buy groceries',
    description: 'Milk and eggs',
    isCompleted: true,
    categoryId: 'cat-1',
    createdAt: createdAt,
  );

  final map = {
    'id': 'task-1',
    'title': 'Buy groceries',
    'description': 'Milk and eggs',
    'is_completed': 1,
    'category_id': 'cat-1',
    'created_at': createdAt.toIso8601String(),
  };

  group('TaskMapper', () {
    group('fromMap', () {
      test('maps all fields correctly', () {
        final result = TaskMapper.fromMap(map);
        expect(result.id, 'task-1');
        expect(result.title, 'Buy groceries');
        expect(result.description, 'Milk and eggs');
        expect(result.isCompleted, true);
        expect(result.categoryId, 'cat-1');
        expect(result.createdAt, createdAt);
      });

      test('maps is_completed = 0 to false', () {
        final result = TaskMapper.fromMap({...map, 'is_completed': 0});
        expect(result.isCompleted, false);
      });

      test('maps is_completed = 1 to true', () {
        final result = TaskMapper.fromMap({...map, 'is_completed': 1});
        expect(result.isCompleted, true);
      });

      test('maps null description', () {
        final result = TaskMapper.fromMap({...map, 'description': null});
        expect(result.description, isNull);
      });

      test('maps null categoryId', () {
        final result = TaskMapper.fromMap({...map, 'category_id': null});
        expect(result.categoryId, isNull);
      });

      test('parses created_at ISO 8601 string', () {
        final result = TaskMapper.fromMap(map);
        expect(result.createdAt, isA<DateTime>());
        expect(result.createdAt, createdAt);
      });
    });

    group('toMap', () {
      test('maps all fields correctly', () {
        final result = TaskMapper.toMap(task);
        expect(result['id'], 'task-1');
        expect(result['title'], 'Buy groceries');
        expect(result['description'], 'Milk and eggs');
        expect(result['is_completed'], 1);
        expect(result['category_id'], 'cat-1');
        expect(result['created_at'], createdAt.toIso8601String());
      });

      test('maps isCompleted = false to 0', () {
        final incomplete = task.copyWith(isCompleted: false);
        final result = TaskMapper.toMap(incomplete);
        expect(result['is_completed'], 0);
      });

      test('maps isCompleted = true to 1', () {
        final result = TaskMapper.toMap(task);
        expect(result['is_completed'], 1);
      });

      test('maps null description to null', () {
        final noDesc = task.copyWith(clearDescription: true);
        final result = TaskMapper.toMap(noDesc);
        expect(result['description'], isNull);
      });

      test('maps null categoryId to null', () {
        final noCat = task.copyWith(clearCategory: true);
        final result = TaskMapper.toMap(noCat);
        expect(result['category_id'], isNull);
      });
    });

    group('roundtrip', () {
      test('entity → map → entity preserves all fields', () {
        final roundtripped = TaskMapper.fromMap(TaskMapper.toMap(task));
        expect(roundtripped.id, task.id);
        expect(roundtripped.title, task.title);
        expect(roundtripped.description, task.description);
        expect(roundtripped.isCompleted, task.isCompleted);
        expect(roundtripped.categoryId, task.categoryId);
        expect(roundtripped.createdAt, task.createdAt);
      });

      test('map → entity → map preserves all fields', () {
        final roundtripped = TaskMapper.toMap(TaskMapper.fromMap(map));
        expect(roundtripped['id'], map['id']);
        expect(roundtripped['title'], map['title']);
        expect(roundtripped['description'], map['description']);
        expect(roundtripped['is_completed'], map['is_completed']);
        expect(roundtripped['category_id'], map['category_id']);
        expect(roundtripped['created_at'], map['created_at']);
      });
    });
  });
}
