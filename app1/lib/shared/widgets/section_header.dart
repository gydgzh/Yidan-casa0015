// Section header used between content groups – cyberpunk styled with a
// neon underline.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(16, 18, 16, 6),
  });

  final String title;
  final Widget? trailing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Container(
            width: 4,
            height: 16,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: AppTheme.neonPink,
              boxShadow: [
                BoxShadow(
                  color: AppTheme.neonPink.withOpacity(.7),
                  blurRadius: 8,
                ),
              ],
            ),
          ),
          Expanded(
            child: Text(
              '> ${title.toUpperCase()}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.softPink,
                    letterSpacing: 1.6,
                  ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
