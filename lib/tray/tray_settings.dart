/// What each click on the tray icon does, as stored in settings.
library;

import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/utils/platform_utils.dart';

/// The action of each of the three clicks.
typedef TrayClicks = ({String click, String doubleClick, String rightClick});

class TraySettings {
  static const popupEnabledKey = 'trayPopupEnabled';
  static const clickKey = 'trayClickAction';
  static const doubleClickKey = 'trayDoubleClickAction';
  static const rightClickKey = 'trayRightClickAction';

  static const popup = 'popup';
  static const open = 'open';
  static const menu = 'menu';
  static const none = 'none';

  /// Linux reports too little about tray clicks for a popup or double click.
  static bool get hasPopup => PlatformUtils.isMacOS || PlatformUtils.isWindows;

  /// Set by the tray, so that a change made elsewhere takes effect at once.
  static void Function()? onChanged;

  static TrayClicks get clicks {
    final settings = SettingsManager();
    return resolve(
      (
        click: settings.getSetting(clickKey) ?? popup,
        doubleClick: settings.getSetting(doubleClickKey) ?? open,
        rightClick: settings.getSetting(rightClickKey) ?? menu,
      ),
      popupEnabled: hasPopup && (settings.getSetting(popupEnabledKey) ?? true),
    );
  }

  /// Whether [action] leads to Exit: the menu has it, and so does the popup.
  static bool canQuit(String action) => action == menu || action == popup;

  /// [stored] as it can be honoured: no popup where it is off, and always a
  /// click left that leads to Exit.
  static TrayClicks resolve(TrayClicks stored, {required bool popupEnabled}) {
    String available(String action, String instead) =>
        action == popup && !popupEnabled ? instead : action;

    final click = available(stored.click, open);
    final doubleClick = available(stored.doubleClick, open);
    var rightClick = available(stored.rightClick, menu);
    if (![click, doubleClick, rightClick].any(canQuit)) rightClick = menu;
    return (click: click, doubleClick: doubleClick, rightClick: rightClick);
  }
}
