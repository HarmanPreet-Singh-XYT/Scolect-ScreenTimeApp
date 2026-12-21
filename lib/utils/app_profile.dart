import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'platform_utils.dart';

/// Debug builds keep their own settings, chat history, usage data and API keys,
/// and leave launch-at-startup off. Set to false to let a debug build use the
/// installed app's real data instead.
const bool kIsolateDebugProfile = true;

/// True for unpackaged development builds that must stay separate from the
/// installed app.
bool get isDevProfile =>
    kIsolateDebugProfile && kDebugMode && !PlatformUtils.isFlutterTest;

const String _kPrefsPrefix = 'scolect_dev.';

/// Folder name for the Hive data directory.
String get appDataFolderName => isDevProfile ? 'Scolect Dev' : 'Scolect';

/// Suffix for data files and folders outside Hive (AI chats, logs).
String get devFileSuffix => isDevProfile ? '_dev' : '';

/// Namespaces every SharedPreferences key. Must run before the first
/// `SharedPreferences.getInstance()`.
void configureDevProfile() {
  if (!isDevProfile) return;
  SharedPreferences.setPrefix(_kPrefsPrefix);
  debugPrint(
      '🧪 Development profile — settings and data are isolated from the installed app');
}
