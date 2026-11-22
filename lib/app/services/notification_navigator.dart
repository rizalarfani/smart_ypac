import 'dart:developer';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/domain/usecases/notification/mark_notification_read_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/get_list_transaction_usecase.dart';
import 'package:smart_ypac/app/modules/transaction/bindings/transaction_binding.dart';
import 'package:smart_ypac/app/modules/transaction/views/order_view.dart';
import 'package:smart_ypac/app/routes/app_pages.dart';
import 'package:smart_ypac/app/services/notification_service.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/injection.dart';

/// Nilai `type` pada payload push (lihat docs/flutter-integrasi-notifikasi.md).
class NotificationTypes {
  NotificationTypes._();

  static const tagihanBaru = 'tagihan_baru';
  static const pembayaranSuccess = 'pembayaran_success';
  static const pembayaranExpired = 'pembayaran_expired';
  static const pembayaranFailed = 'pembayaran_failed';
  static const pembayaranCancelled = 'pembayaran_cancelled';

  static const _known = {
    tagihanBaru,
    pembayaranSuccess,
    pembayaranExpired,
    pembayaranFailed,
    pembayaranCancelled,
  };

  /// `false` untuk `type` kosong atau jenis baru dari backend.
  static bool isKnown(String? type) => _known.contains(type);
}

/// Satu pintu untuk semua tap notifikasi (foreground, background, terminated,
/// notifikasi lokal) dan juga item di halaman Notifikasi.
class NotificationNavigator {
  NotificationNavigator._();

  /// Pasang sebagai handler di [NotificationService.setTapHandler].
  static Future<void> handleTap(Map<String, dynamic> data) async {
    // Belum login: biarkan alur login yang berjalan.
    final accessToken = GetStorage().read<String>('access_token') ?? '';
    if (accessToken.isEmpty) return;

    final notificationId = int.tryParse('${data['notification_id']}');
    if (notificationId != null) markAsRead(notificationId);

    switch (data['type']?.toString()) {
      case NotificationTypes.tagihanBaru:
        await Get.toNamed(Routes.billList);
        break;
      case NotificationTypes.pembayaranSuccess:
      case NotificationTypes.pembayaranExpired:
      case NotificationTypes.pembayaranFailed:
      case NotificationTypes.pembayaranCancelled:
        await _openTransactionDetail(data['order_id']?.toString());
        break;
      default:
        // `type` kosong atau belum dikenal (backend menambah jenis baru).
        await Get.toNamed(Routes.notification);
    }
  }

  /// `POST /notifications/read` untuk satu notifikasi. Tidak melempar error;
  /// gagal pun tidak masalah karena inbox tetap menjadi sumber kebenaran.
  static Future<void> markAsRead(int id) async {
    try {
      await NotificationService.instance.withAuth(
        (accessToken) => locator<MarkNotificationReadUsecase>().execute(
          accessToken: accessToken,
          id: id,
        ),
      );
    } catch (e) {
      log('Gagal menandai dibaca: $e', name: 'notification');
    }
    // Sinkronkan badge dengan backend, juga bila penandaan gagal.
    await NotificationService.instance.refreshUnreadCount();
  }

  /// Push membawa `order_id`, sedangkan halaman detail dan endpoint statusnya
  /// memakai `transaction_id`. Karena itu `order_id` dicari di daftar
  /// transaksi. Bila tidak ketemu atau gagal, tampilkan daftar transaksi.
  static Future<void> _openTransactionDetail(String? orderId) async {
    if (orderId == null || orderId.isEmpty) {
      await Get.toNamed(Routes.transaction);
      return;
    }

    String? transactionId;
    ConstantUtils.showLoadingDialog();
    try {
      final result = await NotificationService.instance.withAuth(
        (accessToken) =>
            locator<GetListTransactionUsecase>().execute(accessToken),
      );
      transactionId = result.fold((failure) => null, (response) {
        for (final transaction in response.data?.transaction ?? []) {
          if (transaction.orderId == orderId) return transaction.transactionId;
        }
        return null;
      });
    } catch (e) {
      log('Gagal mencari transaksi: $e', name: 'notification');
    } finally {
      if (Get.isDialogOpen ?? false) Get.back();
    }

    if (transactionId == null || transactionId.isEmpty) {
      await Get.toNamed(Routes.transaction);
      return;
    }
    final id = transactionId;
    // OrderView membutuhkan TransactionController, jadi sertakan binding-nya.
    await Get.to(() => OrderView(orderId: id), binding: TransactionBinding());
  }
}
