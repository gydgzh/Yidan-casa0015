// A compact card shown horizontally on the map screen. Each card represents
// an area (not a single article). Tapping an item would in future re-center
// the map on that hotspot – for now it just prints to debug.

import 'package:flutter/material.dart';

import '../../../data/models/hotspot.dart';

class HotspotCard extends StatelessWidget {
  const HotspotCard({super.key, required this.hotspot, required this.onTap});

  final Hotspot hotspot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final scoreColor = _scoreColor(hotspot.activityScore);

    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      child: Material(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outlineVariant.withOpacity(.7)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: scheme.primary.withOpacity(.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        hotspot.icon,
                        color: scheme.primary,
                        size: 20,
                      ),
                    ),
                    const Spacer(),
                    // Activity score badge – information-vis feel.
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: scoreColor.withOpacity(.12),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.trending_up_rounded,
                            size: 14,
                            color: scoreColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${hotspot.activityScore}',
                            style: TextStyle(
                              color: scoreColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  hotspot.name,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  hotspot.subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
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
                            color: scheme.outlineVariant.withOpacity(.5),
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        Container(
                          height: 6,
                          width: w * (hotspot.activityScore / 100),
                          decoration: BoxDecoration(
                            color: scoreColor,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _scoreColor(int score) {
    if (score >= 80) return const Color(0xFFF2545B);
    if (score >= 60) return const Color(0xFFF59E0B);
    return const Color(0xFF10B981);
  }
}
