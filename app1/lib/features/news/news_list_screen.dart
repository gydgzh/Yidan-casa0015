// News list screen (the "FEED" tab) – cyberpunk styled.
// Functionality unchanged: local-state category filter over MockNews.items.

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock/mock_news.dart';
import '../../data/models/news_category.dart';
import '../../data/models/news_item.dart';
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

  List<NewsItem> get _filtered {
    if (_selected == NewsCategory.all) return MockNews.items;
    return MockNews.items.where((n) => n.category == _selected).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor: AppTheme.bg,
        title: const Text('FEED'),
        actions: [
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
              const SizedBox(height: 14),
              Expanded(
                child: items.isEmpty
                    ? EmptyState(
                        icon: Icons.inbox_rounded,
                        title: 'NO ${_selected.label} UPDATES',
                        message:
                            'Buffer empty for this category. Try another filter or widen your search radius in CONFIG.',
                        actionLabel: 'RESET FILTER',
                        onAction: () =>
                            setState(() => _selected = NewsCategory.all),
                      )
                    : ListView.builder(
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
              ),
            ],
          ),
        ],
      ),
    );
  }
}
