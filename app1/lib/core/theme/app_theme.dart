// LocalScope cyberpunk / glitch theme.
//
// Aesthetic targets: deep purple-black canvas, neon magenta + cyan accents,
// monospace technical typography and "CORRUPTED STACK TRACE" style window
// frames. Inspired by retro-OS ARG aesthetics – Windows 95 / Mac OS classic
// dialog chrome dropped onto a glitched cyberpunk background.

import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // ─── Brand palette ───────────────────────────────────────────────────────
  /// Deep purple-black canvas behind everything.
  static const Color bg = Color(0xFF0A0118);

  /// Slightly lighter raised surface (cards, sheets, app bar).
  static const Color surface = Color(0xFF160A2A);

  /// Even lighter surface (input fields, inner panels).
  static const Color surfaceAlt = Color(0xFF24123F);

  /// Neon magenta – primary call to action / branding.
  static const Color neonPink = Color(0xFFFF1F8E);

  /// Soft pastel pink used for window highlight bars.
  static const Color softPink = Color(0xFFFFCDE2);

  /// Neon cyan – secondary highlights, links, success-ish.
  static const Color neonCyan = Color(0xFF21F3D0);

  /// A muted lavender for body text.
  static const Color textPrimary = Color(0xFFF0E6FF);

  /// Less prominent text.
  static const Color textMuted = Color(0xFFB098D6);

  /// Outlines / divider lines.
  static const Color outline = Color(0xFF5C3D8A);

  /// Extra-bright outline (window chrome border).
  static const Color outlineBright = Color(0xFFFFFFFF);

  /// Error / glitch red.
  static const Color glitchRed = Color(0xFFFF3B6E);

  /// Monospace font family stack. Uses iOS / macOS built-in `Courier`
  /// followed by `monospace` so we don't need to ship a font asset.
  static const String monoFont = 'Courier';

  // ─── Themes ──────────────────────────────────────────────────────────────
  static ThemeData light() {
    // We deliberately use the dark cyber theme even when "light" mode is
    // requested – the design language is dark by definition.
    return dark();
  }

  static ThemeData dark() {
    final colorScheme = const ColorScheme.dark(
      primary: neonPink,
      onPrimary: Colors.white,
      secondary: neonCyan,
      onSecondary: Color(0xFF002921),
      surface: surface,
      onSurface: textPrimary,
      surfaceContainerHighest: surfaceAlt,
      onSurfaceVariant: textMuted,
      outline: outline,
      outlineVariant: outline,
      error: glitchRed,
      onError: Colors.white,
    );

    final textTheme = _textTheme(textPrimary);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      canvasColor: bg,
      textTheme: textTheme,
      // Give every text field / button / chip a hard-edged technical look.
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: 1.5,
          fontFamily: monoFont,
        ),
        iconTheme: const IconThemeData(color: softPink),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2), // sharp corners
          side: const BorderSide(color: outlineBright, width: 1.2),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: outline,
        thickness: 1,
        space: 1,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: neonPink,
        side: const BorderSide(color: outlineBright, width: 1),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        labelStyle: TextStyle(
          color: textPrimary,
          fontFamily: monoFont,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
          fontSize: 12,
        ),
        secondaryLabelStyle: const TextStyle(
          color: Colors.white,
          fontFamily: monoFont,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
          fontSize: 12,
        ),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: neonPink.withOpacity(.18),
        height: 64,
        labelTextStyle: WidgetStatePropertyAll(
          textTheme.labelMedium?.copyWith(
            fontFamily: monoFont,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? neonPink : textMuted,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceAlt,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        labelStyle: const TextStyle(
          color: textMuted,
          fontFamily: monoFont,
          letterSpacing: 1,
        ),
        hintStyle: const TextStyle(
          color: textMuted,
          fontFamily: monoFont,
          letterSpacing: 1,
        ),
        prefixIconColor: softPink,
        suffixIconColor: softPink,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: outlineBright, width: 1.2),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: outlineBright, width: 1.2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: neonCyan, width: 1.6),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: glitchRed, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: neonPink,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: outlineBright, width: 1.2),
          ),
          textStyle: textTheme.labelLarge?.copyWith(
            fontFamily: monoFont,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.4,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: neonCyan,
          textStyle: const TextStyle(
            fontFamily: monoFont,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: softPink,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: surfaceAlt,
        contentTextStyle: const TextStyle(
          color: textPrimary,
          fontFamily: monoFont,
          letterSpacing: 1,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(color: outlineBright, width: 1.2),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: neonPink,
        linearTrackColor: surfaceAlt,
        circularTrackColor: surfaceAlt,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: neonPink,
        inactiveTrackColor: surfaceAlt,
        thumbColor: softPink,
        overlayColor: neonPink.withOpacity(.15),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return neonCyan;
          return softPink;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return neonCyan.withOpacity(.4);
          }
          return surfaceAlt;
        }),
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(color: outlineBright, width: 1.2),
        ),
      ),
    );
  }

  static TextTheme _textTheme(Color onSurface) {
    // Headings keep the monospace face for the "system error" feel; body
    // copy stays in the default sans so long paragraphs remain readable.
    return TextTheme(
      displaySmall: TextStyle(
        fontFamily: monoFont,
        fontSize: 26,
        fontWeight: FontWeight.w800,
        letterSpacing: 0,
        color: onSurface,
      ),
      headlineSmall: TextStyle(
        fontFamily: monoFont,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
        color: onSurface,
      ),
      titleLarge: TextStyle(
        fontFamily: monoFont,
        fontSize: 17,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
        color: onSurface,
      ),
      titleMedium: TextStyle(
        fontFamily: monoFont,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: onSurface,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        height: 1.5,
        color: onSurface,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.5,
        color: onSurface,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.4,
        color: onSurface.withOpacity(.75),
      ),
      labelLarge: TextStyle(
        fontFamily: monoFont,
        fontSize: 13,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
        color: onSurface,
      ),
      labelMedium: TextStyle(
        fontFamily: monoFont,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.4,
        color: onSurface,
      ),
    );
  }
}
