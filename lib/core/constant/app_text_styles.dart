import 'package:flutter/material.dart';

abstract class AppTextStyles {
  AppTextStyles._();
  static const String fontFamily = 'Cairo';

  static const TextStyle h1 = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 32 / 24,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
  );

  static const TextStyle h3 = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
  );

  static const TextStyle button = TextStyle(
    fontFamily: AppTextStyles.fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 20 / 16,
  );
}