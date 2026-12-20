import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/mcp/mcp_clients.dart';
import 'package:screentime/mcp/mcp_server.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Talks to a real McpServer on a loopback port.
void main() {
  late int port;
  late String token;
  final server = McpServer.instance;
  final http = HttpClient();

  Future<(int, String, HttpHeaders)> send({
    String method = 'POST',
    String path = '/mcp',
    Object? body,
    String? bearer,
    String? origin,
    String? host,
    String contentType = 'application/json',
    String? rawBody,
  }) async {
    final req = await http.openUrl(method, Uri.parse('http://127.0.0.1:$port$path'));
    if (host != null) {
      req.headers.set(HttpHeaders.hostHeader, host);
    }
    req.headers.set(HttpHeaders.contentTypeHeader, contentType);
    if (bearer != null) req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $bearer');
    if (origin != null) req.headers.set('origin', origin);
    final payload = rawBody ?? (body == null ? null : jsonEncode(body));
    if (payload != null) req.write(payload);
    final res = await req.close();
    final text = await res.transform(utf8.decoder).join();
    return (res.statusCode, text, res.headers);
  }

  Map<String, dynamic> rpc(String method, [Map<String, dynamic>? params]) =>
      {'jsonrpc': '2.0', 'id': 1, 'method': method, if (params != null) 'params': params};

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
    final free = await McpServer.findFreePort(from: 47200);
    port = free!;
    SettingsManager().updateSetting('mcp.enabled', true);
    SettingsManager().updateSetting('mcp.port', port);
    // These tests look at the full tool list; compact mode has its own tests.
    SettingsManager().updateSetting('mcp.compactTools', false);
    final created = (await McpClients.instance.create('Test client'))!;
    token = created.token;
    expect(await server.start(), true);
  });

  tearDownAll(() async {
    await server.stop();
    http.close(force: true);
  });

  test('valid token can initialize and list tools', () async {
    var (code, body, _) = await send(
        body: rpc('initialize', {'protocolVersion': '2025-11-25'}), bearer: token);
    expect(code, 200);
    expect(jsonDecode(body)['result']['serverInfo']['name'], 'scolect');

    (code, body, _) = await send(body: rpc('tools/list'), bearer: token);
    expect(code, 200);
    final names = (jsonDecode(body)['result']['tools'] as List).map((t) => t['name']).toList();
    expect(names, contains('get_top_apps'));
    expect(names.every((n) => !n.toString().startsWith('set_')), true);
  });

  test('notifications are accepted with an empty 202', () async {
    final (code, body, _) = await send(
        body: {'jsonrpc': '2.0', 'method': 'notifications/initialized'}, bearer: token);
    expect(code, 202);
    expect(body, isEmpty);
  });

  test('tools say Scolect is starting when the data store is not ready', () async {
    final (code, body, _) = await send(
        body: rpc('tools/call', {'name': 'get_top_apps'}), bearer: token);
    expect(code, 200);
    expect(jsonDecode(body)['result']['isError'], true);
  });

  test('missing or wrong token is 401 with a challenge', () async {
    var (code, _, headers) = await send(body: rpc('ping'));
    expect(code, 401);
    expect(headers.value('www-authenticate'), contains('Bearer'));
    (code, _, _) = await send(body: rpc('ping'), bearer: 'scmcp_nope');
    expect(code, 401);
  });

  test('a wrong Host header is rejected even with a valid token (DNS rebinding)', () async {
    final (code, _, _) = await send(
        body: rpc('ping'), bearer: token, host: 'evil.example.com:$port');
    expect(code, 403);
  });

  test('a browser Origin is rejected even with a valid token', () async {
    final (code, _, headers) = await send(
        body: rpc('ping'), bearer: token, origin: 'https://example.com');
    expect(code, 403);
    expect(headers.value('access-control-allow-origin'), isNull);
  });

  test('no CORS headers are ever sent and preflight is refused', () async {
    final (code, _, headers) = await send(method: 'OPTIONS', origin: 'https://example.com');
    expect(code, 403);
    expect(headers.value('access-control-allow-origin'), isNull);
  });

  test('only POST /mcp exists', () async {
    var (code, _, headers) = await send(method: 'GET', bearer: token);
    expect(code, 405);
    expect(headers.value('allow'), 'POST');
    (code, _, _) = await send(method: 'DELETE', bearer: token);
    expect(code, 405);
    (code, _, _) = await send(path: '/other', body: rpc('ping'), bearer: token);
    expect(code, 404);
  });

  test('token in the query string is not accepted', () async {
    final (code, _, _) = await send(path: '/mcp?token=$token', body: rpc('ping'));
    expect(code, 401);
  });

  test('wrong content type, bad JSON, batches and oversize bodies', () async {
    var (code, _, _) = await send(
        rawBody: 'x', contentType: 'text/plain', bearer: token);
    expect(code, 415);

    (code, _, _) = await send(rawBody: '{not json', bearer: token);
    expect(code, 400);

    var (c2, body, _) = await send(rawBody: '[{"jsonrpc":"2.0","id":1,"method":"ping"}]', bearer: token);
    expect(c2, 400);
    expect(jsonDecode(body)['error']['code'], -32600);

    (code, _, _) = await send(rawBody: 'a' * (70 * 1024), bearer: token);
    expect(code, 413);
  });

  test('revoked tokens stop working immediately', () async {
    final extra = (await McpClients.instance.create('Temp'))!;
    expect((await send(body: rpc('ping'), bearer: extra.token)).$1, 200);
    await McpClients.instance.revoke(extra.record.id);
    expect((await send(body: rpc('ping'), bearer: extra.token)).$1, 401);
  });

  test('requests are refused when MCP is switched off', () async {
    SettingsManager().updateSetting('mcp.enabled', false);
    final (code, _, _) = await send(body: rpc('ping'), bearer: token);
    expect(code, 503);
    SettingsManager().updateSetting('mcp.enabled', true);
  });

  test('write tools are invisible and uncallable until writes are allowed', () async {
    var (code, body, _) = await send(
        body: rpc('tools/call', {'name': 'set_app_limit', 'arguments': {'app': 'x', 'minutes': 5}}),
        bearer: token);
    expect(code, 200);
    expect(jsonDecode(body)['error']['code'], -32602);

    SettingsManager().updateSetting('mcp.allowWrites', true);
    (code, body, _) = await send(body: rpc('tools/list'), bearer: token);
    final tools = (jsonDecode(body)['result']['tools'] as List);
    final names = tools.map((t) => t['name']).toList();
    expect(names, containsAll(['set_app_limit', 'set_category', 'control_focus']));
    final write = tools.firstWhere((t) => t['name'] == 'set_app_limit');
    expect(write['annotations']['readOnlyHint'], false);

    SettingsManager().updateSetting('mcp.allowWrites', false);
    (code, body, _) = await send(body: rpc('tools/list'), bearer: token);
    expect((jsonDecode(body)['result']['tools'] as List).any((t) => t['name'] == 'set_app_limit'), false);
  });

  test('resources and prompts are served over HTTP and obey the scope', () async {
    var (code, body, _) = await send(body: rpc('initialize', {'protocolVersion': '2025-06-18'}), bearer: token);
    final caps = jsonDecode(body)['result']['capabilities'] as Map;
    expect(caps.containsKey('resources'), true);
    expect(caps.containsKey('prompts'), true);

    (code, body, _) = await send(body: rpc('resources/list'), bearer: token);
    final uris = (jsonDecode(body)['result']['resources'] as List).map((r) => r['uri']).toList();
    expect(uris, contains('scolect://limits'));

    SettingsManager().updateSetting('mcp.scope.limits', false);
    (code, body, _) = await send(body: rpc('resources/list'), bearer: token);
    expect((jsonDecode(body)['result']['resources'] as List).any((r) => r['uri'] == 'scolect://limits'), false);
    (code, body, _) = await send(body: rpc('resources/read', {'uri': 'scolect://limits'}), bearer: token);
    expect(jsonDecode(body)['error']['code'], -32602);
    SettingsManager().updateSetting('mcp.scope.limits', true);

    (code, body, _) = await send(body: rpc('prompts/list'), bearer: token);
    expect((jsonDecode(body)['result']['prompts'] as List), isNotEmpty);
    expect(code, 200);
  });

  test('starting twice at once leaves one working server', () async {
    await server.stop();
    final results = await Future.wait([server.start(), server.start(), server.setEnabled(true)]);
    expect(results, [true, true, true]);
    expect(server.isRunning, true);
    final (code, _, _) = await send(body: rpc('ping'), bearer: token);
    expect(code, 200);
  });

  test('picking a new port recovers a server that could not bind', () async {
    await server.stop();
    final blocker = await ServerSocket.bind(InternetAddress.loopbackIPv4, port);
    SettingsManager().updateSetting('mcp.enabled', true);
    expect(await server.start(), false);
    expect(server.lastBindError, isNotNull);
    await blocker.close();
    final fresh = (await McpServer.findFreePort(from: port + 1))!;
    SettingsManager().updateSetting('mcp.enabled', true);
    expect(await server.restartWithPort(fresh), true);
    expect(server.isRunning, true);
    port = fresh;
    final (code, _, _) = await send(body: rpc('ping'), bearer: token);
    expect(code, 200);
  });

  test('hostile bodies get clean errors, never a crash', () async {
    final deep = '[' * 30000 + ']' * 30000;
    var (code, body, _) = await send(rawBody: '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"get_top_apps","arguments":{"x":$deep}}}', bearer: token);
    expect(code, 200);
    expect(jsonDecode(body)['result'] ?? jsonDecode(body)['error'], isNotNull);

    (code, _, _) = await send(rawBody: '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":"nope"}', bearer: token);
    expect(code, 200);
    (code, _, _) = await send(rawBody: '\u0000\u0001 not json', bearer: token);
    expect(code, 400);
    (code, _, _) = await send(rawBody: '', bearer: token);
    expect(code, 400);
    (code, _, _) = await send(rawBody: 'null', bearer: token);
    expect(code, 200);
    (code, body, _) = await send(
        body: {'jsonrpc': '2.0', 'id': 1, 'method': 'tools/call', 'params': {'name': 'get_top_apps', 'arguments': {'range': {'a': 1}, 'limit': 'x'}}},
        bearer: token);
    expect(code, 200);
    expect(jsonDecode(body)['result']['isError'], true);
    for (final m in ['PUT', 'DELETE', 'HEAD', 'OPTIONS', 'PATCH']) {
      final (c, _, _) = await send(method: m, bearer: token);
      expect(c, anyOf(405, 400), reason: m);
    }
    final (ok, _, _) = await send(body: rpc('ping'), bearer: token);
    expect(ok, 200);
  });

  test('the Claude Desktop bridge works end to end against the real server', () async {
    final node = await Process.run('node', ['--version']).then((_) => true).catchError((_) => false);
    if (!node) {
      markTestSkipped('node is not installed');
      return;
    }
    final child = await Process.start('node', ['assets/mcp/server/index.js'],
        environment: {'SCOLECT_MCP_TOKEN': token, 'SCOLECT_MCP_PORT': '$port'});
    final lines = child.stdout.transform(utf8.decoder).transform(const LineSplitter()).asBroadcastStream();
    child.stdin.writeln(jsonEncode(rpc('initialize', {'protocolVersion': '2025-06-18'})));
    final init = jsonDecode(await lines.first.timeout(const Duration(seconds: 10)));
    expect(init['result']['serverInfo']['name'], 'scolect');
    child.stdin.writeln(jsonEncode({'jsonrpc': '2.0', 'method': 'notifications/initialized'}));
    child.stdin.writeln(jsonEncode({...rpc('tools/list'), 'id': 2}));
    final list = jsonDecode(await lines.first.timeout(const Duration(seconds: 10)));
    expect(list['id'], 2);
    expect((list['result']['tools'] as List).any((t) => t['name'] == 'get_server_info'), true);
    await child.stdin.close();
    expect(await child.exitCode.timeout(const Duration(seconds: 10)), 0);
  });

  test('wrong tokens are locked out but a valid token still works (runs last)', () async {
    for (var i = 0; i < 6; i++) {
      await send(body: rpc('ping'), bearer: 'scmcp_bad$i');
    }
    final (badCode, _, headers) = await send(body: rpc('ping'), bearer: 'scmcp_another');
    expect(badCode, 429);
    expect(headers.value('retry-after'), isNotNull);
    final (okCode, _, _) = await send(body: rpc('ping'), bearer: token);
    expect(okCode, 200);
  });
}
