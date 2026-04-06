import 'package:flutter/material.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/theme/app_text_style.dart';

class AppTheme {
  static const String fontFamily = 'Alexandria';

  static ThemeData get theme => ThemeData(
    scaffoldBackgroundColor: Colors.grey.shade200,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: AppColors.blueGreen),
      backgroundColor: Colors.white,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      centerTitle: true,
    ),
    fontFamily: fontFamily,
    textTheme: TextTheme(
      headlineMedium: AppTextStyle.headerStyle,
      titleMedium: AppTextStyle.subHeaderStyle,
      bodyMedium: AppTextStyle.bodyStyle,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.black26),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.blueGreen,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
    ),

    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.blueGreen),
  );
}
