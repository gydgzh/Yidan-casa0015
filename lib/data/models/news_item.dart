// Core domain object. Represents one piece of local news shown on the map
// and in the news list. Designed to be serialisable for Firestore in stage 3.

import 'news_category.dart';

class NewsItem {
  const NewsItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    required this.category,
    required this.lat,
    required this.lng,
    required this.locationName,
    required this.publishedAt,
    this.imageUrl,
    this.author = 'LocalScope',
  });

  final String id;
  final String title;
  final String summary;
  final String body;
  final NewsCategory category;
  final double lat;
  final double lng;
  final String locationName;
  final DateTime publishedAt;
  final String? imageUrl;
  final String author;

  /// Convert to a Firestore-ready map. Not used in stage 1 but having the
  /// serialisation contract up front means the model is ready for stage 3.
  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'summary': summary,
        'body': body,
        'category': category.code,
        'lat': lat,
        'lng': lng,
        'locationName': locationName,
        'publishedAt': publishedAt.toIso8601String(),
        'imageUrl': imageUrl,
        'author': author,
      };

  factory NewsItem.fromMap(String id, Map<String, dynamic> map) {
    DateTime parseDate(dynamic v) {
      if (v is DateTime) return v;
      if (v is String) return DateTime.tryParse(v) ?? DateTime.now();
      return DateTime.now();
    }

    return NewsItem(
      id: id,
      title: (map['title'] ?? '') as String,
      summary: (map['summary'] ?? '') as String,
      body: (map['body'] ?? '') as String,
      category: NewsCategory.fromCode(map['category'] as String?),
      lat: (map['lat'] as num?)?.toDouble() ?? 0,
      lng: (map['lng'] as num?)?.toDouble() ?? 0,
      locationName: (map['locationName'] ?? '') as String,
      publishedAt: parseDate(map['publishedAt']),
      imageUrl: map['imageUrl'] as String?,
      author: (map['author'] ?? 'LocalScope') as String,
    );
  }

  NewsItem copyWith({NewsCategory? category, String? body}) => NewsItem(
        id: id,
        title: title,
        summary: summary,
        body: body ?? this.body,
        category: category ?? this.category,
        lat: lat,
        lng: lng,
        locationName: locationName,
        publishedAt: publishedAt,
        imageUrl: imageUrl,
        author: author,
      );
}
