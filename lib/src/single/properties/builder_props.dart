import 'package:material_ui/material_ui.dart';

class BuilderProps<T> {
  final Widget Function(BuildContext context, int index)? separatorBuilder;
  final Widget Function(BuildContext context, T? item)? selectedItemBuilder;
  final Widget Function(BuildContext context, String searchEntry)? emptyBuilder;
  final Widget loadingWidget;
  final Widget? noRecordText;
  final Widget? hintText;

  const BuilderProps({
    this.separatorBuilder,
    this.selectedItemBuilder,
    this.emptyBuilder,
    this.loadingWidget = const CircularProgressIndicator.adaptive(),
    this.noRecordText,
    this.hintText,
  });
}
