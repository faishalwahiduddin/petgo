import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:petgo/core/services/care_reminder_service.dart';

void main() {
  const channel = MethodChannel('dexterous.com/flutter/local_notifications');

  testWidgets('init never prompts; requestPermission does', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    IOSFlutterLocalNotificationsPlugin.registerWith();
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call);
      return true;
    });

    await CareReminderService.instance.init();
    final init = calls.singleWhere((c) => c.method == 'initialize');
    final args = init.arguments as Map<Object?, Object?>;
    expect(args['requestAlertPermission'], isFalse);
    expect(args['requestBadgePermission'], isFalse);
    expect(args['requestSoundPermission'], isFalse);
    expect(calls.where((c) => c.method == 'requestPermissions'), isEmpty);

    expect(await CareReminderService.instance.requestPermission(), isTrue);
    expect(calls.where((c) => c.method == 'requestPermissions'), hasLength(1));

    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      channel,
      null,
    );
    debugDefaultTargetPlatformOverride = null;
  });
}
