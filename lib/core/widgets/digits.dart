import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';

class DigitBoxWidget extends StatelessWidget {
  const DigitBoxWidget({
    super.key,
    required this.digit,
    this.height,
    this.width,
    this.fontSize,
    this.borderColor,
    this.textColor,
  });

  final String digit;
  final double? height;
  final double? width;
  final double? fontSize;
  final Color? borderColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 28,
      height: height ?? 28,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor ?? AppColors.blueGreen),
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        digit,
        style: TextStyle(
          fontSize: fontSize ?? 13,
          color: textColor,
        ),
      ),
    );
  }
}
