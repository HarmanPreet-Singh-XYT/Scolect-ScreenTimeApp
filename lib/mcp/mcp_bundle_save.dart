import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'mcp_bundle.dart';

/// Writes the Claude Desktop extension to Downloads (or Documents if there is
/// no Downloads folder) and returns the path.
Future<String> saveMcpBundle() async {
  final bytes = await McpBundle.build();
  final dir = await getDownloadsDirectory() ??
      await getApplicationDocumentsDirectory();
  final file = File('${dir.path}${Platform.pathSeparator}${McpBundle.fileName}');
  await file.writeAsBytes(bytes, flush: true);
  return file.path;
}
