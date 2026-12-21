/// One row of the tray icon's menu, free of `tray_manager` types so that
/// `main.dart` can build the menu and still compile for web.
class TrayEntry {
  final String? key;
  final String label;
  final bool disabled;
  final bool isSeparator;

  const TrayEntry(String this.key, this.label, {this.disabled = false})
      : isSeparator = false;

  const TrayEntry.separator()
      : key = null,
        label = '',
        disabled = false,
        isSeparator = true;
}
