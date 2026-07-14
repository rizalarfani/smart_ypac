import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../themes/colors_theme.dart';

class CardInformationWidget extends StatelessWidget {
  final String title;
  final Color color;
  final Widget? icon;
  final String? value;
  const CardInformationWidget({
    super.key,
    required this.title,
    required this.color,
    this.icon,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(19),
      height: 220,
      width: Get.size.width / 2 - 30,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: ColorsTheme.primaryBorderColor,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: icon,
            ),
          ),
          const SizedBox(height: 13),
          FittedBox(
            child: Text(
              value ?? '',
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 11),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: ColorsTheme.primaryLabelTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
