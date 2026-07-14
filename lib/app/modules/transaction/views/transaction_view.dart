import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/appbar_custom.dart';
import 'package:smart_ypac/app/data/models/transaction_model.dart';
import 'package:smart_ypac/app/modules/transaction/views/order_view.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/item_transaction_widget.dart';

import '../../../themes/colors_theme.dart';
import '../controllers/transaction_controller.dart';

class TransactionView extends GetView<TransactionController> {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(label: 'Daftar Transaksi'),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 27,
            decoration: BoxDecoration(gradient: ColorsTheme.bgColorGradient),
          ),
          RefreshIndicator(
            color: ColorsTheme.primaryColor,
            onRefresh: () async {},
            child: Container(
              height: Get.size.height,
              width: Get.size.width,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Obx(() {
                  if (controller.isLoadingList.value) {
                    return const Center(child: CircularLoadingWidget());
                  }

                  if (controller.errorMessage.value != '') {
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

                  if (controller.listTransactions == null) {
                    return Column(
                      children: [
                        Text(
                          'Data transaction tidak ada',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ColorsTheme.primaryColor,
                          ),
                        ),
                      ],
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.listTransactions?.length ?? 0,
                    itemBuilder: (context, index) {
                      TransactionModel transaction =
                          controller.listTransactions![index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ItemTransactionWidget(
                          transaction: transaction,
                          onTap: () {
                            Get.to(
                              OrderView(
                                orderId: transaction.transactionId ?? '',
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
