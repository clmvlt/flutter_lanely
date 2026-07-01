Map<String, dynamic> buildPageQuery({
  int page = 0,
  int size = 20,
  List<String>? sort,
  Map<String, dynamic>? extra,
}) {
  return {
    'page': page,
    'size': size,
    if (sort != null && sort.isNotEmpty) 'sort': sort,
    ...?extra,
  };
}
