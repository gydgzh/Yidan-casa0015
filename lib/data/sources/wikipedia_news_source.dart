// Live news source: scrapes Wikipedia's public Geosearch + REST Summary APIs
// for points of interest near the user's current location, then maps them
// into LocalScope's NewsItem model.
//
// Why Wikipedia?
//   - Free, no API key required, no auth flow, no rate-limit ceiling for
//     light coursework usage.
//   - Geosearch returns lat/lng + page IDs for everything within a radius,
//     which is exactly LocalScope's spatial query.
//   - The REST Summary endpoint gives a clean title, extract, thumbnail,
//     and canonical page URL — enough to render a NewsItem card.
//   - Content is editorially moderated and family-friendly, satisfying the
//     "积极向上健康" content requirement.
//
// API endpoints used:
//   1) https://en.wikipedia.org/w/api.php?action=query&list=geosearch&...
//      Returns nearby pages with coords + distance.
//   2) https://en.wikipedia.org/api/rest_v1/page/summary/{title}
//      Returns the page summary, image, and description.
//
// Network errors are caught and returned as an empty list so the repository
// can fall back to MockNews without the UI ever throwing.

import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../models/news_category.dart';
import '../models/news_item.dart';
import 'news_source.dart';

class WikipediaNewsSource implements NewsSource {
  WikipediaNewsSource({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  @override
  String get badge => 'WIKI · LIVE';

  static const _userAgent =
      'LocalScope/0.1 (CASA0015 coursework; contact: localscope@ucl.ac.uk)';

  @override
  Future<List<NewsItem>> fetchNearby({
    required double lat,
    required double lng,
    int radiusMetres = 4000,
    int limit = 12,
  }) async {
    developer.log('Wikipedia: Fetching nearby at $lat, $lng', name: 'WikipediaNewsSource');
    try {
      // Wikipedia geosearch caps gsradius at 10000 metres.
      final clamped = radiusMetres.clamp(10, 10000);
      final geoUri = Uri.https('en.wikipedia.org', '/w/api.php', {
        'action': 'query',
        'list': 'geosearch',
        'gscoord': '$lat|$lng',
        'gsradius': '$clamped',
        'gslimit': '$limit',
        'format': 'json',
        'origin': '*',
      });

      final geoRes = await _client
          .get(geoUri, headers: {'User-Agent': _userAgent})
          .timeout(const Duration(seconds: 8));
      if (geoRes.statusCode != 200) {
        developer.log('Wikipedia: Geosearch failed with status ${geoRes.statusCode}', name: 'WikipediaNewsSource');
        return const [];
      }

      final body = jsonDecode(geoRes.body) as Map<String, dynamic>;
      final list =
          (body['query']?['geosearch'] as List?) ?? const <dynamic>[];
      developer.log('Wikipedia: Found ${list.length} nearby places', name: 'WikipediaNewsSource');
      if (list.isEmpty) return const [];

      // Fetch each page's summary in parallel — small N, simple gather.
      final summaries = await Future.wait(
        list.map((raw) async {
          final entry = raw as Map<String, dynamic>;
          final title = entry['title'] as String? ?? '';
          if (title.isEmpty) return null;
          final summary = await _fetchSummary(title);
          if (summary == null) return null;
          return _toNewsItem(entry, summary);
        }),
        eagerError: false,
      );

      final results = summaries.whereType<NewsItem>().toList(growable: false);
      developer.log('Wikipedia: Returning ${results.length} news items', name: 'WikipediaNewsSource');
      return results;
    } catch (e) {
      // Network down, DNS error, JSON malformed — let the repository fall
      // back to MockNews. Never propagate.
      developer.log('Wikipedia: Error fetching - $e', name: 'WikipediaNewsSource');
      return const [];
    }
  }

  Future<Map<String, dynamic>?> _fetchSummary(String title) async {
    try {
      final uri = Uri.https(
        'en.wikipedia.org',
        '/api/rest_v1/page/summary/${Uri.encodeComponent(title)}',
      );
      final res = await _client
          .get(uri, headers: {'User-Agent': _userAgent})
          .timeout(const Duration(seconds: 6));
      if (res.statusCode != 200) return null;
      return jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  NewsItem _toNewsItem(
    Map<String, dynamic> geo,
    Map<String, dynamic> summary,
  ) {
    final title = (summary['title'] as String?) ??
        (geo['title'] as String?) ??
        'Untitled';
    final extract = (summary['extract'] as String?) ?? '';
    final firstSentence = _firstSentence(extract);
    final description =
        (summary['description'] as String?) ?? 'Nearby point of interest';
    final thumbnail = (summary['thumbnail'] as Map?)?['source'] as String?;
    final originalImage =
        (summary['originalimage'] as Map?)?['source'] as String?;

    final lat = (geo['lat'] as num?)?.toDouble() ?? 0;
    final lng = (geo['lon'] as num?)?.toDouble() ?? 0;

    return NewsItem(
      id: 'wiki_${geo['pageid']}',
      title: title,
      summary: firstSentence.isNotEmpty ? firstSentence : description,
      body: extract.isNotEmpty
          ? extract
          : 'Wikipedia entry for $title — no summary available.',
      category: _categorise(title, description),
      lat: lat,
      lng: lng,
      locationName: _locationLabel(title, description),
      publishedAt: DateTime.now(),
      imageUrl: thumbnail ?? originalImage,
      author: 'Wikipedia (scraped)',
    );
  }

  /// Heuristic categoriser. Wikipedia doesn't tag pages with our taxonomy,
  /// so we read keywords in the title + short description and bucket each
  /// item into the closest LocalScope category.
  NewsCategory _categorise(String title, String description) {
    final text = '$title $description'.toLowerCase();

    bool any(List<String> keys) => keys.any(text.contains);

    if (any(['museum', 'gallery', 'theatre', 'theater', 'cinema', 'stadium'])) {
      return NewsCategory.hotspot;
    }
    if (any([
      'park',
      'garden',
      'square',
      'market',
      'library',
      'school',
      'university',
      'college',
      'church',
      'cathedral',
    ])) {
      return NewsCategory.community;
    }
    if (any([
      'station',
      'tube',
      'underground',
      'bridge',
      'road',
      'street',
      'avenue',
      'lane',
    ])) {
      return NewsCategory.traffic;
    }
    if (any(['hospital', 'police', 'fire'])) {
      return NewsCategory.safety;
    }
    return NewsCategory.news;
  }

  String _firstSentence(String s) {
    final clean = s.trim();
    if (clean.isEmpty) return '';
    final dot = clean.indexOf('. ');
    if (dot == -1) return clean.length > 180 ? '${clean.substring(0, 180)}…' : clean;
    return clean.substring(0, dot + 1);
  }

  String _locationLabel(String title, String description) {
    if (description.isNotEmpty && description.length < 60) {
      return '${title.split(',').first} · $description'.toUpperCase();
    }
    return title.toUpperCase();
  }

  void dispose() => _client.close();
}
