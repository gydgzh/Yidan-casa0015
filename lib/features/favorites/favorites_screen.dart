// Favorites screen.
//
// Stage 1 shows a polished empty state; stage 2 will wire this screen to
// a FavoritesProvider so users can see their saved news.

import 'package:flutter/material.dart';

import '../../shared/widgets/empty_state.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved'),
      ),
      body: const EmptyState(
        icon: Icons.bookmark_border_rounded,
        title: 'Nothing saved yet',
        message:
            'Tap the bookmark icon on any news item to keep it here. Your saved items will sync across devices once you sign in.',
      ),
    );
  }
}
