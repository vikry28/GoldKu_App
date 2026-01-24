class PaginationResult<T> {
  final List<T> items;
  final Object? lastDocument;
  final bool hasMore;

  PaginationResult({
    required this.items,
    this.lastDocument,
    required this.hasMore,
  });
}
