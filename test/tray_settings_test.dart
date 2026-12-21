import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/tray/tray_settings.dart';

void main() {
  const actions = [
    TraySettings.popup,
    TraySettings.open,
    TraySettings.menu,
    TraySettings.none,
  ];

  test('every combination leaves a click that leads to Exit', () {
    for (final popupEnabled in [true, false]) {
      for (final a in actions) {
        for (final b in actions) {
          for (final c in actions) {
            final r = TraySettings.resolve(
              (click: a, doubleClick: b, rightClick: c),
              popupEnabled: popupEnabled,
            );
            final values = [r.click, r.doubleClick, r.rightClick];
            expect(values.any(TraySettings.canQuit), isTrue,
                reason: '$a/$b/$c popup=$popupEnabled');
            if (!popupEnabled) {
              expect(values, isNot(contains(TraySettings.popup)));
            }
          }
        }
      }
    }
  });

  test('keeps a choice it can honour', () {
    const chosen = (
      click: TraySettings.open,
      doubleClick: TraySettings.menu,
      rightClick: TraySettings.none,
    );
    expect(TraySettings.resolve(chosen, popupEnabled: true), chosen);
  });
}
