import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';
import 'package:screentime/sections/widgets/Settings/theme_provider.dart';

/// Surface and border colours for the AI pages, taken from the app's custom
/// theme so they follow whatever the user picked in Settings > Theme. Falls
/// back to Fluent's own values where no theme provider is mounted (tests).
extension AiColors on BuildContext {
  bool get _dark => FluentTheme.of(this).brightness == Brightness.dark;

  Color get aiBorder {
    final t = Provider.of<ThemeCustomizationProvider?>(this)?.currentTheme;
    if (t == null) return FluentTheme.of(this).resources.controlStrokeColorDefault;
    return _dark ? t.darkBorder : t.lightBorder;
  }

  Color get aiSurface {
    final t = Provider.of<ThemeCustomizationProvider?>(this)?.currentTheme;
    if (t == null) return FluentTheme.of(this).resources.controlAltFillColorSecondary;
    return _dark ? t.darkSurface : t.lightSurface;
  }
}
