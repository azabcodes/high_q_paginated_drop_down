import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../../high_q_paginated_drop_down.dart';

// ignore: prefer-match-file-name
enum HighQPaginatedDropdownStatus {
  initial,
  busy,
  error,
  loaded,
}

class HighQPaginatedDropdownController<T> {
  HighQPaginatedDropdownController({MenuItemModel<T>? initialItem}) {
    if (initialItem != null) selectedItem.value = initialItem;
  }

  final GlobalKey key = GlobalKey();
  final ValueNotifier<List<MenuItemModel<T>>?> paginatedItemList = ValueNotifier<List<MenuItemModel<T>>?>(null);
  final ValueNotifier<MenuItemModel<T>?> selectedItem = ValueNotifier<MenuItemModel<T>?>(null);
  final ValueNotifier<int> highlightedIndex = ValueNotifier<int>(-1);
  final ValueNotifier<HighQPaginatedDropdownStatus> status = ValueNotifier<HighQPaginatedDropdownStatus>(
    HighQPaginatedDropdownStatus.initial,
  );

  bool enableCache = false;
  final Map<String, List<MenuItemModel<T>>> _cache = {};

  Future<List<MenuItemModel<T>>?> Function(int page, String? key)? paginatedRequest;

  int requestItemCount = 0;

  List<MenuItemModel<T>>? items;

  String searchText = '';
  final ValueNotifier<List<MenuItemModel<T>>?> searchedItems = ValueNotifier<List<MenuItemModel<T>>?>(null);

  bool _hasMoreData = true;
  int _page = 1;

  int get page => _page;

  Future<void> getItemsWithPaginatedRequest({
    required int page,
    String? searchText,
    bool isNewSearch = false,
  }) async {
    if (paginatedRequest == null) return;
    if (isNewSearch) {
      _page = 1;
      paginatedItemList.value = null;
      _hasMoreData = true;
    }
    if (!_hasMoreData) return;
    status.value = HighQPaginatedDropdownStatus.busy;

    final cacheKey = '${searchText ?? ""}__$page';
    if (enableCache && _cache.containsKey(cacheKey)) {
      final cachedData = _cache[cacheKey]!;
      if (isNewSearch) {
        paginatedItemList.value = cachedData;
      } else {
        paginatedItemList.value = (paginatedItemList.value ?? []) + cachedData;
      }
      if (cachedData.isEmpty || cachedData.length < requestItemCount) {
        _hasMoreData = false;
      }
      status.value = HighQPaginatedDropdownStatus.loaded;
      return;
    }

    final response = await paginatedRequest!(page, searchText);
    if (response is! List<MenuItemModel<T>>) return;

    if (enableCache) {
      _cache[cacheKey] = List.from(response);
    }

    paginatedItemList.value ??= [];
    paginatedItemList.value = paginatedItemList.value! + response;
    if (response.isEmpty || response.length < requestItemCount) {
      _hasMoreData = false;
    } else {
      _page = _page + 1;
    }
    status.value = HighQPaginatedDropdownStatus.loaded;
  }

  void fillSearchedList(String? value) {
    if (value == null || value.isEmpty) searchedItems.value = items;

    final tempList = <MenuItemModel<T>>[];
    for (final element in items ?? <MenuItemModel<T>>[]) {
      if (element.label.containsWithTurkishChars(value!)) tempList.add(element);
    }
    searchedItems.value = tempList;
  }

  void clear() {
    selectedItem.value = null;
  }

  void dispose() {
    paginatedItemList.dispose();
    selectedItem.dispose();
    status.dispose();
    searchedItems.dispose();
    highlightedIndex.dispose();
  }
}
