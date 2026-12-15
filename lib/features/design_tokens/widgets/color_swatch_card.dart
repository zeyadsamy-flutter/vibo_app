import 'package:flutter/material.dart';
import 'package:vibo_app/core/constants/app_dimensions.dart';

class ColorTokenItem {
  final String label;
  final Color color;
  final Color textColor;
  final bool hasBorder;

  const ColorTokenItem(
    this.label,
    this.color,
    this.textColor, {
    this.hasBorder = false,
  });
}

class ColorSwatchCard extends StatelessWidget {
  final ColorTokenItem item;

  const ColorSwatchCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 105,
      height: 75,
      padding: const EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: item.color,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: item.hasBorder ? Border.all(color: colors.outline) : null,
      ),
      alignment: Alignment.bottomRight,
      child: Text(
        item.label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: item.textColor,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}