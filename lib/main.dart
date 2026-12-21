import 'dart:async';
import 'dart:io';
import 'package:screentime/ai/ui/ai_chat_page.dart';
import 'package:screentime/ai/ui/ai_settings_page.dart';
import 'package:screentime/ai/ui/ai_title_button.dart';
import 'package:screentime/ai/ai_chat_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:screentime/utils/auto_updater_helper.dart';
// import 'package:sentry_flutter/sentry_flutter.dart';
// import 'utils/sentry_service.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:screentime/sections/controller/app_data_controller.dart';
import 'package:screentime/sections/controller/category_catalog.dart';
import 'package:screentime/sections/controller/browser_source_filter.dart';
import 'package:screentime/sections/controller/notification_controller.dart';
import 'package:screentime/utils/mac_launch.dart';
import 'package:screentime/utils/macos_window.dart';
import 'package:screentime/utils/app_profile.dart';
import 'package:screentime/utils/update_service.dart';
import 'package:screentime/utils/device_sync.dart';
import './sections/overview.dart';
import './sections/applications.dart';
import './sections/alerts_limits.dart';
import './sections/focus_mode.dart';
import './sections/reports.dart';
import './sections/settings.dart';
import './sections/help.dart';
import './sections/browser.dart';
import './sections/web_dashboard.dart';
import './sections/UI sections/Privacy/private_mode_toggle_button.dart';
import './sections/widgets/Browser/browser_source_filter_dropdown.dart';
import 'sections/controller/settings_data_controller.dart';
import './adaptive_fluent/adaptive_theme_fluent_ui.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'tray/desktop_tray_stub.dart'
    if (dart.library.io) 'tray/desktop_tray.dart';
import 'tray/tray_entry.dart';
import 'tray/tray_panel.dart';
import './sections/controller/application_controller.dart';
import 'utils/single_instance_ipc.dart';
import 'utils/browser_extension_server.dart';
import 'package:screentime/mcp/mcp_approvals.dart';
import 'package:screentime/sections/widgets/Settings/mcp_approval_dialog.dart';
import 'package:screentime/sections/UI sections/Guardian/guardian_dialogs.dart';
import 'package:screentime/sections/controller/services/guardian_requests.dart';
import 'package:screentime/sections/controller/services/guardian_service.dart';
import 'package:screentime/mcp/mcp_server_stub.dart'
    if (dart.library.io) 'package:screentime/mcp/mcp_server.dart';
import 'dart:ui' show lerpDouble;
import 'package:provider/provider.dart';
import 'package:screentime/sections/widgets/Settings/theme_provider.dart';
import 'package:screentime/sections/widgets/Settings/theme_customization_model.dart';
import 'package:screentime/app_design.dart';
import 'package:screentime/onboarding/onboarding_screen.dart';
import 'package:screentime/utils/nested_scroll_behavior.dart';
import 'package:screentime/sections/widgets/FocusMode/audio.dart';
import 'package:launch_at_startup/launch_at_startup.dart';
import 'package:window_manager/window_manager.dart';
import 'package:screentime/sections/widgets/Overview/update_prompt_dialog.dart';

// ============================================================================
// ⚙️  BUILD FLAG
//    true  → direct distribution, Sparkle/WinSparkle active, update banner shown
//    false → store build, no update logic at all
// ============================================================================
const bool autoUpdates = false;

/// false → leave the local MCP server out of this build (e.g. a store build
/// whose review rejects listening sockets). When true it is still off until
/// the user turns it on in Settings.
const bool mcpServerBuild = true;

const String _macFeedURL = 'https://api.scolect.com/update/macos';
const String _winFeedURL = 'https://api.scolect.com/update/windows';

// Tray icon paths — const so they're compile-time literals
const String _trayIconNormalWindows = 'assets/icons/tray_icon_windows.ico';
const String _trayIconNormalMac = 'assets/icons/tray_icon_mac.png';
const String _trayIconUpdateWindows =
    'assets/icons/tray_icon_windows_update.ico';
const String _trayIconUpdateMac = 'assets/icons/tray_icon_mac_update.png';

String get _trayIconNormal =>
    Platform.isWindows ? _trayIconNormalWindows : _trayIconNormalMac;
String get _trayIconUpdate =>
    Platform.isWindows ? _trayIconUpdateWindows : _trayIconUpdateMac;

// ============================================================================
// NAVIGATION STATE
// ============================================================================

class NavigationState extends ChangeNotifier {
  int _selectedIndex = 0;
  Map<String, dynamic>? _navigationParams;
  VoidCallback? _currentScreenRefresh;
  Timer? _periodicRefreshTimer;
  bool _isAppVisible = false;

  int get selectedIndex => _selectedIndex;
  Map<String, dynamic>? get navigationParams => _navigationParams;
  bool get isAppVisible => _isAppVisible;

  void changeIndex(int value, {Map<String, dynamic>? params}) {
    if (_selectedIndex != value || params != null) {
      _selectedIndex = value;
      _navigationParams = params;
      _currentScreenRefresh = null;
      notifyListeners();

      if (params != null) {
        Future.delayed(const Duration(milliseconds: 100), () {
          _navigationParams = null;
          notifyListeners();
        });
      }
    }
  }

  void registerRefreshCallback(VoidCallback callback) {
    _currentScreenRefresh = callback;
  }

  void refreshCurrentScreen() => _currentScreenRefresh?.call();

  void clearParams() {
    _navigationParams = null;
    notifyListeners();
  }

  void startPeriodicRefresh({bool refreshImmediately = true}) {
    if (_isAppVisible) return;
    _isAppVisible = true;
    debugPrint('🔄 Starting periodic UI refresh (every 1 minute)');
    if (refreshImmediately) {
      debugPrint('⚡ Immediate refresh on focus');
      refreshCurrentScreen();
    }
    _periodicRefreshTimer?.cancel();
    _periodicRefreshTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (_isAppVisible) refreshCurrentScreen();
    });
  }

  void stopPeriodicRefresh() {
    if (!_isAppVisible) return;
    _isAppVisible = false;
    debugPrint('⏸️ Stopping periodic UI refresh');
    _periodicRefreshTimer?.cancel();
    _periodicRefreshTimer = null;
  }

  @override
  void dispose() {
    _periodicRefreshTimer?.cancel();
    super.dispose();
  }
}

// Single global instance — accessed via Provider in widgets
final NavigationState navigationState = NavigationState();

// ============================================================================
// MAIN
// ============================================================================

void main(List<String> args) async {
  configureDevProfile();
  if (kIsWeb) {
    await _appMainWeb();
    return;
  }
  // Desktop: log uncaught errors to a file so field reports are diagnosable.
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    _logStartupError('FlutterError', details.exception, details.stack);
  };
  runZonedGuarded(() => _appMain(args), (e, st) {
    _logStartupError('Uncaught', e, st);
  });
}

/// Error log written by [_logStartupError].
String get _startupLogPath =>
    '${Directory.systemTemp.path}${Platform.pathSeparator}scolect_error$devFileSuffix.log';

/// Appends to `scolect_error.log` in the temp directory. Never throws.
void _logStartupError(String where, Object error, StackTrace? stack) {
  debugPrint('❌ $where: $error\n$stack');
  try {
    File(_startupLogPath).writeAsStringSync(
      '${DateTime.now().toIso8601String()} [$where] $error\n$stack\n\n',
      mode: FileMode.append,
      flush: true,
    );
  } catch (_) {}
}

