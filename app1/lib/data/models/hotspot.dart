// Hotspot cards shown at the top of the map screen. A hotspot is a concise
// summary of an area (rather than a single article) – e.g. "King's Cross",
// "Covent Garden". In stage 3 these can be derived from Firestore aggregates.

import 'package:flutter/material.dart';

class Hotspot {
  const Hotspot({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.lat,
    required this.lng,
    required this.activityScore,
    required this.icon,
  });

  final String id;
  final String name;
  final String subtitle;
  final double lat;
  final double lng;

  /// 0-100 value used to drive the coloured badge on the hotspot card.
  final int activityScore;
  final IconData icon;
}
