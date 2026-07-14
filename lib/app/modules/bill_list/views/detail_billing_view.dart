import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/appbar_custom.dart';
import 'package:smart_ypac/app/data/models/billings_model.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:smart_ypac/app/modules/bill_list/controllers/bill_list_controller.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/detail_billing_widget.dart';

import '../../../routes/app_pages.dart';
import '../../../themes/colors_theme.dart';

class DetailBillingView extends GetView<BillListController> {
  const DetailBillingView({super.key});

  @override
  Widget build(BuildContext context) {
    final int idBilling = Get.arguments['id_billing'];
    final Billings billing = Get.arguments['billing'];

    return Scaffold(
      appBar: AppBarCustom(
        label: 'Detail Tagihan',
        tralings: [
          GestureDetector(
            onTap: () => Get.toNamed(Routes.cart),
            child: const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.shopping_cart, size: 28, color: Colors.white),
            ),
          ),
        ],
      ),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 27,
            decoration: BoxDecoration(gradient: ColorsTheme.bgColorGradient),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            width: Get.size.width,
            height: Get.size.height,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              ),
            ),
            child: FutureBuilder<List<PaymentsModel>>(
              future: controller.getDetailBilling(idBilling),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularLoadingWidget();
                }

                if (controller.errorMessageDetail?.value != '') {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        controller.errorMessageDetail?.value ?? '',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: ColorsTheme.primaryColor,
                        ),
                      ),
                    ],
                  );
                }

                if (!snapshot.hasData) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Data tidak ditemukan',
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
                  itemCount: snapshot.data?.length ?? 0,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final PaymentsModel payments = snapshot.data![index];
                    return FutureBuilder<bool>(
                      future: controller.isAlreadyExistsCart(
                        payments.paymentId!,
                        payments,
                      ),
                      builder: (context, snapshot) {
                        return GetBuilder<BillListController>(
                          builder: (_) {
                            return DetailBillingWidget(
                              paymentDetail: payments,
                              onTapCart: () {
                                if (payments.isAlreadyCart == true) {
                                  controller.removeCart(payments.paymentId!);
                                  controller.updateCart(false, payments);
                                  controller.update();
                                } else {
                                  controller.addToCart(
                                    billing,
                                    payments,
                                    controller.userId.value,
                                  );
                                  controller.updateCart(true, payments);
                                  controller.update();
                                }
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
