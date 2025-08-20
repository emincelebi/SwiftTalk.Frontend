import 'package:flutter/material.dart';
import 'package:swifttalk_frontend/core/app_text_styles.dart';
import 'package:swifttalk_frontend/core/constants/color_constants.dart';

class AppTheme {
  // Light theme
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: ColorConstants.primary,
    scaffoldBackgroundColor: ColorConstants.background,
    appBarTheme: const AppBarTheme(
      color: ColorConstants.primary,
      foregroundColor: ColorConstants.textOnPrimary,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: ColorConstants.primary,
      foregroundColor: ColorConstants.textOnPrimary,
    ),
    textTheme: const TextTheme(
      headlineLarge: AppTextStyles.headline1,
      headlineMedium: AppTextStyles.headline2,
      headlineSmall: AppTextStyles.headline3,
      bodyLarge: AppTextStyles.bodyText1,
      bodyMedium: AppTextStyles.bodyText2,
      bodySmall: AppTextStyles.button,
    ),
    colorScheme: const ColorScheme.light(
      primary: ColorConstants.primary,
      primaryContainer: ColorConstants.primaryLight,
      secondary: ColorConstants.secondary,
      secondaryContainer: ColorConstants.secondaryLight,
      surface: ColorConstants.surface,
      error: ColorConstants.error,
      onPrimary: ColorConstants.textOnPrimary,
      onSecondary: ColorConstants.textOnSecondary,
      onSurface: ColorConstants.textPrimary,
      onError: Colors.white,
    ),
  );

  // Dark theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: ColorConstants.primary,
    scaffoldBackgroundColor: ColorConstants.surfaceDark,
    appBarTheme: const AppBarTheme(
      color: ColorConstants.primaryDark,
      foregroundColor: ColorConstants.textOnPrimary,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: ColorConstants.primaryDark,
      foregroundColor: ColorConstants.textOnPrimary,
    ),
    textTheme: TextTheme(
      headlineLarge: AppTextStyles.headline1.copyWith(color: Colors.white),
      headlineMedium: AppTextStyles.headline2.copyWith(color: Colors.white),
      headlineSmall: AppTextStyles.headline3.copyWith(color: Colors.white),
      bodyLarge: AppTextStyles.bodyText1.copyWith(
        color: ColorConstants.textOnPrimary,
      ),
      bodyMedium: AppTextStyles.bodyText2.copyWith(
        color: ColorConstants.textOnPrimary,
      ),
      bodySmall: AppTextStyles.button,
    ),
    colorScheme: const ColorScheme.dark(
      primary: ColorConstants.primaryDark,
      primaryContainer: ColorConstants.primary,
      secondary: ColorConstants.secondaryDark,
      secondaryContainer: ColorConstants.secondary,
      surface: ColorConstants.surfaceDark,
      error: ColorConstants.error,
      onPrimary: ColorConstants.textOnPrimary,
      onSecondary: ColorConstants.textOnSecondary,
      onSurface: Colors.white,
      onError: Colors.white,
    ),
  );
}
