import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/theme/app_text_style.dart';

class AppTextField extends StatelessWidget {
  final String hintText;
  final bool isPassword;
  final TextInputType keyboardType;
  final VoidCallback? onTogglePassword;
  final TextEditingController controller;
  final Widget? suffixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.hintText,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.onTogglePassword,
    required this.controller,
    this.suffixIcon,
    this.obscureText = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      obscureText: obscureText,
      textAlign: TextAlign.start,
      keyboardType: keyboardType,
      style: AppTextStyle.bodyStyle,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.antiqueWhite.withAlpha(100),
        hintText: hintText,
        hintStyle: AppTextStyle.bodyStyle.copyWith(color: Colors.black38),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingL,
          vertical: AppSizes.paddingL,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }
}
