// Singleton repository that wraps the live Wikipedia source with a
// deterministic mock fallback.
//
// Behaviour:
//   - On the first call, try the live Wikipedia geosearch.
//   - If the live call returns at least 3 items, that result is cached for
//     `_cacheTtl` and is what every consumer sees on subsequent calls.
//   - If the live call returns nothing (offline, blocked, rate-limited),
//     the repository serves MockNews so the UI never goes blank.
//
// The repository also exposes a `lastSourceLabel` that screens can show in
// a small "WIKI · LIVE" or "MOCK · OFFLINE" badge so users (and markers)
// can see, at a glance, where the data came from.

import 'dart:async';
import 'dart:developer' as developer;

import '../mock/mock_news.dart';
import '../models/news_item.dart';
import 'news_source.dart';
import 'wikipedia_news_source.dart';

class NewsRepository {
  NewsRepository._internal();

  static final NewsRepository instance = NewsRepository._internal();

  final NewsSource _live = WikipediaNewsSource();

  // Cache for the last successful live fetch, keyed loosely on lat/lng/radius.
  List<NewsItem>? _cached;
  DateTime? _cachedAt;
  String? _cacheKey;
  String _lastSourceLabel = 'MOCK · OFFLINE';

  static const _cacheTtl = Duration(minutes: 5);

  String get lastSourceLabel => _lastSourceLabel;

  /// Fetch items near a location with mock fallback.
  ///
  /// The screens call this without caring whether the result came from
  /// the live scraper or the mock dataset — they just render whatever
  /// list comes back.
  Future<List<NewsItem>> fetchNearby({
    required double lat,
    required double lng,
    int radiusMetres = 4000,
    int limit = 12,
    bool forceRefresh = false,
  }) async {
    final key = '${lat.toStringAsFixed(3)}|'
        '${lng.toStringAsFixed(3)}|$radiusMetres|$limit';
    final now = DateTime.now();
    final fresh = _cached != null &&
        _cacheKey == key &&
        _cachedAt != null &&
        now.difference(_cachedAt!) < _cacheTtl;

    if (fresh && !forceRefresh) {
      return _cached!;
    }

    final live = await _live.fetchNearby(
      lat: lat,
      lng: lng,
      radiusMetres: radiusMetres,
      limit: limit,
    );

    if (live.length >= 3) {
      _cached = live;
      _cachedAt = now;
      _cacheKey = key;
      _lastSourceLabel = _live.badge;
      developer.log('Repository: Using LIVE data (${live.length} items)', name: 'NewsRepository');
      return live;
    }

    // Live fetch came back empty or with too few items. Fall back to the
    // hand-curated London dataset so the UI still has something useful.
    _lastSourceLabel = 'MOCK · OFFLINE';
    return MockNews.items;
  }

  /// Synchronous accessor for the offline mock list — used when a screen
  /// needs immediate seed data before the live fetch resolves.
  List<NewsItem> get seedItems => MockNews.items;
}
