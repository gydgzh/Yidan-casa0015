// Horizontally scrolling chip bar used to filter the news list.
//
// Cyberpunk style – sharp-edged buttons with mono-typed labels.

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/news_category.dart';

class CategoryChipBar extends StatelessWidget {
  const CategoryChipBar({
    super.key,
    required this.selected,
    required this.onSelected,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
  });

  final NewsCategory selected;
  final ValueChanged<NewsCategory> onSelected;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: NewsCategory.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = NewsCategory.values[i];
          final isSelected = cat == selected;
          final color = cat.color;
          return InkWell(
            onTap: () => onSelected(cat),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: isSelected ? color : AppTheme.surface,
                border: Border.all(
                  color: isSelected ? color : AppTheme.outlineBright,
                  width: 1.2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: color.withOpacity(.45),
                          blurRadius: 12,
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat.icon,
                    size: 14,
                    color: isSelected ? Colors.white : color,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    cat.label,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppTheme.textPrimary,
                      fontFamily: AppTheme.monoFont,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
