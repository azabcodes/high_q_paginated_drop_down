import 'package:material_ui/material_ui.dart';

class SelectAllProps {
  final bool isVisible;
  final String selectAllText;
  final String unselectAllText;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final Widget Function(BuildContext context, bool isAllSelected, VoidCallback toggleSelectAll)? builder;

  const SelectAllProps({
    this.isVisible = false,
    this.selectAllText = "Select All",
    this.unselectAllText = "Unselect All",
    this.textStyle,
    this.padding,
    this.builder,
  });
}
