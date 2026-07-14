import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/appbar_custom.dart';
import 'package:smart_ypac/app/data/models/detail_transaction_model.dart';
import 'package:smart_ypac/app/modules/transaction/controllers/transaction_controller.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/app/widgets/transaction_info_row_widget.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../utils/constant_utils.dart';

class OrderView extends GetView<TransactionController> {
  final String orderId;
  const OrderView({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBarCustom(label: 'Detail Transaction'),
      body: FutureBuilder<Either<Failure, DetailTransaction>>(
        future: controller.getDetailTransaction(orderId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularLoadingWidget());
          }

          if (snapshot.hasError is Failure) {
            String errorMessage = "";
            Failure failure = snapshot.error as Failure;
            if (failure is AuthenticationFailure) {
              errorMessage = failure.message;
            } else if (failure is ConnectionFailure) {
              errorMessage = failure.message;
            } else if (failure is ServerFailure) {
              errorMessage = failure.message;
            } else if (failure is NotFoundFailure) {
              errorMessage = failure.message;
            } else {
              errorMessage = failure.message;
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  controller.errorMessage.value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorsTheme.primaryColor,
                  ),
                ),
              ],
            );
          }

          DetailTransaction? transaction = snapshot.data?.getOrElse(
            () => DetailTransaction(),
          );
          DataTransaction? detailTransaction;
          List<Steps>? steps;

          if (transaction?.status == true) {
            detailTransaction = transaction?.data?.detailTransaction;
            steps = transaction?.data?.steps;
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 0),
                  margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      width: 1,
                      color: const Color.fromRGBO(225, 227, 232, 1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      detailTransaction?.transactionStatus == 'PENDING'
                          ? Container(
                              padding: const EdgeInsets.all(10),
                              width: double.infinity,
                              height: 60,
                              decoration: const BoxDecoration(
                                color: Color.fromRGBO(255, 255, 102, 0.5),
                              ),
                              child: detailTransaction?.expiredTime != ''
                                  ? Text(
                                      'Harap selesaikan pembayaran sebelum: ${DateTimeUtils.formatDateFromString(detailTransaction?.expiredTime ?? '', 'yyyy-MM-dd HH:mm:ss', outputFormat: 'dd MMMM yyyy HH:mm:ss')}',
                                      style: const TextStyle(
                                        color: Color.fromRGBO(102, 102, 102, 1),
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  : Text(
                                      'Harap selesaikan pembayaran sebelum: ${DateTimeUtils.formatDateFromString(DateTime.parse(detailTransaction?.transactionTime ?? '').add(const Duration(days: 1)).toString(), 'yyyy-MM-dd HH:mm:ss', outputFormat: 'dd MMMM yyyy HH:mm:ss')}',
                                      style: const TextStyle(
                                        color: Color.fromRGBO(102, 102, 102, 1),
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            )
                          : Container(),
                      const SizedBox(height: 15),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color:
                                detailTransaction?.transactionStatus !=
                                    'SUCCESS'
                                ? ColorsTheme.dangerColor.withOpacity(0.05)
                                : ColorsTheme.successColor.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            detailTransaction?.transactionStatus == 'SUCCESS'
                                ? 'LUNAS'
                                : detailTransaction?.transactionStatus
                                          ?.toUpperCase() ??
                                      '',
                            style: TextStyle(
                              color:
                                  detailTransaction?.transactionStatus !=
                                      'SUCCESS'
                                  ? ColorsTheme.dangerColor
                                  : ColorsTheme.successColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Order Id",
                                  style: TextStyle(
                                    color: ColorsTheme.primaryLabelTextColor,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  detailTransaction?.orderId ?? '',
                                  style: TextStyle(
                                    color: ColorsTheme.primaryTextColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                if (detailTransaction
                                        ?.paymentDetails
                                        ?.channel ==
                                    'other')
                                  Text(
                                    'Bank Tujuan',
                                    style: TextStyle(
                                      color: ColorsTheme.primaryLabelTextColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  ),
                                if (detailTransaction
                                        ?.paymentDetails
                                        ?.channel ==
                                    'other')
                                  const SizedBox(height: 10),
                                if (detailTransaction
                                        ?.paymentDetails
                                        ?.channel ==
                                    'other')
                                  Text(
                                    detailTransaction
                                            ?.paymentDetails
                                            ?.destinationBank ??
                                        '',
                                    style: TextStyle(
                                      color: ColorsTheme.primaryTextColor,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                if (detailTransaction
                                        ?.paymentDetails
                                        ?.channel ==
                                    'other')
                                  const SizedBox(height: 10),
                                if (detailTransaction?.paymentType !=
                                        'wallet' &&
                                    detailTransaction?.paymentType != 'qris')
                                  Text(
                                    detailTransaction?.channel?.type ?? '',
                                    style: TextStyle(
                                      color: ColorsTheme.primaryLabelTextColor,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                    ),
                                  )
                                else
                                  Container(),
                                if (detailTransaction?.paymentType !=
                                        'wallet' &&
                                    detailTransaction?.paymentType != 'qris')
                                  Row(
                                    children: [
                                      Text(
                                        detailTransaction
                                                ?.paymentDetails
                                                ?.kodePayment ??
                                            '',
                                        style: TextStyle(
                                          color: ColorsTheme.primaryTextColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                      IconButton(
                                        padding: const EdgeInsets.all(0),
                                        onPressed: () async {
                                          await Clipboard.setData(
                                            ClipboardData(
                                              text:
                                                  detailTransaction
                                                      ?.paymentDetails
                                                      ?.kodePayment ??
                                                  '',
                                            ),
                                          );
                                          ConstantUtils.showToastSuccess(
                                            '${detailTransaction?.channel?.type} Berhasil di salin',
                                          );
                                        },
                                        icon: Icon(
                                          Icons.copy,
                                          color:
                                              ColorsTheme.primaryLabelTextColor,
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  Container(),
                              ],
                            ),
                            detailTransaction?.paymentType != 'qris'
                                ? Container(
                                    padding: const EdgeInsets.all(15),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 1,
                                        color: const Color.fromRGBO(
                                          225,
                                          227,
                                          232,
                                          1,
                                        ),
                                      ),
                                    ),
                                    child: Align(
                                      alignment: Alignment.center,
                                      child:
                                          detailTransaction?.channel?.logo != ''
                                          ? SvgPicture.network(
                                              detailTransaction
                                                      ?.channel
                                                      ?.logo ??
                                                  '',
                                              height: 15,
                                              fit: BoxFit.cover,
                                            )
                                          : Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: ColorsTheme.successColor
                                                    .withOpacity(0.05),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Text(
                                                detailTransaction
                                                        ?.channel
                                                        ?.name ??
                                                    '',
                                                style: TextStyle(
                                                  color:
                                                      ColorsTheme.successColor,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                    ),
                                  )
                                : Container(),
                          ],
                        ),
                      ),
                      detailTransaction?.channel?.type == 'Kode Pembayaran'
                          ? SizedBox(
                              height: 150,
                              child: SfBarcodeGenerator(
                                value:
                                    detailTransaction
                                        ?.paymentDetails
                                        ?.kodePayment ??
                                    '',
                                textSpacing: 5,
                                showValue: false,
                                symbology: Codabar(module: 2),
                              ),
                            )
                          : Container(),
                      if (detailTransaction?.paymentType == 'qris')
                        Image.network(
                          detailTransaction?.paymentDetails?.qrcodeUrl ?? '',
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.error,
                              size: 100,
                              color: Colors.red,
                            );
                          },
                          width: double.infinity,
                          height: 230,
                          fit: BoxFit.contain,
                        ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 13),
                        child: LineWidget(),
                      ),
                      TransactionInfoRowWidget(
                        title: 'Total Tagihan',
                        value: CurrencyUtils.formatCurrency(
                          double.parse(
                            detailTransaction?.grossAmount.toString() ?? '0',
                          ).toInt(),
                        ),
                      ),
                      TransactionInfoRowWidget(
                        title: 'Waktu Transaksi',
                        value: DateTimeUtils.formatDateFromString(
                          detailTransaction?.transactionTime ?? '',
                          'yyyy-MM-dd HH:mm:ss',
                        ),
                      ),
                      if (detailTransaction?.channel?.type == 'notification' &&
                          detailTransaction?.transactionStatus == 'PENDING')
                        TransactionInfoRowWidget(
                          title: 'Keterangan',
                          value:
                              detailTransaction?.paymentDetails?.notification ??
                              '',
                        ),
                    ],
                  ),
                ),
                if (detailTransaction?.channel?.type == 'redirect' &&
                    detailTransaction?.transactionStatus == 'PENDING')
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    height: 50,
                    width: double.infinity,
                    child: _buildButton(
                      title: 'Lanjutkan Pembayaran',
                      onTap: () async {
                        Uri urlRedirect = Uri.parse(
                          detailTransaction?.paymentDetails?.redirectUrl ?? '',
                        );
                        if (!await launchUrl(urlRedirect)) {
                          throw Exception('Could not launch $urlRedirect');
                        }
                      },
                    ),
                  ),
                if (detailTransaction?.paymentType == 'qris')
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    height: 50,
                    width: double.infinity,
                    child: _buildButton(
                      title: 'Simpan kode QRCode',
                      onTap: () async {
                        controller.downloadQris(context, detailTransaction!);
                      },
                    ),
                  ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.all(10),
                  height: 50,
                  child: TabBar(
                    controller: controller.tabController,
                    indicator: BoxDecoration(color: ColorsTheme.primaryColor),
                    labelColor: Colors.white,
                    unselectedLabelColor: ColorsTheme.secundaryColor,
                    tabs: steps!.map((e) => Tab(text: e.name)).toList(),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  padding: const EdgeInsets.all(10),
                  height: 250,
                  child: TabBarView(
                    controller: controller.tabController,
                    children: steps
                        .map((e) => buildTabContent(e.step ?? []))
                        .toList(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildTabContent(List<String> steps) {
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: steps.length,
      itemBuilder: (BuildContext context, int index) {
        return Container(
          padding: const EdgeInsets.all(5),
          child: Text(
            '${index + 1}.  ${steps[index]}',
            style: const TextStyle(fontSize: 15, color: Colors.black),
          ),
        );
      },
    );
  }

  Widget _buildButton({required String title, Function()? onTap}) {
    return ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(15),
              bottomRight: Radius.circular(15),
            ),
          ),
        ),
        backgroundColor: MaterialStateProperty.all<Color>(
          ColorsTheme.secundaryColor,
        ),
        foregroundColor: MaterialStateProperty.all<Color>(
          ColorsTheme.secundaryColor,
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
