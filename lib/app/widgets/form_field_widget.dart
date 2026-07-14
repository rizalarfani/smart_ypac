import 'package:flutter/material.dart';

import '../themes/colors_theme.dart';

class FormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final TextInputAction? textInputAction;
  final TextInputType? textInputType;
  final bool? obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  const FormFieldWidget({
    super.key,
    required this.controller,
    this.hintText,
    this.textInputAction,
    this.textInputType,
    this.obscureText,
    this.suffixIcon,
    this.validator,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          child: Text(
            hintText ?? '',
            style: TextStyle(
              color: ColorsTheme.primaryLabelTextColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          onTap: onTap,
          obscureText: obscureText ?? false,
          keyboardType: textInputType,
          textInputAction: textInputAction,
          validator: validator,
          style: const TextStyle(
            color: Color.fromRGBO(50, 54, 67, 1),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            filled: false,
            hintText: hintText,
            suffixIcon: suffixIcon,
            hintStyle: TextStyle(
              color: ColorsTheme.primaryTextColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: ColorsTheme.primaryLabelTextColor,
                width: 1,
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: ColorsTheme.primaryLabelTextColor,
                width: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
