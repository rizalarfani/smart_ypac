import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:smart_ypac/app/data/models/detail_transaction_model.dart';
import 'package:smart_ypac/app/data/models/transaction_model.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/get_detail_transaction_usecase.dart.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/get_list_transaction_usecase.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/injection.dart';
import 'package:screenshot/screenshot.dart';

import '../../../themes/colors_theme.dart';

class TransactionController extends GetxController
    with SingleGetTickerProviderMixin {
  final GetStorage box = GetStorage();

  final GetDetailTransactionUsecase getDetailTransactionUsecase =
      GetDetailTransactionUsecase(repository: locator());
  final GetListTransactionUsecase getListTransactionUsecase =
      GetListTransactionUsecase(repository: locator());

  RxString errorMessage = ''.obs;
  RxBool isLoadingList = false.obs;
  final RxList<TransactionModel>? listTransactions = <TransactionModel>[].obs;
  TabController? tabController;
  final ScreenshotController screenshotController = ScreenshotController();

  @override
  onInit() {
    getListTransaction();
    super.onInit();
  }

  @override
  onClose() {
    tabController?.dispose();
    super.onClose();
  }

  Future<void> getListTransaction() async {
    String accessToken = box.read('access_token');
    isLoadingList(true);
    var results = await getListTransactionUsecase.execute(accessToken);
    isLoadingList(false);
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
        if (response.status!) {
          listTransactions?.value = response.data?.transaction ?? [];
          errorMessage.value = '';
        } else {
          errorMessage.value = response.message!;
        }
      },
    );
  }

  Future<void> downloadQris(
    BuildContext context,
    DataTransaction transaction,
  ) async {
    var permission = await _handlePermission();

    if (!permission) {
      return;
    }

    ConstantUtils.showLoadingDialog();
    final image = await screenshotController.captureFromWidget(
      _buildQrisWidget(transaction),
      pixelRatio: 3.0,
    );

    if (image != null) {
      await ImageGallerySaverPlus.saveImage(
        image,
        name: 'Qrcode for order id ${transaction.orderId}',
      );
      Get.back();
      ConstantUtils.showToastSuccess('Berhasil download qrcode qris!');
    }
  }

  Future<Either<Failure, DetailTransaction>> getDetailTransaction(
    String orderId,
  ) async {
    String accessToken = box.read('access_token');
    final results = await getDetailTransactionUsecase.execute(
      accessToken,
      orderId,
    );
    results.fold((l) => null, (response) {
      tabController = TabController(
        length: response.data?.steps?.length ?? 0,
        vsync: this,
      );
    });
    return results;
  }

  Future<void> onRefresh() async {
    Future(() => getListTransaction());
  }

  Future<bool> _handlePermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      int sdkVersion = androidInfo.version.sdkInt;

      if (sdkVersion >= 33) {
        // Android 13+ pakai permission READ_MEDIA_IMAGES
        var photosPermission = await Permission.photos.request();
        if (!photosPermission.isGranted) {
          ConstantUtils.showToastDanger('Izin akses foto ditolak!');
          return false;
        }
      } else if (sdkVersion >= 30) {
        // Android 11 - 12
        var permission = await Permission.storage.request();
        if (!permission.isGranted) {
          ConstantUtils.showToastDanger('Izin penyimpanan ditolak!');
          return false;
        }
      } else {
        // Android 10 ke bawah
        var permission = await Permission.storage.request();
        if (!permission.isGranted) {
          ConstantUtils.showToastDanger('Izin penyimpanan ditolak!');
          return false;
        }
      }
    } else if (Platform.isIOS) {
      var result = await Permission.photos.request();
      if (!result.isGranted) {
        ConstantUtils.showToastDanger('Izin akses foto ditolak!');
        return false;
      }
    }

    return true;
  }

  Widget _buildQrisWidget(DataTransaction transaction) {
    return Material(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Image.network(
              transaction.paymentDetails?.qrcodeUrl ?? '',
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error, size: 100, color: Colors.red);
              },
              width: double.infinity,
              height: 230,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Jatuh tempo pada',
                  style: TextStyle(
                    color: ColorsTheme.primaryTextColor,
                    fontWeight: FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
                Text(
                  transaction.expiredTime.toString(),
                  style: TextStyle(
                    color: ColorsTheme.primaryTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Jumlah pembayaran',
                  style: TextStyle(
                    color: ColorsTheme.primaryTextColor,
                    fontWeight: FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
                Text(
                  CurrencyUtils.formatCurrency(transaction.grossAmount ?? 0),
                  style: TextStyle(
                    color: ColorsTheme.primaryTextColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const LineWidget(),
            const SizedBox(height: 15),
            const Text(
              "Scan QRIS untuk membayar - SMART YPAC",
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