/// Runs a startup step that must never prevent the window from appearing.
Future<void> _guardedStep(String name, Future<void> Function() step) async {
  try {
    await step();
  } catch (e, st) {
    _logStartupError('Startup step "$name"', e, st);
  }
}

Future<void> _appMainWeb() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await SettingsManager().init();
  await CategoryCatalog.load();

  final String savedTheme =
      SettingsManager().getSetting("theme.selected") ?? "System";
  String? savedLocale = SettingsManager().getSetting("language.selected");
  if (savedLocale == null) {
    savedLocale = LanguageOptions.defaultLanguage;
    SettingsManager().updateSetting("language.selected", savedLocale);
  }

  final AdaptiveThemeMode initialTheme;
  switch (savedTheme) {
    case "Dark":
      initialTheme = AdaptiveThemeMode.dark;
      break;
    case "Light":
      initialTheme = AdaptiveThemeMode.light;
      break;
    default:
      initialTheme = AdaptiveThemeMode.system;
  }

  runApp(MyAppWeb(
    initialTheme: initialTheme,
    savedLocale: savedLocale,
  ));
}

class MyAppWeb extends StatefulWidget {
  final AdaptiveThemeMode initialTheme;
  final String? savedLocale;

  const MyAppWeb({
    super.key,
    this.initialTheme = AdaptiveThemeMode.system,
    this.savedLocale,
  });

  @override
  State<MyAppWeb> createState() => _MyAppWebState();
}

class _MyAppWebState extends State<MyAppWeb> {
  Locale? _locale;

  @override
  void initState() {
    super.initState();
    if (widget.savedLocale != null) {
      _locale = Locale(widget.savedLocale!);
    }
  }

  void setLocale(Locale locale) {
    setState(() => _locale = locale);
    SettingsManager().updateSetting("language.selected", locale.languageCode);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeCustomizationProvider()),
        ChangeNotifierProvider.value(value: navigationState),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: _AppWithThemeWeb(
        initialTheme: widget.initialTheme,
        locale: _locale,
        setLocale: setLocale,
      ),
    );
  }
}

class _AppWithThemeWeb extends StatelessWidget {
  final AdaptiveThemeMode initialTheme;
  final Locale? locale;
  final Function(Locale) setLocale;

