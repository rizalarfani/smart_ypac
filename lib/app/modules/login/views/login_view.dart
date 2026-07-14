import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/button_custom.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';

import '../../../widgets/form_field_widget.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(gradient: ColorsTheme.bgColorGradient),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: SvgPicture.asset(
                  'assets/images/bg.svg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 23),
            _headingContent(),
            const SizedBox(height: 23),
            Expanded(
              child: SizedBox(
                child: DraggableScrollableSheet(
                  initialChildSize: 1.0,
                  minChildSize: 0.25,
                  maxChildSize: 1.0,
                  builder: (context, scrollController) {
                    return _contentDraggableScrollableSheet(scrollController);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headingContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'YPAC SEMARANG',
            textAlign: TextAlign.start,
            style: TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Masuk untuk melanjutkan',
            textAlign: TextAlign.start,
            style: TextStyle(
              color: Colors.white.withOpacity(0.60),
              fontSize: 20,
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _contentDraggableScrollableSheet(ScrollController scrollController) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      height: Get.size.height / 3,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
      ),
      child: SingleChildScrollView(
        controller: scrollController,
        child: Form(
          key: controller.formState,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              FormFieldWidget(
                controller: controller.nis!,
                obscureText: false,
                hintText: "Username",
                textInputType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: (String? value) {
                  if (value!.isEmpty) {
                    return 'Username tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    height: 25,
                    width: 25,
                    child: Obx(
                      () => Transform.scale(
                        scale: 1.2,
                        child: Checkbox(
                          value: controller.isRememberMe.value,
                          activeColor: ColorsTheme.primaryColor,
                          onChanged: (bool? value) {
                            controller.isRememberMe.toggle();
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "Ingat Saya",
                    style: TextStyle(
                      color: ColorsTheme.primaryTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Obx(
                () => FormFieldWidget(
                  controller: controller.password!,
                  obscureText: controller.isVisiblePassword.value,
                  hintText: "Password",
                  textInputType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  suffixIcon: InkWell(
                    onTap: () => controller.showPassword(),
                    child: Icon(
                      controller.isVisiblePassword.value
                          ? Icons.visibility_off
                          : Icons.visibility,
                      size: 20,
                    ),
                  ),
                  validator: (String? value) {
                    if (value!.isEmpty) {
                      return "Password tidak boleh kosong";
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 40),
              ButtonCustom(
                onTap: () {
                  if (controller.formState.currentState!.validate()) {
                    controller.login();
                  }
                },
                title: 'Login',
                radius: 10,
              ),
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: TextButton(
              //     onPressed: () {},
              //     child: Text(
              //       'Forgot Password?',
              //       style: TextStyle(
              //         color: ColorsTheme.primaryTextColor,
              //         fontSize: 16,
              //         fontWeight: FontWeight.w400,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
