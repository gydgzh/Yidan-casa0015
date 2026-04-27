// News list screen (the "News" tab).
//
// Stage 1 is deliberately self-contained: it keeps the currently selected
// category in local state. In stage 2 this state will be promoted to a
// NewsProvider and the filtering logic moved into a NewsService.

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../data/mock/mock_news.dart';
import '../../data/models/news_category.dart';
import '../../data/models/news_item.dart';
import '../../shared/widgets/empty_state.dart';
import 'widgets/category_chip_bar.dart';
import 'widgets/news_card.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  NewsCategory _selected = NewsCategory.all;

  /// Filter logic lives here in stage 1; it'll move into a service later so we
  /// don't build business logic inside the widget tree in future stages.
  List<NewsItem> get _filtered {
    if (_selected == NewsCategory.all) return MockNews.items;
    return MockNews.items.where((n) => n.category == _selected).toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Local news'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.tune_rounded),
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.settings),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 4),
          CategoryChipBar(
            selected: _selected,
            onSelected: (c) => setState(() => _selected = c),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: items.isEmpty
                ? EmptyState(
                    icon: Icons.inbox_rounded,
                    title: 'No ${_selected.label.toLowerCase()} updates',
                    message:
                        'We couldn\'t find anything in this category near you. Try another filter or widen your search radius in Settings.',
                    actionLabel: 'Reset filter',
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
    );
  }
}
