import 'package:flutter/services.dart';

class MethodChanelUtil {
  static const _channel = MethodChannel("channel_smartypac");

  static Future<void> savePdfToDownload(
      String fileName, Uint8List bytes) async {
    try {
      await _channel.invokeMethod(
        'savePdfToDownloads',
        <String, dynamic>{'fileName': fileName, 'bytes': bytes},
      );
    } on PlatformException catch (e) {
      throw 'Failed to sava PDF: ${e.message}';
    }
  }
}
