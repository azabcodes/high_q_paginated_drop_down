import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../../high_q_paginated_drop_down.dart';

class DropDownCard<T> extends StatelessWidget {
  final bool isReversed;
  final bool showTextField;
  final Duration? searchDelayDuration;
  final InputDecoration? textFieldDecoration;
  final Future<List<MenuItemModel<T>>?> Function(int page, String? searchText)? paginatedRequest;
  final HighQPaginatedDropdownController<T> controller;

  final void Function(T? value)? onChanged;
  final Widget? loadingWidget;
  final Widget? noRecordText;
  final Widget Function(BuildContext context, String searchEntry)? emptyBuilder;

  final Decoration? menuDecoration;
  final Widget Function(BuildContext context, int index)? separatorBuilder;

  final TextStyle? searchStyle;
  final Color? searchCursorColor;
  final TextAlign searchTextAlign;
  final double? elevation;
  final Color? shadowColor;
  final ShapeBorder? shape;
  final ScrollPhysics? scrollPhysics;
  final EdgeInsetsGeometry? listViewPadding;
  final GroupProps<T> groupProps;

  const DropDownCard({
    super.key,
    required this.controller,
    required this.showTextField,
    required this.isReversed,

    this.textFieldDecoration = const InputDecoration(isDense: true),
    this.paginatedRequest,
    this.onChanged,
    this.loadingWidget,
    this.noRecordText,
    this.emptyBuilder,
    this.searchDelayDuration,
    this.menuDecoration,
    this.separatorBuilder,
    this.searchStyle,
    this.searchCursorColor,
    this.searchTextAlign = TextAlign.start,
    this.elevation,
    this.shadowColor,
    this.shape,
    this.scrollPhysics,
    this.listViewPadding,
    this.groupProps = const GroupProps(),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: isReversed ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Flexible(
          child: Material(
            elevation: elevation ?? 0.0,
            shadowColor: shadowColor,
            shape: shape,
            borderRadius: shape == null
                ? (menuDecoration is BoxDecoration
                          ? (menuDecoration as BoxDecoration).borderRadius
                          : BorderRadius.circular(10))
                      as BorderRadius?
                : null,
            clipBehavior: Clip.antiAlias,

            color: Colors.transparent,
            child: Container(
              margin: EdgeInsets.zero,

              decoration:
                  menuDecoration ??
                  BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                verticalDirection: isReversed ? VerticalDirection.up : VerticalDirection.down,
                children: [
                    if (showTextField == true)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Actions(
                          actions: <Type, Action<Intent>>{
                            ArrowUpIntent: CallbackAction<ArrowUpIntent>(
                              onInvoke: (intent) {
                                if (controller.highlightedIndex.value > 0) {
                                  controller.highlightedIndex.value--;
                                }
                                return null;
                              },
                            ),
                            ArrowDownIntent: CallbackAction<ArrowDownIntent>(
                              onInvoke: (intent) {
                                final listLength = controller.paginatedItemList.value?.length ?? controller.searchedItems.value?.length ?? 0;
                                if (controller.highlightedIndex.value < listLength - 1) {
                                  controller.highlightedIndex.value++;
                                }
                                return null;
                              },
                            ),
                            EnterIntent: CallbackAction<EnterIntent>(
                              onInvoke: (intent) {
                                final index = controller.highlightedIndex.value;
                                final list = controller.paginatedItemList.value ?? controller.searchedItems.value;
                                if (list != null && index >= 0 && index < list.length) {
                                  final item = list[index];
                                  controller.selectedItem.value = item;
                                  onChanged?.call(item.value);
                                  Navigator.pop(context);
                                  item.onTap?.call();
                                }
                                return null;
                              },
                            ),
                          },
                          child: Shortcuts(
                            shortcuts: const <ShortcutActivator, Intent>{
                              SingleActivator(LogicalKeyboardKey.arrowUp): ArrowUpIntent(),
                              SingleActivator(LogicalKeyboardKey.arrowDown): ArrowDownIntent(),
                              SingleActivator(LogicalKeyboardKey.enter): EnterIntent(),
                            },
                            child: PackageSearchBar(
                              searchDelayDuration: searchDelayDuration ?? const Duration(milliseconds: 200),
                              onChangeComplete: (value) {
                                controller.searchText = value;
                                controller.highlightedIndex.value = -1; // reset on search
                                if (controller.items != null) {
                                  controller.fillSearchedList(value);
                                  return;
                                }
                                controller.getItemsWithPaginatedRequest(
                                  searchText: value == '' ? null : value,
                                  page: 1,
                                  isNewSearch: true,
                                );
                              },
                              textFieldDecoration: textFieldDecoration,
                              style: searchStyle,
                              cursorColor: searchCursorColor,
                              textAlign: searchTextAlign,
                            ),
                          ),
                        ),
                      ),
                    Flexible(
                    child: DropDownListView(
                      dropdownController: controller,
                      paginatedRequest: paginatedRequest,
                      isReversed: isReversed,
                      noRecordText: noRecordText,
                      emptyBuilder: emptyBuilder,
                      onChanged: onChanged,
                      loadingWidget: loadingWidget,
                      separatorBuilder: separatorBuilder,
                      scrollPhysics: scrollPhysics,
                      listViewPadding: listViewPadding,
                      groupProps: groupProps,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
