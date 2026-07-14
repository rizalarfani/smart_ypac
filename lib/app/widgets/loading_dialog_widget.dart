import 'package:flutter/material.dart';
import 'package:smart_ypac/app/themes/colors_theme.dart';

class LoadingDialogWidget extends StatelessWidget {
  const LoadingDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(color: ColorsTheme.primaryColor),
        const SizedBox(height: 15),
        const Text('Loading...'),
      ],
    );
  }
}
