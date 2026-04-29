// A static "static-noise + scanlines + grid" background that sits behind
// every screen. It re-creates the gritty cyberpunk feel of the reference
// art without requiring image assets. Pure CustomPaint so it adds zero
// install footprint.

import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class GlitchBackground extends StatelessWidget {
  const GlitchBackground({super.key, this.intensity = 1});

  /// 0..1 – how visible the noise should be.
  final double intensity;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: CustomPaint(painter: _GlitchPainter(intensity: intensity)),
      ),
    );
  }
}

class _GlitchPainter extends CustomPainter {
  _GlitchPainter({required this.intensity});

  final double intensity;

  @override
  void paint(Canvas canvas, Size size) {
    // Background gradient (very dark purple).
    final bgPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(0, -.6),
        radius: 1.4,
        colors: [
          Color(0xFF1B0838),
          Color(0xFF0A0118),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bgPaint);

    // Faint magenta vignette near the top.
    final vignette = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0, -.9),
        radius: .9,
        colors: [
          AppTheme.neonPink.withOpacity(.18 * intensity),
          AppTheme.neonPink.withOpacity(0),
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, vignette);

    // Sparse "stars" / noise dots.
    final rnd = math.Random(42);
    final dot = Paint()..color = AppTheme.softPink.withOpacity(.18 * intensity);
    for (int i = 0; i < 90; i++) {
      final dx = rnd.nextDouble() * size.width;
      final dy = rnd.nextDouble() * size.height;
      final r = rnd.nextDouble() * 1.4 + 0.2;
      canvas.drawCircle(Offset(dx, dy), r, dot);
    }

    // Horizontal scanlines.
    final scan = Paint()
      ..color = Colors.white.withOpacity(.025 * intensity)
      ..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 3) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), scan);
    }
  }

  @override
  bool shouldRepaint(covariant _GlitchPainter oldDelegate) =>
      oldDelegate.intensity != intensity;
}
