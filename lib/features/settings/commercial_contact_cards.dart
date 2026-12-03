import 'dart:io' show Platform;
import 'dart:math' show Random;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/contact_constants.dart';
import '../../l10n/app_localizations.dart';

const _kLicenseDeviceSeedKey = 'faishal_license_device_seed_v1';

const _kLicenseLight = Color(0xFF166534);
const _kLicenseDark = Color(0xFF4ADE80);
const _kCommercialLight = Color(0xFF1D4ED8);
const _kCommercialDark = Color(0xFF60A5FA);
const _kAcquireLight = Color(0xFF92400E);
const _kAcquireDark = Color(0xFFFBBF24);

/// Formats a deterministic 12-hex-char Free & Personal license serial
/// (`FP-XXXX-XXXX-XXXX`) from [seedInput].
@visibleForTesting
String formatFreeLicenseSerial(String seedInput) {
  int fnv1a32(String input, int init) {
    var hash = init;
    for (final unit in input.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
    return hash;
  }

  final h1 = fnv1a32(seedInput, 0x811C9DC5);
  final h2 = fnv1a32('$seedInput#fp', 0x9E3779B9);
  final hex =
      h1.toRadixString(16).padLeft(8, '0').toUpperCase() +
      h2.toRadixString(16).padLeft(8, '0').toUpperCase();
  return 'FP-${hex.substring(0, 4)}-${hex.substring(4, 8)}-${hex.substring(8, 12)}';
}

String _machineFingerprintFallback() {
  if (kIsWeb) return 'web';
  try {
    return '${Platform.operatingSystem}:${Platform.operatingSystemVersion}:${Platform.localHostname}';
  } catch (_) {
    return defaultTargetPlatform.name;
  }
}

/// Resolves a persistent, device-bound Free & Personal serial number.
Future<String> resolveFreeLicenseSerial({String? packageNameOverride}) async {
  var pkg = packageNameOverride ?? '';
  if (pkg.isEmpty) {
    try {
      pkg = (await PackageInfo.fromPlatform()).packageName;
    } catch (_) {
      pkg = 'id.faishal.app';
    }
  }
  var seed = '';
  try {
    final prefs = await SharedPreferences.getInstance();
    seed = prefs.getString(_kLicenseDeviceSeedKey) ?? '';
    if (seed.isEmpty) {
      seed =
          '${_machineFingerprintFallback()}:${Random.secure().nextInt(0x7FFFFFFF).toRadixString(16)}';
      await prefs.setString(_kLicenseDeviceSeedKey, seed);
    }
  } catch (_) {
    seed = _machineFingerprintFallback();
  }
  return formatFreeLicenseSerial('$pkg|$seed|free-personal');
}

/// Usage-license card displaying the Free & Personal license status and a
/// machine-derived unique serial number.
class UsageLicenseCard extends StatefulWidget {
  const UsageLicenseCard({super.key, this.isDark, this.brightness});

  final bool? isDark;
  final Brightness? brightness;

  @override
  State<UsageLicenseCard> createState() => _UsageLicenseCardState();
}

class _UsageLicenseCardState extends State<UsageLicenseCard> {
  late String _serial;

  @override
  void initState() {
    super.initState();
    _serial = formatFreeLicenseSerial(
      '${_machineFingerprintFallback()}|free-personal',
    );
    _loadSerial();
  }

  Future<void> _loadSerial() async {
    final resolved = await resolveFreeLicenseSerial();
    if (!mounted || resolved == _serial) return;
    setState(() => _serial = resolved);
  }

  Future<void> _copySerial(BuildContext context) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    try {
      await Clipboard.setData(ClipboardData(text: _serial));
    } catch (_) {}
    if (!context.mounted) return;
    messenger?.showSnackBar(
      SnackBar(content: Text('${AppLocalizations.of(context)?.licenseUsageTitle ?? "SN"}: $_serial')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dark =
        widget.isDark ??
        (widget.brightness != null
            ? widget.brightness == Brightness.dark
            : Theme.of(context).brightness == Brightness.dark);
    final accent = dark ? _kLicenseDark : _kLicenseLight;

    return _InfoCard(
      icon: Icons.verified_user_rounded,
      accent: accent,
      title: l10n.licenseUsageTitle,
      description: l10n.licenseUsageNotice,
      badge: l10n.licenseBadgeText,
      isDarkOverride: dark,
      footer: _SerialStrip(
        serial: _serial,
        accent: accent,
        isDark: dark,
        onCopy: () => _copySerial(context),
      ),
    );
  }
}

class _SerialStrip extends StatelessWidget {
  const _SerialStrip({
    required this.serial,
    required this.accent,
    required this.isDark,
    required this.onCopy,
  });

  final String serial;
  final Color accent;
  final bool isDark;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final themeIsDark = Theme.of(context).brightness == Brightness.dark;
    final fg = (isDark == themeIsDark)
        ? Theme.of(context).colorScheme.onSurface
        : (isDark ? Colors.white : Colors.black);
    return Material(
      color: accent.withValues(alpha: isDark ? 0.10 : 0.06),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onCopy,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: accent.withValues(alpha: 0.24)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(Icons.vpn_key_rounded, size: 13, color: accent),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  serial,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFeatures: const [FontFeature.tabularFigures()],
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                    color: fg,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.copy_rounded, size: 15, color: accent),
            ],
          ),
        ),
      ),
    );
  }
}

