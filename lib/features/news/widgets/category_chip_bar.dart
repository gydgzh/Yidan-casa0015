// Horizontally scrolling chip bar used to filter the news list.
//
// A stateless widget that is purely driven by the caller – it never owns
// state. In stage 2 the selected category will be lifted into a Provider.

import 'package:flutter/material.dart';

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
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: NewsCategory.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = NewsCategory.values[i];
          final isSelected = cat == selected;
          return ChoiceChip(
            selected: isSelected,
            onSelected: (_) => onSelected(cat),
            avatar: Icon(
              cat.icon,
              size: 16,
              color: isSelected ? Colors.white : cat.color,
            ),
            label: Text(cat.label),
            labelStyle: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            selectedColor: cat.color,
            backgroundColor: Theme.of(context).colorScheme.surface,
            side: BorderSide(
              color: isSelected
                  ? cat.color
                  : Theme.of(context).colorScheme.outlineVariant,
            ),
          );
        },
      ),
    );
  }
}
