import 'package:intl/intl.dart';

class Date {
  static final format = DateFormat("yyyy-MM-dd hh:mm:ss");

  static DateTime toDate(String date) {
    return Date.format.parse(date);
  }

  static String getDate(String format, DateTime date) {
    return DateFormat(format).format(date);
  }

  static DateTime fistDateOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  static DateTime lastDateOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }
}
