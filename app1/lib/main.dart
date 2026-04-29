// LocalScope – CASA0015 Mobile Systems Assessment
//
// Entry point. We keep main.dart deliberately thin: it only bootstraps the
// Flutter framework and hands off to the [LocalScopeApp] widget. All theming,
// routing and navigation is defined in the `core/` and `features/` folders to
// comply with the feature-first architecture requirement.

import 'package:flutter/material.dart';

import 'app.dart';

void main() {
  // Ensure the Flutter binding is initialised. Needed later for async work
  // such as Firebase.initializeApp() (added in stage 3).
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const LocalScopeApp());
}
