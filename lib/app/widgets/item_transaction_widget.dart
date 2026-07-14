import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smart_ypac/app/data/models/transaction_model.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/app/widgets/transaction_info_row_widget.dart';
import 'package:syncfusion_flutter_barcodes/barcodes.dart';
import 'package:url_launcher/url_launcher.dart';

import '../themes/colors_theme.dart';

class ItemTransactionWidget extends StatelessWidget {
  final TransactionModel transaction;
  final Future<File>? barcode;
  final Function() onTap;
  const ItemTransactionWidget({
    super.key,
    required this.transaction,
    this.barcode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            width: 1,
            color: const Color.fromRGBO(225, 227, 232, 1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: _buildBadge(),
            ),
            const SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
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
                          transaction.orderId ?? '',
                          style: TextStyle(
                            color: ColorsTheme.primaryTextColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (transaction.paymentDetail?.channel == 'other')
                          Text(
                            'Bank Tujuan',
                            style: TextStyle(
                              color: ColorsTheme.primaryLabelTextColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                        const SizedBox(height: 10),
                        if (transaction.paymentDetail?.channel == 'other')
                          Text(
                            transaction.paymentDetail?.destinationBank ?? '',
                            style: TextStyle(
                              color: ColorsTheme.primaryTextColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        const SizedBox(height: 10),
                        if (transaction.paymentType != 'wallet' &&
                            transaction.paymentType != 'qris')
                          Text(
                            transaction.channel?.type ?? '',
                            style: TextStyle(
                              color: ColorsTheme.primaryLabelTextColor,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          )
                        else
                          Container(),
                        transaction.paymentType != 'wallet' &&
                                transaction.paymentType != 'qris'
                            ? Row(
                                children: [
                                  Text(
                                    transaction.paymentDetail?.kodePayment ??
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
                                              transaction
                                                  .paymentDetail
                                                  ?.kodePayment ??
                                              '',
                                        ),
                                      );
                                      ConstantUtils.showToastSuccess(
                                        '${transaction.channel?.type} Berhasil di salin',
                                      );
                                    },
                                    icon: Icon(
                                      Icons.copy,
                                      color: ColorsTheme.primaryLabelTextColor,
                                    ),
                                  ),
                                ],
                              )
                            : Container(),
                        if (transaction.channel?.type == 'redirect' &&
                            transaction.transactionStatus == 'PENDING')
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              const Text(
                                'Anda akan diarahkan ke halaman pembayaran untuk menyelesaikan transaksi.',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              TextButton(
                                onPressed: () async {
                                  Uri urlRedirect = Uri.parse(
                                    transaction.paymentDetail?.redirectUrl ??
                                        '',
                                  );
                                  if (!await launchUrl(urlRedirect)) {
                                    throw Exception(
                                      'Could not launch $urlRedirect',
                                    );
                                  }
                                },
                                child: const Text('Lanjutkan Pembayaran'),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: const Color.fromRGBO(225, 227, 232, 1),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: transaction.channel?.logo != ''
                          ? SvgPicture.network(
                              transaction.channel?.logo ?? '',
                              height: 15,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: ColorsTheme.successColor.withOpacity(
                                  0.05,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Text(
                                transaction.channel?.name ?? '',
                                style: TextStyle(
                                  color: ColorsTheme.successColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            transaction.channel?.type == 'Kode Pembayaran'
                ? SizedBox(
                    height: 150,
                    child: SfBarcodeGenerator(
                      value: transaction.paymentDetail?.kodePayment ?? '',
                      textSpacing: 5,
                      showValue: false,
                      symbology: Codabar(module: 2),
                    ),
                  )
                : Container(),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 13),
              child: LineWidget(),
            ),
            TransactionInfoRowWidget(
              title: 'Total Bayar',
              value: CurrencyUtils.formatCurrency(
                double.parse(transaction.grossAmount ?? '0').toInt(),
              ),
            ),
            TransactionInfoRowWidget(
              title: 'Waktu Transaksi',
              value: DateTimeUtils.formatDateFromString(
                transaction.transactionTime ?? '',
                'yyyy-MM-dd HH:mm:ss',
              ),
            ),
            transaction.transactionStatus == 'PENDING'
                ? TransactionInfoRowWidget(
                    title: 'kedaluwarsa',
                    value: transaction.expiredTime != ''
                        ? DateTimeUtils.formatDateFromString(
                            transaction.expiredTime ?? '',
                            'yyyy-MM-dd HH:mm:ss',
                            outputFormat: 'dd MMMM yyyy HH:mm:ss',
                          )
                        : DateTimeUtils.formatDateFromString(
                            DateTime.parse(
                              transaction.transactionTime ?? '',
                            ).add(const Duration(days: 1)).toString(),
                            'yyyy-MM-dd HH:mm:ss',
                            outputFormat: 'dd MMMM yyyy HH:mm:ss',
                          ),
                  )
                : Container(),
            if (transaction.channel?.type == 'notification' &&
                transaction.transactionStatus == 'PENDING')
              TransactionInfoRowWidget(
                title: 'Keterangan',
                value: transaction.paymentDetail?.notification ?? '',
              ),
            SizedBox(
              height: 50,
              width: double.infinity,
              child: _buildButton(title: 'Rincian'),
            ),
          ],
        ),
      ),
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

  Widget _buildBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: transaction.transactionStatus != 'SUCCESS'
            ? ColorsTheme.dangerColor.withOpacity(0.05)
            : ColorsTheme.successColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        transaction.transactionStatus == 'SUCCESS'
            ? 'LUNAS'
            : transaction.transactionStatus?.toUpperCase() ?? '',
        style: TextStyle(
          color: transaction.transactionStatus != 'SUCCESS'
              ? ColorsTheme.dangerColor
              : ColorsTheme.successColor,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
