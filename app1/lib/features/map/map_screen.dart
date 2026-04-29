// Map home screen – cyberpunk styled.
// Functionality kept identical to the previous version: real OSM map,
// hotspot row, latest-3 list, navigation to detail page.

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock/mock_news.dart';
import '../../data/models/news_item.dart';
import '../../shared/widgets/cyber_window.dart';
import '../../shared/widgets/glitch_background.dart';
import '../../shared/widgets/section_header.dart';
import 'widgets/hotspot_card.dart';
import 'widgets/real_map_widget.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = MockNews.items;
    final hotspots = MockNews.hotspots;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const _LogoTitle(),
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
      body: Stack(
        children: [
          const GlitchBackground(),
          ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              // ─── Header strip ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Row(
                  children: [
                    const Icon(
                      Icons.my_location_rounded,
                      size: 16,
                      color: AppTheme.neonCyan,
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'NEAR UCL :: BLOOMSBURY',
                        style: TextStyle(
                          color: AppTheme.softPink,
                          fontFamily: AppTheme.monoFont,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                          letterSpacing: 1.6,
                        ),
                      ),
                    ),
                    CyberTag(
                      label: '${items.length} LIVE',
                      color: AppTheme.neonCyan,
                      icon: Icons.bolt_rounded,
                    ),
                  ],
                ),
              ),

              // ─── Map canvas ───────────────────────────────────────────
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

              // ─── Hotspots section ─────────────────────────────────────
              const SectionHeader(title: 'Hotspots near you'),
              SizedBox(
                height: 174,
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

              // ─── Latest updates strip ─────────────────────────────────
              SectionHeader(
                title: 'Latest updates',
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('SEE ALL »'),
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
        ],
      ),
    );
  }

  void _openDetail(BuildContext context, NewsItem item) {
    Navigator.of(context).pushNamed(AppRoutes.detail, arguments: item);
  }
}

/// Branded "LocalScope" wordmark with neon glow.
class _LogoTitle extends StatelessWidget {
  const _LogoTitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: AppTheme.neonPink,
            boxShadow: [
              BoxShadow(
                color: AppTheme.neonPink.withOpacity(.8),
                blurRadius: 14,
              ),
            ],
          ),
          child: const Icon(
            Icons.radar_rounded,
            color: Colors.white,
            size: 16,
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'LOCALSCOPE',
          style: TextStyle(
            color: AppTheme.softPink,
            fontFamily: AppTheme.monoFont,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.4,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

/// Compact mini-tile for the "Latest updates" strip under the map.
class _MiniNewsTile extends StatelessWidget {
  const _MiniNewsTile({required this.item, required this.onTap});

  final NewsItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              border: Border.all(
                color: AppTheme.outlineBright,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: item.category.color.withOpacity(.18),
                    border: Border.all(
                      color: item.category.color,
                      width: 1.2,
                    ),
                  ),
                  child: Icon(
                    item.category.icon,
                    color: item.category.color,
                    size: 18,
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
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontFamily: AppTheme.monoFont,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          letterSpacing: 0.5,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.locationName.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppTheme.neonCyan,
                          fontFamily: AppTheme.monoFont,
                          fontSize: 10,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.softPink,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
