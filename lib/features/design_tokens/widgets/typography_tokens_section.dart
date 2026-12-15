import 'package:flutter/material.dart';
import 'package:vipo_app/core/constants/app_dimensions.dart';
import 'token_section.dart';

class TypographyTokensSection extends StatelessWidget {
  const TypographyTokensSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.colorScheme;

    final styles = [
      _TextTokenItem('H1 (24px Bold) - عنوان رئيسي', textTheme.headlineMedium),
      _TextTokenItem('H2 (20px SemiBold) - عنوان فرعي', textTheme.headlineSmall),
      _TextTokenItem('H3 (18px SemiBold) - عنوان قسم', textTheme.titleLarge),
      _TextTokenItem('Body Large (16px Regular) - نص أساسي كبير', textTheme.bodyLarge),
      _TextTokenItem('Body (14px Regular) - النص الافتراضي للتطبيق', textTheme.bodyMedium),
      _TextTokenItem(
        'Caption (12px Regular) - ملاحظات صغيرة وتواريخ',
        textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
      ),
      _TextTokenItem('Button (16px SemiBold) - نص الأزرار', textTheme.labelLarge),
    ];

    return TokenSection(
      title: '4. Typography (Cairo Font)',
      wrapInCard: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(styles.length, (index) {
          final item = styles[index];
          final isLast = index == styles.length - 1;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.sampleText, style: item.style),
              if (!isLast) const Divider(height: AppSpacing.space16),
            ],
          );
        }),
      ),
    );
  }
}

class _TextTokenItem {
  final String sampleText;
  final TextStyle? style;

  const _TextTokenItem(this.sampleText, this.style);
}