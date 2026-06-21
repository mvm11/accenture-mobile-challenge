class Task {
  final String id;
  final String title;
  final String? description;
  final bool isCompleted;
  final String? categoryId;
  final DateTime createdAt;

  const Task({
    required this.id,
    required this.title,
    this.description,
    required this.isCompleted,
    this.categoryId,
    required this.createdAt,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    String? categoryId,
    DateTime? createdAt,
    bool clearCategory = false,
    bool clearDescription = false,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: clearDescription ? null : description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      categoryId: clearCategory ? null : categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Task && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