  const _AppWithThemeWeb({
    required this.initialTheme,
    required this.locale,
    required this.setLocale,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeCustomizationProvider>();
    final customTheme = themeProvider.currentTheme;
    final themeMode = themeProvider.adaptiveThemeMode;
    final themeKey = Object.hash(customTheme.id, themeProvider.themeMode);

    return FluentAdaptiveTheme(
      key: ValueKey(themeKey),
      light: buildLightTheme(customTheme),
      dark: buildDarkTheme(customTheme),
      initial: themeMode,
      builder: (theme, darkTheme) => FluentApp(
        title: 'Scolect Web',
        scrollBehavior: const NestedScrollBehavior(),
        theme: theme,
        darkTheme: darkTheme,
        navigatorKey: navigatorKey,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        debugShowCheckedModeBanner: false,
        home: ScaffoldPage(
          padding: EdgeInsets.zero,
          content: WebDashboard(setLocale: setLocale),
        ),
      ),
    );
  }
}

Future<void> _appMain(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  /*
  // Catch Flutter framework errors (widget build errors, etc.) and send to Sentry.
  if (!kDebugMode) {
    ...
  }
  */

  if (Platform.isMacOS) {
    launchAtStartup.setup(
      appName: "Scolect",
      appPath: Platform.resolvedExecutable,
    );
  }

  final bool wasSystemLaunchedWindows = args.contains('--auto-launched');
  bool wasSystemLaunchedMacOS = false;

  // Only exit if the listener on the IPC port is actually Scolect (it acks);
  // an unrelated program on that port must not stop the app from starting.
  final bool existingInstanceFound =
      await SingleInstanceIPC.notifyExistingInstance();
  if (existingInstanceFound) {
    debugPrint('✅ Sent SHOW to existing instance, exiting');
    exit(0);
  }

  await SingleInstanceIPC.startServer();
  // The catalog doesn't depend on settings, so load it while settings init.
  final catalogLoad =
      _guardedStep('categoryCatalog', () => CategoryCatalog.load());
  await _guardedStep('settings', () => SettingsManager().init());
  // From here on, loosening a protected setting needs the guardian PIN.
  SettingsManager().activateGuardianGate();
  GuardianService.instance.start();
  await catalogLoad;

  if (Platform.isMacOS) {
    if (isDevProfile) {
      await _guardedStep(
          'launchAtStartup', () => launchAtStartup.disable());
      debugPrint('🧪 Development profile — launch at startup disabled');
    } else {
      final bool shouldLaunchAtStartup =
          await SettingsManager().getSetting("launchAtStartup") ?? false;
      await _guardedStep(
          'launchAtStartup',
          () async {
            if (shouldLaunchAtStartup) {
              await launchAtStartup.enable();
            } else {
              await launchAtStartup.disable();
            }
          });
    }
  }

  final bool isBrowserExtensionEnabled =
      await SettingsManager().getSetting("browserExtensionEnabled") ?? false;
  if (isBrowserExtensionEnabled) {
    final int browserServerPort =
        await SettingsManager().getSetting("browserServerPort") ??
            BrowserExtensionServer.defaultPort;
    await _guardedStep('browserServer',
        () => BrowserExtensionServer.startServer(port: browserServerPort));
  }

  final bool isMinimizeAtLaunch =
      await SettingsManager().getSetting("launchAsMinimized") ?? false;
  await _guardedStep(
      'notifications', () => NotificationController().initialize());
  await _guardedStep('windowManager', () => windowManager.ensureInitialized());
  // Taskbar thumbnail X, Alt+F4 and the system menu send WM_CLOSE, bypassing
  // the in-app close button. Intercept it so those hide to the tray too —
  // tracking only works while the process keeps running.
  if (Platform.isWindows) {
    await _guardedStep(
        'preventClose', () => windowManager.setPreventClose(true));
  }

  final String savedTheme =
      SettingsManager().getSetting("theme.selected") ?? "System";
  String? savedLocale = SettingsManager().getSetting("language.selected");

  if (savedLocale == null) {
    savedLocale = _detectSystemLocale();
    if (savedLocale != null) {
      SettingsManager().updateSetting("language.selected", savedLocale);
    } else {
      savedLocale = LanguageOptions.defaultLanguage;
    }
  }

  final AdaptiveThemeMode initialTheme;
  switch (savedTheme) {
    case "Dark":
      initialTheme = AdaptiveThemeMode.dark;
      break;
    case "Light":
      initialTheme = AdaptiveThemeMode.light;
      break;
    default:
      initialTheme = AdaptiveThemeMode.system;
  }

  final tracker = BackgroundAppTracker();
  await _guardedStep(
      'tracking', () => tracker.initializeTracking(locale: savedLocale));

  // After tracking: the MCP server reads from the data store it initializes.
  if (mcpServerBuild) {
    await _guardedStep('mcpServer', () => McpServer.instance.startIfEnabled());
  }

  if (autoUpdates) {
    final version = SettingsManager().versionInfo['version'] ?? '0.0.0';
    unawaited(UpdateService().initialize(version));

    final feedURL = Platform.isMacOS ? _macFeedURL : _winFeedURL;
    await _guardedStep('autoUpdater', () async {
      await autoUpdater.setFeedURL(feedURL);
      await autoUpdater.setScheduledCheckInterval(0);
    });
    debugPrint('✅ auto_updater initialized: $feedURL');
  } else {
    debugPrint('ℹ️  Store build — update logic disabled');
  }

  runApp(MyApp(
    initialTheme: initialTheme,
    savedLocale: savedLocale,
    showOnboarding: !SettingsManager().onboardingCompleted,
  ));

  doWhenWindowReady(() async {
    final win = appWindow;
    // Fit the window to the screen: on small/high-DPI displays (e.g. a 1080p
    // laptop at 150% scaling is only ~1280x720 logical) a fixed 1280x800 window
    // is taller than the work area and gets cut off.
    var initialSize = const Size(1280, 800);
    var minSize = const Size(900, 600);
    final display = PlatformDispatcher.instance.displays.isNotEmpty
        ? PlatformDispatcher.instance.displays.first
        : null;
    if (display != null && display.devicePixelRatio > 0) {
      final screen = display.size / display.devicePixelRatio;
      if (screen.width > 0 && screen.height > 0) {
        // Leave room for the taskbar/dock and window chrome.
        final maxW = screen.width - 40;
        final maxH = screen.height - 90;
        initialSize = Size(
          initialSize.width.clamp(0.0, maxW).toDouble(),
          initialSize.height.clamp(0.0, maxH).toDouble(),
        );
        minSize = Size(
          minSize.width.clamp(0.0, initialSize.width).toDouble(),
          minSize.height.clamp(0.0, initialSize.height).toDouble(),
        );
      }
    }
    win.minSize = minSize;
    win.size = initialSize;
    win.alignment = Alignment.center;
    win.title = 'Scolect - Track Screen Time & App Usage';

    if (Platform.isMacOS) {
      wasSystemLaunchedMacOS = await MacOSLaunchService.wasLaunchedAtLogin();
    }

    final bool wasSystemLaunched =
        wasSystemLaunchedWindows || wasSystemLaunchedMacOS;

    if (wasSystemLaunched || isMinimizeAtLaunch) {
      debugPrint('🔽 Starting hidden');
      // win.hide() keeps bitsdojo's internal state consistent.
      // MacOSWindow.hide() additionally switches activation policy to remove from Dock.
      win.hide();
      if (Platform.isMacOS) await MacOSWindow.hide();
      navigationState.stopPeriodicRefresh();
    } else {
      debugPrint('🔼 Starting visible');
      if (Platform.isMacOS) {
        // win.show() tells bitsdojo the window can be shown (clears BDW_HIDE_ON_STARTUP).
        // Then after a brief delay, MacOSWindow.show() sets activation policy and
        // brings the window to front.
        win.show();
        await Future.delayed(const Duration(milliseconds: 150));
        await MacOSWindow.show();
      } else {
        win.show();
      }
      navigationState.startPeriodicRefresh(refreshImmediately: true);
    }
  });
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

String? _detectSystemLocale() {
  try {
    final String systemLocale = Platform.localeName;
    final String languageCode = systemLocale.split('_').first.toLowerCase();
    final bool isSupported =
        LanguageOptions.available.any((lang) => lang['code'] == languageCode);
    return isSupported ? languageCode : null;
  } catch (e) {
    return null;
  }
}

// Shared hide helper used by window buttons and tray
void _hideApp() {
  Platform.isMacOS ? MacOSWindow.hide() : appWindow.hide();
  navigationState.stopPeriodicRefresh();
}

// ============================================================================
// THEME DATA
// ============================================================================

FluentThemeData buildLightTheme(CustomThemeData themeData) {
  return FluentThemeData(
    brightness: Brightness.light,
    accentColor: AccentColor.swatch({
      'normal': themeData.primaryAccent,
      'dark': themeData.secondaryAccent,
      'darker': themeData.primaryAccent.withValues(alpha: 0.8),
      'darkest': themeData.primaryAccent.withValues(alpha: 0.6),
    }),
    scaffoldBackgroundColor: themeData.lightBackground,
    cardColor: themeData.lightSurface,
    micaBackgroundColor: themeData.lightSurface,
    inactiveBackgroundColor: themeData.lightBorder,
    typography: Typography.raw(
      caption: TextStyle(
          fontSize: 12,
          color: themeData.lightTextSecondary,
          fontWeight: FontWeight.normal),
      body: TextStyle(
          fontSize: 14,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.normal),
      bodyLarge: TextStyle(
          fontSize: 16,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.normal),
      bodyStrong: TextStyle(
          fontSize: 14,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.w600),
      subtitle: TextStyle(
          fontSize: 20,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.w600),
      title: TextStyle(
          fontSize: 28,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.w600),
      titleLarge: TextStyle(
          fontSize: 40,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.w600),
      display: TextStyle(
          fontSize: 68,
          color: themeData.lightTextPrimary,
          fontWeight: FontWeight.w600),
    ),
  );
}

FluentThemeData buildDarkTheme(CustomThemeData themeData) {
  return FluentThemeData(
    brightness: Brightness.dark,
    accentColor: AccentColor.swatch({
      'normal': themeData.primaryAccent,
      'dark': themeData.secondaryAccent,
      'darker': themeData.primaryAccent.withValues(alpha: 0.8),
      'darkest': themeData.primaryAccent.withValues(alpha: 0.6),
    }),
    scaffoldBackgroundColor: themeData.darkBackground,
    cardColor: themeData.darkSurface,
    micaBackgroundColor: themeData.darkSurfaceSecondary,
    inactiveBackgroundColor: themeData.darkBorder,
    // Fluent's default dark card stroke is black @10%, invisible on dark
    // surfaces. Match the Settings card border so all cards read the same.
    resources: ResourceDictionary.dark(
      cardStrokeColorDefault: themeData.darkBorder.withValues(alpha: 0.6),
    ),
    typography: Typography.raw(
      caption: TextStyle(
          fontSize: 12,
          color: themeData.darkTextSecondary,
          fontWeight: FontWeight.normal),
      body: TextStyle(
          fontSize: 14,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.normal),
      bodyLarge: TextStyle(
          fontSize: 16,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.normal),
      bodyStrong: TextStyle(
          fontSize: 14,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.w600),
      subtitle: TextStyle(
          fontSize: 20,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.w600),
      title: TextStyle(
          fontSize: 28,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.w600),
      titleLarge: TextStyle(
          fontSize: 40,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.w600),
      display: TextStyle(
          fontSize: 68,
          color: themeData.darkTextPrimary,
          fontWeight: FontWeight.w600),
    ),
  );
}

// ============================================================================
// MY APP
// ============================================================================

class MyApp extends StatefulWidget {
  final AdaptiveThemeMode initialTheme;
  final String? savedLocale;
  final bool showOnboarding;

  const MyApp({
    super.key,
    this.initialTheme = AdaptiveThemeMode.system,
    this.savedLocale,
    this.showOnboarding = false,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp>
    with WidgetsBindingObserver, WindowListener {
  // Cached so SettingsManager is not called on every build
  final String appVersion = "v${SettingsManager().versionInfo["version"]}";
  final AppDataStore _dataStore = AppDataStore();
  Locale? _locale;

  bool _trayShowingUpdateIcon = false;

  void changeIndex(int value) {
    navigationState.changeIndex(value);
  }

  void setLocale(Locale locale) async {
    setState(() => _locale = locale);
    SettingsManager().updateSetting("language.selected", locale.languageCode);
    await BackgroundAppTracker().updateLocale(locale.languageCode);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateTrayMenu());
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initDataStore();
    _initTray();
    if (Platform.isWindows) windowManager.addListener(this);
    if (widget.savedLocale != null) _locale = Locale(widget.savedLocale!);

    // An assistant asked to change something: bring the window forward so the
    // approval dialog is seen even when the app sits in the tray.
    if (mcpServerBuild) McpApprovals.instance.onRequest = _showApp;
    AiNavigator.goTo = (i) => navigationState.changeIndex(i);
    AiChatController.instance.onApprovalNeeded = () {
      // A change the assistant wants to make: bring the chat forward.
      if (navigationState.selectedIndex != kAiChatIndex &&
          navigationState.selectedIndex != kAiSettingsIndex) {
        AiNavigator.previousIndex = navigationState.selectedIndex;
        navigationState.changeIndex(kAiChatIndex);
      }
      _showApp();
    };

    if (autoUpdates) {
      UpdateService().addListener(_onUpdateStatusChanged);
    }

    GuardianService.instance.denialTick.addListener(_onGuardianDenied);
    GuardianRequests.instance.addListener(_onGuardianRequest);
  }

  DateTime _lastGuardianPrompt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _guardianPromptOpen = false;

  /// A change to a locked setting was refused: offer the PIN prompt so the
  /// guardian can unlock and retry. Skipped when the window is not in use
  /// (background syncs can be refused too) and rate-limited.
  Future<void> _onGuardianDenied() async {
    if (_guardianPromptOpen || !mounted) return;
    if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
      return;
    }
    if (DateTime.now().difference(_lastGuardianPrompt) <
        const Duration(seconds: 15)) {
      return;
    }
    final ctx = navigatorKey.currentContext;
    if (ctx == null) return;
    _guardianPromptOpen = true;
    try {
      final wasLocked = !GuardianService.instance.isUnlocked;
      final ok = await GuardianPinDialog.ensureUnlocked(ctx);
      // The refused change is not replayed; say so, or it looks like it hung.
      // displayInfoBar needs a context *inside* the navigator's overlay.
      final after = navigatorKey.currentState?.overlay?.context;
      if (ok && wasLocked && after != null && after.mounted) {
        final l10n = AppLocalizations.of(after);
        if (l10n != null) {
          await displayInfoBar(after, builder: (c, close) {
            return InfoBar(
              title: Text(l10n.guardianUnlockedRetry(
                  GuardianService.instance.sessionMinutes)),
              severity: InfoBarSeverity.info,
              onClose: close,
            );
          });
        }
      }
    } catch (e) {
      debugPrint('⚠️ Guardian prompt failed: $e');
    } finally {
      _guardianPromptOpen = false;
      _lastGuardianPrompt = DateTime.now();
    }
  }

  int _seenGuardianRequests = 0;

  /// Brings the window forward only when a *new* request arrives, not on every
  /// change to the queue (approving or denying also notifies).
  void _onGuardianRequest() {
    final count = GuardianRequests.instance.pending.length;
    final isNew = count > _seenGuardianRequests;
    _seenGuardianRequests = count;
    if (!mounted || count == 0 || !isNew) return;
    _showApp();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = navigatorKey.currentContext;
      if (mounted && ctx != null) GuardianRequestsDialog.showPending(ctx);
    });
  }

  void _onUpdateStatusChanged() {
    final hasUpdate = UpdateService().hasUpdate;

    if (hasUpdate && !_trayShowingUpdateIcon) {
      _trayShowingUpdateIcon = true;
      _setTrayIcon(update: true);
      _updateTrayMenu();
      debugPrint('🔔 Tray icon switched to update badge');
    } else if (!hasUpdate && _trayShowingUpdateIcon) {
      _trayShowingUpdateIcon = false;
      _setTrayIcon(update: false);
      _updateTrayMenu();
      debugPrint('✅ Tray icon restored to normal');
    }
  }

  Future<void> _setTrayIcon({required bool update}) async {
    try {
      await DesktopTray.instance
          .setIcon(update ? _trayIconUpdate : _trayIconNormal);
    } catch (e) {
      debugPrint('⚠️  Could not set tray icon: $e');
    }
  }

  Future<void> _initDataStore() async {
    await _dataStore.init();
    // Folder sync needs the store, so it starts here rather than earlier.
    if (!kIsWeb) unawaited(DeviceSync.instance.start());
  }

  Future<void> _initTray() async {
    await DesktopTray.instance.init(
      icon: _trayIconNormal,
      tooltip: "Scolect",
      onOpenApp: _showApp,
      onMenu: _onTrayMenu,
    );
    await _updateTrayMenu();
  }

  Future<void> _updateTrayMenu() async {
    final context = navigatorKey.currentContext;
    if (context == null) {
      // Not built yet at startup: without a retry the icon has no menu.
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateTrayMenu());
      WidgetsBinding.instance.ensureVisualUpdate();
      return;
    }
    final l10n = AppLocalizations.of(context)!;
    final hasUpdate = autoUpdates && UpdateService().hasUpdate;
    final updateInfo = autoUpdates ? UpdateService().availableUpdate : null;

    await DesktopTray.instance.setMenu([
      TrayEntry('show_window', l10n.trayShowWindow),
      const TrayEntry.separator(),
      if (hasUpdate) ...[
        TrayEntry('do_update',
            '🆕 ${l10n.trayUpdateTo(updateInfo?.tagName ?? '')}'.trim()),
        const TrayEntry.separator(),
      ],
      TrayEntry('nav_reports', l10n.navReports),
      TrayEntry('nav_alerts', l10n.navAlertsLimits),
      TrayEntry('nav_apps', l10n.navApplications),
      const TrayEntry.separator(),
      TrayEntry('version', l10n.trayVersion(appVersion), disabled: true),
      const TrayEntry.separator(),
      TrayEntry('exit', l10n.trayExit),
    ]);
  }

