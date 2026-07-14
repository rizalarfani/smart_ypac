import 'package:get/get.dart';
import 'package:smart_ypac/app/modules/pdf/controllers/pdf_controller.dart';

class PdfBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PdfControler>(() => PdfControler());
  }
}
