// A static, painted placeholder for the map. In stage 2 this widget is
// replaced with a real flutter_map FlutterMap + OSM tile layer. Keeping the
// visual in its own widget file means the Map screen layout doesn't need to
// change when the integration happens.

import 'package:flutter/material.dart';

import '../../../data/models/news_item.dart';

class MapPlaceholder extends StatelessWidget {
  const MapPlaceholder({
    super.key,
    required this.items,
    required this.onMarkerTap,
  });

  final List<NewsItem> items;
  final ValueChanged<NewsItem> onMarkerTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Soft grid background that hints at a map canvas.
              CustomPaint(
                painter: _GridPainter(color: scheme.outlineVariant),
              ),
              // Radial "current location" pulse.
              Align(
                alignment: Alignment.center,
                child: _PulseDot(color: scheme.primary),
              ),
              // Positioned markers over the canvas (evenly distributed so
              // the static preview doesn't look random).
              ...List.generate(items.length, (i) {
                final item = items[i];
                final dx = (i + 1) / (items.length + 1);
                final dy = 0.35 + (i.isEven ? 0.1 : -0.08) * (i % 3 + 1);
                return Positioned(
                  left: constraints.maxWidth * dx - 22,
                  top: constraints.maxHeight * dy - 22,
                  child: _MarkerChip(
                    color: item.category.color,
                    icon: item.category.icon,
                    onTap: () => onMarkerTap(item),
                  ),
                );
              }),
              // Bottom-right "zoom" affordance to look like a real map widget.
              Positioned(
                right: 12,
                bottom: 12,
                child: Column(
                  children: [
                    _MapButton(
                      icon: Icons.add_rounded,
                      onTap: () {},
                    ),
                    const SizedBox(height: 8),
                    _MapButton(
                      icon: Icons.remove_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 12,
                bottom: 12,
                child: _AttributionChip(
                  label: 'Preview • OSM in stage 2',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MarkerChip extends StatelessWidget {
  const _MarkerChip({
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(.35),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}

class _PulseDot extends StatefulWidget {
  const _PulseDot({required this.color});

  final Color color;

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final t = _ctrl.value;
        return SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120 * t,
                height: 120 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withOpacity((1 - t) * 0.25),
                ),
              ),
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color,
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withOpacity(.6),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _GridPainter extends CustomPainter {
  _GridPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Background wash
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFEFF3F8), Color(0xFFE4ECF7)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final paint = Paint()
      ..color = color.withOpacity(.55)
      ..strokeWidth = 0.8;
    const step = 36.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Fake water body for visual interest.
    final water = Paint()..color = const Color(0xFFBFD9F2).withOpacity(.8);
    final path = Path()
      ..moveTo(0, size.height * .72)
      ..quadraticBezierTo(
        size.width * .35, size.height * .62, size.width * .6, size.height * .78,
      )
      ..quadraticBezierTo(
        size.width * .85, size.height * .92, size.width, size.height * .8,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, water);
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _MapButton extends StatelessWidget {
  const _MapButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 38,
          height: 38,
          child: Icon(icon, size: 20, color: Colors.black87),
        ),
      ),
    );
  }
}

class _AttributionChip extends StatelessWidget {
  const _AttributionChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.85),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, color: Colors.black54),
      ),
    );
  }
}
