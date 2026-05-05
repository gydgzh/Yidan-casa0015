// News card – wrapped in a CyberWindow so each item looks like a system
// dialog with a "CORRUPTED STACK TRACE" / "MEMORY DUMP" style title bar.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/news_item.dart';
import '../../../shared/widgets/cyber_window.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({
    super.key,
    required this.item,
    required this.onTap,
    this.isFavorite = false,
    this.onToggleFavorite,
  });

  final NewsItem item;
  final VoidCallback onTap;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final color = item.category.color;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: CyberWindow(
        title: '> ${item.category.label} :: ${item.id.toUpperCase()}',
        titleBarColor: color,
        titleColor: AppTheme.bg,
        iconLeading: item.category.icon,
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (item.imageUrl != null)
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.outlineBright,
                      width: 1.2,
                    ),
                  ),
                ),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      color.withOpacity(.18),
                      BlendMode.overlay,
                    ),
                    child: Image.network(
                      item.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppTheme.surfaceAlt,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          color: AppTheme.textMuted,
                        ),
                      ),
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(
                          color: AppTheme.surfaceAlt,
                          alignment: Alignment.center,
                          child: const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CyberTag(
                        label: item.category.label,
                        color: color,
                        icon: item.category.icon,
                      ),
                      const Spacer(),
                      Text(
                        '※ ${_timeAgo(item.publishedAt)}',
                        style: const TextStyle(
                          color: AppTheme.textMuted,
                          fontFamily: AppTheme.monoFont,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                      if (onToggleFavorite != null) ...[
                        const SizedBox(width: 4),
                        IconButton(
                          onPressed: onToggleFavorite,
                          iconSize: 18,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          icon: Icon(
                            isFavorite
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: isFavorite
                                ? AppTheme.neonCyan
                                : AppTheme.softPink,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.summary,
                    style: const TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                      height: 1.45,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(
                        Icons.place_rounded,
                        size: 14,
                        color: AppTheme.neonCyan,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          item.locationName,
                          style: const TextStyle(
                            color: AppTheme.neonCyan,
                            fontFamily: AppTheme.monoFont,
                            fontSize: 11,
                            letterSpacing: 1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _timeAgo(DateTime then) {
    final diff = DateTime.now().difference(then);
    if (diff.inMinutes < 1) return 'NOW';
    if (diff.inMinutes < 60) return '${diff.inMinutes}M AGO';
    if (diff.inHours < 24) return '${diff.inHours}H AGO';
    if (diff.inDays < 7) return '${diff.inDays}D AGO';
    return DateFormat('dd MMM').format(then).toUpperCase();
  }
}
