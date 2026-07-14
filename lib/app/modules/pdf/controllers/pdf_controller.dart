import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/method_chanel_utils.dart';

class PdfControler extends GetxController {
  final Map<String, dynamic> data = Get.arguments;
  Completer<PDFViewController>? controllerPdf;

  RxBool isReady = false.obs;
  RxInt? pages = 0.obs;
  RxInt? currentPage = 0.obs;
  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    controllerPdf = Completer<PDFViewController>();
    super.onInit();
  }

  @override
  void onClose() {
    controllerPdf!.isCompleted;
    super.onClose();
  }

  Future<void> downloadFile() async {
    Directory? storageDownload;
    final deviceInfo = await DeviceInfoPlugin().androidInfo;

    if (Platform.isIOS) {
      storageDownload = await getApplicationDocumentsDirectory();
    } else {
      if (deviceInfo.version.sdkInt >= 29) {
        storageDownload = await getApplicationDocumentsDirectory();
      } else {
        storageDownload = Directory('/storage/emulated/0/Download');
        if (!await storageDownload.exists()) {
          storageDownload = await getExternalStorageDirectory();
        }
      }
    }

    if (deviceInfo.version.sdkInt >= 29) {
      String fileName = data['file_name'];
      final String filePath = '${storageDownload!.path}/$fileName';
      Uint8List bytes = await File(filePath).readAsBytes();
      try {
        await MethodChanelUtil.savePdfToDownload(fileName, bytes);
        ConstantUtils.showToastDanger('Berhasil Download file');
      } catch (e) {
        ConstantUtils.showToastDanger('Gagal Download file');
      }
    } else {
      final permision = await Permission.storage.request();
      if (permision.isGranted) {
        String fileName = data['file_name'];
        final String filePath = '${storageDownload!.path}/$fileName';
        await File(data['path']).copy(filePath);
        ConstantUtils.showToastSuccess('Berhasil Download file');
      } else if (permision.isDenied) {
        ConstantUtils.showToastDanger(
          'Untuk mengunduh file, izinkan akses ke penyimpana',
        );
      } else {
        ConstantUtils.showToastDanger(
          'Izin akses ke penyimpanan ditolak secara permanen',
        );
        openAppSettings();
      }
    }
  }
}
