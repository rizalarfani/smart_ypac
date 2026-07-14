import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/modules/login/controllers/login_controller.dart';
import 'package:smart_ypac/app/utils/date_utils.dart';

import '../../../routes/app_pages.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final box = GetStorage();
    final String? accessToken = box.read('access_token');
    final int? expired = box.read('expired');
    if (accessToken != null && accessToken.isNotEmpty) {
      if (expired != null && !DateTimeUtils.isTokenExpired(expired)) {
        // Ini Expired
        final LoginController loginController = Get.put<LoginController>(
          LoginController(),
        );
        loginController.refreshToken();
      }
      return const RouteSettings(name: Routes.home);
    }

    return null;
  }
}
