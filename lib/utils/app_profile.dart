import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'platform_utils.dart';

/// Debug builds keep their own settings, chat history, usage data and API keys,
/// and leave launch-at-startup off. Set to false to let a debug build use the
/// installed app's real data instead.
const bool kIsolateDebugProfile = true;

/// Compile-time form of [isDevProfile], for constants such as default ports.
/// On macOS the Debug configuration also has its own bundle id and app name
/// (com.harmanita.scolect.dev, "Scolect Dev"), set in the Xcode project.
const bool kDevBuild = kIsolateDebugProfile && kDebugMode;

/// Default port of the browser extension server. The extension talks to the
/// installed app's 46000 unless its desktop URL is changed.
const int kDefaultBrowserServerPort = kDevBuild ? 46010 : 46000;

/// Port the installed app's MCP server uses by default.
const int kReleaseMcpServerPort = 46100;

/// Default port of the MCP server in this build.
const int kDefaultMcpServerPort = kDevBuild ? 46110 : kReleaseMcpServerPort;

/// True for unpackaged development builds that must stay separate from the
/// installed app.
bool get isDevProfile =>
    kIsolateDebugProfile && kDebugMode && !PlatformUtils.isFlutterTest;

const String _kPrefsPrefix = 'scolect_dev.';

/// Name shown in the window title and tray.
String get appDisplayName => isDevProfile ? 'Scolect Dev' : 'Scolect';

/// Folder name for the Hive data directory.
String get appDataFolderName => appDisplayName;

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
