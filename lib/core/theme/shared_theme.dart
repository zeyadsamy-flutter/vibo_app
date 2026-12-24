import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/design_tokens/app_text_styles.dart';


ThemeData buildThemeData({
  required ColorScheme colorScheme,
  required Color scaffoldBackgroundColor,
}) {
  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: scaffoldBackgroundColor,
    fontFamily: AppTextStyles.fontFamily,
    textTheme: const TextTheme(
      headlineMedium: AppTextStyles.h1,
      headlineSmall: AppTextStyles.h2,
      titleLarge: AppTextStyles.h3,
      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.body,
      bodySmall: AppTextStyles.caption,
      labelLarge: AppTextStyles.button,
    ),
  );
}