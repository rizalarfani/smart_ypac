import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:smart_ypac/app/services/notification_service.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/utils/currency_utils.dart';
import 'package:smart_ypac/app/widgets/card_button_widget.dart';
import 'package:smart_ypac/app/widgets/card_information_widget.dart';

import '../../../routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: ColorsTheme.primaryColor,
        onRefresh: () async {
          await controller.getPiutang();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    width: double.infinity,
                    height: 280,
                    decoration: BoxDecoration(
                      gradient: ColorsTheme.bgColorGradient,
                    ),
                    child: Stack(
                      children: [
                        _buildStartDecoration(),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: _buildHeadingContent(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 250,
                    child: Container(
                      width: Get.size.width,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                    ),
                  ),
                  _buildCard(),
                ],
              ),
              const SizedBox(height: 130),
              _buildMenus(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStartDecoration() {
    return Positioned(
      top: 110,
      child: SvgPicture.asset(
        'assets/images/star_pattern.svg',
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildHeadingContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Obx(
          () => Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  child: Text(
                    controller.fullName?.value ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  '${controller.nis ?? ''} | ${controller.ketunaan} ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 9),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    controller.schoolLevel?.value ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color.fromRGBO(97, 132, 199, 1),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        _buildNotificationBell(),
        const SizedBox(width: 4),
        Container(
          height: 62,
          width: 62,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Obx(() {
            return controller.photoProfileUrl?.value != ''
                ? CircleAvatar(
                    backgroundImage: NetworkImage(
                      controller.photoProfileUrl!.value,
                    ),
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.asset(
                      'assets/images/profile.png',
                      fit: BoxFit.cover,
                    ),
                  );
          }),
        ),
      ],
    );
  }

  /// Lonceng notifikasi dengan badge jumlah belum dibaca (maksimal "99+").
  Widget _buildNotificationBell() {
    return GestureDetector(
      onTap: () => Get.toNamed(Routes.notification),
      child: SizedBox(
        height: 62,
        width: 44,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.notifications, size: 30, color: Colors.white),
            Positioned(
              top: 8,
              right: 0,
              child: Obx(() {
                final count = NotificationService.instance.unreadCount.value;
                if (count <= 0) return const SizedBox.shrink();
                return Container(
                  constraints: const BoxConstraints(
                    minWidth: 18,
                    minHeight: 18,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: ColorsTheme.dangerColor,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Positioned(
      top: 170,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(
              () => CardInformationWidget(
                title: 'Jumlah',
                color: const Color.fromRGBO(252, 243, 226, 1),
                value: controller.jumlahPiutang?.value.toString(),
                icon: SvgPicture.asset('assets/icons/attendance.svg'),
              ),
            ),
            const SizedBox(width: 17),
            Obx(
              () => CardInformationWidget(
                title: 'Piutang',
                color: const Color.fromRGBO(255, 216, 255, 1),
                value: CurrencyUtils.formatCurrency(
                  controller.totalPiutang?.value ?? 0,
                ),
                icon: SvgPicture.asset('assets/icons/payment.svg'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenus() {
    return GridView.count(
      padding: const EdgeInsets.only(left: 16, right: 16),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        CardButtonWidget(
          title: 'Daftar Tagihan',
          onTap: () => Get.toNamed(Routes.billList),
          icon: SvgPicture.asset(
            'assets/icons/ic_results.svg',
            fit: BoxFit.cover,
            height: 35,
            width: 35,
          ),
        ),
        CardButtonWidget(
          title: 'Riwayat Pembayaran',
          onTap: () => Get.toNamed(Routes.paymentHistory),
          icon: SvgPicture.asset(
            'assets/icons/payment.svg',
            color: ColorsTheme.primaryColor,
            fit: BoxFit.cover,
            height: 35,
            width: 35,
          ),
        ),
        CardButtonWidget(
          title: 'Daftar Transaksi',
          onTap: () => Get.toNamed(Routes.transaction),
          icon: SvgPicture.asset(
            'assets/icons/ic_assignment.svg',
            fit: BoxFit.cover,
            height: 35,
            width: 35,
          ),
        ),
        CardButtonWidget(
          title: 'Keranjang',
          onTap: () => Get.toNamed(Routes.cart),
          icon: Icon(
            Icons.shopping_cart,
            size: 35,
            color: ColorsTheme.primaryColor,
          ),
        ),
        CardButtonWidget(
          title: 'Change Profile',
          onTap: () {
            Get.toNamed(Routes.profile);
          },
          icon: SvgPicture.asset(
            'assets/icons/ic_profile.svg',
            fit: BoxFit.cover,
            height: 35,
            width: 35,
          ),
        ),
        CardButtonWidget(
          title: 'Logout',
          onTap: () => controller.logout(),
          icon: SvgPicture.asset(
            'assets/icons/ic_logout.svg',
            fit: BoxFit.cover,
            height: 35,
            width: 35,
          ),
        ),
      ],
    );
  }
}
