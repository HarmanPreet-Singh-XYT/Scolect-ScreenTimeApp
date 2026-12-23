// The 0.5.x API is deprecated in the fork; moving to the native API is separate work.
// ignore_for_file: deprecated_member_use

/// The tray icon, its right-click menu and the quick-view popup (desktop only;
/// web builds use `desktop_tray_stub.dart`).
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:screentime/foreground_window_plugin.dart';
import 'package:screentime/sections/controller/application_controller.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/tray/main_window_size.dart';
import 'package:screentime/tray/tray_entry.dart';
import 'package:screentime/tray/tray_settings.dart';
// The fork keeps the 0.5.x API (listener, menu, setIcon) in legacy.dart.
import 'package:tray_manager/legacy.dart';
import 'package:window_focus/window_focus.dart';
import '../utils/app_profile.dart';

class DesktopTray with TrayListener {
  DesktopTray._();
  static final DesktopTray instance = DesktopTray._();

  static const double popupWidth = 340;

  // How long a single click waits for a second one: long enough that a double
  // click does not flash the popup, short enough that one click does not drag.
  static const Duration _doubleClickDelay = Duration(milliseconds: 175);

  VoidCallback? _onOpenApp;
  ValueChanged<String>? _onMenu;
  final ValueNotifier<TrayPopup?> _popup = ValueNotifier<TrayPopup?>(null);
  StreamSubscription<AppWindowDto>? _focus;
  bool? _doubleClickOn;

  /// The menu rows, also listed by the popup's options.
  List<TrayEntry> entries = const [];

  bool get isPopupOpen => _popup.value?.isVisible.value ?? false;

  Future<void> init({
    required String icon,
    required String tooltip,
    required VoidCallback onOpenApp,
    required ValueChanged<String> onMenu,
  }) async {
    _onOpenApp = onOpenApp;
    _onMenu = onMenu;
    trayManager.addListener(this);
    await trayManager.setIcon(icon);
    await trayManager.setToolTip(tooltip);
    // Tells the development build's menu-bar icon apart from the installed one.
    if (isDevProfile && Platform.isMacOS) await trayManager.setTitle('DEV');

    TraySettings.onChanged = applySettings;
    await applySettings();
  }

  /// Sets up the popup and click handling; call again after a tray setting
  /// changes. Where there is no popup, clicks arrive at [onTrayIconMouseDown].
  Future<void> applySettings() async {
    if (!Platform.isMacOS && !Platform.isWindows) return;
    // Waiting out a possible double click delays every single click, so it is
    // only set up while a double click does something.
    final doubleClick = TraySettings.clicks.doubleClick != TraySettings.none;
    if (doubleClick == _doubleClickOn) return;
    _doubleClickOn = doubleClick;
    final onClick = TrayAction.run(_onClick);
    final onDoubleClick =
        doubleClick ? TrayAction.run(_onDoubleClick) : TrayAction.none;

    if (_popup.value != null) {
      await trayManager.setPopupActions(
          onClick: onClick,
          onDoubleClick: onDoubleClick,
          doubleClickDelay: _doubleClickDelay);
      return;
    }
    final popup = await trayManager.setPopup(
      TrayPopupConfig(
        size: const Size(popupWidth, 420),
        sizing: TrayPopupSizing.content,
        maxSize: const Size(popupWidth, 640),
        // On Windows the main window's minimum is set with bitsdojo, which the
        // popup cannot read back, so it is told what to put back.
        windowMinimumSize:
            Platform.isWindows ? mainWindowSizes().minimum : null,
        // bitsdojo already draws the window without a frame, and toggling that
        // has not been shown safe with it.
        frameless: false,
        // The tracker's foreground listener closes the popup instead, so
        // no mouse monitor or blur listener is needed.
        hideOnClickOutside: false,
        hideOnBlur: false,
        // A late report about the app that was in front before the popup.
        blurGrace: const Duration(milliseconds: 300),
        // On Windows, pressing the tray icon moves focus to the taskbar, which
        // may just have closed the popup: the click must not reopen it.
        reopenGuard: const Duration(milliseconds: 500),
        // An open main window becomes the popup too, and comes back after.
        // Otherwise a click would only bring the app forward.
        whenWindowVisible: TrayPopupWindowConflict.takeOver,
      ),
      onClick: onClick,
      onDoubleClick: onDoubleClick,
      doubleClickDelay: _doubleClickDelay,
    );
    popup.isVisible.addListener(_onPopupVisibility);
    _popup.value = popup;
  }

