import 'package:flutter/material.dart';

/// Unified reading sheet for devotional, Quran, Dua, or legal rule detail views.
///
/// Combines primary text, optional translation/context, and a sticky bottom bar
/// wrapped in `SafeArea(top: false)` with >= 16dp clearance above the OS navbar.
class ReadingCardSheet extends StatelessWidget {
  const ReadingCardSheet({
    super.key,
    required this.body,
    this.stickyBottomBar,
    this.backgroundColor,
    this.contentPadding = const EdgeInsets.fromLTRB(20, 16, 20, 28),
  });

  final Widget body;
  final Widget? stickyBottomBar;
  final Color? backgroundColor;
  final EdgeInsetsGeometry contentPadding;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = backgroundColor ?? cs.surface;
    final barBorder = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.06);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: contentPadding,
            child: body,
          ),
        ),
        if (stickyBottomBar != null)
          DecoratedBox(
            decoration: BoxDecoration(
              color: bg,
              border: Border(top: BorderSide(color: barBorder, width: 1)),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: stickyBottomBar!,
              ),
            ),
          ),
      ],
    );
  }
}
