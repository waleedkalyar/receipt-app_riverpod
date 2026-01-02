class PageModel {
  final int page;
  final int perPage;
  final int total;
  final int totalPages;

  const PageModel({
    required this.page,
    required this.perPage,
    required this.total,
    required this.totalPages,
  });

  bool get hasNextPage => page < totalPages;

  bool get hasPreviousPage => page > 1;
}
