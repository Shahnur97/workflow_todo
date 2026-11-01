import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_style.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: false,
      scaffoldBackgroundColor: AppColors.canvas,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        onSecondary: AppColors.ink,
        surface: AppColors.card,
        onSurface: AppColors.ink,
        outline: AppColors.border,
      ),

      textTheme: TextTheme(
        headlineLarge: AppTextStyle.headlineXl,
        headlineMedium: AppTextStyle.headlineMd,
        bodyMedium: AppTextStyle.bodyMd,
        labelLarge: AppTextStyle.labelLg,
        labelSmall: AppTextStyle.labelSm,
      ),
    );
  }
}
