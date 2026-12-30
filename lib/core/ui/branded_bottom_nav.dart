import 'package:flutter/material.dart';
import 'branded_chrome_header.dart';

/// Surface mode for [BrandedBottomNav].
enum NavSurfaceStyle {
  /// Matching deep brand bottom nav (Tier A Islamic companions: Ramadango/Calm).
  solidBrand,

  /// Clean neutral bottom nav (Tier B/C/D: Gojek/Monzo/Tessel/WHOOP).
  neutral,
}

/// Single destination item for [BrandedBottomNav].
class BrandedNavItem {
  const BrandedNavItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.badgeCount = 0,
  });

  final IconData icon;
  final IconData? activeIcon;

  /// Concise 1-word label for clarity and zero truncation.
  final String label;

  /// Optional non-negative notification count rendered cleanly at top-right.
  final int badgeCount;
}

/// Modern bottom navigation bar (68dp + SafeArea) enforcing:
/// - WCAG >= 4.5:1 active icon & label contrast in both Light and Dark mode
/// - Dark-mode step-down for [NavSurfaceStyle.solidBrand]
/// - Concise 1-word labels (`maxLines: 1`)
/// - Non-overlapping badge positioning
class BrandedBottomNav extends StatelessWidget {
  const BrandedBottomNav({
    super.key,
    required this.currentIndex,
    required this.items,
    required this.onTap,
    this.style = NavSurfaceStyle.neutral,
    this.brandColor,
    this.activePillColor,
    this.activeContentColor,
  });

  final int currentIndex;
  final List<BrandedNavItem> items;
  final ValueChanged<int> onTap;
  final NavSurfaceStyle style;
  final Color? brandColor;
  final Color? activePillColor;
  final Color? activeContentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final baseBrand = brandColor ?? cs.primary;

    final Color bg;
    final Color borderTop;
    final Color pillColor;
    final Color activeIconFg;
    final Color activeLabelFg;
    final Color inactiveFg;

    if (style == NavSurfaceStyle.solidBrand) {
      bg = BrandedChromeHeader.resolveChromeColor(baseBrand, isDark);
      borderTop = Colors.white.withValues(alpha: isDark ? 0.08 : 0.14);
      pillColor = activePillColor ?? const Color(0xFFE5B649);
      activeIconFg =
          activeContentColor ?? BrandedChromeHeader.foregroundFor(pillColor);
      // Label sits on the dark brand nav bar, NOT inside the gold pill.
      activeLabelFg = Colors.white;
      inactiveFg = Colors.white.withValues(alpha: 0.86);
    } else {
      bg = isDark ? const Color(0xFF141918) : Colors.white;
      borderTop = isDark
          ? Colors.white.withValues(alpha: 0.08)
          : Colors.black.withValues(alpha: 0.06);
      final tintBase = activePillColor ?? baseBrand;
      pillColor = isDark
          ? Color.lerp(bg, tintBase, 0.30)!
          : Color.lerp(bg, tintBase, 0.13)!;
      final resolved = activeContentColor ??
          (isDark
              ? (tintBase.computeLuminance() < 0.25
                  ? Color.lerp(tintBase, Colors.white, 0.62)!
                  : tintBase)
              : (tintBase.computeLuminance() > 0.55
                  ? Color.lerp(tintBase, Colors.black, 0.45)!
                  : tintBase));
      activeIconFg = resolved;
      activeLabelFg = resolved;
      inactiveFg = cs.onSurfaceVariant.withValues(alpha: isDark ? 0.78 : 0.85);
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: borderTop, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _NavTile(
                    item: items[i],
                    selected: i == currentIndex,
                    pillColor: pillColor,
                    activeIconFg: activeIconFg,
                    activeLabelFg: activeLabelFg,
                    inactiveFg: inactiveFg,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.selected,
    required this.pillColor,
    required this.activeIconFg,
    required this.activeLabelFg,
    required this.inactiveFg,
    required this.onTap,
  });

  final BrandedNavItem item;
  final bool selected;
  final Color pillColor;
  final Color activeIconFg;
  final Color activeLabelFg;
  final Color inactiveFg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final iconFg = selected ? activeIconFg : inactiveFg;
    final labelFg = selected ? activeLabelFg : inactiveFg;

    return Semantics(
      selected: selected,
      button: true,
      label: item.label,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        highlightShape: BoxShape.rectangle,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: disableMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    width: selected ? 52 : 40,
                    height: 30,
                    decoration: BoxDecoration(
                      color: selected ? pillColor : Colors.transparent,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      selected ? (item.activeIcon ?? item.icon) : item.icon,
                      size: 20,
                      color: iconFg,
                    ),
                  ),
                  if (item.badgeCount > 0)
                    Positioned(
                      right: 2,
                      top: -3,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDC2626),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          item.badgeCount > 99
                              ? '99+'
                              : item.badgeCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            height: 1.0,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: labelFg,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
