// Detail screen for a single piece of news – cyberpunk redesign.
//
// Layout: hero image with gradient overlay, "MEMORY DUMP" style header,
// metadata block, body text, and CTA buttons (save / directions).
// All existing functionality (bookmarking, navigation to directions
// screen) is preserved.

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../data/models/news_item.dart';
import '../../shared/widgets/cyber_window.dart';
import '../../shared/widgets/glitch_background.dart';
import '../map/directions_map_screen.dart';

class NewsDetailScreen extends StatefulWidget {
  const NewsDetailScreen({super.key, required this.item});

  final NewsItem item;

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  bool _isFavorite = false;

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? '> SAVED TO BUFFER'
              : '> REMOVED FROM BUFFER',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final color = item.category.color;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      body: Stack(
        children: [
          const GlitchBackground(),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: item.imageUrl != null ? 240 : 100,
                pinned: true,
                backgroundColor: AppTheme.bg,
                foregroundColor: AppTheme.softPink,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                actions: [
                  IconButton(
                    tooltip:
                        _isFavorite ? 'Remove bookmark' : 'Bookmark',
                    onPressed: _toggleFavorite,
                    icon: Icon(
                      _isFavorite
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: _isFavorite
                          ? AppTheme.neonCyan
                          : AppTheme.softPink,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Share',
                    onPressed: () {},
                    icon: const Icon(Icons.ios_share_rounded),
                  ),
                ],
                flexibleSpace: item.imageUrl == null
                    ? null
                    : FlexibleSpaceBar(
                        background: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              item.imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                color: AppTheme.surfaceAlt,
                              ),
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    AppTheme.bg.withOpacity(.2),
                                    AppTheme.bg,
                                  ],
                                ),
                              ),
                            ),
                            CustomPaint(
                              painter: _DetailScanlinePainter(),
                              size: Size.infinite,
                            ),
                          ],
                        ),
                      ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                sliver: SliverList.list(
                  children: [
                    CyberWindow(
                      title:
                          '> MEMORY_DUMP :: ${item.id.toUpperCase()}',
                      titleBarColor: color,
                      titleColor: AppTheme.bg,
                      iconLeading: item.category.icon,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CyberTag(
                            label: item.category.label,
                            color: color,
                            icon: item.category.icon,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            item.title,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  height: 1.25,
                                ),
                          ),
                          const SizedBox(height: 14),
                          _MetaRow(
                            icon: Icons.place_rounded,
                            text: item.locationName,
                            color: AppTheme.neonCyan,
                          ),
                          const SizedBox(height: 6),
                          _MetaRow(
                            icon: Icons.schedule_rounded,
                            text: DateFormat('EEE d MMM • HH:mm')
                                .format(item.publishedAt)
                                .toUpperCase(),
                            color: AppTheme.softPink,
                          ),
                          const SizedBox(height: 6),
                          _MetaRow(
                            icon: Icons.person_outline_rounded,
                            text: item.author.toUpperCase(),
                            color: AppTheme.textMuted,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    CyberWindow(
                      title: '> BODY_STREAM',
                      iconLeading: Icons.terminal_rounded,
                      child: Text(
                        item.body,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _toggleFavorite,
                            icon: Icon(
                              _isFavorite
                                  ? Icons.bookmark_rounded
                                  : Icons.bookmark_border_rounded,
                            ),
                            label: Text(
                              _isFavorite ? 'SAVED' : 'SAVE',
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.neonCyan,
                              foregroundColor: AppTheme.bg,
                            ),
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => DirectionsMapScreen(
                                    destination: item,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.directions_rounded),
                            label: const Text('ROUTE'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: color,
              fontFamily: AppTheme.monoFont,
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailScanlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(.04)
      ..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
