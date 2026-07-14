import 'package:flutter/material.dart';

import '../themes/colors_theme.dart';

class ButtonIconCustom extends StatelessWidget {
  final String title;
  final Widget icon;
  final double? radius;
  final Color? backgroundColor;
  final Color? titleColor;
  final Function()? onTap;
  const ButtonIconCustom(
      {super.key,
      required this.title,
      required this.icon,
      this.onTap,
      this.backgroundColor,
      this.radius,
      this.titleColor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ButtonStyle(
        padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
          const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 100),
          ),
        ),
        backgroundColor: MaterialStateProperty.all<Color>(
          backgroundColor ?? Colors.white,
        ),
        foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
      ),
      icon: icon,
      label: Text(
        title,
        style: TextStyle(
          color: titleColor != null ? titleColor : ColorsTheme.primaryColor,
        ),
      ),
    );
  }
}
