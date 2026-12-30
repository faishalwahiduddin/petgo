import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'branded_chrome_header.dart';
import 'fleet_app_config.dart';

/// Fleet Splash v4 — Full Solid Brand Color Canvas.
///
/// - Vibrant edge-to-edge solid brand color background (no muddy dark frame).
/// - Subtle oversized curved ribbon/arc watermark strokes (~8% opacity).
/// - Clean centered rounded app icon squircle (no heavy outer box) + bold title.
/// - WCAG-checked foreground ink (white on dark brands, dark ink on bright brands).
/// - Zero generic `LinearProgressIndicator`; fast parallel SharedPreferences handoff.
class FleetSplashV3 extends StatefulWidget {
  const FleetSplashV3({
    super.key,
    this.appName,
    this.tagline,
    this.primaryColor,
    this.accentColor,
    this.fallbackIcon,
    this.brandedBackground = true,
    this.nextRoute = '/',
    this.onboardingRoute = '/onboarding',
    this.onResolveRoute,
  });

  final String? appName;
  final String? tagline;
  final Color? primaryColor;
  final Color? accentColor;
  final IconData? fallbackIcon;
  final bool brandedBackground;
  final String nextRoute;
  final String onboardingRoute;
  final Future<String> Function()? onResolveRoute;

  @override
  State<FleetSplashV3> createState() => _FleetSplashV3State();
}

class _FleetSplashV3State extends State<FleetSplashV3>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _textOpacity;
  late final Animation<Offset> _textSlide;
  late final Future<SharedPreferences> _prefsFuture;
  Timer? _handoffTimer;

  @override
  void initState() {
    super.initState();
    _prefsFuture = SharedPreferences.getInstance();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _logoScale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.78, curve: Cubic(0.22, 1, 0.36, 1)),
      ),
    );
    _logoOpacity = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
      ),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.95, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.95, curve: Cubic(0.22, 1, 0.36, 1)),
      ),
    );

    _controller.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _startHandoff();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    precacheImage(const AssetImage('assets/icon/icon.png'), context);
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (disableMotion && _controller.value < 1.0) {
      _controller.value = 1.0;
    }
  }

  Future<void> _startHandoff() async {
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final sw = Stopwatch()..start();

    String target = widget.nextRoute;
    bool isReturning = true;

    try {
      if (widget.onResolveRoute != null) {
        target = await widget.onResolveRoute!();
        isReturning = target == widget.nextRoute;
      } else {
        final prefs = await _prefsFuture;
        final completed = prefs.getBool('onboarding_completed') ?? false;
        isReturning = completed;
        target = completed ? widget.nextRoute : widget.onboardingRoute;
      }
    } catch (_) {
      target = widget.nextRoute;
    }

    if (!mounted) return;
    final desiredMs = disableMotion ? 0 : (isReturning ? 180 : 450);
    final remainingMs = desiredMs - sw.elapsedMilliseconds;

    if (remainingMs <= 0) {
      context.go(target);
      return;
    }
    _handoffTimer = Timer(Duration(milliseconds: remainingMs), () {
      if (mounted) context.go(target);
    });
  }

  @override
  void dispose() {
    _handoffTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = FleetAppConfig.current;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final brand = widget.primaryColor ?? config.primaryColor;
    final icon = widget.fallbackIcon ?? config.fallbackIcon;

    // Full solid brand color canvas — subtle 14% step-down in Dark Mode,
    // never muddy black/grey.
    final Color bg = isDark
        ? Color.lerp(brand, const Color(0xFF0B110E), 0.14)!
        : brand;
    final Color fg = BrandedChromeHeader.foregroundFor(bg);
    final Color subtitleColor = fg.withValues(alpha: 0.82);
    final SystemUiOverlayStyle overlay = fg == Colors.white
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay,
      child: Scaffold(
        backgroundColor: bg,
        body: ColoredBox(
          color: bg,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Subtle oversized curved ribbon/arc watermark
              IgnorePointer(
                child: CustomPaint(
                  painter: _SolidSplashWatermarkPainter(
                    color: fg.withValues(alpha: 0.08),
                  ),
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ScaleTransition(
                        scale: _logoScale,
                        child: FadeTransition(
                          opacity: _logoOpacity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.16),
                                  blurRadius: 24,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: SizedBox(
                                width: 92,
                                height: 92,
                                child: Image.asset(
                                  'assets/icon/icon.png',
                                  fit: BoxFit.cover,
                                  gaplessPlayback: true,
                                  errorBuilder: (context, error, stack) =>
                                      ColoredBox(
                                    color: fg.withValues(alpha: 0.14),
                                    child: Center(
                                      child: Icon(
                                        icon,
                                        size: 46,
                                        color: fg,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      SlideTransition(
                        position: _textSlide,
                        child: FadeTransition(
                          opacity: _textOpacity,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if ((widget.appName ?? '').isNotEmpty)
                                Text(
                                  widget.appName!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.6,
                                    color: fg,
                                  ),
                                ),
                              if ((widget.tagline ?? '').isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(
                                  widget.tagline!,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.4,
                                    fontWeight: FontWeight.w500,
                                    color: subtitleColor,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Draws two subtle oversized translucent ribbon arcs across the solid brand
/// splash canvas (top-right and bottom-left).
class _SolidSplashWatermarkPainter extends CustomPainter {
  const _SolidSplashWatermarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 56
      ..strokeCap = StrokeCap.round;

    final topArc = Path()
      ..moveTo(size.width * 0.25, -size.height * 0.04)
      ..quadraticBezierTo(
        size.width * 0.62,
        size.height * 0.16,
        size.width * 1.12,
        size.height * 0.08,
      );
    canvas.drawPath(topArc, paint);

    final topRing = Path()
      ..moveTo(size.width * 0.72, -size.height * 0.06)
      ..quadraticBezierTo(
        size.width * 0.56,
        size.height * 0.20,
        size.width * 1.16,
        size.height * 0.30,
      );
    canvas.drawPath(topRing, paint);

    final bottomArc = Path()
      ..moveTo(-size.width * 0.16, size.height * 0.72)
      ..quadraticBezierTo(
        size.width * 0.36,
        size.height * 0.76,
        size.width * 0.66,
        size.height * 1.08,
      );
    canvas.drawPath(bottomArc, paint);

    final bottomCross = Path()
      ..moveTo(-size.width * 0.08, size.height * 1.02)
      ..quadraticBezierTo(
        size.width * 0.22,
        size.height * 0.78,
        size.width * 0.88,
        size.height * 0.90,
      );
    canvas.drawPath(bottomCross, paint);
  }

  @override
  bool shouldRepaint(covariant _SolidSplashWatermarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
