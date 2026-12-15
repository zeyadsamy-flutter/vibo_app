import 'package:flutter/material.dart';
import 'package:vipo_app/core/constants/app_dimensions.dart';

class SemanticItem {
  final String title;
  final IconData icon;
  final Color main;
  final Color container;
  final Color border;
  final Color text;

  const SemanticItem({
    required this.title,
    required this.icon,
    required this.main,
    required this.container,
    required this.border,
    required this.text,
  });
}

class SemanticBanner extends StatelessWidget {
  final SemanticItem item;

  const SemanticBanner({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.space12),
      decoration: BoxDecoration(
        color: item.container,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: item.border),
      ),
      child: Row(
        children: [
          Icon(item.icon, color: item.main, size: AppIconSize.standard),
          const SizedBox(width: AppSpacing.space12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: textTheme.bodyLarge?.copyWith(
                    color: item.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'اختبار تباين النص مع الخلفية والحدود.',
                  style: textTheme.bodySmall?.copyWith(color: item.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}