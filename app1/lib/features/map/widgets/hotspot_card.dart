// Compact hotspot card shown horizontally on the map screen.
// Cyberpunk styling: sharp window-frame, neon accent, mono labels.

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/hotspot.dart';
import '../../../shared/widgets/cyber_window.dart';

class HotspotCard extends StatelessWidget {
  const HotspotCard({super.key, required this.hotspot, required this.onTap});

  final Hotspot hotspot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scoreColor = _scoreColor(hotspot.activityScore);

    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      child: CyberWindow(
        title: '> ${hotspot.id.toUpperCase()}_NODE',
        titleBarColor: scoreColor,
        titleColor: AppTheme.bg,
        iconLeading: hotspot.icon,
        compact: true,
        padding: const EdgeInsets.all(12),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  hotspot.icon,
                  color: AppTheme.softPink,
                  size: 18,
                ),
                const Spacer(),
                CyberTag(
                  label: '${hotspot.activityScore}',
                  color: scoreColor,
                  icon: Icons.trending_up_rounded,
                  dense: true,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              hotspot.name,
              style: Theme.of(context).textTheme.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              hotspot.subtitle,
              style: const TextStyle(
                color: AppTheme.textMuted,
                fontFamily: AppTheme.monoFont,
                fontSize: 10.5,
                letterSpacing: .8,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            // Mini bar graphic that reflects the activity score.
            LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                return Stack(
                  children: [
                    Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceAlt,
                        border: Border.all(
                          color: AppTheme.outline,
                          width: 0.6,
                        ),
                      ),
                    ),
                    Container(
                      height: 6,
                      width: w * (hotspot.activityScore / 100),
                      decoration: BoxDecoration(
                        color: scoreColor,
                        boxShadow: [
                          BoxShadow(
                            color: scoreColor.withOpacity(.6),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _scoreColor(int score) {
    if (score >= 80) return AppTheme.neonPink;
    if (score >= 60) return const Color(0xFFFFD23F);
    return AppTheme.neonCyan;
  }
}
