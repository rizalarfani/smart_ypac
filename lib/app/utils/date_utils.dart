import 'package:intl/intl.dart';

class DateTimeUtils {
  static String formatDateFromString(
    String dateString,
    String inputFormat, {
    String outputFormat = 'dd MMMM yyyy',
  }) {
    final inputFormatter = DateFormat(inputFormat);
    final date = inputFormatter.parse(dateString);

    final outputFormatter = DateFormat(outputFormat);
    return outputFormatter.format(date);
  }

  /// Waktu relatif ("5 menit yang lalu") dari waktu server `yyyy-MM-dd HH:mm:ss`
  /// (WIB tanpa offset, diparse sebagai waktu lokal). Lebih dari seminggu
  /// ditampilkan sebagai tanggal. Mengembalikan teks asli bila tidak bisa
  /// diparse.
  static String timeAgo(String? dateString, {DateTime? now}) {
    if (dateString == null || dateString.isEmpty) return '';
    try {
      final date = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateString);
      final diff = (now ?? DateTime.now()).difference(date);
      if (diff.inMinutes < 1) return 'Baru saja';
      if (diff.inMinutes < 60) return '${diff.inMinutes} menit yang lalu';
      if (diff.inHours < 24) return '${diff.inHours} jam yang lalu';
      if (diff.inDays < 7) return '${diff.inDays} hari yang lalu';
      return DateFormat('dd MMMM yyyy').format(date);
    } catch (_) {
      return dateString;
    }
  }

  static bool isTokenExpired(int expiredAt) {
    final currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return currentTime <= expiredAt;
  }
}
