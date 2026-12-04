import 'package:material_ui/material_ui.dart';

extension ContextExtension on BuildContext {
  double get deviceHeight => MediaQuery.of(this).size.height;
}
