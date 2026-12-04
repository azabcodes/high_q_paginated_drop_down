import 'package:material_ui/material_ui.dart';

class SingleValidatorProps<T>{
  final FormFieldValidator<T>? validator;
  final AutovalidateMode? autoValidateMode;

  const SingleValidatorProps({
    this.validator,
    this.autoValidateMode = AutovalidateMode.disabled,
  });
}
