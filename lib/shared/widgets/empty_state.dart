// Generic empty-state widget – cyberpunk styled.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'cyber_window.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.inbox_rounded,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: CyberWindow(
            title: '> NULL_BUFFER',
            iconLeading: Icons.terminal_rounded,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceAlt,
                    border: Border.all(
                      color: AppTheme.softPink,
                      width: 1.4,
                    ),
                  ),
                  child: Icon(icon, color: AppTheme.softPink, size: 28),
                ),
                const SizedBox(height: 16),
                Text(
                  title.toUpperCase(),
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
                if (actionLabel != null && onAction != null) ...[
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: onAction,
                    child: Text(actionLabel!.toUpperCase()),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
