import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Surface tone for [BrandedChromeHeader].
enum ChromeTone {
  /// Full saturated brand header (Tier A & B, e.g., Ramadango/Booking/Gojek).
  solidBrand,

  /// Soft pastel/brand wash header (warm lifestyle/couple apps, e.g., Flo).
  softTint,

  /// Clean neutral surface header (Tier C & D action-first/minimal apps).
  neutral,
}

/// Opinionated brand header that integrates the status bar, optional circular
/// trailing action, optional embedded search pill, and AT MOST ONE filter bar.
///
/// Designed to pair directly with [RoundedContentSheet] (`BorderRadius.vertical(top: 28)`).
class BrandedChromeHeader extends StatelessWidget {
  const BrandedChromeHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.searchBar,
    this.filterBar,
    this.bottomContent,
    this.brandColor,
    this.tone = ChromeTone.solidBrand,
    this.bottomOverlap = 24,
    this.horizontalPadding = 20,
  });

  /// Primary screen heading.
  final String title;

  /// Optional concise supporting line (date, location, streak).
  final String? subtitle;

  /// Optional compact leading widget (back button, location dot, avatar).
  final Widget? leading;

  /// Optional circular action button (36–40dp) or compact action row.
  final Widget? trailing;

  /// Optional embedded search pill inside the header (Gojek/Grab style).
  final Widget? searchBar;

  /// AT MOST ONE filter strip (segmented control or single horizontal chips).
  final Widget? filterBar;

  /// Optional compact header body content (e.g. family avatars or streak row).
  final Widget? bottomContent;

  /// Brand color override. Falls back to `Theme.of(context).colorScheme.primary`.
  final Color? brandColor;

  /// Visual intensity of the header surface.
  final ChromeTone tone;

  /// Extra bottom padding so a [RoundedContentSheet] overlaps cleanly.
  final double bottomOverlap;

  /// Horizontal screen margin (canonical 20dp).
  final double horizontalPadding;

  /// Shared dark-mode step-down for colored brand chrome so headers and bottom
  /// bars stay serene and pass WCAG contrast without neon glare.
  static Color resolveChromeColor(Color brand, bool isDark) {
    if (!isDark) return brand;
    return Color.lerp(brand, const Color(0xFF0B110E), 0.22)!;
  }

  /// High-contrast foreground ink for a resolved background color.
  static Color foregroundFor(Color bg) {
    return bg.computeLuminance() < 0.42
        ? Colors.white
        : const Color(0xFF141816);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final baseBrand = brandColor ?? cs.primary;

    final Color bg;
    final Color fg;
    final Color subFg;
    final SystemUiOverlayStyle overlay;

    switch (tone) {
      case ChromeTone.solidBrand:
        bg = resolveChromeColor(baseBrand, isDark);
        fg = foregroundFor(bg);
        subFg = fg.withValues(alpha: 0.78);
        overlay = fg == Colors.white
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark;
      case ChromeTone.softTint:
        bg = Color.lerp(cs.surface, baseBrand, isDark ? 0.22 : 0.10)!;
        fg = cs.onSurface;
        subFg = cs.onSurfaceVariant;
        overlay = isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark;
      case ChromeTone.neutral:
        bg = cs.surface;
        fg = cs.onSurface;
        subFg = cs.onSurfaceVariant;
        overlay = isDark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark;
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: DecoratedBox(
        decoration: BoxDecoration(color: bg),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              12,
              horizontalPadding,
              bottomOverlap,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (leading != null) ...[
                      leading!,
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: (theme.textTheme.titleLarge ??
                                    const TextStyle(fontSize: 22))
                                .copyWith(
                              color: fg,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.3,
                            ),
                          ),
                          if (subtitle != null && subtitle!.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: (theme.textTheme.bodySmall ??
                                      const TextStyle(fontSize: 12))
                                  .copyWith(
                                color: subFg,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (trailing != null) ...[
                      const SizedBox(width: 12),
                      trailing!,
                    ],
                  ],
                ),
                if (filterBar != null) ...[
                  const SizedBox(height: 14),
                  filterBar!,
                ],
                if (searchBar != null) ...[
                  const SizedBox(height: 12),
                  searchBar!,
                ],
                if (bottomContent != null) ...[
                  const SizedBox(height: 14),
                  bottomContent!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Circular 38×38dp header action button tuned for colored or neutral headers.
class HeaderCircleButton extends StatelessWidget {
  const HeaderCircleButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.backgroundColor,
    this.iconColor,
    this.size = 38,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? Colors.white.withValues(alpha: 0.18);
    final fg = iconColor ?? Colors.white;
    return Semantics(
      button: true,
      label: tooltip,
      child: Tooltip(
        message: tooltip,
        child: Material(
          color: bg,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: size < 40 ? 40 : size,
              height: size < 40 ? 40 : size,
              child: Icon(icon, size: 20, color: fg),
            ),
          ),
        ),
      ),
    );
  }
}
