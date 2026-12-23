/// Web stand-in for `desktop_tray.dart`: the extension has no tray.
library;

import 'package:flutter/widgets.dart';
import 'package:screentime/tray/tray_entry.dart';

class DesktopTray {
  DesktopTray._();
  static final DesktopTray instance = DesktopTray._();

  List<TrayEntry> get entries => const [];

  bool get isPopupOpen => false;

  Future<void> init({
    required String icon,
    required String tooltip,
    required VoidCallback onOpenApp,
    required ValueChanged<String> onMenu,
  }) async {}

  Future<void> setIcon(String icon) async {}

  Future<void> setMenu(List<TrayEntry> menu) async {}

  Future<void> select(String key) async {}

  Future<void> applySettings() async {}

  Widget wrap({required Widget child, required WidgetBuilder panel}) => child;

  Future<void> promoteIfOpen() async {}

  Future<void> hidePopup() async {}
  Future<void> shutdown() async {}

  void dispose() {}
}
