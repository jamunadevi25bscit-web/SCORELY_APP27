import 'package:intl/intl.dart';

abstract final class Formatters {
  static final DateFormat _shortDate = DateFormat('MMM d, yyyy');

  static String formatDate(DateTime date) => _shortDate.format(date);

  static String formatNumber(num value, {int decimalDigits = 0}) {
    return NumberFormat.decimalPatternDigits(
      decimalDigits: decimalDigits,
    ).format(value);
  }
}
