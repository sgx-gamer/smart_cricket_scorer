/// Generic paginated result wrapper, reused by every feature's list
/// repository methods (Team List, Player List, Match List, etc.) per
/// List Components spec ("Each list should support ... Pagination").
class PaginatedResult<T> {
  final List<T> items;
  final int page;
  final int pageSize;
  final int totalCount;

  const PaginatedResult({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalCount,
  });

  bool get hasMore => (page * pageSize) < totalCount;

  factory PaginatedResult.empty() => const PaginatedResult(
        items: [],
        page: 1,
        pageSize: 20,
        totalCount: 0,
      );
}
