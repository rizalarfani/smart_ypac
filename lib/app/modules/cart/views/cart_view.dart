import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/appbar_custom.dart';
import 'package:smart_ypac/app/customs/button_custom.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/data/models/payment_channel_model.dart';
import 'package:smart_ypac/app/modules/cart/controllers/cart_controller.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/item_cart_widget.dart';
import 'package:smart_ypac/app/widgets/line_widget.dart';
import 'package:smart_ypac/app/widgets/transaction_info_row_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../themes/colors_theme.dart';

class CartView extends GetView<CartController> {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(label: 'Keranjang'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularLoadingWidget());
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
        if (controller.carts!.isEmpty) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  'Keranjang kosong',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ColorsTheme.primaryColor,
                  ),
                ),
              ),
            ],
          );
        }

        return Stack(
          // clipBehavior: Clip.none,
          children: [
            Container(
              height: 27,
              decoration: BoxDecoration(gradient: ColorsTheme.bgColorGradient),
            ),
            Container(
              height: Get.size.height,
              width: Get.size.width,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    ListView.builder(
                      itemCount: controller.carts?.length ?? 0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        CartModel cart = controller.carts![index];
                        return ItemCartWidget(
                          cart: cart,
                          onTapRemove: () {
                            controller.removeCart(cart.paymentId!);
                            controller.getCarts();
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    _buildButtonMethodPayment(),
                    const SizedBox(height: 30),
                    Obx(
                      () => controller.choosePaymentChannel.isEmpty
                          ? Container()
                          : _buildDetailPayment(),
                    ),
                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),
            Align(alignment: Alignment.bottomCenter, child: _buildNavButton()),
          ],
        );
      }),
    );
  }

  Widget _buildMethodPayment() {
    return Obx(() {
      if (controller.isLoadingChannel.value) {
        return Container(
          height: 100,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          child: const Center(child: CircularLoadingWidget()),
        );
      }

      if (controller.errorMessage?.value != '') {
        return Container(
          height: 100,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                controller.errorMessageChannel?.value ?? '',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: ColorsTheme.primaryColor,
                ),
              ),
            ],
          ),
        );
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.center,
                child: Container(
                  width: 100,
                  height: 7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: ColorsTheme.primaryLabelTextColor,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              ListView.builder(
                itemCount: controller.paymentChannels?.length ?? 0,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  PaymentChannelModel channel =
                      controller.paymentChannels![index];
                  bool isSameCat = true;
                  String category = channel.namaKategori ?? '';
                  if (index == 0) {
                    isSameCat = false;
                  } else {
                    String prevDay =
                        controller.paymentChannels![index - 1].namaKategori ??
                        '';
                    isSameCat = category == prevDay ? true : false;
                  }

                  if (index == 0 || !(isSameCat)) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _buildPaymentChannel(channel),
                      ],
                    );
                  }
                  return _buildPaymentChannel(channel);
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildPaymentChannel(PaymentChannelModel channel) {
    return InkWell(
      onTap: () {
        if (controller.choosePaymentChannel.isNotEmpty) {
          controller.totalCart.value = controller.subTotalCart.value;
        }
        if (channel.persentaseChannel == 0) {
          controller.choosePaymentChannel.value = {
            'code': channel.codeChannel,
            'name': channel.namaChannel,
            'nominal': channel.nominalChannel,
            'keterangan': channel.keteranganChannel,
            'is_persentase': channel.persentaseChannel,
          };
          controller.totalCart.value += int.parse(channel.nominalChannel ?? '');
        } else {
          double admin =
              controller.totalCart.value *
              (double.parse(channel.nominalChannel!) / 100);
          controller.choosePaymentChannel.value = {
            'code': channel.codeChannel,
            'name': channel.namaChannel,
            'nominal': channel.nominalChannel,
            'keterangan': channel.keteranganChannel,
            'is_persentase': channel.persentaseChannel,
          };
          controller.totalCart.value += admin.toPrecision(2).toInt();
        }
        Get.back();
      },
      child: Container(
        margin: const EdgeInsets.only(top: 10, bottom: 10),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                channel.logoChannel != ''
                    ? SvgPicture.network(
                        channel.logoChannel ?? '',
                        width: 50,
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                      )
                    : CircleAvatar(
                        radius: 25,
                        backgroundColor: ColorsTheme.primaryColor,
                        child: Text(
                          ConstantUtils.getInitials(
                            channel.namaChannel ?? '',
                            limitTo: 2,
                          ),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          channel.namaChannel ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.only(left: 15),
                        child: Text(
                          channel.keteranganChannel ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const LineWidget(),
          ],
        ),
      ),
    );
  }

  Widget _buildButtonMethodPayment() {
    return InkWell(
      onTap: () async {
        await controller.getPaymentChannel();
        Get.bottomSheet(
          _buildMethodPayment(),
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            width: 1,
            color: const Color.fromRGBO(225, 227, 232, 1),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pilih Metode Pembayaran',
              textAlign: TextAlign.start,
              style: TextStyle(
                color: ColorsTheme.primaryTextColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailPayment() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          width: 1,
          color: const Color.fromRGBO(225, 227, 232, 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              'Detail Rincian',
              textAlign: TextAlign.start,
              style: TextStyle(
                color: ColorsTheme.primaryTextColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const LineWidget(),
          TransactionInfoRowWidget(
            title: 'Biaya Layanan',
            value: controller.choosePaymentChannel['is_persentase'] == 0
                ? CurrencyUtils.formatCurrency(
                    int.parse(controller.choosePaymentChannel['nominal']),
                  )
                : '${controller.choosePaymentChannel['nominal']} %',
          ),
          const LineWidget(),
          TransactionInfoRowWidget(
            title: 'Metode Pembayaran',
            value: controller.choosePaymentChannel['name'],
          ),
          const LineWidget(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
            child: Text(
              controller.choosePaymentChannel['code'] == 'WALLET_OVO'
                  ? 'Pastikan nomor telepon yang terdaftar pada akun OVO Anda sesuai dengan: ${controller.box.read('phone')}, Jika tidak sesuai, silakan ubah nomor pada halaman profil Anda.'
                  : controller.choosePaymentChannel['keterangan'],
              textAlign: TextAlign.start,
              maxLines: 5,
              overflow: TextOverflow.clip,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ColorsTheme.secundaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton() {
    return Container(
      padding: const EdgeInsets.all(15),
      width: Get.size.width,
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    CurrencyUtils.formatCurrency(controller.totalCart.value),
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: ColorsTheme.primaryTextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  "Total",
                  style: TextStyle(
                    color: ColorsTheme.primaryLabelTextColor,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          FittedBox(
            child: ButtonCustom(
              title: 'Bayar Sekarang',
              radius: 5,
              onTap: () {
                controller.checkout();
              },
            ),
          ),
        ],
      ),
    );
  }
}
