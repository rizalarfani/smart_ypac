import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/domain/usecases/auth/login_usercase.dart';
import 'package:smart_ypac/app/domain/usecases/auth/refresh_token_usecase.dart';
import 'package:smart_ypac/app/services/notification_service.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/injection.dart';

import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  TextEditingController? nis;
  TextEditingController? password;

  final LoginUsercase usercase = LoginUsercase(repository: locator());
  final RefreshTokenUsecase refreshTokenUsecase = RefreshTokenUsecase(
    repository: locator(),
  );

  final RxBool isVisiblePassword = false.obs;
  final RxBool isRememberMe = false.obs;
  final formState = GlobalKey<FormState>();
  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    nis = TextEditingController();
    password = TextEditingController();
    bool isRemember = box.read('is_remember') ?? false;
    if (isRemember) {
      nis?.text = box.read('nis') ?? "";
      isRememberMe.value = box.read('is_remember') ?? false;
    }
  }

  @override
  void onClose() {
    super.onClose();
    nis?.dispose();
    password?.dispose();
  }

  Future<void> login() async {
    ConstantUtils.showLoadingDialog();
    final result = await usercase.execute(nis!.text, password!.text);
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
        Get.back();
        if (response.status!) {
          box.write('is_logged', true);
          box.write('is_remember', isRememberMe.value);
          box.write('id', response.userData?.user?.id);
          box.write('full_name', response.userData?.user?.fullName);
          box.write('nis', response.userData?.user?.nis);
          box.write('ketunaan', response.userData?.user?.ketunaan);
          box.write('email', response.userData?.user?.email ?? '');
          box.write('phone', response.userData?.user?.phone ?? '');
          box.write('place_birth', response.userData?.user?.placeBirth);
          box.write('date_birth', response.userData?.user?.dateBirth);
          box.write('address', response.userData?.user?.address);
          box.write('school_level', response.userData?.user?.schoolLevel);
          box.write('photo_profile', response.userData?.user?.photoProfileUrl);
          box.write('access_token', response.accessToken);
          box.write('refresh_token', response.refreshToken);
          box.write('expired', response.expiresAt);
          // Tidak di-await: izin/token notifikasi tidak boleh menunda login.
          // Login akun lain di device yang sama memindahkan token ke akun ini.
          NotificationService.instance.registerDeviceToken();
          Get.offAllNamed(Routes.home);
        }
      },
    );
  }

  refreshToken() async {
    log('refresh token hit', name: 'resfres token');
    final String refreshToken = box.read('refresh_token') ?? '';
    final resutl = await refreshTokenUsecase.execute(refreshToken);
    resutl.fold(
      (failure) {
        log(failure.message, name: 'refresh token');
        box.erase();
        Get.offAllNamed(Routes.login);
      },
      (response) {
        log(response.accessToken ?? '', name: 'new accessToken');
        box.write('access_token', response.accessToken);
        box.write('refresh_token', response.refreshToken);
        box.write('expired', response.expiresAt);
        Get.offAllNamed(Routes.home);
      },
    );
  }

  void showPassword() => isVisiblePassword.value = !isVisiblePassword.value;
}
