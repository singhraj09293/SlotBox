import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';

class AppTheme {
  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.surface,
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
    ),
    textTheme: TextTheme(
      displayLarge: AppText.headlineLg,
      headlineMedium: AppText.headlineMd,
      bodyLarge: AppText.bodyMd,
      labelLarge: AppText.labelLg,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 55),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: AppText.labelLg.copyWith(fontSize: 20),
        elevation: 0,
      ),
    ),
  );
}
