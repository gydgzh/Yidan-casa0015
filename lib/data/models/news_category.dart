// News categories shown in the filter chip bar and in marker colouring.
//
// Using a plain Dart enum keeps things simple and `switch` statements
// exhaustive. Each category carries its own icon, label and colour so the UI
// layer never hard-codes category specific values.

import 'package:flutter/material.dart';

enum NewsCategory {
  all,
  hotspot,
  community,
  traffic,
  safety,
  news;

  /// Human readable label shown in chips + detail screen.
  String get label {
    switch (this) {
      case NewsCategory.all:
        return 'ALL';
      case NewsCategory.hotspot:
        return 'HOTSPOT';
      case NewsCategory.community:
        return 'COMMUNITY';
      case NewsCategory.traffic:
        return 'TRAFFIC';
      case NewsCategory.safety:
        return 'SAFETY';
      case NewsCategory.news:
        return 'NEWS';
    }
  }

  /// Short code stored in Firestore later on. Stable across releases.
  String get code => name;

  /// Small Material icon for chips and markers.
  IconData get icon {
    switch (this) {
      case NewsCategory.all:
        return Icons.all_inclusive;
      case NewsCategory.hotspot:
        return Icons.local_fire_department_rounded;
      case NewsCategory.community:
        return Icons.diversity_3_rounded;
      case NewsCategory.traffic:
        return Icons.directions_car_filled_rounded;
      case NewsCategory.safety:
        return Icons.shield_rounded;
      case NewsCategory.news:
        return Icons.article_rounded;
    }
  }

  /// Accent colour used for chip selection + marker fill. Cyberpunk neons.
  Color get color {
    switch (this) {
      case NewsCategory.all:
        return const Color(0xFF21F3D0); // cyan
      case NewsCategory.hotspot:
        return const Color(0xFFFF1F8E); // neon magenta
      case NewsCategory.community:
        return const Color(0xFFB37CFF); // ultraviolet purple
      case NewsCategory.traffic:
        return const Color(0xFFFFD23F); // arcade yellow
      case NewsCategory.safety:
        return const Color(0xFFFF6F61); // alert coral
      case NewsCategory.news:
        return const Color(0xFFFFCDE2); // soft pink
    }
  }

  /// Parse a Firestore code into an enum; falls back to [NewsCategory.news].
  static NewsCategory fromCode(String? code) {
    return NewsCategory.values.firstWhere(
      (c) => c.code == code,
      orElse: () => NewsCategory.news,
    );
  }
}
