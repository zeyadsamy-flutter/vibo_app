import 'package:flutter/material.dart';
import 'package:vipo_app/core/constants/app_dimensions.dart';

class TokenSection extends StatelessWidget {
  final String title;
  final Widget child;
  final bool wrapInCard;

  const TokenSection({
    super.key,
    required this.title,
    required this.child,
    this.wrapInCard = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.space12),
        if (wrapInCard)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.space16),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: colors.outline),
            ),
            child: child,
          )
        else
          child,
        const SizedBox(height: AppSpacing.space24),
      ],
    );
  }
}