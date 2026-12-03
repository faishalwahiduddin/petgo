import 'dart:math' as math;

import 'package:flutter/cupertino.dart';

/// Decorative background motif rendered behind a mascot in [MascotSceneBox].
enum MascotSceneAccent {
  /// Only the soft radial ambient halo and ground contact shadow.
  none,

  /// Subtle floating 4-point sparkles and soft dots.
  sparkles,

  /// Soft concentric water/air ripples beneath the mascot.
  ripples,
}

/// Renders an isolated transparent mascot PNG inside a soft contextual scene:
/// ambient radial halo, optional micro-accents, and a grounded elliptical
/// contact shadow so the character feels native to the surface rather than a
/// floating sticker.
///
/// CANONICAL FILE -- shared across faishal.id Flutter apps.
class MascotSceneBox extends StatelessWidget {
  const MascotSceneBox({
    super.key,
    this.assetPath,
    this.mascot,
    this.size = 120,
    this.accentColor,
    this.accent = MascotSceneAccent.sparkles,
    this.showShadow = true,
    this.showHalo = true,
    this.fit = BoxFit.contain,
    this.semanticsLabel,
  }) : assert(
          assetPath != null || mascot != null,
          'Provide either assetPath or mascot widget.',
        );

  /// Asset path to the transparent mascot PNG (e.g. `assets/mascot/pose-welcome.png`).
  final String? assetPath;

  /// Optional custom widget override (useful in widget tests or hero compositions).
  final Widget? mascot;

  /// Square bounding size of the scene box.
  final double size;

  /// Brand/accent color for the ambient halo and decorative motif.
  /// Defaults to `CupertinoTheme.of(context).primaryColor`.
  final Color? accentColor;

  /// Background decorative motif.
  final MascotSceneAccent accent;

  /// Whether to draw a soft elliptical contact shadow under the mascot.
  final bool showShadow;

  /// Whether to draw a soft radial ambient halo behind the mascot.
  final bool showHalo;

  final BoxFit fit;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final primary = accentColor ?? CupertinoTheme.of(context).primaryColor;
    final isDark =
        CupertinoTheme.maybeBrightnessOf(context) == Brightness.dark;

    final figure = mascot ??
        Image.asset(
          assetPath!,
          width: size * 0.86,
          height: size * 0.86,
          fit: fit,
          errorBuilder: (context, error, stackTrace) => SizedBox(
            width: size * 0.86,
            height: size * 0.86,
          ),
        );

    final box = SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (showHalo || showShadow || accent != MascotSceneAccent.none)
            Positioned.fill(
              child: CustomPaint(
                painter: _MascotScenePainter(
                  color: primary,
                  isDark: isDark,
                  accent: accent,
                  showHalo: showHalo,
                  showShadow: showShadow,
                ),
              ),
            ),
          Padding(
            padding: EdgeInsets.only(bottom: showShadow ? size * 0.06 : 0),
            child: SizedBox(
              width: size * 0.86,
              height: size * 0.86,
              child: figure,
            ),
          ),
        ],
      ),
    );

    if (semanticsLabel != null && semanticsLabel!.isNotEmpty) {
      return Semantics(
        label: semanticsLabel,
        image: true,
        child: box,
      );
    }
    return ExcludeSemantics(child: box);
  }
}

class _MascotScenePainter extends CustomPainter {
  const _MascotScenePainter({
    required this.color,
    required this.isDark,
    required this.accent,
    required this.showHalo,
    required this.showShadow,
  });

