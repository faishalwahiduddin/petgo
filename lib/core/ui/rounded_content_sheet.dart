import 'package:flutter/material.dart';

/// Rounded-top (`28px`) content sheet placed flush beneath [BrandedChromeHeader].
///
/// Uses [headerBackgroundColor] behind the rounded top corners instead of
/// `Transform.translate`, eliminating any empty gap above the bottom nav bar.
class RoundedContentSheet extends StatelessWidget {
  const RoundedContentSheet({
    super.key,
    required this.child,
    this.backgroundColor,
    this.headerBackgroundColor,
    this.radius = 28,
    this.showHandle = false,
  });

  final Widget child;
  final Color? backgroundColor;
  final Color? headerBackgroundColor;
  final double radius;
  final bool showHandle;

  /// Canonical horizontal screen padding.
  static const double horizontalMargin = 20;

  /// Canonical vertical spacing between distinct content sections.
  static const double sectionGap = 24;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg = backgroundColor ?? cs.surface;

    return ColoredBox(
      color: headerBackgroundColor ?? Colors.transparent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radius)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.max,
            children: [
              if (showHandle)
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 2),
                  child: Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: cs.onSurfaceVariant.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
