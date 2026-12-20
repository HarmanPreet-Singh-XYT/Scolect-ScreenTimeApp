import 'package:flutter/foundation.dart';

/// Web build: the MCP server needs a listening socket, which a browser
/// extension cannot open, so every operation is a no-op.
class McpServer extends ChangeNotifier {
  McpServer._();
  static final McpServer instance = McpServer._();

  bool get isRunning => false;
  int get port => 0;
  String? lastBindError;
  DateTime? startedAt;
  DateTime? get autoOffAt => null;
  int requestCount = 0;

  Future<void> startIfEnabled() async {}
  Future<bool> start() async => false;
  Future<void> stop() async {}
  Future<bool> setEnabled(bool value) async => false;
  Future<bool> restartWithPort(int port) async => false;
  void rearmAutoOff() {}
  static Future<int?> findFreePort({int from = 46101, int tries = 40}) async =>
      null;
}
