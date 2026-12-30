import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:petgo/l10n/app_localizations.dart';

import '../../core/ui/branded_bottom_nav.dart';

/// Height of the bottom bar kept in sync with screen FAB clearance.
const kShellNavBarHeight = 68.0;

class NavigationShell extends StatelessWidget {
  const NavigationShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(int index) {
    HapticFeedback.selectionClick();
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      extendBody: false,
      body: navigationShell,
      bottomNavigationBar: BrandedBottomNav(
        currentIndex: navigationShell.currentIndex,
        onTap: _onTap,
        style: NavSurfaceStyle.solidBrand,
        brandColor: const Color(0xFF3D6B47),
        activePillColor: const Color(0xFFF5CB69),
        activeContentColor: const Color(0xFF0A2E24),
        items: [
          BrandedNavItem(
            icon: Icons.pets_outlined,
            activeIcon: Icons.pets_rounded,
            label: l10n.navPets,
          ),
          BrandedNavItem(
            icon: Icons.favorite_outline_rounded,
            activeIcon: Icons.favorite_rounded,
            label: l10n.navCare,
          ),
          BrandedNavItem(
            icon: Icons.checklist_outlined,
            activeIcon: Icons.checklist_rounded,
            label: l10n.navDaily,
          ),
          BrandedNavItem(
            icon: Icons.folder_outlined,
            activeIcon: Icons.folder_rounded,
            label: l10n.navDocs,
          ),
          BrandedNavItem(
            icon: Icons.settings_outlined,
            activeIcon: Icons.settings_rounded,
            label: l10n.navSettings,
          ),
        ],
      ),
    );
  }
}
