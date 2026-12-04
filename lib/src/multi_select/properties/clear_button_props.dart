import 'package:material_ui/material_ui.dart';
import '../../../high_q_paginated_drop_down.dart';

class ClearButtonProps extends IconButtonProps {
  const ClearButtonProps({
    super.icon = const Icon(Icons.clear, size: 24, color: Colors.red),
    super.isVisible = false,
    super.iconSize = 24.0,
    super.clearText,
    super.visualDensity,
    super.padding = const EdgeInsets.all(8.0),
    super.alignment = Alignment.center,
    super.splashRadius,
    super.color,
    super.focusColor,
    super.hoverColor,
    super.highlightColor,
    super.splashColor,
    super.disabledColor,
    super.mouseCursor = SystemMouseCursors.click,
    super.focusNode,
    super.autofocus = false,
    super.tooltip,
    super.enableFeedback = false,
    super.constraints,
    super.style,
    super.isSelected,
    super.selectedIcon,
    super.onPressed,
  });
}
