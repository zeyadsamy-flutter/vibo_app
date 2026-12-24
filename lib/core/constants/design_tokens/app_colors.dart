import 'package:flutter/material.dart';

abstract class AppColors {
  AppColors._(); 
  // Brand gradient colors (shared between Light and Dark modes)
  static const Color _brandStart = Color(0xFF6D28D9);
  static const Color _brandMiddle = Color(0xFFEC4899);
  static const Color _brandEnd = Color(0xFFF97316);

  // Light mode colors
  static const Color lightBackground = Color(0xFFFAF7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightPrimary = Color(0xFF8B2FC9);
  static const Color lightTextPrimary = Color(0xFF1F1B2E);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightBorder = Color(0xFFEDE8F2);

  // Dark mode colors
  static const Color darkBackground = Color(0xFF15121F);
  static const Color darkSurface = Color(0xFF211D33);
  static const Color darkPrimary = Color(0xFFA855F7);
  static const Color darkTextPrimary = Color(0xFFF3F1F8);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
  static const Color darkBorder = Color(0xFF322C45);

  // Semantic tokens — Light Mode
  static const Color lightSuccessMain = Color(0xFF059669);
  static const Color lightSuccessContainer = Color(0xFFECFDF5);
  static const Color lightSuccessBorder = Color(0xFFA7F3D0);
  static const Color lightSuccessText = Color(0xFF065F46);

  static const Color lightWarningMain = Color(0xFFD97706);
  static const Color lightWarningContainer = Color(0xFFFFFBEB);
  static const Color lightWarningBorder = Color(0xFFFDE68A);
  static const Color lightWarningText = Color(0xFF92400E);

  static const Color lightErrorMain = Color(0xFFDC2626);
  static const Color lightErrorContainer = Color(0xFFFEF2F2);
  static const Color lightErrorBorder = Color(0xFFFECACA);
  static const Color lightErrorText = Color(0xFF991B1B);

  static const Color lightInfoMain = Color(0xFF2563EB);
  static const Color lightInfoContainer = Color(0xFFEFF6FF);
  static const Color lightInfoBorder = Color(0xFFBFDBFE);
  static const Color lightInfoText = Color(0xFF1E40AF);

  // Semantic tokens — Dark Mode
  static const Color darkSuccessMain = Color(0xFF22C55E);
  static const Color darkSuccessContainer = Color(0xFF182C2B);
  static const Color darkSuccessBorder = Color(0xFF1E4638);
  static const Color darkSuccessText = Color(0xFF4ADE80);

  static const Color darkWarningMain = Color(0xFFFBBF24);
  static const Color darkWarningContainer = Color(0xFF2D2722);
  static const Color darkWarningBorder = Color(0xFF4D3D23);
  static const Color darkWarningText = Color(0xFFFCD34D);

  static const Color darkErrorMain = Color(0xFFF87171);
  static const Color darkErrorContainer = Color(0xFF2E1F2D);
  static const Color darkErrorBorder = Color(0xFF4F2933);
  static const Color darkErrorText = Color(0xFFFCA5A5);

  static const Color darkInfoMain = Color(0xFF60A5FA);
  static const Color darkInfoContainer = Color(0xFF1B253A);
  static const Color darkInfoBorder = Color(0xFF273D63);
  static const Color darkInfoText = Color(0xFF93C5FD);

  // Brand gradient (135deg equivalent)
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      _brandStart,
      _brandMiddle,
      _brandEnd,
    ],
  );
}