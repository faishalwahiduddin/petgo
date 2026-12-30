import 'package:flutter/material.dart';

/// Visual mode for [SingleFilterStrip].
enum FilterStripStyle {
  /// Compact sliding-style segmented pill bar (2–4 concise tabs).
  segmented,

  /// Single scrollable horizontal chip row (never wraps into 2 rows).
  chips,
}

/// Enforces the **Single Filter Strip Rule**: at most one row of filters on a
/// screen, replacing stacked multi-row `FilterChip` clutter.
class SingleFilterStrip extends StatelessWidget {
  const SingleFilterStrip({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onSelected,
    this.style = FilterStripStyle.segmented,
    this.onDarkHeader = false,
    this.activeColor,
    this.activeTextColor,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final FilterStripStyle style;

  /// Set true when placed inside a saturated [BrandedChromeHeader].
  final bool onDarkHeader;

  final Color? activeColor;
  final Color? activeTextColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final Color trackBg;
    final Color pillBg;
    final Color pillFg;
    final Color idleFg;

    if (onDarkHeader) {
      trackBg = Colors.white.withValues(alpha: 0.14);
      pillBg = activeColor ?? const Color(0xFFE5B649);
      pillFg = activeTextColor ??
          (pillBg.computeLuminance() < 0.42
              ? Colors.white
              : const Color(0xFF141816));
      idleFg = Colors.white.withValues(alpha: 0.88);
    } else {
      trackBg = isDark
          ? Colors.white.withValues(alpha: 0.07)
          : Colors.black.withValues(alpha: 0.05);
      pillBg = activeColor ?? cs.primary;
      pillFg = activeTextColor ??
          (pillBg.computeLuminance() < 0.42
              ? Colors.white
              : const Color(0xFF141816));
      idleFg = cs.onSurfaceVariant;
    }

    if (style == FilterStripStyle.chips) {
      return SizedBox(
        height: 38,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: labels.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, i) {
            final selected = i == selectedIndex;
            return Semantics(
              selected: selected,
              button: true,
              child: GestureDetector(
                onTap: () => onSelected(i),
                child: AnimatedContainer(
                  duration: disableMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 180),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: selected ? pillBg : trackBg,
                    borderRadius: BorderRadius.circular(19),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    labels[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? pillFg : idleFg,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: trackBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                selected: i == selectedIndex,
                button: true,
                child: GestureDetector(
                  onTap: () => onSelected(i),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: disableMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                    curve: Curves.easeOutCubic,
                    height: 34,
                    decoration: BoxDecoration(
                      color: i == selectedIndex ? pillBg : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      labels[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: i == selectedIndex
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: i == selectedIndex ? pillFg : idleFg,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
