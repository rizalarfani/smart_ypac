import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/button_custom.dart';
import 'package:smart_ypac/app/data/models/billings_model.dart';
import 'package:smart_ypac/app/data/models/installments_model.dart';
import 'package:smart_ypac/app/modules/bill_list/controllers/bill_list_controller.dart';
import 'package:smart_ypac/app/modules/bill_list/views/detail_billing_view.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/app/widgets/transaction_info_row_widget.dart';

class ItemBillWidget extends StatelessWidget {
  final Billings? billings;
  const ItemBillWidget({super.key, this.billings});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          width: 1,
          color: const Color.fromRGBO(225, 227, 232, 1),
        ),
      ),
      child: Column(
        children: [
          billings?.isIdInstallment != 0
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 15,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            billings?.nameBilling ?? '',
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
                            billings?.installments
                                    ?.where(
                                      (element) =>
                                          element.idInstallment ==
                                          billings?.isIdInstallment,
                                    )
                                    .first
                                    .nameInstallment ??
                                '',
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
                    ],
                  ),
                )
              : Container(),
          billings?.isIdInstallment == 0
              ? TransactionInfoRowWidget(
                  title: 'Nama Tagihan',
                  value: billings?.nameBilling ?? '',
                )
              : Container(),
          const LineWidget(horizontalPadding: 13),
          TransactionInfoRowWidget(
            title: 'Tahun Ajaran',
            value: billings?.academicYear,
          ),
          TransactionInfoRowWidget(
            title: 'Tanggal Tagih',
            value: DateTimeUtils.formatDateFromString(
              billings?.billingDate ?? '',
              'yyyy-MM-dd',
            ),
          ),
          billings?.dueDate != null
              ? TransactionInfoRowWidget(
                  title: 'Tanggal Jatuh Tempo',
                  value: DateTimeUtils.formatDateFromString(
                    billings?.dueDate ?? '',
                    'yyyy-MM-dd',
                  ),
                )
              : Container(),
          const LineWidget(horizontalPadding: 13),
          TransactionInfoRowWidget(
            title: 'Total Tagihan',
            value: CurrencyUtils.formatCurrency(billings?.totalBilling ?? 0),
          ),
          GetBuilder<BillListController>(
            builder: (controller) {
              return SizedBox(
                height: 50,
                width: Get.size.width,
                child: _buildButton(
                  title: billings?.isIdInstallment == 0
                      ? 'Ambil Tagihan'
                      : 'Detail Tagihan',
                  onTap: () {
                    if (billings?.isIdInstallment == 0) {
                      Get.defaultDialog(
                        title: "Tagihan",
                        middleText: 'Apakah anda yakin untuk ambil tagihan',
                        titleStyle: TextStyle(
                          color: ColorsTheme.primaryColor,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                        radius: 10,
                        textConfirm: 'Pilih',
                        textCancel: 'Batalkan',
                        onConfirm: () {
                          controller.selectInstallment(billings!.idBilling!, 1);
                        },
                        buttonColor: ColorsTheme.primaryColor,
                        cancelTextColor: ColorsTheme.primaryColor,
                      );
                    } else {
                      Get.to(
                        const DetailBillingView(),
                        arguments: {
                          'id_billing': billings?.idBilling,
                          'billing': billings,
                        },
                      );
                    }
                  },
                ),
              );
            },
          ),
        ],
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

  Widget _bottomSheetChooseInstallments(List<Installments>? installments) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.25,
      maxChildSize: 0.8,
      expand: false,
      builder: (context, scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          child: Container(
            margin: const EdgeInsets.only(left: 16, right: 24, top: 10),
            width: double.infinity,
            height: Get.height,
            decoration: const BoxDecoration(
              borderRadius: BorderRadiusDirectional.only(
                topStart: Radius.circular(15),
                topEnd: Radius.circular(15),
              ),
              color: Colors.transparent,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    height: 5,
                    width: 50,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(196, 196, 196, 1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                ListView.builder(
                  itemCount: installments?.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final Installments installment = installments![index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildItemChoose(installment, index),
                    );
                  },
                ),
                GetBuilder<BillListController>(
                  builder: (controller) {
                    return ButtonCustom(
                      onTap: () {
                        Get.defaultDialog(
                          title: "Cicilan",
                          middleText: 'Apakah anda yakin untuk pilih cicilan',
                          titleStyle: TextStyle(
                            color: ColorsTheme.primaryColor,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                          radius: 10,
                          textConfirm: 'Pilih',
                          textCancel: 'Batalkan',
                          onConfirm: () {
                            if (controller.selectedInstallment != null) {
                              controller.selectInstallment(
                                billings!.idBilling!,
                                controller.selectedInstallment!,
                              );
                            }
                          },
                          buttonColor: ColorsTheme.primaryColor,
                          cancelTextColor: ColorsTheme.primaryColor,
                        );
                      },
                      title: 'Pilih Cicilan',
                      radius: 10,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildItemChoose(Installments installment, int index) {
    return GetBuilder<BillListController>(
      builder: (controller) {
        return InkWell(
          onTap: () {
            controller.setSelectInstallment(installment.idInstallment!);
          },
          child: Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color:
                    controller.selectedInstallment == installment.idInstallment
                    ? ColorsTheme.primaryColor
                    : const Color.fromRGBO(193, 193, 193, 1),
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      installment.nameInstallment ?? '',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color.fromRGBO(152, 152, 152, 1),
                      ),
                    ),
                    Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        color:
                            controller.selectedInstallment ==
                                installment.idInstallment
                            ? ColorsTheme.primaryColor
                            : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          width: 1,
                          color:
                              controller.selectedInstallment ==
                                  installment.idInstallment
                              ? ColorsTheme.primaryColor
                              : const Color.fromRGBO(152, 152, 152, 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
