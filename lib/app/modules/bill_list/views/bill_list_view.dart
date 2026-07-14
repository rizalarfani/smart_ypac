import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/item_bill_widget.dart';

import '../../../customs/appbar_custom.dart';
import '../../../data/models/billings_model.dart';
import '../../../routes/app_pages.dart';
import '../../../themes/colors_theme.dart';
import '../controllers/bill_list_controller.dart';

class BillListView extends GetView<BillListController> {
  const BillListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        label: 'Daftar Tagihan',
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
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const CircularLoadingWidget();
                  }

                  if (controller.errorMessage?.value != '') {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          controller.errorMessage?.value ?? '',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: ColorsTheme.primaryColor,
                          ),
                        ),
                      ],
                    );
                  }

                  if (controller.listBillings == null) {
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

                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        const SizedBox(height: 25),
                        ListView.builder(
                          itemCount: controller.listBillings?.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final Billings billings =
                                controller.listBillings![index];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 15),
                              child: ItemBillWidget(billings: billings),
                            );
                          },
                        ),
                      ],
                    ),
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
