import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/app_colors.dart';
import 'package:vibo_app/core/constants/app_dimensions.dart';
import 'semantic_banner.dart';
import 'token_section.dart';

class SemanticTokensSection extends StatelessWidget {
  const SemanticTokensSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final statuses = [
      SemanticItem(
        title: 'Success State (تم بنجاح)',
        icon: Icons.check_circle_outline_rounded,
        main: isDark ? AppColors.darkSuccessMain : AppColors.lightSuccessMain,
        container: isDark ? AppColors.darkSuccessContainer : AppColors.lightSuccessContainer,
        border: isDark ? AppColors.darkSuccessBorder : AppColors.lightSuccessBorder,
        text: isDark ? AppColors.darkSuccessText : AppColors.lightSuccessText,
      ),
      SemanticItem(
        title: 'Warning State (تنبيه هام)',
        icon: Icons.warning_amber_rounded,
        main: isDark ? AppColors.darkWarningMain : AppColors.lightWarningMain,
        container: isDark ? AppColors.darkWarningContainer : AppColors.lightWarningContainer,
        border: isDark ? AppColors.darkWarningBorder : AppColors.lightWarningBorder,
        text: isDark ? AppColors.darkWarningText : AppColors.lightWarningText,
      ),
      SemanticItem(
        title: 'Error State (خطأ في العملية)',
        icon: Icons.error_outline_rounded,
        main: isDark ? AppColors.darkErrorMain : AppColors.lightErrorMain,
        container: isDark ? AppColors.darkErrorContainer : AppColors.lightErrorContainer,
        border: isDark ? AppColors.darkErrorBorder : AppColors.lightErrorBorder,
        text: isDark ? AppColors.darkErrorText : AppColors.lightErrorText,
      ),
      SemanticItem(
        title: 'Info State (معلومة إضافية)',
        icon: Icons.info_outline_rounded,
        main: isDark ? AppColors.darkInfoMain : AppColors.lightInfoMain,
        container: isDark ? AppColors.darkInfoContainer : AppColors.lightInfoContainer,
        border: isDark ? AppColors.darkInfoBorder : AppColors.lightInfoBorder,
        text: isDark ? AppColors.darkInfoText : AppColors.lightInfoText,
      ),
    ];

    return TokenSection(
      title: '3. Semantic Status Tokens',
      child: Column(
        children: statuses
            .map((status) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.space12),
                  child: SemanticBanner(item: status),
                ))
            .toList(),
      ),
    );
  }
}