// The root widget of the LocalScope application.
//
// Wires together MaterialApp, the custom theme and the named-route router.
// Provider setup will live here in stage 2/3; for now it is left clean so
// the static skeleton is easy to reason about.

import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_shell.dart';

class LocalScopeApp extends StatelessWidget {
  const LocalScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LocalScope',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.light,
      // HomeShell is the bottom-tab container; deep navigation into detail
      // pages is handled by [AppRouter.onGenerateRoute] using MaterialPageRoute.
      home: const HomeShell(),
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
