// Map home screen – shows real OpenStreetMap with user location and news markers

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/mock/mock_news.dart';
import '../../data/models/news_item.dart';
import '../../shared/widgets/section_header.dart';
import 'widgets/hotspot_card.dart';
import 'widgets/real_map_widget.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = MockNews.items;
    final hotspots = MockNews.hotspots;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LocalScope'),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(Icons.search_rounded),
            onPressed: () {},
          ),
          IconButton(
            tooltip: 'Sign in',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.login),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          // ──────────────────────────────  Header strip
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Row(
              children: [
                Icon(
                  Icons.my_location_rounded,
                  size: 18,
                  color: scheme.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Near UCL, Bloomsbury',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                // Quick stat pill – number of live events around the user.
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary.withOpacity(.08),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    '${items.length} live',
                    style: TextStyle(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ──────────────────────────────  Map canvas
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: RealMapWidget(
                items: items,
                onMarkerTap: (item) => _openDetail(context, item),
              ),
            ),
          ),

          // ──────────────────────────────  Hotspot cards
          const SectionHeader(title: 'Hotspots near you'),
          SizedBox(
            height: 168,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: hotspots.length,
              itemBuilder: (context, index) => HotspotCard(
                hotspot: hotspots[index],
                onTap: () {},
              ),
            ),
          ),

          // ──────────────────────────────  Quick "latest 3" strip
          SectionHeader(
            title: 'Latest updates',
            trailing: TextButton(
              onPressed: () {},
              child: const Text('See all'),
            ),
          ),
          ...items.take(3).map(
                (i) => _MiniNewsTile(
                  item: i,
                  onTap: () => _openDetail(context, i),
                ),
              ),
        ],
      ),
    );
  }

  void _openDetail(BuildContext context, NewsItem item) {
    Navigator.of(context).pushNamed(AppRoutes.detail, arguments: item);
  }
}

/// Compact list tile shown under the map for quick access to the newest items.
class _MiniNewsTile extends StatelessWidget {
  const _MiniNewsTile({required this.item, required this.onTap});

  final NewsItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Material(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: scheme.outlineVariant.withOpacity(.7),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: item.category.color.withOpacity(.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    item.category.icon,
                    color: item.category.color,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.locationName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.black26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
