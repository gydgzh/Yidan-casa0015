// The root widget of the LocalScope application.
//
// Wires together MaterialApp, the cyberpunk theme and the named-route
// router. ThemeMode is locked to dark so the gritty visual language is
// preserved on devices that prefer a light system theme.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_shell.dart';

class LocalScopeApp extends StatelessWidget {
  const LocalScopeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Make the status bar transparent so the dark canvas extends to the top
    // edge on iOS / Android / macOS.
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: AppTheme.bg,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    return MaterialApp(
      title: 'LocalScope',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.dark,
      home: const HomeShell(),
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
