import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/domain/usecases/auth/logout_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/billings/get_piutang_usecase.dart';
import 'package:smart_ypac/app/services/notification_service.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/injection.dart';

import '../../../routes/app_pages.dart';
import '../../../utils/failure_utils.dart';

class HomeController extends GetxController {
  final GetStorage box = GetStorage();
  RxString? fullName = ''.obs;
  RxString? nis = ''.obs;
  RxString? className = ''.obs;
  RxString? schoolLevel = ''.obs;
  RxString? ketunaan = ''.obs;
  RxString? photoProfileUrl = ''.obs;
  RxInt? jumlahPiutang = 0.obs;
  RxInt? totalPiutang = 0.obs;

  final RxBool isLoadingPiutang = false.obs;

  final LogoutUsercase usercase = LogoutUsercase(repository: locator());
  final GetPiutangUsecase piutangUsecase = GetPiutangUsecase(
    repository: locator(),
  );

  @override
  void onInit() {
    fullName?.value = box.read('full_name');
    nis?.value = box.read('nis').toString();
    ketunaan?.value = box.read('ketunaan');
    schoolLevel?.value = box.read('school_level');
    photoProfileUrl?.value = box.read('photo_profile');
    getPiutang();
    // App dibuka dalam keadaan login: perbarui token (bisa berubah) dan
    // `last_used_at` di backend. Tidak di-await dan tidak melempar error.
    NotificationService.instance.registerDeviceToken();
    NotificationService.instance.refreshUnreadCount();

    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    // Home sudah tampil dan bisa menavigasi: tangani tap notifikasi yang
    // membuka app dari kondisi terminated (hanya diproses sekali).
    NotificationService.instance.handleInitialMessage();
  }

  void logout() async {
    ConstantUtils.showLoadingDialog();
    // Hapus token perangkat SEBELUM logout ke API dan sebelum JWT dibuang.
    // Dibatasi waktu agar offline/lambat tidak menahan logout.
    await NotificationService.instance.unregisterDeviceToken().timeout(
      const Duration(seconds: 5),
      onTimeout: () {},
    );
    var result = await usercase.execute(box.read('access_token'));
    result.fold(
      (failure) {
        Get.back();
        if (failure is AuthenticationFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ConnectionFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ServerFailure) {
          ConstantUtils.showToastDanger(failure.message);
        }
      },
      (response) {
        if (response.status!) {
          box.remove('is_logged');
          box.remove('id');
          box.remove('full_name');
          box.remove('ketunaan');
          box.remove('email');
          box.remove('phone');
          box.remove('place_birth');
          box.remove('date_birth');
          box.remove('address');
          box.remove('school_level');
          box.remove('photo_profile');
          box.remove('access_token');
          box.remove('refresh_token');
          box.remove('expired');
          Get.offAllNamed(Routes.login);
        }
      },
    );
  }

  Future<void> getPiutang() async {
    isLoadingPiutang.value = !isLoadingPiutang.value;
    var result = await piutangUsecase.execute(box.read('access_token'));
    isLoadingPiutang.value = !isLoadingPiutang.value;
    result.fold((failure) {}, (response) {
      totalPiutang?.value = response.data?.piutang ?? 0;
      jumlahPiutang?.value = response.data?.total ?? 0;
    });
  }

  Future<void> onRefresh() async {
    Future(() => getPiutang());
  }
}