  Future<void> _showApp() async {
    await DesktopTray.instance.promoteIfOpen();
    if (Platform.isMacOS) {
      MacOSWindow.show();
    } else {
      appWindow.show();
      appWindow.restore();
      windowManager.show();
      windowManager.focus();
    }
    navigationState.startPeriodicRefresh(refreshImmediately: true);
  }

  /// Quitting stops limits and blocking, so on a managed device it needs the
  /// guardian PIN.
  Future<void> _confirmExit() async {
    if (!GuardianService.instance.isManaged) {
      _exitApp();
      return;
    }
    if (_confirmingExit) return;
    _confirmingExit = true;
    try {
      await _confirmExitManaged();
    } finally {
      _confirmingExit = false;
    }
  }

  bool _confirmingExit = false;

  Future<void> _confirmExitManaged() async {
    _showApp();
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final ctx = navigatorKey.currentContext;
    if (ctx == null || !ctx.mounted) return;
    final l10n = AppLocalizations.of(ctx)!;
    final ok = await GuardianPinDialog.ensureUnlocked(ctx,
        reason: l10n.guardianExitDescription);
    if (ok) {
      GuardianService.instance.logTamper('quit', '');
      _exitApp();
    }
  }

  void _exitApp() {
    navigationState.stopPeriodicRefresh();
    if (Platform.isMacOS) {
      MacOSWindow.exit();
    } else {
      // destroy() bypasses setPreventClose, unlike appWindow.close().
      windowManager.destroy();
    }
  }

