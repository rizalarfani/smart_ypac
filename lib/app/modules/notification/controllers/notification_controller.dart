import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/data/models/list_notification_model.dart';
import 'package:smart_ypac/app/data/models/notification_model.dart';
import 'package:smart_ypac/app/domain/usecases/notification/get_notifications_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/mark_notification_read_usecase.dart';
import 'package:smart_ypac/app/services/notification_navigator.dart';
import 'package:smart_ypac/app/services/notification_service.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/injection.dart';

class NotificationController extends GetxController {
  static const int _limit = 20;

  final GetNotificationsUsecase _getNotificationsUsecase =
      locator<GetNotificationsUsecase>();
  final MarkNotificationReadUsecase _markReadUsecase =
      locator<MarkNotificationReadUsecase>();

  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;
  final RxString errorMessage = ''.obs;
  final ScrollController scrollController = ScrollController();

  int _page = 1;
  bool _hasMore = false;

  /// Bertambah setiap kali daftar dimuat ulang, agar hasil `loadMore` yang
  /// terlambat dari daftar lama dibuang.
  int _generation = 0;
  StreamSubscription<Map<String, dynamic>>? _foregroundSub;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    // Push masuk saat halaman terbuka: segarkan daftar tanpa spinner.
    _foregroundSub = NotificationService.instance.foregroundMessages.listen(
      (_) => onRefresh(silent: true),
    );
    _loadFirst();
  }

  @override
  void onClose() {
    _foregroundSub?.cancel();
    scrollController.dispose();
    super.onClose();
  }

  // ---------------------------------------------------------------------------
  // Memuat daftar
  // ---------------------------------------------------------------------------

  Future<void> _loadFirst() async {
    isLoading(true);
    await _reload();
    isLoading(false);
  }

  /// Pull-to-refresh. Dengan [silent], kegagalan tidak memunculkan toast.
  Future<void> onRefresh({bool silent = false}) async {
    final failed = await _reload();
    if (failed && !silent && notifications.isNotEmpty) {
      ConstantUtils.showToastDanger(errorMessage.value);
    }
  }

  /// Memuat halaman 1 dan mengganti isi daftar. Mengembalikan `true` bila gagal.
  Future<bool> _reload() async {
    final generation = ++_generation;
    final data = await _fetch(1);
    if (generation != _generation) return false;
    if (data == null) return true;
    _page = 1;
    _hasMore = data.pagination?.hasMore ?? false;
    notifications.assignAll(data.notifications);
    // Muat ulang daftar = momen yang pas untuk menyelaraskan badge.
    NotificationService.instance.refreshUnreadCount();
    return false;
  }

  Future<void> loadMore() async {
    if (!_hasMore || isLoading.value || isLoadingMore.value) return;
    final generation = _generation;
    isLoadingMore(true);
    final data = await _fetch(_page + 1);
    isLoadingMore(false);
    if (generation != _generation || data == null) return;

    _page += 1;
    _hasMore = data.pagination?.hasMore ?? false;
    // Notifikasi baru bisa menggeser halaman, jadi buang duplikat.
    final existing = notifications.map((n) => n.id).toSet();
    notifications.addAll(
      data.notifications.where((n) => !existing.contains(n.id)),
    );
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;
    final position = scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) loadMore();
  }

  Future<ListNotificationData?> _fetch(int page) async {
    final result = await NotificationService.instance.withAuth(
      (accessToken) => _getNotificationsUsecase.execute(
        accessToken: accessToken,
        page: page,
        limit: _limit,
      ),
    );
    return result.fold(
      (failure) {
        if (failure is NotFoundFailure) {
          // Tidak ada data = daftar kosong, bukan error.
          errorMessage.value = '';
          return ListNotificationData();
        }
        errorMessage.value = failure.message;
        return null;
      },
      (response) {
        if (response.status == true) {
          errorMessage.value = '';
          return response.data ?? ListNotificationData();
        }
        errorMessage.value = response.message ?? 'Gagal memuat notifikasi';
        return null;
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Tandai dibaca dan navigasi
  // ---------------------------------------------------------------------------

  Future<void> onTapItem(NotificationModel item) async {
    final wasUnread = !item.isRead;
    if (wasUnread) {
      // Optimistic update; penandaan ke backend dikirim oleh navigator.
      item.isRead = true;
      notifications.refresh();
      NotificationService.instance.decrementUnread();
    }

    // Jenis yang belum dikenal: tetap di halaman ini (sudah di inbox).
    if (!NotificationTypes.isKnown(item.type)) {
      if (wasUnread && item.id != null) {
        NotificationNavigator.markAsRead(item.id!);
      }
      return;
    }

    await NotificationNavigator.handleTap({
      ...item.data,
      'type': item.type,
      if (wasUnread && item.id != null) 'notification_id': '${item.id}',
    });
  }

  Future<void> markAllAsRead() async {
    final result = await NotificationService.instance.withAuth(
      (accessToken) =>
          _markReadUsecase.execute(accessToken: accessToken, all: true),
    );
    result.fold((failure) => ConstantUtils.showToastDanger(failure.message), (
      _,
    ) {
      for (final item in notifications) {
        item.isRead = true;
      }
      notifications.refresh();
      NotificationService.instance.clearUnread();
      ConstantUtils.showToastSuccess('Semua notifikasi ditandai dibaca');
    });
  }
}
