# LocalScope

CASA0015 Mobile Systems Assessment – a Flutter app that combines a local map view
with a realtime community news feed.

> Stage 2: live news scraped from Wikipedia's public Geosearch + REST Summary
> APIs (no key, no auth), with `flutter_map` rendering OSM tiles and `geolocator`
> driving the user fix. The hand-curated `MockNews` dataset stays in the build
> as the offline fallback when the live fetch is unavailable.

## Live data source

LocalScope's feed is populated by scraping Wikipedia's public APIs at runtime:

1. `GET https://en.wikipedia.org/w/api.php?action=query&list=geosearch&gscoord={lat}|{lng}&gsradius={m}` — returns nearby pages.
2. `GET https://en.wikipedia.org/api/rest_v1/page/summary/{title}` — returns each page's title, extract, and thumbnail.

Each result is mapped into a `NewsItem` and bucketed into one of the five
LocalScope categories (HOTSPOT / COMMUNITY / TRAFFIC / SAFETY / NEWS) by a
keyword heuristic on the title and description. Items are cached for five
minutes per (lat, lng, radius) tuple. If the live call fails (offline,
rate-limited, blocked by a network proxy) the repository transparently falls
back to `MockNews` so the UI never goes blank. The current data source is
shown to the user as a "WIKI · LIVE" or "MOCK · OFFLINE" badge above the feed.

See `lib/data/sources/wikipedia_news_source.dart` for the scraper and
`lib/data/sources/news_repository.dart` for the cache + fallback logic.

## Getting started

```bash
flutter --version   # confirm Flutter >= 3.19
flutter pub get
flutter run
```

## Project structure (feature-first)

```
lib/
├── main.dart
├── app.dart
├── core/                 # cross-cutting concerns
│   ├── theme/
│   ├── router/
│   └── constants/
├── data/                 # models + mock data (replaced by services later)
│   ├── models/
│   └── mock/
├── features/             # one folder per feature
│   ├── home/             # bottom navigation shell
│   ├── map/              # map home screen
│   ├── news/             # news list
│   ├── detail/           # news detail
│   ├── favorites/
│   ├── settings/
│   └── auth/
└── shared/widgets/       # empty / error / loading / section header
```

## Roadmap

- [x] Stage 1 – skeleton, theme, routing, mock data, static screens
- [x] Stage 2 – geolocator, flutter_map, **live Wikipedia scraper** with mock fallback
- [ ] Stage 3 – Firebase Auth + Firestore (cross-device sync of bookmarks + prefs)
- [ ] Stage 4 – polish, empty / error states, README screenshots
- [ ] Stage 5 – MQTT subscription to London Datastore for minute-grain TfL feeds
