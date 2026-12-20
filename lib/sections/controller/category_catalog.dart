import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;

/// A category defined by `assets/data/app_categories.json`.
class CatalogCategory {
  final String name;
  final int color;
  final bool productive;

  const CatalogCategory(
      {required this.name, required this.color, required this.productive});
}

/// Data-driven app and website categorization.
///
/// Loads two JSON assets once at startup:
///  * `assets/data/app_categories.json` — desktop app names / process names /
///    bundle ids grouped by category, plus the category definitions.
///  * `assets/data/website_categories.json` — domains grouped by category.
///
/// Lookups are synchronous and return null until [load] completes or when
/// nothing matches, so callers can fall back to their own rules.
class CategoryCatalog {
  CategoryCatalog._();

  static const _appsAsset = 'assets/data/app_categories.json';
  static const _sitesAsset = 'assets/data/website_categories.json';

  /// Bump when the bundled JSON changes in a way that should re-run the
  /// one-time re-categorization of apps stored as "Uncategorized".
  static const int dataVersion = 1;

  static bool _loaded = false;
  static bool get isLoaded => _loaded;

  static final Map<String, CatalogCategory> _categories = {};
  static final Map<String, String> _appIndex = {};
  static final Set<String> _exactOnly = {};
  static final Map<String, String> _domainIndex = {};

  /// Categories in the order the asset lists them.
  static List<CatalogCategory> get categories =>
      List.unmodifiable(_categories.values);

  static CatalogCategory? category(String name) => _categories[name];

  static Future<void>? _loading;

  /// Safe to call more than once or concurrently; all callers share one load.
  static Future<void> load() => _loading ??= _load();

  static Future<void> _load() async {
    if (_loaded) return;
    try {
      // Read both assets in parallel and decode them off the UI isolate:
      // together they are ~500 KB of JSON.
      final raw = await Future.wait([
        rootBundle.loadString(_appsAsset),
        rootBundle.loadString(_sitesAsset),
      ]);
      final decoded = await Future.wait([
        compute(_decodeJsonMap, raw[0]),
        compute(_decodeJsonMap, raw[1]),
      ]);
      loadFromJson(decoded[0], decoded[1]);
    } catch (e) {
      debugPrint('⚠️ CategoryCatalog failed to load: $e');
      _loading = null; // allow a retry
    }
  }

  static Map<String, dynamic> _decodeJsonMap(String source) =>
      jsonDecode(source) as Map<String, dynamic>;

  /// Populates the catalog from already-decoded JSON (also used by tests).
  @visibleForTesting
  static void loadFromJson(
      Map<String, dynamic> apps, Map<String, dynamic> sites) {
    _categories.clear();
    _appIndex.clear();
    _exactOnly.clear();
    _domainIndex.clear();

    for (final c in (apps['categories'] as List? ?? const [])) {
      final m = c as Map<String, dynamic>;
      final name = m['name'] as String;
      _categories[name] = CatalogCategory(
        name: name,
        color: int.parse((m['color'] as String).substring(1), radix: 16) |
            0xFF000000,
        productive: m['productive'] as bool? ?? true,
      );
    }

    for (final k in (apps['exactOnly'] as List? ?? const [])) {
      _exactOnly.add(k as String);
    }

    (apps['apps'] as Map<String, dynamic>? ?? const {}).forEach((cat, names) {
      for (final n in (names as List)) {
        _appIndex.putIfAbsent(normalizeName(n as String), () => cat);
      }
    });

    sites.forEach((cat, domains) {
      for (final d in (domains as List)) {
        _domainIndex.putIfAbsent(d as String, () => cat);
      }
    });

    _loaded = true;
  }

  /// Lowercases and drops everything but letters/digits so "Google Chrome",
  /// "google-chrome" and "chrome.exe" style variants compare equal.
  @visibleForTesting
  static String normalizeName(String s) => s
      .trim()
      .toLowerCase()
      .replaceFirst(RegExp(r'\.(exe|app|msi|lnk)$'), '')
      .replaceAll(RegExp(r'[\W_]+', unicode: true), '');

  static final RegExp _wordSplit = RegExp(r'[^\p{L}\p{N}]+', unicode: true);
  static final RegExp _versionSuffix =
      RegExp(r'\s*(\(.*?\)|v?\d+(\.\d+)*|x64|x86|64-bit|32-bit)\s*$', caseSensitive: false);

  /// Category for a desktop app by display name and/or app id (bundle id, exe
  /// name or path). Null when unknown.
  static String? categoryForApp(String name, {String? appId}) {
    if (!_loaded) return null;

    final keys = <String>[];
    if (appId != null && appId.isNotEmpty) {
      keys.add(normalizeName(appId));
      final base = appId.split(RegExp(r'[\\/]')).last;
      if (base.isNotEmpty) keys.add(normalizeName(base));
    }
    if (name.isNotEmpty) {
      keys.add(normalizeName(name));
      // "Name - document title" / "Name (x64)" / "Name 2024"
      var trimmed = name;
      for (var i = 0; i < 3; i++) {
        final next = trimmed.replaceFirst(_versionSuffix, '');
        if (next == trimmed || next.isEmpty) break;
        trimmed = next;
      }
      final head = trimmed.split(RegExp(r'\s[-–—|]\s')).first;
      keys.add(normalizeName(trimmed));
      keys.add(normalizeName(head));
    }
    for (final k in keys) {
      if (k.isEmpty) continue;
      final hit = _appIndex[k];
      if (hit != null) return hit;
    }

    // Whole-word phrases inside a longer name ("Microsoft Edge Dev"),
    // longest phrase first so "Visual Studio Code" beats "Code".
    final words =
        name.split(_wordSplit).where((w) => w.isNotEmpty).toList(growable: false);
    for (var n = words.length < 4 ? words.length : 4; n >= 1; n--) {
      for (var i = 0; i + n <= words.length; i++) {
        final key = normalizeName(words.sublist(i, i + n).join());
        if (key.length < 5 || _exactOnly.contains(key)) continue;
        final hit = _appIndex[key];
        if (hit != null) return hit;
      }
    }
    return null;
  }

  /// Category for a host such as "gist.github.com", matching the most
  /// specific known suffix ("gist.github.com" → "github.com"). Null if unknown.
  static String? categoryForDomain(String host) {
    if (!_loaded) return null;
    var h = host.trim().toLowerCase();
    if (h.isEmpty) return null;
    h = h.replaceFirst(RegExp(r'^[a-z]+://'), '');
    h = h.split(RegExp(r'[/:?#]')).first;
    if (h.startsWith('www.')) h = h.substring(4);

    final labels = h.split('.');
    for (var i = 0; i < labels.length - 1; i++) {
      final hit = _domainIndex[labels.sublist(i).join('.')];
      if (hit != null) return hit;
    }
    return null;
  }

  /// Whether time in [category] counts as productive by default.
  static bool isProductive(String category) {
    final c = _categories[category];
    if (c != null) return c.productive;
    return !(category == 'Social Media' ||
        category == 'Entertainment' ||
        category == 'Gaming' ||
        category == 'Uncategorized');
  }
}
