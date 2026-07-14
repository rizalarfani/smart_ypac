import 'package:flutter/material.dart';

class ColorsTheme {
  static Color primaryColor = const Color.fromRGBO(52, 95, 180, 1);
  static Color secundaryColor = const Color.fromRGBO(103, 137, 202, 1);
  static Color primaryTextColor = const Color.fromRGBO(49, 49, 49, 1);
  static Color secundaryTextColor = const Color.fromRGBO(119, 119, 119, 1);
  static Color primaryLabelTextColor = const Color.fromRGBO(165, 165, 165, 1);
  static Color primaryBorderColor = const Color.fromRGBO(82, 120, 193, 1);

  static Color successColor = const Color.fromRGBO(06, 194, 89, 1);
  static Color dangerColor = const Color.fromRGBO(233, 46, 48, 1);

  static LinearGradient bgColorGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.fromRGBO(40, 80, 174, 1),
      Color.fromRGBO(114, 146, 207, 1),
    ],
    stops: [0.0, 1.0],
    transform: GradientRotation(313.78 * 3.14159265359 / 180),
  );
}