/// Two tappable cards (commercial use, app acquisition) that open a
/// pre-filled email to [kContactEmail].
class CommercialContactCards extends StatelessWidget {
  const CommercialContactCards({
    super.key,
    required this.appName,
    this.isDark,
    this.brightness,
  });

  final String appName;
  final bool? isDark;
  final Brightness? brightness;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dark =
        isDark ??
        (brightness != null
            ? brightness == Brightness.dark
            : Theme.of(context).brightness == Brightness.dark);
    final commercialAccent = dark ? _kCommercialDark : _kCommercialLight;
    final acquireAccent = dark ? _kAcquireDark : _kAcquireLight;

    return Column(
      children: [
        _InfoCard(
          icon: Icons.business_center_rounded,
          accent: commercialAccent,
          title: l10n.commercialContactTitle,
          description: l10n.commercialContactDesc,
          footer: _EmailPill(email: kContactEmail, accent: commercialAccent),
          isDarkOverride: dark,
          onTap: () => _openMail(context, '[Commercial] $appName'),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          icon: Icons.handshake_rounded,
          accent: acquireAccent,
          title: l10n.acquireAppTitle,
          description: l10n.acquireAppDesc,
          isDarkOverride: dark,
          onTap: () => _openMail(context, '[Acquisition] $appName'),
        ),
      ],
    );
  }

  Future<void> _openMail(BuildContext context, String subject) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.maybeOf(context);
    var launched = false;
    try {
      final info = await PackageInfo.fromPlatform();
      final platform = kIsWeb ? 'web' : defaultTargetPlatform.name;
      final body =
          'App: $appName v${info.version}+${info.buildNumber}\nPlatform: $platform\n\n';
      final uri = Uri(
        scheme: 'mailto',
        path: kContactEmail,
        query: encodeQueryParameters({'subject': subject, 'body': body}),
      );
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
    if (launched) return;
    var copied = true;
    try {
      await Clipboard.setData(const ClipboardData(text: kContactEmail));
    } catch (_) {
      copied = false;
    }
    if (!context.mounted) return;
    messenger?.showSnackBar(
      SnackBar(content: Text(copied ? l10n.contactEmailCopied : kContactEmail)),
    );
  }
}

class _EmailPill extends StatelessWidget {
  const _EmailPill({required this.email, required this.accent});

  final String email;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: accent.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.mail_outline_rounded, size: 14, color: accent),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              email,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Encodes with %20 (not '+') so mail clients show spaces correctly.
@visibleForTesting
String encodeQueryParameters(Map<String, String> params) => params.entries
    .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
    .join('&');

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.description,
    required this.isDarkOverride,
    this.badge,
    this.footer,
    this.onTap,
  });

  final IconData icon;
  final Color accent;
  final String title;
  final String description;
  final bool isDarkOverride;
  final String? badge;
  final Widget? footer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final themeIsDark = Theme.of(context).brightness == Brightness.dark;
    final baseSurface = (isDarkOverride == themeIsDark)
        ? scheme.surface
        : (isDarkOverride ? const Color(0xFF1C1C1E) : Colors.white);
    final surface = Color.alphaBlend(
      accent.withValues(alpha: 0.03),
      baseSurface,
    );
    final fg = (isDarkOverride == themeIsDark)
        ? scheme.onSurface
        : (isDarkOverride ? Colors.white : Colors.black);
    final muted = fg.withValues(alpha: 0.74);
    final border = accent.withValues(alpha: 0.26);
    final radius = BorderRadius.circular(16);

    return Semantics(
      button: onTap != null,
      container: true,
      label: '$title. $description',
      child: Material(
        color: surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: border),
        ),
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.24),
                            ),
                          ),
                          child: Icon(icon, size: 18, color: accent),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.5,
                              color: fg,
                            ),
                          ),
                        ),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: accent.withValues(alpha: 0.22),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: accent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Text(
                                      badge!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: accent,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        if (onTap != null) ...[
                          const SizedBox(width: 6),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 20,
                            color: accent.withValues(alpha: 0.85),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: muted,
                        height: 1.45,
                      ),
                    ),
                    if (footer != null) ...[
                      const SizedBox(height: 10),
                      footer!,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
