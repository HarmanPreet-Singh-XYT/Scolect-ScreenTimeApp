/// The sizes of the main window, needed both where it is set up and by the tray
/// popup, which borrows it and has to put its minimum back afterwards.
library;

import 'dart:ui';

/// The starting and minimum size of the main window, fitted to the screen: on
/// small or high-DPI displays (e.g. a 1080p laptop at 150% scaling is only
/// ~1280x720 logical) a fixed 1280x800 window is taller than the work area and
/// gets cut off.
({Size initial, Size minimum}) mainWindowSizes() {
  var initial = const Size(1280, 800);
  var minimum = const Size(900, 600);
  final display = PlatformDispatcher.instance.displays.isNotEmpty
      ? PlatformDispatcher.instance.displays.first
      : null;
  if (display != null && display.devicePixelRatio > 0) {
    final screen = display.size / display.devicePixelRatio;
    if (screen.width > 0 && screen.height > 0) {
      // Leave room for the taskbar/dock and window chrome.
      initial = Size(
        initial.width.clamp(0.0, screen.width - 40).toDouble(),
        initial.height.clamp(0.0, screen.height - 90).toDouble(),
      );
      minimum = Size(
        minimum.width.clamp(0.0, initial.width).toDouble(),
        minimum.height.clamp(0.0, initial.height).toDouble(),
      );
    }
  }
  return (initial: initial, minimum: minimum);
}
