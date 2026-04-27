// Central place for hard-coded values that appear in more than one place.
// Keeping them here makes the app easy to rebrand and tune for the marker.

class AppConstants {
  AppConstants._();

  /// Default fallback map centre when geolocation is unavailable (UCL main
  /// quad, London). Used in the static UI of stage 1 and as a fallback in the
  /// real map integration in stage 2.
  static const double defaultLat = 51.5246;
  static const double defaultLng = -0.1340;

  /// Default search radius in metres.
  static const double defaultRadiusMeters = 1500;

  /// Tile server for the real map (stage 2).
  static const String osmTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  /// Attribution string required by OpenStreetMap.
  static const String osmAttribution = '© OpenStreetMap contributors';
}

/// Route name constants – matches the branches in [AppRouter].
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String detail = '/detail';
  static const String login = '/login';
  static const String settings = '/settings';
  static const String favorites = '/favorites';
}
