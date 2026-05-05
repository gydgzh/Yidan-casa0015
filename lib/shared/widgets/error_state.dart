// Error-state widget – styled as a "CORRUPTED STACK TRACE" dialog.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'cyber_window.dart';

class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: CyberWindow(
            title: '> CORRUPTED_STACK_TRACE',
            titleBarColor: AppTheme.glitchRed,
            titleColor: Colors.white,
            iconLeading: Icons.error_outline_rounded,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceAlt,
                    border: Border.all(
                      color: AppTheme.glitchRed,
                      width: 1.4,
                    ),
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    color: AppTheme.glitchRed,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '× ERROR ×',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.glitchRed,
                        letterSpacing: 2,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontFamily: AppTheme.monoFont,
                    fontSize: 12,
                    height: 1.45,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: onRetry,
                    child: const Text('RETRY'),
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
