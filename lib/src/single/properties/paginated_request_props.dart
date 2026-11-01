import '../../../high_q_paginated_drop_down.dart';

class PaginatedRequestProps<T> {
  final Future<List<MenuItemModel<T>>?> Function(
    int page,
    String? searchText,
  )?
  paginatedRequest;
  final int? requestItemCount;
  final bool enableCache;

  const PaginatedRequestProps({
    this.paginatedRequest,
    this.requestItemCount = 10,
    this.enableCache = false,
  });
}
