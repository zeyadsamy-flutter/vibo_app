import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'shared_theme.dart';

final lightTheme = buildThemeData(
  scaffoldBackgroundColor: AppColors.lightBackground,
  colorScheme: const ColorScheme.light(
    primary: AppColors.lightPrimary,
    onPrimary: Colors.white,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightTextPrimary,
    onSurfaceVariant: AppColors.lightTextSecondary,
    outline: AppColors.lightBorder,
    error: AppColors.lightErrorMain,
    onError: Colors.white,
  ),
);