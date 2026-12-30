import 'package:flutter/material.dart';

/// Borderless tonal metric card enforcing:
/// - Anti hue-on-hue contrast-safe icon container
/// - Tabular numerals for jitter-free numbers
/// - At most ONE optional status pill (exceptions/actionable states only)
class FleetMetricCard extends StatelessWidget {
  const FleetMetricCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.caption,
    this.accentColor,
    this.statusLabel,
    this.onTap,
  });

  final IconData icon;
  final String value;
  final String label;
  final String? caption;
  final Color? accentColor;

  /// Optional exception status pill (e.g., "Due today", "Overdue").
  final String? statusLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final accent = accentColor ?? cs.primary;

    final cardBg = isDark
        ? Color.lerp(cs.surface, Colors.white, 0.05)!
        : Color.lerp(cs.surface, accent, 0.045)!;
    final iconBg = isDark
        ? Color.lerp(cardBg, accent, 0.24)!
        : Color.lerp(Colors.white, accent, 0.14)!;
    final iconFg = isDark
        ? Color.lerp(accent, Colors.white, 0.55)!
        : (accent.computeLuminance() > 0.55
            ? Color.lerp(accent, Colors.black, 0.40)!
            : accent);

    return Material(
      color: cardBg,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(icon, size: 19, color: iconFg),
                  ),
                  const Spacer(),
                  if (statusLabel != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: iconBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        statusLabel!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: cs.onSurface,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (theme.textTheme.headlineSmall ??
                        const TextStyle(fontSize: 22))
                    .copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: cs.onSurface,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (theme.textTheme.bodySmall ??
                        const TextStyle(fontSize: 12))
                    .copyWith(
                  fontWeight: FontWeight.w600,
                  color: cs.onSurface,
                ),
              ),
              if (caption != null && caption!.isNotEmpty) ...[
                const SizedBox(height: 1),
                Text(
                  caption!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (theme.textTheme.labelSmall ??
                          const TextStyle(fontSize: 11))
                      .copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Single focal hero card per screen (One Hero Rule).
class FleetHeroCard extends StatelessWidget {
  const FleetHeroCard({
    super.key,
    required this.child,
    this.brandColor,
    this.borderRadius = 22,
    this.padding = const EdgeInsets.all(20),
    this.onTap,
  });

  final Widget child;
  final Color? brandColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final base = brandColor ?? cs.primary;
    final end = Color.lerp(base, Colors.black, 0.28)!;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [base, end],
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
