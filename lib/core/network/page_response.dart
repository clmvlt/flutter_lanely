class PageResponse<T> {
  const PageResponse({
    required this.content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.first,
    required this.last,
  });

  final List<T> content;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool first;
  final bool last;

  bool get hasNextPage => !last;

  factory PageResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic> json) fromJsonT,
  ) {
    final rawContent = json['content'];
    final content = rawContent is List
        ? rawContent
              .whereType<Map>()
              .map((e) => fromJsonT(e.cast<String, dynamic>()))
              .toList()
        : <T>[];
    return PageResponse<T>(
      content: content,
      page: (json['number'] ?? json['page'] ?? 0) as int,
      size: (json['size'] ?? content.length) as int,
      totalElements: (json['totalElements'] ?? content.length) as int,
      totalPages: (json['totalPages'] ?? 1) as int,
      first: (json['first'] ?? true) as bool,
      last: (json['last'] ?? true) as bool,
    );
  }
}
