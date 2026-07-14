import 'package:flutter/material.dart';

class LineWidget extends StatelessWidget {
  final double? horizontalPadding;
  const LineWidget({super.key, this.horizontalPadding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding ?? 0,
      ),
      child: Container(
        height: 1,
        decoration: const BoxDecoration(
          color: Color.fromRGBO(219, 219, 219, 1),
        ),
      ),
    );
  }
}
