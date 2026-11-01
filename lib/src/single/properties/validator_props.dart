import 'package:flutter/material.dart';

class SingleValidatorProps<T>{
  final FormFieldValidator<T>? validator;
  final AutovalidateMode? autoValidateMode;

  const SingleValidatorProps({
    this.validator,
    this.autoValidateMode = AutovalidateMode.disabled,
  });
}
