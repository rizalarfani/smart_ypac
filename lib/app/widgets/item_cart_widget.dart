import 'package:flutter/material.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/app/widgets/transaction_info_row_widget.dart';

class ItemCartWidget extends StatelessWidget {
  final CartModel cart;
  final Function() onTapRemove;
  const ItemCartWidget({
    super.key,
    required this.cart,
    required this.onTapRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          width: 1,
          color: const Color.fromRGBO(225, 227, 232, 1),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        child: Text(
                          '${cart.billingName}',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: ColorsTheme.primaryTextColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: onTapRemove,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: ColorsTheme.dangerColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Icon(
                      Icons.close,
                      color: ColorsTheme.dangerColor,
                      size: 25,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: LineWidget(),
          ),
          TransactionInfoRowWidget(
            title: 'Nominal',
            value: CurrencyUtils.formatCurrency(cart.nominal ?? 0),
          ),
        ],
      ),
    );
  }
}