  @override
  void onWindowClose() {
    if (!Platform.isWindows) return;
    if (DesktopTray.instance.isPopupOpen) {
      DesktopTray.instance.hidePopup();
    } else {
      _hideApp();
    }
  }

  void _openSection(int index) {
    changeIndex(index);
    _showApp();
  }

  // KEY-based dispatch — robust across locale changes
  Future<void> _onTrayMenu(String key) async {
    switch (key) {
      case 'show_window':
        _showApp();
        break;
      case 'do_update':
        await _showApp();
        await autoUpdater.checkForUpdates();
        break;
      case 'exit':
        _confirmExit();
        break;
      case 'nav_reports':
        _openSection(3);
        break;
      case 'nav_alerts':
        _openSection(2);
        break;
      case 'nav_apps':
        _openSection(1);
        break;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _dataStore.handleAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.resumed:
        navigationState.startPeriodicRefresh(refreshImmediately: true);
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        navigationState.stopPeriodicRefresh();
        break;
    }
  }

  @override
  void dispose() {
    if (autoUpdates) UpdateService().removeListener(_onUpdateStatusChanged);
    GuardianService.instance.denialTick.removeListener(_onGuardianDenied);
    GuardianRequests.instance.removeListener(_onGuardianRequest);
    WidgetsBinding.instance.removeObserver(this);
    BackgroundAppTracker().dispose();
    SingleInstanceIPC.dispose();
    BrowserExtensionServer.dispose();
    _dataStore.dispose().then((_) => Hive.close());
    DesktopTray.instance.dispose();
    if (Platform.isWindows) windowManager.removeListener(this);
    SoundManager.dispose();
    navigationState.stopPeriodicRefresh();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeCustomizationProvider()),
        ChangeNotifierProvider.value(value: navigationState),
        if (autoUpdates) ChangeNotifierProvider.value(value: UpdateService()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider.value(value: BrowserSourceFilterProvider()),
      ],
      child: _AppWithTheme(
        initialTheme: widget.initialTheme,
        locale: _locale,
        setLocale: setLocale,
        showOnboarding: widget.showOnboarding,
      ),
    );
  }
}

// ============================================================================
// APP WITH THEME
// ============================================================================

class _AppWithTheme extends StatelessWidget {
  final AdaptiveThemeMode initialTheme;
  final Locale? locale;
  final Function(Locale) setLocale;
  final bool showOnboarding;

  const _AppWithTheme({
    required this.initialTheme,
    required this.locale,
    required this.setLocale,
    this.showOnboarding = false,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeCustomizationProvider>();
    final customTheme = themeProvider.currentTheme;
    final themeMode = themeProvider.adaptiveThemeMode;
    // Object.hash gives a stable int rather than a string allocation each build
    final themeKey = Object.hash(customTheme.id, themeProvider.themeMode);
    // The flag passed from main() is only the value at launch. A theme change
    // rebuilds FluentApp and would re-show onboarding after it finished, so
    // re-check the persisted state.
    final showOnboarding =
        this.showOnboarding && !SettingsManager().onboardingCompleted;

    return FluentAdaptiveTheme(
      key: ValueKey(themeKey),
      light: buildLightTheme(customTheme),
      dark: buildDarkTheme(customTheme),
      initial: themeMode,
      builder: (theme, darkTheme) => FluentApp(
        title: 'Scolect',
        scrollBehavior: const NestedScrollBehavior(),
        theme: theme,
        darkTheme: darkTheme,
        navigatorKey: navigatorKey,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        debugShowCheckedModeBanner: false,
        // navigatorObservers: [SentryNavigatorObserver()],
        builder: (context, child) => DesktopTray.instance.wrap(
          child: child!,
          panel: (_) => TrayPanel(
              menu: DesktopTray.instance.entries,
              onSelect: DesktopTray.instance.select,
              onOpen: (index) async {
            if (index != null) navigationState.changeIndex(index);
            await DesktopTray.instance.promoteIfOpen();
            if (Platform.isMacOS) {
              await MacOSWindow.show();
            } else {
              await windowManager.show();
              await windowManager.focus();
            }
            navigationState.startPeriodicRefresh(refreshImmediately: true);
          }),
        ),
        home: showOnboarding
            ? OnboardingScreen(setLocale: setLocale)
            : HomePage(setLocale: setLocale),
      ),
    );
  }
}

// ============================================================================
// HOME PAGE WITH CUSTOM COLLAPSIBLE SIDEBAR
// ============================================================================

class HomePage extends StatefulWidget {
  final Function(Locale) setLocale;

  const HomePage({
    super.key,
    required this.setLocale,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  bool _isSidebarExpanded = true;
  late AnimationController _sidebarAnimController;
  late Animation<double> _sidebarAnimation;

  @override
  void initState() {
    super.initState();
    _sidebarAnimController = AnimationController(
      vsync: this,
      duration: AppDesign.animMedium,
    );
    _sidebarAnimation = CurvedAnimation(
      parent: _sidebarAnimController,
      curve: Curves.easeInOutCubic,
    );
    _sidebarAnimController.value = 1.0;

    if (autoUpdates) {
      UpdateService().addListener(_maybePromptForUpdate);
      WidgetsBinding.instance
          .addPostFrameCallback((_) => _maybePromptForUpdate());
    }
    if (mcpServerBuild) McpApprovals.instance.addListener(_onMcpApproval);
  }

  void _onMcpApproval() {
    if (!mounted || McpApprovals.instance.pending.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) McpApprovalDialog.showPending(context);
    });
  }

  // The check may finish after the first frame, so this runs on every update
  // status change; the dialog itself only shows once per launch.
  void _maybePromptForUpdate() {
    if (!mounted || !UpdateService().hasUpdate) return;
    UpdatePromptDialog.showIfNeeded(context);
  }

