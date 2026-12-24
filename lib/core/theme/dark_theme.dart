import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/design_tokens/app_colors.dart';
import 'package:vibo_app/core/theme/shared_theme.dart';

final darkTheme = buildThemeData(
  scaffoldBackgroundColor: AppColors.darkBackground,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkTextPrimary,
    onSurfaceVariant: AppColors.darkTextSecondary,
    outline: AppColors.darkBorder,
    error: AppColors.darkErrorMain,
    onError: AppColors.darkBackground,
  ),
);