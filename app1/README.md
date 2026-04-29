# LocalScope

CASA0015 Mobile Systems Assessment – a Flutter app that combines a local map view
with a realtime community news feed.

> Stage 1 scaffolding: static UI, mock data, theme, router and bottom navigation.
> Subsequent stages add geolocation, `flutter_map`, Firebase Auth and Firestore.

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
- [ ] Stage 2 – geolocator, flutter_map, filter + favorite state (Provider)
- [ ] Stage 3 – Firebase Auth + Firestore (realtime news, saved prefs)
- [ ] Stage 4 – polish, empty / error states, README screenshots
