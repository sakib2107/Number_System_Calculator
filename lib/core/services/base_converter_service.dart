class BaseConverterService {
  static String convert(String input, int from, int to) {
    int decimal = int.parse(input, radix: from);
    return decimal.toRadixString(to).toUpperCase();
  }
}