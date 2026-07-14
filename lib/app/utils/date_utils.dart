import 'package:intl/intl.dart';

class DateTimeUtils {
  static String formatDateFromString(String dateString, String inputFormat,
      {String outputFormat = 'dd MMMM yyyy'}) {
    final inputFormatter = DateFormat(inputFormat);
    final date = inputFormatter.parse(dateString);

    final outputFormatter = DateFormat(outputFormat);
    return outputFormatter.format(date);
  }

  static bool isTokenExpired(int expiredAt) {
    final currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return currentTime <= expiredAt;
  }
}
