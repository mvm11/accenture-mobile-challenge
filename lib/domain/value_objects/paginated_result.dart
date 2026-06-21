class PaginatedResult<T> {
  final List<T> items;
  final int page;
  final int pageSize;
  final int totalItems;

  const PaginatedResult({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalItems,
  });

  int get totalPages => totalItems == 0 ? 1 : (totalItems / pageSize).ceil();
  bool get hasNextPage => page < totalPages - 1;
  bool get hasPreviousPage => page > 0;
  bool get isEmpty => items.isEmpty;
}
