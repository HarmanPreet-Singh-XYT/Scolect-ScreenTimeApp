import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:screentime/sections/settings.dart';
import 'package:screentime/sections/widgets/Settings/reusables.dart';
import 'package:screentime/tray/desktop_tray_stub.dart'
    if (dart.library.io) 'package:screentime/tray/desktop_tray.dart';
import 'package:screentime/tray/tray_settings.dart';

/// Desktop only: what the tray icon does when clicked.
class TraySection extends StatelessWidget {
  const TraySection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>();
    // Read from the store: an assistant can change these behind the provider.
    T stored<T>(String key, T fallback) =>
        SettingsManager().getSetting(key) ?? fallback;
    final popupEnabled = stored(TraySettings.popupEnabledKey, true);
    final hasDoubleClick = TraySettings.hasPopup;
    final popupOn = TraySettings.hasPopup && popupEnabled;
    final clicks = TraySettings.resolve(
      (
        click: stored(TraySettings.clickKey, TraySettings.popup),
        doubleClick: stored(TraySettings.doubleClickKey, TraySettings.open),
        rightClick: stored(TraySettings.rightClickKey, TraySettings.menu),
      ),
      popupEnabled: popupOn,
    );

    void update(String key, dynamic value) {
      settings.updateSetting(key, value);
      DesktopTray.instance.applySettings();
    }

    // Every click offers the same actions, except one that would leave no click
    // leading to Exit, given what the [others] do.
    Widget combo(String key, String value, List<String> others) {
      final keepsExit = others.any(TraySettings.canQuit);
      final actions = {
        if (popupOn) TraySettings.popup: l10n.trayClickQuickView,
        TraySettings.open: l10n.trayClickOpenApp,
        TraySettings.menu: l10n.trayActionMenu,
        TraySettings.none: l10n.trayActionNone,
      };
      return ComboBox<String>(
        value: value,
        items: [
          for (final action in actions.entries)
            if (keepsExit || TraySettings.canQuit(action.key))
              ComboBoxItem(value: action.key, child: Text(action.value)),
        ],
        onChanged: (v) {
          if (v != null) update(key, v);
        },
      );
    }

    // Where there is no double click, it cannot lead anywhere.
    final doubleClick = hasDoubleClick ? clicks.doubleClick : TraySettings.none;

    return SettingsCard(
      title: l10n.traySectionTitle,
      icon: FluentIcons.touch_pointer,
      children: [
        if (TraySettings.hasPopup)
          SettingRow(
            title: l10n.trayPopupTitle,
            description: l10n.trayPopupDescription,
            control: ToggleSwitch(
              checked: popupEnabled,
              onChanged: (v) => update(TraySettings.popupEnabledKey, v),
            ),
          ),
        SettingRow(
          title: l10n.trayClickTitle,
          description: l10n.trayClickDescription,
          control: combo(TraySettings.clickKey, clicks.click,
              [doubleClick, clicks.rightClick]),
        ),
        if (hasDoubleClick)
          SettingRow(
            title: l10n.trayDoubleClickTitle,
            description: l10n.trayDoubleClickDescription,
            control: combo(TraySettings.doubleClickKey, clicks.doubleClick,
                [clicks.click, clicks.rightClick]),
          ),
        SettingRow(
          title: l10n.trayRightClickTitle,
          description: l10n.trayRightClickDescription,
          showDivider: false,
          control: combo(TraySettings.rightClickKey, clicks.rightClick,
              [clicks.click, doubleClick]),
        ),
      ],
    );
  }
}
