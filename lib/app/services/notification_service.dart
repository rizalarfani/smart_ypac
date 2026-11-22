import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart' show IntExtension, RxInt;
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/domain/usecases/auth/refresh_token_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/get_unread_count_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/register_device_token_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/remove_device_token_usecase.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/injection.dart';

/// Dipanggil saat pengguna men-tap notifikasi (foreground, background, atau
/// terminated). [data] berisi `type`, `notification_id`, `order_id`, dst.
/// Pemetaan ke layar tujuan dikerjakan di Fase 5.
typedef NotificationTapHandler = void Function(Map<String, dynamic> data);

/// Pusat logika FCM: channel, izin, token, dan penerimaan notifikasi.
///
/// - Foreground Android: pesan FCM ditampilkan lewat notifikasi lokal.
/// - Foreground iOS: ditampilkan sistem (presentation options), tanpa
///   notifikasi lokal agar tidak muncul dua kali.
/// - Background / terminated: ditampilkan sistem (payload `notification`),
///   memakai channel default di AndroidManifest.
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  /// Harus sama dengan `default_notification_channel_id` di AndroidManifest.
  static const String channelId = 'tagihan_pembayaran';
  static const String _channelName = 'Tagihan & Pembayaran';
  static const String _channelDescription =
      'Notifikasi tagihan baru dan status pembayaran';
  static const String _androidIcon = 'ic_stat_notification';

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localPlugin =
      FlutterLocalNotificationsPlugin();
  final GetStorage _box = GetStorage();

  final StreamController<Map<String, dynamic>> _foregroundController =
      StreamController<Map<String, dynamic>>.broadcast();

  bool _initialized = false;
  bool _initialMessageHandled = false;
  bool _registering = false;

  /// Waktu registrasi token terakhir yang sukses. Dipakai untuk membatasi
  /// pendaftaran ulang saat app resume. Registrasi yang gagal tidak dicatat,
  /// jadi akan dicoba lagi pada resume berikutnya.
  DateTime? _lastRegisteredAt;
  static const Duration _resumeInterval = Duration(minutes: 10);

  NotificationTapHandler? _tapHandler;
  Map<String, dynamic>? _pendingTap;

  /// Data pesan FCM yang masuk saat app foreground.
  Stream<Map<String, dynamic>> get foregroundMessages =>
      _foregroundController.stream;

  /// Jumlah notifikasi belum dibaca untuk badge lonceng.
  final RxInt unreadCount = 0.obs;
  int _unreadRequestId = 0;

  /// Ambil jumlah belum dibaca dari backend. Tidak melempar error; bila gagal
  /// (mis. offline) nilai terakhir dipertahankan.
  Future<void> refreshUnreadCount() async {
    if (_accessToken.isEmpty) {
      unreadCount.value = 0;
      return;
    }
    // Hanya respons dari request terbaru yang dipakai, agar hasil yang
    // datang terlambat tidak menimpa nilai yang lebih baru.
    final requestId = ++_unreadRequestId;
    try {
      final result = await withAuth(
        (accessToken) => locator<GetUnreadCountUsecase>().execute(accessToken),
      );
      result.fold(
        (failure) => log(
          'Gagal memuat jumlah belum dibaca: ${failure.message}',
          name: 'notification',
        ),
        (response) {
          if (requestId == _unreadRequestId) {
            unreadCount.value = response.unread;
          }
        },
      );
    } catch (e) {
      log('refreshUnreadCount error: $e', name: 'notification');
    }
  }

  /// Kurangi badge langsung (optimistic) saat notifikasi ditandai dibaca.
  void decrementUnread([int by = 1]) {
    final next = unreadCount.value - by;
    unreadCount.value = next < 0 ? 0 : next;
  }

  /// Setel badge ke 0 (mis. setelah "tandai semua dibaca" atau logout).
  void clearUnread() {
    _unreadRequestId++;
    unreadCount.value = 0;
  }

  // ---------------------------------------------------------------------------
  // Inisialisasi
  // ---------------------------------------------------------------------------

  /// Panggil sekali di `main()`, setelah `Firebase.initializeApp()`.
  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    await _initLocalNotifications();

    // iOS: tampilkan banner/suara/badge sistem saat foreground.
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(
      (message) => _dispatchTap(message.data),
    );
    _messaging.onTokenRefresh.listen((_) => registerDeviceToken());
    WidgetsBinding.instance.addObserver(_ResumeObserver(_onAppResumed));
  }

  /// App kembali ke foreground: daftarkan ulang token bila sedang login dan
  /// pendaftaran terakhir sudah lewat [_resumeInterval] (atau belum sukses).
  void _onAppResumed() {
    // Badge disegarkan di setiap resume (push bisa tiba saat app di background).
    refreshUnreadCount();
    final last = _lastRegisteredAt;
    if (last != null && DateTime.now().difference(last) < _resumeInterval) {
      return;
    }
    registerDeviceToken();
  }

  Future<void> _initLocalNotifications() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings(_androidIcon),
      // Izin iOS diminta lewat FCM, bukan di sini.
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _localPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) =>
          _dispatchTap(_decodePayload(response.payload)),
    );

    // Channel dibuat saat app dibuka agar sudah ada ketika push pertama tiba,
    // dan dipakai juga oleh notifikasi sistem (background/terminated).
    await _localPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            channelId,
            _channelName,
            description: _channelDescription,
            importance: Importance.high,
          ),
        );
  }

  // ---------------------------------------------------------------------------
  // Menerima notifikasi
  // ---------------------------------------------------------------------------

  Future<void> _onForegroundMessage(RemoteMessage message) async {
    _foregroundController.add(message.data);
    refreshUnreadCount();

    // iOS ditampilkan sistem; notifikasi lokal hanya untuk Android.
    if (!Platform.isAndroid) return;
    final notification = message.notification;
    if (notification == null) return;

    final id =
        int.tryParse('${message.data['notification_id']}') ?? message.hashCode;
    await _localPlugin.show(
      id,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          channelId,
          _channelName,
          channelDescription: _channelDescription,
          importance: Importance.high,
          priority: Priority.high,
          icon: _androidIcon,
        ),
      ),
      payload: jsonEncode(message.data),
    );
  }

  /// Daftarkan handler tap (Fase 5). Tap yang terjadi sebelum handler terpasang
  /// ditahan lalu dikirim begitu handler terpasang.
  void setTapHandler(NotificationTapHandler handler) {
    _tapHandler = handler;
    final pending = _pendingTap;
    _pendingTap = null;
    if (pending != null) handler(pending);
  }

  /// Menangani tap yang membuka app dari kondisi terminated. Panggil sekali
  /// setelah app siap menavigasi (sudah login dan route awal tampil).
  Future<void> handleInitialMessage() async {
    if (_initialMessageHandled) return;
    _initialMessageHandled = true;

    final message = await _messaging.getInitialMessage();
    if (message != null) {
      _dispatchTap(message.data);
      return;
    }
    final launch = await _localPlugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      _dispatchTap(_decodePayload(launch?.notificationResponse?.payload));
    }
  }

  void _dispatchTap(Map<String, dynamic> data) {
    final handler = _tapHandler;
    if (handler == null) {
      _pendingTap = data;
      return;
    }
    handler(data);
  }

  Map<String, dynamic> _decodePayload(String? payload) {
    if (payload == null || payload.isEmpty) return {};
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (e) {
      log('Payload notifikasi tidak valid: $e', name: 'notification');
    }
    return {};
  }

  // ---------------------------------------------------------------------------
  // Token perangkat
  // ---------------------------------------------------------------------------

  /// Minta izin, ambil token FCM, lalu daftarkan ke backend. Aman dipanggil
  /// berulang (idempotent) dan tidak pernah melempar error, supaya tidak
  /// memblokir alur login.
  Future<void> registerDeviceToken() async {
    if (_accessToken.isEmpty || _registering) return;
    _registering = true;
    try {
      final settings = await _messaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        log('Izin notifikasi ditolak', name: 'notification');
        return;
      }

      final fcmToken = await _getToken();
      if (fcmToken == null) {
        log('Token FCM belum tersedia', name: 'notification');
        return;
      }

      final deviceName = await _deviceName();
      final result = await withAuth(
        (accessToken) => locator<RegisterDeviceTokenUsecase>().execute(
          accessToken: accessToken,
          fcmToken: fcmToken,
          platform: Platform.isIOS ? 'ios' : 'android',
          deviceName: deviceName,
        ),
      );
      result.fold(
        (failure) => log(
          'Gagal mendaftarkan token: ${failure.message}',
          name: 'notification',
        ),
        (_) {
          _lastRegisteredAt = DateTime.now();
          log('Token perangkat terdaftar', name: 'notification');
        },
      );
    } catch (e) {
      log('registerDeviceToken error: $e', name: 'notification');
    } finally {
      _registering = false;
    }
  }

  /// Hapus token di backend lalu di perangkat. Panggil **sebelum** JWT dibuang
  /// saat logout. Tidak melempar error; kegagalan (mis. offline) diabaikan
  /// karena backend menonaktifkan token yang tidak valid secara otomatis.
  Future<void> unregisterDeviceToken() async {
    _lastRegisteredAt = null;
    clearUnread();
    try {
      final fcmToken = await _messaging.getToken();
      if (fcmToken != null && _accessToken.isNotEmpty) {
        final result = await withAuth(
          (accessToken) => locator<RemoveDeviceTokenUsecase>().execute(
            accessToken: accessToken,
            fcmToken: fcmToken,
          ),
        );
        result.fold(
          (failure) => log(
            'Gagal menghapus token: ${failure.message}',
            name: 'notification',
          ),
          (_) => log('Token perangkat dihapus', name: 'notification'),
        );
      }
      await _messaging.deleteToken();
    } catch (e) {
      log('unregisterDeviceToken error: $e', name: 'notification');
    }
  }

  /// iOS: token bisa `null` bila APNs token belum siap, jadi coba beberapa kali.
  Future<String?> _getToken() async {
    final attempts = Platform.isIOS ? 3 : 1;
    for (var i = 0; i < attempts; i++) {
      try {
        final token = await _messaging.getToken();
        if (token != null && token.isNotEmpty) return token;
      } catch (e) {
        log('getToken error: $e', name: 'notification');
      }
      if (i < attempts - 1) {
        await Future.delayed(const Duration(seconds: 3));
      }
    }
    return null;
  }

  Future<String?> _deviceName() async {
    try {
      final plugin = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final info = await plugin.androidInfo;
        return '${info.manufacturer} ${info.model}';
      }
      if (Platform.isIOS) {
        // `model` (mis. "iPhone"), bukan `name` yang bisa berisi nama pemilik.
        return (await plugin.iosInfo).model;
      }
    } catch (e) {
      log('deviceName error: $e', name: 'notification');
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Auth: JWT dari storage + refresh sekali bila 401
  // ---------------------------------------------------------------------------

  String get _accessToken => _box.read<String>('access_token') ?? '';

  /// Menjalankan [call] dengan JWT tersimpan. Bila gagal 401, refresh token
  /// sekali lalu ulangi. Tidak menghapus sesi bila refresh gagal.
  Future<Either<Failure, T>> withAuth<T>(
    Future<Either<Failure, T>> Function(String accessToken) call,
  ) async {
    final token = _accessToken;
    if (token.isEmpty) {
      return Left(AuthenticationFailure(false, 'Belum login'));
    }

    final result = await call(token);
    final unauthorized = result.fold(
      (failure) => failure is AuthenticationFailure,
      (_) => false,
    );
    if (!unauthorized) return result;

    final newToken = await _refreshAccessToken();
    if (newToken == null) return result;
    return call(newToken);
  }

  Future<String?> _refreshAccessToken() async {
    final refreshToken = _box.read<String>('refresh_token') ?? '';
    if (refreshToken.isEmpty) return null;

    final result = await RefreshTokenUsecase(
      repository: locator(),
    ).execute(refreshToken);
    return result.fold((failure) => null, (login) {
      final accessToken = login.accessToken;
      if (accessToken == null || accessToken.isEmpty) return null;
      _box.write('access_token', accessToken);
      _box.write('refresh_token', login.refreshToken);
      _box.write('expired', login.expiresAt);
      return accessToken;
    });
  }
}

class _ResumeObserver with WidgetsBindingObserver {
  _ResumeObserver(this.onResumed);

  final VoidCallback onResumed;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) onResumed();
  }
}
