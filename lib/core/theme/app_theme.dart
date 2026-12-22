import 'package:flutter/material.dart';
import 'package:slot_box/core/theme/app_colors.dart';
import 'package:slot_box/core/theme/app_textstyle.dart';

class AppTheme {
  static OutlineInputBorder _border(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.surface,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.secondary,
      error: AppColors.error,
    ),
    textTheme: TextTheme(
      displayLarge: AppText.headlineLg,
      headlineMedium: AppText.headlineMd,
      bodyLarge: AppText.bodyMd,
      labelLarge: AppText.labelLg,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: _border(AppColors.outlineVarient, 1),
      enabledBorder: _border(AppColors.outlineVarient, 1),
      focusedBorder: _border(AppColors.primary, 1.5),
      errorBorder: _border(AppColors.error, 1),
      focusedErrorBorder: _border(AppColors.error, 1.5),
      errorMaxLines: 2,
    ),
    sliderTheme: SliderThemeData(
      trackHeight: 10,
      activeTrackColor: AppColors.secondary, 
      inactiveTrackColor: AppColors.surfaceLow, 
      thumbColor: AppColors.secondary,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 11),
      overlayShape: SliderComponentShape.noOverlay, 
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 53),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: AppText.labelLg.copyWith(fontSize: 18),
        elevation: 0,
      ),
    ),
  );
}
