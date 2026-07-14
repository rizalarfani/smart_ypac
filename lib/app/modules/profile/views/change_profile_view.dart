import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/customs/appbar_custom.dart';
import 'package:smart_ypac/app/customs/button_icon_custom.dart';
import 'package:smart_ypac/app/data/models/change_profile_model.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';
import 'package:smart_ypac/app/widgets/circular_loading_widget.dart';
import 'package:smart_ypac/app/widgets/form_field_widget.dart';

import '../../../data/models/user_model.dart';
import '../controllers/profile_controller.dart';

class ChangeProfileView extends GetView<ProfileController> {
  const ChangeProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarCustom(
        label: 'Change Profile',
        tralings: [
          Stack(
            children: [
              Align(
                alignment: Alignment.center,
                child: ButtonIconCustom(
                  title: 'Done',
                  onTap: () {
                    if (controller.formState.currentState!.validate()) {
                      controller.changeProfile();
                    }
                  },
                  icon: Icon(Icons.check, color: ColorsTheme.primaryColor),
                ),
              ),
            ],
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
          Container(
            width: Get.size.width,
            height: Get.size.height,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FutureBuilder<UserData?>(
                future: controller.getUserAccount(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularLoadingWidget();
                  }

                  if (!snapshot.hasData) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Obx(
                          () => Center(
                            child: Text(
                              controller.errorMessage.value,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: ColorsTheme.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  final User? user = snapshot.data?.user;
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 25),
                        _buildProfileCard(user),
                        const SizedBox(height: 30),
                        _buildProfileEdit(context),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(User? user) {
    return Container(
      padding: const EdgeInsets.all(12),
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: ColorsTheme.primaryBorderColor, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            width: 75,
            height: 75,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15)),
            child: GetBuilder<ProfileController>(
              builder: (_) => ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: controller.imageProfile == null
                    ? user?.photoProfileUrl != ''
                          ? Image.network(user!.photoProfileUrl!)
                          : Image.asset('assets/images/profile.png')
                    : Image.file(controller.imageProfile!),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  child: Text(
                    user?.fullName ?? '',
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  '${user?.nis ?? ''}  | ${user?.ketunaan}',
                  style: TextStyle(
                    color: ColorsTheme.secundaryTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => controller.pickImage(),
            icon: Icon(
              Icons.camera_alt_outlined,
              color: ColorsTheme.secundaryTextColor,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileEdit(BuildContext context) {
    return Form(
      key: controller.formState,
      child: Column(
        children: [
          const SizedBox(height: 25),
          FormFieldWidget(
            controller: controller.emailController,
            hintText: 'My Email',
            textInputType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (String? value) {
              if (value!.isEmpty) {
                return 'Email tidak boleh kosong!!';
              }
              return null;
            },
          ),
          const SizedBox(height: 25),
          FormFieldWidget(
            controller: controller.phoneConroler,
            hintText: 'Nomor Whatsapp',
            textInputType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            validator: (String? value) {
              if (value!.isEmpty) {
                return 'Nomor whatsapp tidak boleh kosong!!';
              }
              return null;
            },
          ),
          const SizedBox(height: 25),
          FormFieldWidget(
            controller: controller.fullnameController,
            hintText: 'Fullname',
            textInputType: TextInputType.text,
            textInputAction: TextInputAction.next,
            validator: (String? value) {
              if (value!.isEmpty) {
                return 'Name lengkap tidak boleh kosong!!';
              }
              return null;
            },
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              Expanded(
                child: FormFieldWidget(
                  controller: controller.placeBirth,
                  hintText: 'Tempat Lahir',
                  textInputType: TextInputType.text,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) {
                    if (value!.isEmpty) {
                      return 'Tempat lahir tidak boleh kosong!!';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FormFieldWidget(
                  controller: controller.dateBirth,
                  onTap: () async {
                    final selectedDate = await controller.selectDate(context);
                    controller.dateBirth.text = "${selectedDate?.toLocal()}"
                        .split(' ')[0];
                  },
                  hintText: 'Tanggal Lahir',
                  suffixIcon: Icon(
                    Icons.calendar_month,
                    color: ColorsTheme.primaryTextColor,
                  ),
                  validator: (String? value) {
                    if (value!.isEmpty) {
                      return 'Tanggal Lahir tidak boleh kosong!!';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          formAlamat(),
        ],
      ),
    );
  }

  Widget formAlamat() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          child: Text(
            'Alamat Lengkap',
            style: TextStyle(
              color: ColorsTheme.primaryLabelTextColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(0),
          width: double.infinity,
          height: 5 * 24.0,
          child: TextField(
            controller: controller.addressController,
            maxLines: 5,
            textInputAction: TextInputAction.done,
            style: const TextStyle(
              color: Color.fromRGBO(50, 54, 67, 1),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: "Alamat lengkap",
              hintStyle: TextStyle(
                color: ColorsTheme.primaryTextColor,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              filled: false,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 0,
                vertical: 10,
              ),
              border: UnderlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                  color: ColorsTheme.primaryLabelTextColor,
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                  color: ColorsTheme.primaryLabelTextColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
