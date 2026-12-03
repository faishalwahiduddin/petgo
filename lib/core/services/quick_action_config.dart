import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'quick_action_notification.dart';

const int kQuickNotifAccentColor = 0xFFD97706;

const List<QuickNotifAction> kQuickNotifActions = [
  QuickNotifAction(id: 'home', label: 'Pets', route: '/', iconRes: 'ic_qa_home'),
  QuickNotifAction(id: 'care', label: 'Care', route: '/care', iconRes: 'ic_qa_care'),
  QuickNotifAction(id: 'daily', label: 'Daily', route: '/daily', iconRes: 'ic_qa_daily'),
  QuickNotifAction(id: 'docs', label: 'Docs', route: '/docs', iconRes: 'ic_qa_docs'),
];

bool _quickActionWired = false;

extension QuickActionGoRouterX on GoRouter {
  GoRouter withQuickActions() {
    wireQuickActionRouter(this);
    return this;
  }
}

/// Wires CamScanner-style Quick Action Notification taps to [router].
void wireQuickActionRouter(GoRouter router) {
  if (!QuickActionNotificationService.isSupported || _quickActionWired) return;
  _quickActionWired = true;
  QuickActionNotificationService.setActionHandler((route) {
    router.go(route);
  });
  QuickActionNotificationService.getInitialActionRoute().then((route) {
    if (route != null && route.isNotEmpty) {
      router.go(route);
    }
  });
}

const Map<String, Map<String, String>> _kQuickActionLabelL10n = {
  'Pets': {'ar': 'الحيوانات', 'en': 'Pets', 'es': 'Mascotas', 'id': 'Hewan', 'ja': 'ペット', 'jv': 'Kewan', 'su': 'Sasatoan', 'zh': '宠物'},
  'Care': {'ar': 'الرعاية', 'en': 'Care', 'es': 'Cuidado', 'id': 'Perawatan', 'ja': 'ケア', 'jv': 'Perawatan', 'su': 'Perawatan', 'zh': '护理'},
  'Daily': {'ar': 'يومي', 'en': 'Daily', 'es': 'Diario', 'id': 'Harian', 'ja': '毎日', 'jv': 'Saben Dina', 'su': 'Sapopoé', 'zh': '每日'},
  'Docs': {'ar': 'المستندات', 'en': 'Docs', 'es': 'Documentos', 'id': 'Dokumen', 'ja': '書類', 'jv': 'Dokumèn', 'su': 'Dokumén', 'zh': '文档'},
};

const Map<String, String> _kSwitchTitleL10n = {'ar': 'شريط الإجراءات السريعة', 'en': 'Quick Actions Bar', 'es': 'Barra de acciones rápidas', 'id': 'Bilah Aksi Cepat', 'ja': 'クイックアクションバー', 'jv': 'Bilah Tumindak Cepet', 'su': 'Bilah Aksi Gancang', 'zh': '快捷操作栏'};
const Map<String, String> _kSwitchSubtitleL10n = {'ar': 'تثبيت 4 اختصارات في لوحة إشعارات أندرويد', 'en': 'Pin 4 shortcuts in the Android notification shade', 'es': 'Fija 4 accesos directos en el panel de notificaciones de Android', 'id': 'Sematkan 4 pintasan di panel notifikasi Android', 'ja': 'Androidの通知シェードに4つのショートカットを固定', 'jv': 'Semataké 4 pintasan ing panel notifikasi Android', 'su': 'Sematkeun 4 potong kompas di panel béwara Android', 'zh': '在 Android 通知栏固定 4 个快捷方式'};

List<QuickNotifAction> localizedQuickNotifActions(String languageCode) {
  return kQuickNotifActions
      .map(
        (a) => QuickNotifAction(
          id: a.id,
          label: _kQuickActionLabelL10n[a.label]?[languageCode] ?? a.label,
          route: a.route,
          iconRes: a.iconRes,
        ),
      )
      .toList(growable: false);
}

/// Shows or hides the 4-action Quick Actions notification bar.
Future<bool> setQuickActionNotificationEnabled(
  bool enabled, {
  String languageCode = 'en',
}) async {
  if (enabled) {
    return QuickActionNotificationService.show(
      actions: localizedQuickNotifActions(languageCode),
      accentColorArgb: kQuickNotifAccentColor,
    );
  }
  await QuickActionNotificationService.hide();
  return true;
}

/// Self-contained Settings switch for toggling the Quick Actions notification bar.
class QuickActionNotifSwitchTile extends StatefulWidget {
  const QuickActionNotifSwitchTile({
    super.key,
    this.title,
    this.subtitle,
  });

  final String? title;
  final String? subtitle;

  @override
  State<QuickActionNotifSwitchTile> createState() =>
      _QuickActionNotifSwitchTileState();
}

class _QuickActionNotifSwitchTileState
    extends State<QuickActionNotifSwitchTile> {
  bool _enabled = false;
  String? _lastLang;

  @override
  void initState() {
    super.initState();
    if (QuickActionNotificationService.isSupported) {
      QuickActionNotificationService.isEnabled().then((val) {
        if (mounted) setState(() => _enabled = val);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!QuickActionNotificationService.isSupported) {
      return const SizedBox.shrink();
    }
    final lang = Localizations.localeOf(context).languageCode;
    if (_enabled && _lastLang != null && _lastLang != lang) {
      setQuickActionNotificationEnabled(true, languageCode: lang);
    }
    _lastLang = lang;
    final title = widget.title ?? _kSwitchTitleL10n[lang] ?? 'Quick Actions Bar';
    final subtitle = widget.subtitle ??
        _kSwitchSubtitleL10n[lang] ??
        'Pin 4 shortcuts in the Android notification shade';
    return Material(
      type: MaterialType.transparency,
      child: SwitchListTile.adaptive(
        secondary: const Icon(Icons.bolt_rounded),
        title: Text(title),
        subtitle: Text(subtitle),
        value: _enabled,
        onChanged: (value) async {
          final ok = await setQuickActionNotificationEnabled(
            value,
            languageCode: lang,
          );
          if (!mounted) return;
          setState(() => _enabled = value && ok);
        },
      ),
    );
  }
}
