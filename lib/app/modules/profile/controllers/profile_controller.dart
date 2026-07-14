import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_ypac/app/data/models/change_profile_model.dart';
import 'package:smart_ypac/app/domain/usecases/account/change_profile_usercase.dart';
import 'package:smart_ypac/app/domain/usecases/account/get_account_user_usecase.dart';
import 'package:smart_ypac/app/modules/home/controllers/home_controller.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/exception_utils.dart';
import 'package:smart_ypac/injection.dart';

import '../../../routes/app_pages.dart';
import '../../../utils/failure_utils.dart';

class ProfileController extends GetxController {
  final GetStorage box = GetStorage();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController placeBirth = TextEditingController();
  final TextEditingController dateBirth = TextEditingController();
  final TextEditingController phoneConroler = TextEditingController();

  final GetAccountUserUsecase usecase = GetAccountUserUsecase(
    repository: locator(),
  );
  final ChangeProfileUsercase changeProfileUsercase = ChangeProfileUsercase(
    repository: locator(),
  );

  final RxString errorMessage = ''.obs;
  File? imageProfile;
  var formState = GlobalKey<FormState>();

  @override
  onClose() {
    fullnameController.dispose();
    emailController.dispose();
    addressController.dispose();
    dateBirth.dispose();
    placeBirth.dispose();
    phoneConroler.dispose();
    super.onClose();
  }

  Future<UserData?> getUserAccount() async {
    UserData? userAccount;
    final String accessToken = box.read('access_token');
    var results = await usecase.execute(accessToken);
    results.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          errorMessage.value = failure.message;
        } else if (failure is ConnectionFailure) {
          errorMessage.value = failure.message;
        } else if (failure is ServerFailure) {
          errorMessage.value = failure.message;
        } else if (failure is NotFoundFailure) {
          errorMessage.value = failure.message;
        } else {
          errorMessage.value = failure.message;
        }
      },
      (response) {
        userAccount = response;
        fullnameController.text = response.user?.fullName ?? '';
        emailController.text = response.user?.email ?? '';
        addressController.text = response.user?.address ?? '';
        placeBirth.text = response.user?.placeBirth ?? '';
        dateBirth.text = response.user?.dateBirth ?? '';
        phoneConroler.text = response.user?.phone ?? '';
        errorMessage.value = '';
      },
    );
    return userAccount;
  }

  Future<void> changeProfile() async {
    ConstantUtils.showLoadingDialog();
    var result = await changeProfileUsercase.execute(
      box.read("access_token"),
      emailController.text,
      fullnameController.text,
      dateBirth.text,
      placeBirth.text,
      addressController.text,
      phoneConroler.text,
      imageProfile,
    );
    Get.back();
    result.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ConnectionFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ServerFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (false is ForbiddenException) {
          ConstantUtils.showToastDanger(failure.message);
        }
      },
      (response) {
        if (!response.status!) {
          ConstantUtils.showToastDanger(response.message!);
        }

        if (response.status!) {
          HomeController homeController = Get.find<HomeController>();
          homeController.fullName?.value =
              response.userData?.user?.fullName ?? '';
          box.write('full_name', response.userData?.user?.fullName);
          box.write('email', response.userData?.user?.email ?? '');
          box.write('phone', response.userData?.user?.phone ?? '');
          box.write('date_birth', response.userData?.user?.dateBirth);
          box.write('address', response.userData?.user?.address);
          box.write('photo_profile', response.userData?.user?.photoProfileUrl);
          ConstantUtils.showToastSuccess(response.message!);
          Get.offAllNamed(Routes.home);
        }
      },
    );
  }

  Future<DateTime?> selectDate(BuildContext context) async {
    final DateTime initialDate = DateTime.parse(dateBirth.text);
    final DateTime picked =
        (await showDatePicker(
          context: context,
          initialDate: initialDate,
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
        )) ??
        DateTime.now();
    return picked;
  }

  Future<void> pickImage() async {
    try {
      final image = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (image == null) return;
      imageProfile = File(image.path);
      update();
    } catch (e) {
      ConstantUtils.showToastDanger('Failed to pick image');
    }
  }
}
