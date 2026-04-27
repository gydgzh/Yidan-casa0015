// Detail screen for a single piece of news.
//
// Uses a Sliver app bar with a hero image, a category badge, a time-and-place
// row and the article body. The bookmark button is stateful locally for
// stage 1; it will be wired to a FavoritesProvider in stage 2.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/models/news_item.dart';
import '../map/directions_map_screen.dart';

class NewsDetailScreen extends StatefulWidget {
  const NewsDetailScreen({super.key, required this.item});

  final NewsItem item;

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final item = widget.item;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: item.imageUrl != null ? 260 : 120,
            pinned: true,
            backgroundColor: scheme.surface,
            foregroundColor: scheme.onSurface,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                tooltip: _isFavorite ? 'Remove bookmark' : 'Bookmark',
                onPressed: () {
                  setState(() => _isFavorite = !_isFavorite);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _isFavorite
                            ? 'Saved to your bookmarks'
                            : 'Removed from bookmarks',
                      ),
                    ),
                  );
                },
                icon: Icon(
                  _isFavorite
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: _isFavorite ? scheme.primary : null,
                ),
              ),
              IconButton(
                tooltip: 'Share',
                onPressed: () {},
                icon: const Icon(Icons.ios_share_rounded),
              ),
            ],
            flexibleSpace: item.imageUrl == null
                ? null
                : FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          item.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: scheme.outlineVariant,
                          ),
                        ),
                        // Bottom fade for readability behind the app bar.
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withOpacity(.0),
                                Colors.black.withOpacity(.25),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            sliver: SliverList.list(
              children: [
                // Category chip
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: item.category.color.withOpacity(.12),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.category.icon,
                            size: 14,
                            color: item.category.color,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item.category.label,
                            style: TextStyle(
                              color: item.category.color,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  item.title,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 12),
                _MetaRow(
                  icon: Icons.place_rounded,
                  text: item.locationName,
                ),
                const SizedBox(height: 6),
                _MetaRow(
                  icon: Icons.schedule_rounded,
                  text: DateFormat('EEE d MMM • HH:mm').format(item.publishedAt),
                ),
                const SizedBox(height: 6),
                _MetaRow(
                  icon: Icons.person_outline_rounded,
                  text: item.author,
                ),
                const SizedBox(height: 20),
                const Divider(height: 1),
                const SizedBox(height: 20),
                Text(
                  item.body,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 28),
                // Call to action row at the bottom.
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          setState(() => _isFavorite = !_isFavorite);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                _isFavorite
                                    ? 'Saved to your bookmarks'
                                    : 'Removed from bookmarks',
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        icon: Icon(
                          _isFavorite
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                        ),
                        label: Text(
                          _isFavorite ? 'Saved' : 'Save for later',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.tonalIcon(
                      onPressed: () {
                        // Navigate to internal directions map screen
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => DirectionsMapScreen(
                              destination: item,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.directions_rounded),
                      label: const Text('Directions'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 16, color: scheme.onSurfaceVariant),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }
}
