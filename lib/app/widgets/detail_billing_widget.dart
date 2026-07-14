import 'package:flutter/material.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/app/widgets/transaction_info_row_widget.dart';

import '../themes/colors_theme.dart';

class DetailBillingWidget extends StatelessWidget {
  final PaymentsModel paymentDetail;
  final Function() onTapCart;
  const DetailBillingWidget({
    super.key,
    required this.paymentDetail,
    required this.onTapCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 15),
      margin: const EdgeInsets.only(top: 10),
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
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      CurrencyUtils.formatCurrency(
                        paymentDetail.amountPaid ?? 0,
                      ),
                      style: TextStyle(
                        color: ColorsTheme.primaryTextColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 21,
                      ),
                    ),
                    const SizedBox(height: 5),
                  ],
                ),
                _buildBadge(paymentDetail.paymentStatus ?? 0),
              ],
            ),
          ),
          const SizedBox(height: 5),
          paymentDetail.paymentStatus == 1
              ? const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 13),
                  child: LineWidget(),
                )
              : Container(),
          paymentDetail.paymentStatus == 1
              ? TransactionInfoRowWidget(
                  title: 'Tanggal Bayar',
                  value: DateTimeUtils.formatDateFromString(
                    paymentDetail.paymentDate ?? '',
                    'yyyy-MM-dd',
                  ),
                )
              : Container(),
          paymentDetail.paymentStatus == 0
              ? paymentDetail.transactionStatus != 'PENDING'
                    ? SizedBox(
                        height: 40,
                        width: double.infinity,
                        child: _buildButton(
                          title: paymentDetail.isAlreadyCart!
                              ? 'Hapus Keranjang'
                              : 'Tambah Keranjang',
                          onTap: onTapCart,
                        ),
                      )
                    : SizedBox(
                        height: 40,
                        width: double.infinity,
                        child: _buildButton(title: "sudah di checkout"),
                      )
              : Container(),
        ],
      ),
    );
  }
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

Widget _buildBadge(int status) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: status == 1
          ? ColorsTheme.successColor.withOpacity(0.05)
          : ColorsTheme.dangerColor.withOpacity(0.05),
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(
      status == 1 ? 'Lunas' : 'Belum Lunas',
      style: TextStyle(
        color: status == 1 ? ColorsTheme.successColor : ColorsTheme.dangerColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
