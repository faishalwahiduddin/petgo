import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'fleet_app_config.dart';
import 'fleet_splash_v3.dart' show FleetSplashV3;

export 'fleet_splash_v3.dart';

/// App-localized entry point for Fleet Splash v4 (Full Solid Brand Color).
class FleetSplashScreen extends StatelessWidget {
  const FleetSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final config = FleetAppConfig.current;
    return FleetSplashV3(
      appName: l10n.appTitle,
      tagline: l10n.appTagline,
      primaryColor: const Color(0xFF3D6B47),
      accentColor: config.accentColor,
      fallbackIcon: config.fallbackIcon,
      brandedBackground: true,
    );
  }
}
