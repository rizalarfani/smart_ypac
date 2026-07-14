import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';

class AppBarCustom extends AppBar {
  final String label;
  final List<Widget>? tralings;

  AppBarCustom({Key? key, required this.label, this.tralings})
    : super(
        key: key,
        elevation: 0,
        centerTitle: false,
        flexibleSpace: _buildAppBar(),
        leading: IconButton(
          onPressed: () {
            Get.closeAllSnackbars();
            Get.back();
          },
          padding: const EdgeInsets.all(0),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: tralings,
      );

  static Widget _buildAppBar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(gradient: ColorsTheme.bgColorGradient),
        ),
        SafeArea(
          child: Opacity(
            opacity: 0.35,
            child: SvgPicture.asset(
              'assets/images/star_pattern.svg',
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}
