import 'package:flutter/material.dart';
import '../core/services/base_converter_service.dart';
import '../core/utils/validators.dart';

class ConverterProvider extends ChangeNotifier {
  String result = "";
  String error = "";

  void convert(String input, int from, int to) {
    if (!Validators.isValid(input, from)) {
      error = "Invalid input for base $from";
      result = "";
    } else {
      result = BaseConverterService.convert(input, from, to);
      error = "";
    }
    notifyListeners();
  }

  void clear() {
    result = "";
    error = "";
    notifyListeners();
  }
}