import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

/// Fast perceived loading indicator respecting reduced motion and l10n labels.
class FleetLoadingView extends StatefulWidget {
  const FleetLoadingView({
    super.key,
    this.message,
    this.semanticLabel,
    this.color,
    this.size = 32.0,
  });

  final String? message;
  final String? semanticLabel;
  final Color? color;
  final double size;

  @override
  State<FleetLoadingView> createState() => _FleetLoadingViewState();
}

class _FleetLoadingViewState extends State<FleetLoadingView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (disableMotion) {
      if (_controller.isAnimating) _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final effectiveColor = widget.color ?? cs.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return Center(
      child: Semantics(
        label: widget.semanticLabel ?? widget.message ?? 'Loading...',
        liveRegion: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.rotate(
                  angle: disableMotion ? 0 : _controller.value * 2 * math.pi,
                  child: CustomPaint(
                    size: Size(widget.size, widget.size),
                    painter: _FleetSpinnerPainter(
                      color: effectiveColor,
                      trackColor: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.black.withValues(alpha: 0.08),
                    ),
                  ),
                );
              },
            ),
            if (widget.message != null) ...[
              const SizedBox(height: 16),
              Text(
                widget.message!,
                style: (Theme.of(context).textTheme.bodyMedium ??
                        const TextStyle(fontSize: 14))
                    .copyWith(
                  fontWeight: FontWeight.w500,
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Compact 16dp inline spinner for button/row actions.
class FleetInlineSpinner extends StatelessWidget {
  const FleetInlineSpinner({super.key, this.color, this.size = 16});

  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: FleetLoadingView(color: color, size: size),
    );
  }
}

class _FleetSpinnerPainter extends CustomPainter {
  const _FleetSpinnerPainter({
    required this.color,
    required this.trackColor,
  });

  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.12;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final activePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 1.3,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _FleetSpinnerPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.trackColor != trackColor;
}

/// Brand-tinted shimmer card for skeleton loading states.
/// Stops repeating animation when `MediaQuery.disableAnimations` is true.
class FleetShimmerCard extends StatefulWidget {
  const FleetShimmerCard({
    super.key,
    this.width,
    this.height = 72,
    this.borderRadius = 16,
  });

  final double? width;
  final double height;
  final double borderRadius;

  @override
  State<FleetShimmerCard> createState() => _FleetShimmerCardState();
}

class _FleetShimmerCardState extends State<FleetShimmerCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (disableMotion) {
      if (_controller.isAnimating) _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    final baseColor = isDark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.black.withValues(alpha: 0.045);
    final highlightColor = isDark
        ? Color.lerp(Colors.white, cs.primary, 0.25)!.withValues(alpha: 0.12)
        : Color.lerp(Colors.black, cs.primary, 0.35)!.withValues(alpha: 0.075);

    if (disableMotion) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: baseColor,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment(-1.5 + (_controller.value * 3.0), -0.3),
              end: Alignment(0.5 + (_controller.value * 3.0), 0.3),
              colors: [baseColor, highlightColor, baseColor],
            ),
          ),
        );
      },
    );
  }
}

/// Blur-masked crossfade between loading and loaded state.
class FleetStateSwitcher extends StatelessWidget {
  const FleetStateSwitcher({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 200),
  });

  final Widget child;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (disableMotion) return child;

    return AnimatedSwitcher(
      duration: duration,
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(
              sigmaX: (1.0 - animation.value) * 1.5,
              sigmaY: (1.0 - animation.value) * 1.5,
            ),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
