import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/app_dimensions.dart';
import 'package:vibo_app/features/design_tokens/widgets/color_tokens_section.dart';
import 'package:vibo_app/features/design_tokens/widgets/components_preview_section.dart';
import 'package:vibo_app/features/design_tokens/widgets/dimensions_tokens_section.dart';
import 'package:vibo_app/features/design_tokens/widgets/semantic_tokens_section.dart';
import 'package:vibo_app/features/design_tokens/widgets/typography_tokens_section.dart';

class DesignTokenPreviewScreen extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const DesignTokenPreviewScreen({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('شاشة بس عشان نتاكد من شغلنا تمام'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, color: colors.outline),
        ),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: Icon(
              isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              size: AppIconSize.standard,
              color: colors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.space8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.space16),
        children: const [
          ColorTokensSection(),
          SemanticTokensSection(),
          TypographyTokensSection(),
          DimensionsTokensSection(),
          ComponentsPreviewSection(),
          SizedBox(height: AppSpacing.space24),
        ],
      ),
    );
  }
}
