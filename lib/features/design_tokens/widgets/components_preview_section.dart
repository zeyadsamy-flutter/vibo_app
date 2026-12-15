import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/app_dimensions.dart';
import 'token_section.dart';

class ComponentsPreviewSection extends StatelessWidget {
  const ComponentsPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return TokenSection(
      title: '7. Interactive Components Check',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.space16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
            child: const Text('Primary Action Button'),
          ),
          const SizedBox(height: AppSpacing.space12),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.primary,
              side: BorderSide(color: colors.outline),
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.space16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
            ),
            child: const Text('Outlined Secondary Button'),
          ),
          const SizedBox(height: AppSpacing.space12),
          TextField(
            decoration: InputDecoration(
              hintText: 'اكتب هنا لاختبار حقل الإدخال...',
              hintStyle: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              filled: true,
              fillColor: colors.surface,
              contentPadding: const EdgeInsets.all(AppSpacing.space16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide(color: colors.outline),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
                borderSide: BorderSide(color: colors.primary, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}