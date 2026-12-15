import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/app_dimensions.dart';
import 'token_section.dart';

class DimensionsTokensSection extends StatelessWidget {
  const DimensionsTokensSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const spacings = [
      ('space4 (4px)', AppSpacing.space4),
      ('space8 (8px)', AppSpacing.space8),
      ('space12 (12px)', AppSpacing.space12),
      ('space16 (16px)', AppSpacing.space16),
      ('space20 (20px)', AppSpacing.space20),
      ('space24 (24px)', AppSpacing.space24),
      ('space32 (32px)', AppSpacing.space32),
      ('space40 (40px)', AppSpacing.space40),
    ];

    const radii = [
      ('sm (8)', AppRadius.sm),
      ('md (12)', AppRadius.md),
      ('lg (16)', AppRadius.lg),
      ('full', AppRadius.full),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TokenSection(
          title: '5. Spacing Scale',
          wrapInCard: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: spacings
                .map((s) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.space8),
                      child: Row(
                        children: [
                          Container(
                            width: s.$2,
                            height: 16,
                            decoration: BoxDecoration(
                              color: colors.primary,
                              borderRadius: BorderRadius.circular(AppRadius.sm / 2),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.space12),
                          Text(s.$1, style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ),
        TokenSection(
          title: '6. Border Radius',
          child: Row(
            children: radii
                .map((r) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(r.$2),
                            border: Border.all(color: colors.primary, width: 1.5),
                          ),
                          alignment: Alignment.center,
                          child: Text(r.$1, style: theme.textTheme.bodySmall),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}