class Category {
  final String id;
  final String name;
  final String colorHex;

  const Category({
    required this.id,
    required this.name,
    required this.colorHex,
  });

  Category copyWith({
    String? id,
    String? name,
    String? colorHex,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      colorHex: colorHex ?? this.colorHex,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Category && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
