import 'package:flutter/material.dart';
import 'package:smart_ypac/app/customs/button_icon_custom.dart';
import 'package:smart_ypac/app/data/models/history_billings_model.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';

class ItemBillingHistoryWidget extends StatelessWidget {
  final HistoryBillings historyBilling;
  final VoidCallback? onTapprintBilling;
  const ItemBillingHistoryWidget({
    super.key,
    required this.historyBilling,
    this.onTapprintBilling,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(width: 1, color: ColorsTheme.primaryColor),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      historyBilling.nameBilling ?? '',
                      textAlign: TextAlign.start,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: ColorsTheme.primaryTextColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      historyBilling.paymentDate != null
                          ? DateTimeUtils.formatDateFromString(
                              historyBilling.paymentDate ?? '',
                              'yyyy-MM-dd',
                            )
                          : '',
                      textAlign: TextAlign.start,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: ColorsTheme.secundaryTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                ButtonIconCustom(
                  onTap: onTapprintBilling,
                  title: 'Cetak',
                  backgroundColor: ColorsTheme.primaryColor.withOpacity(0.1),
                  radius: 5,
                  icon: Icon(
                    Icons.document_scanner,
                    color: ColorsTheme.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const LineWidget(),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tahun Ajaran',
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorsTheme.secundaryTextColor,
                  ),
                ),
                Text(
                  historyBilling.academicYear ?? '',
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(58, 58, 58, 1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Tagihan',
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorsTheme.secundaryTextColor,
                  ),
                ),
                Text(
                  CurrencyUtils.formatCurrency(
                    historyBilling.totalBilling ?? 0,
                  ),
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(58, 58, 58, 1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const LineWidget(),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
