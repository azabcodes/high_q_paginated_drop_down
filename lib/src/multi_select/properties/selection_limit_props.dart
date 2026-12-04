import 'package:material_ui/material_ui.dart';

class SelectionLimitProps {
  final int? maxSelectableItems;
  final void Function(BuildContext context, int limit)? onMaxSelectionReached;

  const SelectionLimitProps({
    this.maxSelectableItems,
    this.onMaxSelectionReached,
  });
}
