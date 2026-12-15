import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/app_colors.dart';
import 'package:vibo_app/core/constants/app_dimensions.dart';
import 'color_swatch_card.dart';
import 'token_section.dart';

class ColorTokensSection extends StatelessWidget {
  const ColorTokensSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final palette = [
      ColorTokenItem('Primary', colors.primary, colors.onPrimary),
      ColorTokenItem('Background', theme.scaffoldBackgroundColor, colors.onSurface, hasBorder: true),
      ColorTokenItem('Surface', colors.surface, colors.onSurface, hasBorder: true),
      ColorTokenItem('Text Primary', colors.onSurface, colors.surface),
      ColorTokenItem('Text Secondary', colors.onSurfaceVariant, colors.surface),
      ColorTokenItem('Border', colors.outline, colors.onSurface),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TokenSection(
          title: '1. Brand Gradient',
          child: Container(
            height: 88,
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            alignment: Alignment.center,
            child: Text(
              'Vibo Brand Gradient',
              style: theme.textTheme.titleLarge?.copyWith(color: Colors.white),
            ),
          ),
        ),
        TokenSection(
          title: '2. Core Surface & Palette',
          child: Wrap(
            spacing: AppSpacing.space12,
            runSpacing: AppSpacing.space12,
            children: palette.map((item) => ColorSwatchCard(item: item)).toList(),
          ),
        ),
      ],
    );
  }
}