class Validators {
  static bool isValid(String input, int base) {
    final patterns = {
      2: r'^[01]+$',
      8: r'^[0-7]+$',
      10: r'^[0-9]+$',
      16: r'^[0-9A-Fa-f]+$',
    };
    return RegExp(patterns[base]!).hasMatch(input);
  }
}