  // Listens only while the popup is on screen.
  void _onPopupVisibility() {
    if (isPopupOpen) {
      _focus ??= BackgroundAppTracker().focusChanges?.listen(_onFocusChange);
    } else {
      _focus?.cancel();
      _focus = null;
    }
  }

  Future<void> _onFocusChange(AppWindowDto window) async {
    try {
      final info = await ForegroundWindowPlugin.getForegroundWindowInfo(
          targetHwnd: window.hwnd);
      // Also fires for title changes, including our own.
      if (info.processId == pid || !isPopupOpen) return;
      // Unlike hide, this leaves the app the user went to in front.
      await _popup.value!.dismissFromBlur();
    } catch (e) {
      debugPrint('⚠️ Tray popup could not check the foreground app: $e');
    }
  }

  Future<void> setIcon(String icon) => trayManager.setIcon(icon);

  Future<void> setMenu(List<TrayEntry> menu) {
    entries = menu;
    return trayManager.setContextMenu(
      Menu(items: [
        for (final e in menu)
          if (e.isSeparator)
            MenuItem.separator()
          else
            MenuItem(
              key: e.key,
              // A lone "&" in a Windows menu marks a shortcut key and is not drawn.
              label:
                  Platform.isWindows ? e.label.replaceAll('&', '&&') : e.label,
              disabled: e.disabled,
            ),
      ]),
    );
  }

  /// Runs a menu row, as if it had been picked from the menu.
  Future<void> select(String key) async {
    await promoteIfOpen();
    _onMenu?.call(key);
  }

  /// Shows [panel] in place of [child] while the popup is open.
  Widget wrap({required Widget child, required WidgetBuilder panel}) {
    return ValueListenableBuilder<TrayPopup?>(
      valueListenable: _popup,
      child: child,
      builder: (context, popup, app) => popup == null
          ? app!
          : TrayPopupView(popup: popup, popupBuilder: panel, child: app!),
    );
  }

  /// Turns an open popup back into the normal window, so that whatever brings
  /// the app forward does not end up inside the popup.
  Future<void> promoteIfOpen() async {
    if (isPopupOpen) {
      await _popup.value!.promoteToWindow(focus: false);
    }
  }

  Future<void> hidePopup() async => _popup.value?.hide();

  Future<void> _openApp() async => _onOpenApp?.call();

  Future<void> _showMenu() async {
    await hidePopup();
    await trayManager.popUpContextMenu();
  }

  Future<void> _onClick() => _run(TraySettings.clicks.click);

  Future<void> _onDoubleClick() => _run(TraySettings.clicks.doubleClick);

  // The quick view is not up before onboarding, so the menu stands in: it must
  // stay possible to quit.
  Future<void> _onRightClick() => _run(SettingsManager().onboardingCompleted
      ? TraySettings.clicks.rightClick
      : TraySettings.menu);

  Future<void> _run(String action) async {
    if (action == TraySettings.none) return;
    if (action == TraySettings.menu) return _showMenu();
    final popup = _popup.value;
    if (action != TraySettings.popup ||
        popup == null ||
        !SettingsManager().onboardingCompleted) {
      return _openApp();
    }
    await popup.toggle();
  }

  // With a popup set up, its binding handles left clicks.
  @override
  void onTrayIconMouseDown() {
    if (_popup.value == null) _onClick();
  }

  @override
  void onTrayIconRightMouseDown() => _onRightClick();

  @override
  void onTrayMenuItemClick(MenuItem menuItem) {
    final key = menuItem.key;
    if (key != null) _onMenu?.call(key);
  }

  /// Takes the icon, the popup and their native listeners down before quitting,
  /// while Dart can still answer them. Left to the engine's own teardown they
  /// outlive it.
  Future<void> shutdown() async {
    // Exit may come from the menu, whose native call is then still running and
    // must not have the icon removed from under it.
    await Future<void>.delayed(Duration.zero);
    try {
      dispose();
      await trayManager.destroy().timeout(const Duration(seconds: 2));
    } catch (e) {
      debugPrint('⚠️ Tray did not shut down cleanly: $e');
    }
  }

  void dispose() {
    trayManager.removeListener(this);
    _focus?.cancel();
    _popup.value?.isVisible.removeListener(_onPopupVisibility);
    TraySettings.onChanged = null;
    trayManager.removePopup();
    _popup.value = null;
    _doubleClickOn = null;
  }
}