  @override
  void dispose() {
    if (autoUpdates) UpdateService().removeListener(_maybePromptForUpdate);
    if (mcpServerBuild) McpApprovals.instance.removeListener(_onMcpApproval);
    _sidebarAnimController.dispose();
    super.dispose();
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarExpanded = !_isSidebarExpanded;
      if (_isSidebarExpanded) {
        _sidebarAnimController.forward();
      } else {
        _sidebarAnimController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = FluentTheme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    // context.select prevents HomePage from rebuilding for changes that don't
    // affect the sidebar or title bar (e.g. navigationParams updates)
    final selectedIndex =
        context.select<NavigationState, int>((s) => s.selectedIndex);

    final themeProvider = context.watch<ThemeCustomizationProvider>();
    final customTheme = themeProvider.currentTheme;

    return Column(
      children: [
        EnhancedTitleBar(
          onToggleSidebar: _toggleSidebar,
          isSidebarExpanded: _isSidebarExpanded,
          customTheme: customTheme,
        ),
        const _DataStoreWarningBanner(),
        Expanded(
          child: Row(
            children: [
              // Wrap sidebar in RepaintBoundary so animation repaints are
              // isolated from the content area
              RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _sidebarAnimation,
                  builder: (context, child) {
                    final expandProgress = _sidebarAnimation.value;
                    final width = lerpDouble(
                      AppDesign.sidebarCollapsedWidth,
                      AppDesign.sidebarExpandedWidth,
                      expandProgress,
                    )!;

                    return SizedBox(
                      width: width,
                      child: CustomSidebar(
                        width: width,
                        isExpanded: _isSidebarExpanded,
                        expandProgress: expandProgress,
                        selectedIndex: selectedIndex,
                        onItemSelected: navigationState.changeIndex,
                        isDark: isDark,
                        l10n: l10n,
                        customTheme: customTheme,
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                child: _ContentArea(
                  selectedIndex: selectedIndex,
                  setLocale: widget.setLocale,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// DATA STORE WARNING BANNER
// ============================================================================

/// Shown when the local database failed to open, so the user isn't left with
/// an empty UI and no explanation. Checked after a short delay because the
/// store initialises asynchronously after the first frame.
class _DataStoreWarningBanner extends StatefulWidget {
  const _DataStoreWarningBanner();

  @override
  State<_DataStoreWarningBanner> createState() =>
      _DataStoreWarningBannerState();
}

class _DataStoreWarningBannerState extends State<_DataStoreWarningBanner> {
  bool _checked = false;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) setState(() => _checked = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final store = AppDataStore();
    if (!_checked || _dismissed || store.isInitialized) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(AppDesign.spacingSm),
      child: InfoBar(
        title: Text(l10n.startupDataStoreWarningTitle),
        content: Text(l10n.startupDataStoreWarningBody(_startupLogPath)),
        severity: InfoBarSeverity.warning,
        onClose: () => setState(() => _dismissed = true),
      ),
    );
  }
}

// ============================================================================
// ANIMATED BUILDER HELPER
// ============================================================================

class AnimatedBuilder extends AnimatedWidget {
  final Widget Function(BuildContext context, Widget? child) builder;
  final Widget? child;

  const AnimatedBuilder({
    super.key,
    required Animation<double> animation,
    required this.builder,
    this.child,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) => builder(context, child);
}

// ============================================================================
// CUSTOM SIDEBAR
// ============================================================================

class CustomSidebar extends StatelessWidget {
  final double width;
  final bool isExpanded;
  final double expandProgress;
  final int selectedIndex;
  final Function(int) onItemSelected;
  final bool isDark;
  final AppLocalizations l10n;
  final CustomThemeData customTheme;

  const CustomSidebar({
    super.key,
    required this.width,
    required this.isExpanded,
    required this.expandProgress,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.isDark,
    required this.l10n,
    required this.customTheme,
  });

  // Static builder so a new List isn't allocated each frame during animation
  static List<_NavItemData> _buildNavItems(AppLocalizations l10n) {
    return [
      _NavItemData(icon: FluentIcons.home, label: l10n.navOverview, index: 0),
      _NavItemData(
          icon: FluentIcons.app_icon_default_list,
          label: l10n.navApplications,
          index: 1),
      _NavItemData(
          icon: FluentIcons.alert_settings,
          label: l10n.navAlertsLimits,
          index: 2),
      _NavItemData(
          icon: FluentIcons.analytics_report, label: l10n.navReports, index: 3),
      _NavItemData(
          icon: FluentIcons.red_eye, label: l10n.navFocusMode, index: 4),
      _NavItemData(icon: FluentIcons.globe, label: l10n.navBrowser, index: 5),
      _NavItemData.separator(),
      _NavItemData(
          icon: FluentIcons.settings, label: l10n.navSettings, index: 6),
      _NavItemData(icon: FluentIcons.chat_bot, label: l10n.navHelp, index: 7),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final navItems = _buildNavItems(l10n);
    final isCompact = expandProgress < 0.5;

    return ClipRect(
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: isDark
              ? customTheme.darkSurfaceSecondary
              : customTheme.lightSurface,
          border: Border(
            right: BorderSide(
              color: isDark ? customTheme.darkBorder : customTheme.lightBorder,
              width: 1,
            ),
          ),
        ),
        child: Column(
          children: [
            _SidebarHeader(
              expandProgress: expandProgress,
              isDark: isDark,
              l10n: l10n,
              isCompact: isCompact,
            ),
            SizedBox(
                height: isCompact ? AppDesign.spacingXs : AppDesign.spacingSm),
            Expanded(
              child: ClipRect(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal:
                        isCompact ? AppDesign.spacingXs : AppDesign.spacingMd,
                    vertical: AppDesign.spacingSm,
                  ),
                  itemCount: navItems.length,
                  itemBuilder: (context, index) {
                    final item = navItems[index];

                    if (item.isSeparator) {
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: isCompact
                              ? AppDesign.spacingSm
                              : AppDesign.spacingMd,
                          horizontal: isCompact ? AppDesign.spacingSm : 0,
                        ),
                        child: Divider(
                          style: DividerThemeData(
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppDesign.darkBorder
                                  : AppDesign.lightBorder,
                            ),
                          ),
                        ),
                      );
                    }

                    return _SidebarItem(
                      icon: item.icon!,
                      label: item.label!,
                      isSelected: selectedIndex == item.index,
                      expandProgress: expandProgress,
                      isDark: isDark,
                      isCompact: isCompact,
                      onTap: () => onItemSelected(item.index!),
                    );
                  },
                ),
              ),
            ),
            _SidebarFooter(
              expandProgress: expandProgress,
              isDark: isDark,
              isCompact: isCompact,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NAV ITEM DATA
// ============================================================================

class _NavItemData {
  final IconData? icon;
  final String? label;
  final int? index;
  final bool isSeparator;

  const _NavItemData({
    required this.icon,
    required this.label,
    required this.index,
  }) : isSeparator = false;

  const _NavItemData.separator()
      : icon = null,
        label = null,
        index = null,
        isSeparator = true;
}

// ============================================================================
// SIDEBAR HEADER
// ============================================================================

class _SidebarHeader extends StatelessWidget {
  final double expandProgress;
  final bool isDark;
  final AppLocalizations l10n;
  final bool isCompact;

  const _SidebarHeader({
    required this.expandProgress,
    required this.isDark,
    required this.l10n,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    final design = AppDesign.of(context);
    final padding = isCompact ? AppDesign.spacingSm : AppDesign.spacingLg;
    final margin = isCompact ? AppDesign.spacingXs : AppDesign.spacingMd;

    return ClipRect(
      child: Container(
        margin: EdgeInsets.all(margin),
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          gradient: design.subtleGradient(isDark),
          borderRadius: BorderRadius.circular(AppDesign.radiusLg),
          border: Border.all(
            color: design.primaryAccent.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppDesign.spacingSm),
              decoration: BoxDecoration(
                gradient: design.primaryGradient,
                borderRadius: BorderRadius.circular(AppDesign.radiusMd),
                boxShadow: [
                  BoxShadow(
                    color: design.primaryAccent.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/icons/tray_icon_mac.png',
                width: 20,
                height: 20,
              ),
            ),
            if (expandProgress > 0.6) ...[
              const SizedBox(width: AppDesign.spacingMd),
              Flexible(
                child: Opacity(
                  opacity: ((expandProgress - 0.6) / 0.4).clamp(0.0, 1.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.appName,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? design.darkTextPrimary
                              : design.lightTextPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.sidebarSubtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? design.darkTextSecondary
                              : design.lightTextSecondary,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SIDEBAR ITEM
// ============================================================================

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final double expandProgress;
  final bool isDark;
  final bool isCompact;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.expandProgress,
    required this.isDark,
    required this.isCompact,
    required this.onTap,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final design = AppDesign.of(context);

    Color bgColor = Colors.transparent;
    Color iconColor =
        widget.isDark ? design.darkTextSecondary : design.lightTextSecondary;
    Color textColor = iconColor;

    if (widget.isSelected) {
      bgColor =
          design.primaryAccent.withValues(alpha: widget.isDark ? 0.2 : 0.1);
      iconColor = design.primaryAccent;
      textColor = design.primaryAccent;
    } else if (_isHovering) {
      bgColor = widget.isDark
          ? Colors.white.withValues(alpha: 0.05)
          : Colors.black.withValues(alpha: 0.03);
      iconColor =
          widget.isDark ? design.darkTextPrimary : design.lightTextPrimary;
      textColor = iconColor;
    }

    final Widget itemContent = widget.isCompact
        ? _buildCompact(design, bgColor, iconColor)
        : _buildExpanded(design, bgColor, iconColor, textColor);

    // Only wrap in Tooltip when compact — avoids an extra widget layer when expanded
    final Widget tappable = GestureDetector(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: itemContent,
      ),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: widget.isCompact
          ? Tooltip(
              message: widget.label,
              style: _tooltipStyle(design),
              child: tappable,
            )
          : tappable,
    );
  }

  TooltipThemeData _tooltipStyle(AppDesign design) {
    return TooltipThemeData(
      decoration: BoxDecoration(
        color: widget.isDark ? AppDesign.darkSurface : AppDesign.lightSurface,
        borderRadius: BorderRadius.circular(AppDesign.radiusSm),
        border: Border.all(
          color: widget.isDark ? AppDesign.darkBorder : AppDesign.lightBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      textStyle: TextStyle(
        color: widget.isDark ? design.darkTextPrimary : design.lightTextPrimary,
        fontSize: 12,
      ),
    );
  }

  Widget _buildCompact(AppDesign design, Color bgColor, Color iconColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppDesign.spacingMd),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppDesign.radiusMd),
        border: widget.isSelected
            ? Border.all(
                color: design.primaryAccent.withValues(alpha: 0.3), width: 1)
            : null,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.isSelected)
            Container(
              width: 20,
              height: 3,
              margin: const EdgeInsets.only(bottom: AppDesign.spacingXs),
              decoration: BoxDecoration(
                color: design.primaryAccent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          Container(
            padding: const EdgeInsets.all(AppDesign.spacingSm),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? design.primaryAccent.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppDesign.radiusSm),
            ),
            child: Icon(widget.icon, size: 20, color: iconColor),
          ),
        ],
      ),
    );
  }

  Widget _buildExpanded(
      AppDesign design, Color bgColor, Color iconColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDesign.spacingMd,
        vertical: AppDesign.spacingMd,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppDesign.radiusMd),
        border: widget.isSelected
            ? Border.all(
                color: design.primaryAccent.withValues(alpha: 0.3), width: 1)
            : null,
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: AppDesign.animFast,
            width: 3,
            height: widget.isSelected ? 20 : 0,
            margin: const EdgeInsets.only(right: AppDesign.spacingSm),
            decoration: BoxDecoration(
              color: design.primaryAccent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppDesign.spacingXs),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? design.primaryAccent.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(AppDesign.radiusSm),
            ),
            child: Icon(widget.icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: AppDesign.spacingMd),
          Expanded(
            child: Opacity(
              opacity: widget.expandProgress.clamp(0.0, 1.0),
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight:
                      widget.isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: textColor,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ),
          if (widget.isSelected)
            Opacity(
              opacity: widget.expandProgress.clamp(0.0, 1.0),
              child: Icon(FluentIcons.chevron_right,
                  size: 12, color: design.primaryAccent),
            ),
        ],
      ),
    );
  }
}

// ============================================================================
// SIDEBAR FOOTER
// ============================================================================

class _SidebarFooter extends StatelessWidget {
  final double expandProgress;
  final bool isDark;
  final bool isCompact;

  const _SidebarFooter({
    required this.expandProgress,
    required this.isDark,
    required this.isCompact,
  });

  // Cached so SettingsManager isn't called on each repaint
  static final String _version = "v${SettingsManager().versionInfo["version"]}";

  @override
  Widget build(BuildContext context) {
    final design = AppDesign.of(context);

    return ClipRect(
      child: Container(
        padding: EdgeInsets.all(
            isCompact ? AppDesign.spacingSm : AppDesign.spacingMd),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: isDark ? AppDesign.darkBorder : AppDesign.lightBorder,
              width: 1,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              FluentIcons.info,
              size: 14,
              color:
                  isDark ? design.darkTextSecondary : design.lightTextSecondary,
            ),
            if (!isCompact && expandProgress > 0.6) ...[
              const SizedBox(width: AppDesign.spacingSm),
              Flexible(
                child: Opacity(
                  opacity: ((expandProgress - 0.6) / 0.4).clamp(0.0, 1.0),
                  child: Text(
                    _version,
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark
                          ? design.darkTextSecondary
                          : design.lightTextSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// CONTENT AREA
// ============================================================================

class _ContentArea extends StatelessWidget {
  final int selectedIndex;
  final Function(Locale) setLocale;

  const _ContentArea({
    required this.selectedIndex,
    required this.setLocale,
  });

  @override
  Widget build(BuildContext context) {
    // Read theme locally — avoids receiving isDark as a prop and causing
    // parent to pass it down on every brightness change
    final isDark = FluentTheme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark ? AppDesign.darkBackground : AppDesign.lightBackground,
      child: AnimatedSwitcher(
        duration: AppDesign.animMedium,
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.02, 0),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            ),
          );
        },
        child: _getPage(selectedIndex),
      ),
    );
  }

  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return const Overview(key: ValueKey('overview'));
      case 1:
        return const Applications(key: ValueKey('applications'));
      case 2:
        return const AlertsLimits(key: ValueKey('alerts'));
      case 3:
        return const Reports(key: ValueKey('reports'));
      case 4:
        return const FocusMode(key: ValueKey('focus'));
      case 5:
        return const Browser(key: ValueKey('browser'));
      case 6:
        return Settings(key: const ValueKey('settings'), setLocale: setLocale);
      case 7:
        return const Help(key: ValueKey('help'));
      case kAiChatIndex:
        return const AiChatPage(key: ValueKey('ai-chat'));
      case kAiSettingsIndex:
        return const AiSettingsPage(key: ValueKey('ai-settings'));
      default:
        assert(false, 'Unhandled nav index: $index');
        return const Overview(key: ValueKey('overview'));
    }
  }
}

// ============================================================================
// ENHANCED TITLE BAR
// ============================================================================

class EnhancedTitleBar extends StatelessWidget {
  final VoidCallback onToggleSidebar;
  final bool isSidebarExpanded;
  final CustomThemeData customTheme;

  const EnhancedTitleBar({
    super.key,
    required this.onToggleSidebar,
    required this.isSidebarExpanded,
    required this.customTheme,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = FluentTheme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final isMacOS = Platform.isMacOS;
    final isBrowserTab =
        context.select<NavigationState, bool>((s) => s.selectedIndex == 5);
    final onAiPage = context.select<NavigationState, bool>(
        (s) => s.selectedIndex == kAiChatIndex || s.selectedIndex == kAiSettingsIndex);

    return WindowTitleBarBox(
      child: Container(
        decoration: BoxDecoration(
          color: isDark
              ? customTheme.darkSurfaceSecondary
              : customTheme.lightSurface,
          border: Border(
            bottom: BorderSide(
              color: isDark ? customTheme.darkBorder : customTheme.lightBorder,
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            if (isMacOS) const EnhancedMacOSButtons(),
            if (!isMacOS) const SizedBox(width: AppDesign.spacingSm),
            _SidebarToggleButton(
              onPressed: onToggleSidebar,
              isExpanded: isSidebarExpanded,
              isDark: isDark,
            ),
            Expanded(
              child: MoveWindow(
                child: Center(
                  child: Text(
                    l10n.appWindowTitle,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? customTheme.darkTextPrimary
                          : customTheme.lightTextPrimary,
                    ),
                  ),
                ),
              ),
            ),
            if (isBrowserTab) BrowserSourceFilterDropdown(isDark: isDark),
            AiTitleButton(
              isDark: isDark,
              selected: onAiPage,
              compact: MediaQuery.sizeOf(context).width < 900,
              onPressed: () {
                if (onAiPage) {
                  navigationState.changeIndex(AiNavigator.previousIndex);
                } else {
                  AiNavigator.previousIndex = navigationState.selectedIndex;
                  navigationState.changeIndex(kAiChatIndex);
                }
              },
            ),
            PrivateModeToggleButton(isDark: isDark),
            if (isMacOS) const SizedBox(width: AppDesign.spacingSm),
            if (!isMacOS) EnhancedWindowButtons(isDark: isDark),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SIDEBAR TOGGLE BUTTON
// ============================================================================

class _SidebarToggleButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isExpanded;
  final bool isDark;

  const _SidebarToggleButton({
    required this.onPressed,
    required this.isExpanded,
    required this.isDark,
  });

  @override
  State<_SidebarToggleButton> createState() => _SidebarToggleButtonState();
}

class _SidebarToggleButtonState extends State<_SidebarToggleButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final design = AppDesign.of(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: AppDesign.animFast,
          margin: const EdgeInsets.symmetric(horizontal: AppDesign.spacingSm),
          padding: const EdgeInsets.all(AppDesign.spacingSm),
          decoration: BoxDecoration(
            color: _isHovering
                ? (widget.isDark
                    ? Colors.white.withValues(alpha: 0.1)
                    : Colors.black.withValues(alpha: 0.05))
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppDesign.radiusSm),
          ),
          child: AnimatedRotation(
            turns: widget.isExpanded ? 0 : 0.5,
            duration: AppDesign.animMedium,
            child: Icon(
              FluentIcons.collapse_menu,
              size: 14,
              color: widget.isDark
                  ? design.darkTextSecondary
                  : design.lightTextSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// WINDOW BUTTONS (Windows)
// ============================================================================

class EnhancedWindowButtons extends StatelessWidget {
  final bool isDark;

  const EnhancedWindowButtons({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _WindowButton(
            icon: FluentIcons.chrome_minimize,
            onPressed: () => appWindow.minimize(),
            isDark: isDark),
        _WindowButton(
            icon: FluentIcons.square_shape,
            onPressed: () => appWindow.maximizeOrRestore(),
            isDark: isDark),
        _WindowButton(
            icon: FluentIcons.chrome_close,
            onPressed: _hideApp,
            isDark: isDark,
            isClose: true),
      ],
    );
  }
}

class _WindowButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final bool isDark;
  final bool isClose;

  const _WindowButton({
    required this.icon,
    required this.onPressed,
    required this.isDark,
    this.isClose = false,
  });

  @override
  State<_WindowButton> createState() => _WindowButtonState();
}

class _WindowButtonState extends State<_WindowButton> {
  bool _isHovering = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final design = AppDesign.of(context);

    Color bgColor = Colors.transparent;
    Color iconColor =
        widget.isDark ? design.darkTextSecondary : design.lightTextSecondary;

    if (_isHovering) {
      if (widget.isClose) {
        bgColor = design.errorColor;
        iconColor = Colors.white;
      } else {
        bgColor = widget.isDark
            ? Colors.white.withValues(alpha: 0.1)
            : Colors.black.withValues(alpha: 0.05);
      }
    }

    if (_isPressed) {
      bgColor = widget.isClose
          ? design.errorColor.withValues(alpha: 0.8)
          : (widget.isDark
              ? Colors.white.withValues(alpha: 0.15)
              : Colors.black.withValues(alpha: 0.1));
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() {
        _isHovering = false;
        _isPressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: AppDesign.animFast,
          width: 46,
          height: double.infinity,
          color: bgColor,
          child: Center(
            child: Icon(widget.icon, size: 10, color: iconColor),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// MACOS BUTTONS
// ============================================================================

class EnhancedMacOSButtons extends StatefulWidget {
  const EnhancedMacOSButtons({super.key});

  @override
  State<EnhancedMacOSButtons> createState() => _EnhancedMacOSButtonsState();
}

class _EnhancedMacOSButtonsState extends State<EnhancedMacOSButtons> {
  bool _isHoveringGroup = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHoveringGroup = true),
      onExit: (_) => setState(() => _isHoveringGroup = false),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _MacOSButton(
                color: const Color(0xFFFF5F57),
                icon: FluentIcons.chrome_close,
                showIcon: _isHoveringGroup,
                onPressed: _hideApp),
            const SizedBox(width: 8),
            _MacOSButton(
                color: const Color(0xFFFFBD2E),
                icon: FluentIcons.chrome_minimize,
                showIcon: _isHoveringGroup,
                onPressed: MacOSWindow.minimize),
            const SizedBox(width: 8),
            _MacOSButton(
                color: const Color(0xFF28CA41),
                icon: FluentIcons.full_screen,
                showIcon: _isHoveringGroup,
                onPressed: MacOSWindow.maximize),
          ],
        ),
      ),
    );
  }
}

class _MacOSButton extends StatefulWidget {
  final Color color;
  final IconData icon;
  final bool showIcon;
  final VoidCallback onPressed;

  const _MacOSButton({
    required this.color,
    required this.icon,
    required this.showIcon,
    required this.onPressed,
  });

  @override
  State<_MacOSButton> createState() => _MacOSButtonState();
}

class _MacOSButtonState extends State<_MacOSButton> {
  bool _isHovering = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() {
        _isHovering = false;
        _isPressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: AppDesign.animFast,
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: _isPressed
                ? widget.color.withValues(alpha: 0.7)
                : (_isHovering
                    ? widget.color.withValues(alpha: 0.9)
                    : widget.color),
            shape: BoxShape.circle,
            border: Border.all(
              color: widget.color.withValues(alpha: 0.3),
              width: 0.5,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: 0.4),
                blurRadius: _isHovering ? 4 : 2,
                offset: const Offset(0, 0.5),
              ),
            ],
          ),
          child: AnimatedOpacity(
            duration: AppDesign.animFast,
            opacity: widget.showIcon ? 1.0 : 0.0,
            child: Center(
              child: Icon(
                widget.icon,
                size: 7,
                color: Colors.black.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
