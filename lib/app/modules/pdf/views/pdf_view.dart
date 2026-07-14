import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/modules/pdf/controllers/pdf_controller.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';

class PdfView extends GetView<PdfControler> {
  const PdfView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.1,
        centerTitle: false,
        title: Text(
          controller.data['file_name'],
          style: const TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: IconButton(
          padding: const EdgeInsets.all(0),
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          color: ColorsTheme.primaryColor,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
        ),
        actions: [
          IconButton(
            onPressed: () {
              controller.downloadFile();
            },
            padding: const EdgeInsets.only(right: 20),
            icon: const Icon(Icons.download),
            color: ColorsTheme.primaryColor,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            hoverColor: Colors.transparent,
          ),
        ],
      ),
      body: Stack(
        children: [
          Obx(
            () => PDFView(
              filePath: controller.data['path'],
              enableSwipe: true,
              swipeHorizontal: false,
              autoSpacing: false,
              pageFling: true,
              pageSnap: true,
              defaultPage: controller.currentPage!.value,
              onRender: (pages) {
                controller.pages?.value = pages ?? 0;
                controller.isReady.value = !controller.isReady.value;
              },
              onError: (error) {
                controller.errorMessage.value = error;
              },
              onPageError: (page, error) {
                controller.errorMessage.value = '$page: ${error.toString()}';
              },
              onViewCreated: (controllerPdf) =>
                  controller.controllerPdf!.complete(controllerPdf),
              onPageChanged: (page, total) {
                controller.currentPage?.value = page!;
              },
            ),
          ),
        ],
      ),
    );
  }
}
