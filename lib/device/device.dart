import 'dart:convert';

import 'package:flutter/services.dart';

typedef Alarm = ({DateTime at, int profileId, String title, String body});

/// The only Dart code that talks to the phone's own features, apart from
/// tracking. A platform without the native side yet simply does nothing.
abstract final class Device {
  static const _channel = MethodChannel('levelup/device');

  static Future<T?> _call<T>(String method, [Object? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      return null;
    }
  }

  static void onOpenProfile(void Function(int id) open) =>
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'openProfile') open(call.arguments as int);
      });

  /// The profile whose widget or reminder opened the app, given only once.
  static Future<int?> takeLaunchProfile() => _call('takeLaunchProfile');

  static Future<void> speak(String text) => _call('speak', text);

  static Future<void> vibrate(int milliseconds) =>
      _call('vibrate', milliseconds);

  static Future<void> keepScreenOn(bool on) => _call('keepScreenOn', on);

  /// False when the person backs out.
  static Future<bool> saveText(String name, String mime, String text) async =>
      await _call<bool>('saveText', {
        'name': name,
        'mime': mime,
        'text': text,
      }) ??
      false;

  /// Null when the person backs out.
  static Future<String?> openText() => _call('openText');

  static Future<void> shareImage(Uint8List png, String text) =>
      _call('shareImage', {'png': png, 'text': text});

  static Future<bool> requestNotifications() async =>
      await _call<bool>('requestNotifications') ?? false;

  static Future<void> setAlarms(List<Alarm> alarms, String channelName) =>
      _call('setAlarms', {
        'channelName': channelName,
        'alarms': jsonEncode([
          for (final a in alarms)
            {
              'at': a.at.millisecondsSinceEpoch,
              'profile': a.profileId,
              'title': a.title,
              'body': a.body,
            },
        ]),
      });

  static Future<void> setWidget(Map<String, Object> data) =>
      _call('setWidget', data);

  static Future<bool> healthAvailable() async =>
      await _call<bool>('healthAvailable') ?? false;

  /// Asks for permission if needed, and says whether it is granted.
  static Future<bool> healthConnect() async =>
      await _call<bool>('healthConnect') ?? false;

  static Future<void> healthWrite(List<Map<String, Object?>> sessions) =>
      _call('healthWrite', sessions);

  static Future<void> healthDelete(String id) => _call('healthDelete', id);
}
