import 'package:flutter/material.dart';
import 'package:swifttalk_frontend/core/constants/color_constants.dart';

class AppTextStyles {
  // Başlıklar
  static const TextStyle headline1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: ColorConstants.textPrimary,
  );

  static const TextStyle headline2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    color: ColorConstants.textPrimary,
  );

  static const TextStyle headline3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: ColorConstants.textPrimary,
  );

  // Gövde metinleri
  static const TextStyle bodyText1 = TextStyle(
    fontSize: 16,
    color: ColorConstants.textSecondary,
  );

  static const TextStyle bodyText2 = TextStyle(
    fontSize: 14,
    color: ColorConstants.textSecondary,
  );

  // Buton yazıları
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: ColorConstants.textOnPrimary,
  );

  // Uyarı / hata metinleri
  static const TextStyle errorText = TextStyle(
    fontSize: 14,
    color: ColorConstants.error,
    fontWeight: FontWeight.w500,
  );
}
