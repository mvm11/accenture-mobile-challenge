import '../../domain/entities/task.dart';

class TaskMapper {
  const TaskMapper._();

  static Task fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String?,
      isCompleted: (map['is_completed'] as int) == 1,
      categoryId: map['category_id'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  static Map<String, dynamic> toMap(Task task) {
    return {
      'id': task.id,
      'title': task.title,
      'description': task.description,
      'is_completed': task.isCompleted ? 1 : 0,
      'category_id': task.categoryId,
      'created_at': task.createdAt.toIso8601String(),
    };
  }
}