  final Color color;
  final bool isDark;
  final MascotSceneAccent accent;
  final bool showHalo;
  final bool showShadow;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.48);
    final radius = size.shortestSide * 0.48;

    if (showHalo) {
      final haloPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: isDark ? 0.24 : 0.16),
            color.withValues(alpha: isDark ? 0.08 : 0.05),
            color.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.58, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, haloPaint);
    }

    if (showShadow) {
      final shadowRect = Rect.fromCenter(
        center: Offset(size.width * 0.5, size.height * 0.89),
        width: size.width * 0.54,
        height: size.height * 0.09,
      );
      final shadowPaint = Paint()
        ..color = (isDark ? CupertinoColors.black : const Color(0xFF1E293B))
            .withValues(alpha: isDark ? 0.34 : 0.10)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
      canvas.drawOval(shadowRect, shadowPaint);
    }

    if (accent == MascotSceneAccent.sparkles) {
      final dotPaint = Paint()
        ..color = color.withValues(alpha: isDark ? 0.38 : 0.28)
        ..style = PaintingStyle.fill;
      _drawStar(
        canvas,
        Offset(size.width * 0.16, size.height * 0.22),
        size.shortestSide * 0.045,
        dotPaint,
      );
      _drawStar(
        canvas,
        Offset(size.width * 0.85, size.height * 0.26),
        size.shortestSide * 0.036,
        dotPaint,
      );
      canvas.drawCircle(
        Offset(size.width * 0.80, size.height * 0.14),
        size.shortestSide * 0.018,
        dotPaint,
      );
      canvas.drawCircle(
        Offset(size.width * 0.20, size.height * 0.72),
        size.shortestSide * 0.016,
        dotPaint,
      );
    } else if (accent == MascotSceneAccent.ripples) {
      final ripplePaint = Paint()
        ..color = color.withValues(alpha: isDark ? 0.24 : 0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4;
      for (final factor in const [0.68, 0.86]) {
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(size.width * 0.5, size.height * 0.88),
            width: size.width * factor,
            height: size.height * 0.14 * factor,
          ),
          ripplePaint,
        );
      }
    }
  }

  void _drawStar(Canvas canvas, Offset c, double r, Paint paint) {
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final rad = i.isEven ? r : r * 0.36;
      final angle = (i * math.pi) / 4;
      final pt = Offset(c.dx + rad * math.cos(angle), c.dy + rad * math.sin(angle));
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _MascotScenePainter old) =>
      color != old.color ||
      isDark != old.isDark ||
      accent != old.accent ||
      showHalo != old.showHalo ||
      showShadow != old.showShadow;
}

/// Editorial KPI banner pairing a primary metric/summary on the left with a
/// contextual [MascotSceneBox] on the right (warm tinted surface, 20px radius).
class MascotKpiBanner extends StatelessWidget {
  const MascotKpiBanner({
    super.key,
    required this.title,
    this.subtitle,
    this.kpiValue,
    this.mascotAssetPath,
    this.mascot,
    this.accentColor,
    this.accent = MascotSceneAccent.sparkles,
    this.mascotSize = 88,
    this.onTap,
  }) : assert(
          mascotAssetPath != null || mascot != null,
          'Provide either mascotAssetPath or mascot widget.',
        );

  final String title;
  final String? subtitle;
  final String? kpiValue;
  final String? mascotAssetPath;
  final Widget? mascot;
  final Color? accentColor;
  final MascotSceneAccent accent;
  final double mascotSize;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final primary = accentColor ?? CupertinoTheme.of(context).primaryColor;
    final isDark =
        CupertinoTheme.maybeBrightnessOf(context) == Brightness.dark;
    final surface = isDark
        ? const Color(0xFF1C1C1E)
        : Color.alphaBlend(
            primary.withValues(alpha: 0.06),
            const Color(0xFFFAF8F5),
          );
    final border = primary.withValues(alpha: isDark ? 0.22 : 0.14);
    final labelColor = CupertinoColors.label.resolveFrom(context);
    final baseStyle = CupertinoTheme.of(context).textTheme.textStyle;

    final card = Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: baseStyle.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: labelColor.withValues(alpha: 0.72),
                  ),
                ),
                if (kpiValue != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    kpiValue!,
                    style: baseStyle.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: labelColor,
                      height: 1.1,
                    ),
                  ),
                ],
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: baseStyle.copyWith(
                      fontSize: 13,
                      color: labelColor.withValues(alpha: 0.68),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          MascotSceneBox(
            assetPath: mascotAssetPath,
            mascot: mascot,
            size: mascotSize,
            accentColor: primary,
            accent: accent,
          ),
        ],
      ),
    );

    if (onTap == null) return card;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: card,
    );
  }
}

/// Anchors a compact [MascotSceneBox] cleanly in the bottom-right corner above
/// a primary CTA or footer without stealing vertical space from [child].
class MascotCornerCompanion extends StatelessWidget {
  const MascotCornerCompanion({
    super.key,
    required this.child,
    this.mascotAssetPath,
    this.mascot,
    this.mascotSize = 72,
    this.accentColor,
    this.bottomOffset = 8,
    this.rightOffset = 12,
  }) : assert(
          mascotAssetPath != null || mascot != null,
          'Provide either mascotAssetPath or mascot widget.',
        );

  final Widget child;
  final String? mascotAssetPath;
  final Widget? mascot;
  final double mascotSize;
  final Color? accentColor;
  final double bottomOffset;
  final double rightOffset;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: rightOffset,
          bottom: bottomOffset,
          child: IgnorePointer(
            child: MascotSceneBox(
              assetPath: mascotAssetPath,
              mascot: mascot,
              size: mascotSize,
              accentColor: accentColor,
              accent: MascotSceneAccent.sparkles,
            ),
          ),
        ),
      ],
    );
  }
}
