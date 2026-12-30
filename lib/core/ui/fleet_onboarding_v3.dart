import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'branded_chrome_header.dart';
import 'fleet_app_config.dart';

/// Fleet Onboarding v3 — Split Mascot Stage + Rounded 28px Sheet.
///
/// Inspired by Ramadango Slide 1 + Nusuk / Tessel Dribbble concepts:
/// - Top ~52%: calm mascot hero stage (`hero-pose-welcome`, `hero-pose-explaining`,
///   `hero-pose-celebrating`) with swipe parallax & clean top bar (brand + Skip).
/// - Bottom ~48%: elevated `BorderRadius.vertical(top: 28)` sheet:
///   * `brandedSheet: true` (Tier A): deep brand sheet + white text + warm-gold CTA.
///   * `brandedSheet: false` (Tier B/C/D): crisp surface sheet + solid brand CTA.
/// - Strictly concise: capped at **3 slides max** + `Get Started` button.
/// - Respects `MediaQuery.disableAnimations`.
class FleetOnboardingV3 extends StatefulWidget {
  const FleetOnboardingV3({
    super.key,
    required this.config,
    this.slides,
    this.onComplete,
    this.brandedSheet = false,
    this.appName,
    this.skipLabel = 'Skip',
    this.nextLabel = 'Next',
    this.getStartedLabel = 'Get Started',
  });

  final FleetAppConfig config;
  final List<FleetSlideItem>? slides;
  final Future<void> Function()? onComplete;
  final bool brandedSheet;
  final String? appName;
  final String skipLabel;
  final String nextLabel;
  final String getStartedLabel;

  @override
  State<FleetOnboardingV3> createState() => _FleetOnboardingV3State();
}

class _FleetOnboardingV3State extends State<FleetOnboardingV3> {
  static const _poses = <String>[
    'pose-welcome',
    'pose-explaining',
    'pose-celebrating',
  ];

  late final PageController _controller;
  late List<FleetSlideItem> _slides;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    final raw = widget.slides ?? const <FleetSlideItem>[];
    _slides = raw.isEmpty
        ? const [
            FleetSlideItem(
              headline: 'Welcome',
              subtext: 'Fast, calm, and private on your device.',
            ),
          ]
        : raw.take(3).toList();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (var i = 0; i < _slides.length; i++) {
      precacheImage(AssetImage(_heroAsset(i)), context, onError: (_, _) {});
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _heroAsset(int index) {
    final pose = _poses[math.min(index, _poses.length - 1)];
    return 'assets/mascot/hero-$pose.png';
  }

  Future<void> _complete() async {
    await HapticFeedback.mediumImpact();
    if (widget.onComplete != null) {
      await widget.onComplete!();
      return;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('onboarding_completed', true);
    } catch (_) {}
    if (mounted) context.go('/');
  }

  Future<void> _next() async {
    if (_page < _slides.length - 1) {
      await HapticFeedback.selectionClick();
      if (!mounted) return;
      final disableMotion =
          MediaQuery.maybeOf(context)?.disableAnimations ?? false;
      if (disableMotion) {
        _controller.jumpToPage(_page + 1);
      } else {
        await _controller.nextPage(
          duration: const Duration(milliseconds: 320),
          curve: const Cubic(0.22, 1, 0.36, 1),
        );
      }
    } else {
      await _complete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final brand = widget.config.primaryColor;
    final accent = widget.config.accentColor;

    final stageBg = isDark
        ? Color.lerp(const Color(0xFF0E1214), brand, 0.16)!
        : Color.lerp(const Color(0xFFFAF8F3), brand, 0.06)!;

    final bool useBrandedSheet = widget.brandedSheet;
    final sheetBg = useBrandedSheet
        ? BrandedChromeHeader.resolveChromeColor(brand, isDark)
        : (isDark ? const Color(0xFF15191C) : Colors.white);
    final sheetFg = useBrandedSheet ? Colors.white : cs.onSurface;
    final sheetSub = useBrandedSheet
        ? Colors.white.withValues(alpha: 0.80)
        : cs.onSurfaceVariant;
    final ctaBg = useBrandedSheet ? const Color(0xFFE5B649) : brand;
    final ctaFg = BrandedChromeHeader.foregroundFor(ctaBg);
    final pillActive = useBrandedSheet ? const Color(0xFFE5B649) : brand;
    final pillIdle = useBrandedSheet
        ? Colors.white.withValues(alpha: 0.28)
        : cs.onSurfaceVariant.withValues(alpha: 0.22);

    final isLast = _page == _slides.length - 1;
    final slide = _slides[_page];
    final disableMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: stageBg,
        body: Column(
          children: [
            // Top 52%: Clean Mascot Hero Stage
            Expanded(
              flex: 52,
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
                      child: Row(
                        children: [
                          if (widget.appName != null &&
                              widget.appName!.isNotEmpty)
                            Flexible(
                              child: Text(
                                widget.appName!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: (theme.textTheme.titleMedium ??
                                        const TextStyle(fontSize: 16))
                                    .copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: cs.onSurface,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            )
                          else
                            const Spacer(),
                          const Spacer(),
                          if (!isLast)
                            TextButton(
                              onPressed: _complete,
                              child: Text(
                                widget.skipLabel,
                                style: TextStyle(
                                  color: cs.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _controller,
                        physics: const BouncingScrollPhysics(),
                        itemCount: _slides.length,
                        onPageChanged: (i) {
                          if (i != _page) setState(() => _page = i);
                        },
                        itemBuilder: (context, index) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 12,
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 220,
                                    height: 220,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: RadialGradient(
                                        colors: [
                                          accent.withValues(
                                            alpha: isDark ? 0.22 : 0.16,
                                          ),
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                  Image.asset(
                                    _heroAsset(index),
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, _, _) => Container(
                                      width: 112,
                                      height: 112,
                                      decoration: BoxDecoration(
                                        color: brand.withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(28),
                                      ),
                                      child: Icon(
                                        _slides[index].icon ??
                                            widget.config.fallbackIcon,
                                        size: 54,
                                        color: brand,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom 48%: Elevated Rounded-Top 28px Sheet
            Expanded(
              flex: 48,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: sheetBg,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.30 : 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Morphing segmented progress indicator
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < _slides.length; i++)
                              AnimatedContainer(
                                duration: disableMotion
                                    ? Duration.zero
                                    : const Duration(milliseconds: 220),
                                curve: Curves.easeOutCubic,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                height: 6,
                                width: i == _page ? 26 : 8,
                                decoration: BoxDecoration(
                                  color: i == _page ? pillActive : pillIdle,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: disableMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 220),
                            child: Column(
                              key: ValueKey<int>(_page),
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  slide.headline,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: (theme.textTheme.headlineSmall ??
                                          const TextStyle(fontSize: 24))
                                      .copyWith(
                                    color: sheetFg,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.4,
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  slide.subtext,
                                  textAlign: TextAlign.center,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: (theme.textTheme.bodyMedium ??
                                          const TextStyle(fontSize: 15))
                                      .copyWith(
                                    color: sheetSub,
                                    height: 1.45,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 54,
                          child: FilledButton(
                            onPressed: _next,
                            style: FilledButton.styleFrom(
                              backgroundColor: ctaBg,
                              foregroundColor: ctaFg,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(27),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              isLast ? widget.getStartedLabel : widget.nextLabel,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
