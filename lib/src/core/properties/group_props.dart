import 'package:material_ui/material_ui.dart';

class GroupProps<T> {
  final bool showGroups;
  final String Function(T item)? groupBy;
  final Widget Function(BuildContext context, String groupName)? groupHeaderBuilder;
  final TextStyle? groupHeaderStyle;
  final EdgeInsetsGeometry? groupHeaderPadding;

  const GroupProps({
    this.showGroups = false,
    this.groupBy,
    this.groupHeaderBuilder,
    this.groupHeaderStyle,
    this.groupHeaderPadding,
  });
}
