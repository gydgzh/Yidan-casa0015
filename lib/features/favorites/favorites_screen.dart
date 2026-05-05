// Favorites screen – cyberpunk styled empty state. Stage 2 wires this to a
// FavoritesProvider; the visual layer is ready.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/glitch_background.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const Text('SAVED'),
      ),
      body: const Stack(
        children: [
          GlitchBackground(),
          EmptyState(
            icon: Icons.bookmark_border_rounded,
            title: 'BUFFER EMPTY',
            message:
                'No items saved yet. Tap the bookmark on any feed item to keep it here. Saved items will sync across devices once you sign in.',
          ),
        ],
      ),
    );
  }
}
