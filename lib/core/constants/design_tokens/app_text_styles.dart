import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/design_tokens/app_dimensions.dart';

abstract class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'Cairo';

  static const TextStyle h1 = TextStyle(
    fontSize: AppFontSize.size24,
    fontWeight: FontWeight.bold,
    height: 32 / AppFontSize.size24,
  );

  static const TextStyle h2 = TextStyle(
    fontSize: AppFontSize.size20,
    fontWeight: FontWeight.w600,
    height: 28 / AppFontSize.size20,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: AppFontSize.size18,
    fontWeight: FontWeight.w600,
    height: 24 / AppFontSize.size18,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: AppFontSize.size16,
    fontWeight: FontWeight.w400,
    height: 24 / AppFontSize.size16,
  );

  static const TextStyle body = TextStyle(
    fontSize: AppFontSize.size14,
    fontWeight: FontWeight.w400,
    height: 20 / AppFontSize.size14,
  );

  static const TextStyle caption = TextStyle(
    fontSize: AppFontSize.size12,
    fontWeight: FontWeight.w400,
    height: 16 / AppFontSize.size12,
  );

  static const TextStyle button = TextStyle(
    fontSize: AppFontSize.size16,
    fontWeight: FontWeight.w600,
    height: 20 / AppFontSize.size16,
  );
}
