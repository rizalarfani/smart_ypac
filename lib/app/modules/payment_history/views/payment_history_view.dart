import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:smart_ypac/app/data/models/history_billings_model.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/item_billing_history_widget.dart';

import '../../../customs/appbar_custom.dart';
import '../../../themes/colors_theme.dart';
import '../controllers/payment_history_controller.dart';

class PaymentHistoryView extends GetView<PaymentHistoryController> {
  const PaymentHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(label: 'Riwayat Tagihan'),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 27,
            decoration: BoxDecoration(gradient: ColorsTheme.bgColorGradient),
          ),
          RefreshIndicator(
            color: ColorsTheme.primaryColor,
            onRefresh: () async {
              await controller.onRefresh();
            },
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
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: FutureBuilder<List<HistoryBillings>>(
                  future: controller.listHistoryBillings,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularLoadingWidget();
                    }

                    if (!snapshot.hasData) {
                      return Column(
                        children: [
                          Text(
                            'Data tagihan tidak ada',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: ColorsTheme.primaryColor,
                            ),
                          ),
                        ],
                      );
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

                    return SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          const SizedBox(height: 25),
                          ListView.builder(
                            itemCount: snapshot.data?.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final HistoryBillings historyBilling =
                                  snapshot.data![index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 15),
                                child: ItemBillingHistoryWidget(
                                  historyBilling: historyBilling,
                                  onTapprintBilling: () {
                                    controller.printBilling(
                                      historyBilling.idBilling.toString(),
                                      historyBilling.nameBilling ?? '',
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
