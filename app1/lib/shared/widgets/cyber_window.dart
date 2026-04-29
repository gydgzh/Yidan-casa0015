// CyberWindow – the signature visual of LocalScope.
//
// Renders content inside a retro Windows 95 / Mac OS-classic style frame
// with a chunky title bar, optional close/minimise buttons and an outer
// border. Everywhere we'd normally use a Card we use this widget instead so
// the whole app shares the same "system dialog" language seen in the
// reference art.

import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class CyberWindow extends StatelessWidget {
  const CyberWindow({
    super.key,
    required this.title,
    required this.child,
    this.titleBarColor,
    this.titleColor,
    this.padding = const EdgeInsets.all(12),
    this.borderColor,
    this.background,
    this.showButtons = true,
    this.iconLeading,
    this.onTap,
    this.compact = false,
  });

  final String title;
  final Widget child;

  /// Colour of the chunky title bar. Defaults to soft pink.
  final Color? titleBarColor;
  final Color? titleColor;
  final EdgeInsets padding;

  /// Outer border colour. Defaults to white.
  final Color? borderColor;

  /// Background colour of the body. Defaults to deep surface.
  final Color? background;

  /// Toggle the X / □ / ─ buttons on the title bar.
  final bool showButtons;

  /// Optional small icon on the left of the title.
  final IconData? iconLeading;

  final VoidCallback? onTap;

  /// When true the title bar shrinks – good for cards.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bar = titleBarColor ?? AppTheme.softPink;
    final border = borderColor ?? AppTheme.outlineBright;
    final bg = background ?? AppTheme.surface;

    final frame = Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // ─── Title bar ────────────────────────────────────────────────
          Container(
            color: bar,
            padding: EdgeInsets.symmetric(
              horizontal: 8,
              vertical: compact ? 3 : 4,
            ),
            child: Row(
              children: [
                // Hatched / pinstripe area on the left for that retro look.
                Expanded(
                  child: CustomPaint(
                    painter: const _PinstripePainter(),
                    child: SizedBox(height: compact ? 14 : 18),
                  ),
                ),
                // Centre title chip with name.
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  color: AppTheme.surface,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (iconLeading != null) ...[
                        Icon(
                          iconLeading,
                          size: 12,
                          color: titleColor ?? AppTheme.softPink,
                        ),
                        const SizedBox(width: 6),
                      ],
                      Text(
                        title.toUpperCase(),
                        style: TextStyle(
                          color: titleColor ?? AppTheme.softPink,
                          fontFamily: AppTheme.monoFont,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.6,
                          fontSize: compact ? 10 : 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CustomPaint(
                    painter: const _PinstripePainter(),
                    child: SizedBox(height: compact ? 14 : 18),
                  ),
                ),
                if (showButtons) ...[
                  const SizedBox(width: 6),
                  const _WinButton(symbol: '─'),
                  const SizedBox(width: 4),
                  const _WinButton(symbol: '□'),
                  const SizedBox(width: 4),
                  const _WinButton(symbol: '×'),
                ],
              ],
            ),
          ),
          // ─── Body ────────────────────────────────────────────────────
          Padding(padding: padding, child: child),
        ],
      ),
    );

    if (onTap == null) return frame;
    return InkWell(onTap: onTap, child: frame);
  }
}

/// A single Win95-style square button in the title bar.
class _WinButton extends StatelessWidget {
  const _WinButton({required this.symbol});

  final String symbol;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 14,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.outlineBright, width: 1),
      ),
      child: Text(
        symbol,
        style: const TextStyle(
          color: AppTheme.softPink,
          fontFamily: AppTheme.monoFont,
          fontWeight: FontWeight.w800,
          fontSize: 10,
          height: 1,
        ),
      ),
    );
  }
}

/// Hand-painted hatched pattern that fills the dead space in the title bar.
class _PinstripePainter extends CustomPainter {
  const _PinstripePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.surface
      ..strokeWidth = 1;
    const step = 3.0;
    for (double x = -size.height; x < size.width + size.height; x += step) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// A small inline "tag" widget used for category chips inside a card body.
/// Sits comfortably alongside the Cyber aesthetic – sharp edges, mono font.
class CyberTag extends StatelessWidget {
  const CyberTag({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.dense = false,
  });

  final String label;
  final Color color;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 6 : 8,
        vertical: dense ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.18),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: dense ? 10 : 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: color,
              fontFamily: AppTheme.monoFont,
              fontWeight: FontWeight.w800,
              fontSize: dense ? 9 : 10,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// Decorative ASCII-style divider with a centred label, used between sections.
class CyberDivider extends StatelessWidget {
  const CyberDivider({
    super.key,
    this.label,
    this.color,
  });

  final String? label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppTheme.outline;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [c.withOpacity(0), c, c.withOpacity(0)],
                ),
              ),
            ),
          ),
          if (label != null) ...[
            const SizedBox(width: 10),
            Text(
              label!.toUpperCase(),
              style: TextStyle(
                color: c,
                fontFamily: AppTheme.monoFont,
                fontWeight: FontWeight.w700,
                fontSize: 10,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [c.withOpacity(0), c, c.withOpacity(0)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
