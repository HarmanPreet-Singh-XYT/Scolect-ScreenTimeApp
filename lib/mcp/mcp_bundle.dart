import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter/services.dart' show rootBundle;

/// Builds the Claude Desktop extension (`.mcpb`, a zip with `manifest.json` at
/// its root) from the files in `assets/mcp/`. Claude Desktop talks to local
/// servers over stdio, so the extension is a small Node script that forwards
/// to Scolect's local HTTP endpoint.
class McpBundle {
  McpBundle._();

  static const String fileName = 'Scolect.mcpb';
  // Not named manifest.json as an asset: the web build copies every asset into
  // the browser extension, and a store rejects a second manifest.json.
  static const String _manifestAsset = 'assets/mcp/mcpb_manifest.json';
  static const String _scriptAsset = 'assets/mcp/server/index.js';

  static Future<List<int>> build() async {
    final manifest = await rootBundle.loadString(_manifestAsset);
    final script = await rootBundle.loadString(_scriptAsset);
    return zip({'manifest.json': manifest, 'server/index.js': script});
  }

  /// Zips text files; exposed for tests.
  static List<int> zip(Map<String, String> files) {
    final archive = Archive();
    files.forEach((path, text) {
      final bytes = utf8.encode(text);
      archive.addFile(ArchiveFile(path, bytes.length, bytes));
    });
    return ZipEncoder().encode(archive)!;
  }
}
