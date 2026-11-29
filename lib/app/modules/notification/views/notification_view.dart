import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/appbar_custom.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/item_notification_widget.dart';

import '../../../themes/colors_theme.dart';
import '../controllers/notification_controller.dart';

class NotificationView extends GetView<NotificationController> {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        label: 'Notifikasi',
        tralings: [
          Obx(
            () => controller.notifications.isEmpty
                ? const SizedBox.shrink()
                : Tooltip(
                    message: 'Tandai semua dibaca',
                    child: GestureDetector(
                      onTap: controller.markAllAsRead,
                      child: const Padding(
                        padding: EdgeInsets.only(right: 16),
                        child: Icon(
                          Icons.done_all,
                          size: 28,
                          color: Colors.white,
                        ),
                      ),
                    ),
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
            onRefresh: () => controller.onRefresh(),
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
                  if (controller.isLoading.value) {
                    return const Center(child: CircularLoadingWidget());
                  }

                  final items = controller.notifications;
                  if (items.isEmpty) {
                    return _buildMessage(
                      controller.errorMessage.value != ''
                          ? controller.errorMessage.value
                          : 'Belum ada notifikasi',
                    );
                  }

                  final loadingMore = controller.isLoadingMore.value;
                  return ListView.builder(
                    controller: controller.scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: items.length + (loadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index >= items.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(child: CircularLoadingWidget()),
                        );
                      }
                      final notification = items[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ItemNotificationWidget(
                          notification: notification,
                          onTap: () => controller.onTapItem(notification),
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

  /// Pesan kosong/error di dalam list yang bisa di-scroll, supaya
  /// pull-to-refresh tetap berfungsi.
  Widget _buildMessage(String message) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: Get.size.height * 0.3),
        Center(
          child: Text(
            message,
            textAlign: TextAlign.center,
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
}
