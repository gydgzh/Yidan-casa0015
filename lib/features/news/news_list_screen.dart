// News list screen (the "FEED" tab) – cyberpunk styled.
//
// Stage 2 (current): live news is scraped from Wikipedia's public
// Geosearch + REST Summary endpoints via NewsRepository, with the
// hand-curated MockNews list as the offline fallback. The screen never
// knows which source it's reading from — it just paints whatever list
// the repository returns and shows a small "WIKI · LIVE" / "MOCK · OFFLINE"
// badge at the top so the user can tell at a glance.

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/news_category.dart';
import '../../data/models/news_item.dart';
import '../../data/sources/news_repository.dart';
import '../../shared/widgets/empty_state.dart';
import '../../shared/widgets/glitch_background.dart';
import 'widgets/category_chip_bar.dart';
import 'widgets/news_card.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  NewsCategory _selected = NewsCategory.all;
  late Future<List<NewsItem>> _future;

  // UCL/Bloomsbury — used as the seed location until geolocator wires in
  // a real user fix on the map screen. Same coordinates as MapScreen falls
  // back to when location permission is denied.
  static const _seedLat = 51.5246;
  static const _seedLng = -0.1340;

  @override
  void initState() {
    super.initState();
    _future = NewsRepository.instance.fetchNearby(
      lat: _seedLat,
      lng: _seedLng,
      radiusMetres: 4000,
    );
  }

  Future<void> _refresh() async {
    setState(() {
      _future = NewsRepository.instance.fetchNearby(
        lat: _seedLat,
        lng: _seedLng,
        radiusMetres: 4000,
        forceRefresh: true,
      );
    });
    await _future;
  }

  List<NewsItem> _filter(List<NewsItem> all) {
    if (_selected == NewsCategory.all) return all;
    return all.where((n) => n.category == _selected).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const Text('FEED'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _refresh,
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.tune_rounded),
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.settings),
          ),
        ],
      ),
      body: Stack(
        children: [
          const GlitchBackground(),
          Column(
            children: [
              const SizedBox(height: 4),
              CategoryChipBar(
                selected: _selected,
                onSelected: (c) => setState(() => _selected = c),
              ),
              const SizedBox(height: 6),
              // Live-source badge.
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    NewsRepository.instance.lastSourceLabel,
                    style: const TextStyle(
                      color: AppTheme.neonCyan,
                      fontFamily: AppTheme.monoFont,
                      fontSize: 10,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: FutureBuilder<List<NewsItem>>(
                  future: _future,
                  builder: (context, snap) {
                    if (snap.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppTheme.neonCyan,
                        ),
                      );
                    }
                    final all = snap.data ?? const <NewsItem>[];
                    final items = _filter(all);
                    if (items.isEmpty) {
                      return EmptyState(
                        icon: Icons.inbox_rounded,
                        title: 'NO ${_selected.label} UPDATES',
                        message:
                            'Buffer empty for this category. Try another filter or pull down to refresh.',
                        actionLabel: 'RESET FILTER',
                        onAction: () =>
                            setState(() => _selected = NewsCategory.all),
                      );
                    }
                    return RefreshIndicator(
                      color: AppTheme.neonCyan,
                      onRefresh: _refresh,
                      child: ListView.builder(
                        padding: const EdgeInsets.only(top: 4, bottom: 24),
                        itemCount: items.length,
                        itemBuilder: (context, i) {
                          final item = items[i];
                          return NewsCard(
                            item: item,
                            onTap: () => Navigator.of(context)
                                .pushNamed(AppRoutes.detail, arguments: item),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
