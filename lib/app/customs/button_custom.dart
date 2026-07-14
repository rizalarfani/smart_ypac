import 'package:flutter/material.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';

class ButtonCustom extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final double? radius;
  const ButtonCustom({super.key, required this.title, this.onTap, this.radius});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(radius ?? 0)),
          gradient: ColorsTheme.bgColorGradient,
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Center(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
