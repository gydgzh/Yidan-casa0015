// Abstract data source contract for the LocalScope feed.
//
// The whole point of this layer is that the screens never know — and never
// need to know — whether the items they render came from the live Wikipedia
// scraper, a future Firestore stream, or the offline MockNews fallback.
// As long as the source returns a List<NewsItem>, the UI is identical.

import '../models/news_item.dart';

abstract class NewsSource {
  /// Fetch news/event items relevant to a given location, bounded by a
  /// search radius in metres. Implementations should return a non-null
  /// list (empty is fine) and never throw — wrap network errors and let
  /// the repository handle fallback.
  Future<List<NewsItem>> fetchNearby({
    required double lat,
    required double lng,
    int radiusMetres = 4000,
    int limit = 12,
  });

  /// Short tag shown in the UI to tell the user where the data came from
  /// — "WIKI · LIVE", "FIRESTORE · LIVE", "MOCK · OFFLINE".
  String get badge;
}
