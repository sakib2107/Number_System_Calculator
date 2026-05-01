import 'package:flutter/material.dart';
import '../data/models/operation_model.dart'; // ✅ REQUIRED

class OperationProvider extends ChangeNotifier {
  String first = "";
  String second = "";
  String result = "";
  String error = "";

  void setFirst(String value) {
    first = value;
  }

  void setSecond(String value) {
    second = value;
  }

  void calculate(NumberType type, OperationType op) {
    try {
      int a = parseInput(first, type);
      int b = parseInput(second, type);

      int res = (op == OperationType.addition) ? a + b : a - b;

      result = formatOutput(res, type);
      error="";
    } catch (e) {
      error = "Invalid Input";
    }

    notifyListeners();
  }

  int parseInput(String input, NumberType type) {
    switch (type) {
      case NumberType.binary:
        return int.parse(input, radix: 2);
      case NumberType.octal:
        return int.parse(input, radix: 8);
      case NumberType.decimal:
        return int.parse(input);
      case NumberType.hex:
        return int.parse(input, radix: 16);
    }
  }

  String formatOutput(int value, NumberType type) {
    switch (type) {
      case NumberType.binary:
        return value.toRadixString(2);
      case NumberType.octal:
        return value.toRadixString(8);
      case NumberType.decimal:
        return value.toString();
      case NumberType.hex:
        return value.toRadixString(16).toUpperCase();
    }
  }

  void reset() {
    first = "";
    second = "";
    result = "";
    notifyListeners();
  }
}