import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:smart_ypac/app/data/models/history_billings_model.dart';
import 'package:smart_ypac/app/domain/usecases/history/get_history_billings_uscase.dart';
import 'package:smart_ypac/app/domain/usecases/history/print_billing_usecase.dart';
import 'package:smart_ypac/app/routes/app_pages.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/injection.dart';

class PaymentHistoryController extends GetxController {
  final GetStorage box = GetStorage();

  final GetHistoryBillingsUsecase billingsUsecase = GetHistoryBillingsUsecase(
    repository: locator(),
  );
  final PrintHistoryBillingUsecase printBillingUsecase =
      PrintHistoryBillingUsecase(repository: locator());

  final RxString errorMessage = ''.obs;
  Future<List<HistoryBillings>>? listHistoryBillings;

  @override
  onInit() {
    listHistoryBillings = getListHistoryBillings();
    super.onInit();
  }

  Future<List<HistoryBillings>> getListHistoryBillings() async {
    final String accessToken = box.read('access_token');
    List<HistoryBillings>? historyBillingsModel;
    var results = await billingsUsecase.execute(accessToken);
    results.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          errorMessage.value = failure.message;
        } else if (failure is ConnectionFailure) {
          errorMessage.value = failure.message;
        } else if (failure is ServerFailure) {
          errorMessage.value = failure.message;
        } else if (failure is NotFoundFailure) {
          errorMessage.value = failure.message;
        } else {
          errorMessage.value = failure.message;
        }
      },
      (response) {
        if (response.status == true) {
          historyBillingsModel = response.data?.historyBillings;
          errorMessage.value = '';
        }
      },
    );
    return historyBillingsModel ?? [];
  }

  Future<void> printBilling(String idBilling, String nameBilling) async {
    final String accessToken = box.read('access_token');
    ConstantUtils.showLoadingDialog();
    var results = await printBillingUsecase.execute(idBilling, accessToken);
    Get.back();
    results.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          errorMessage.value = failure.message;
        } else if (failure is ConnectionFailure) {
          errorMessage.value = failure.message;
        } else if (failure is ServerFailure) {
          errorMessage.value = failure.message;
        } else if (failure is NotFoundFailure) {
          errorMessage.value = failure.message;
        } else {
          errorMessage.value = failure.message;
        }
      },
      (response) async {
        final String fileName = 'Bukti_Pembayaran_$nameBilling.pdf';
        final file = File(
          '${(await getExternalStorageDirectory())!.path}/$fileName',
        );
        await file.writeAsBytes(response);
        Get.toNamed(
          Routes.pdf,
          arguments: {'file_name': fileName, 'path': file.path},
        );
      },
    );
  }

  Future<void> onRefresh() async {
    Future(() => listHistoryBillings = getListHistoryBillings());
  }
}
