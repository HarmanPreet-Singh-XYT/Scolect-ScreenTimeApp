// Run with: node --test test/mcp_bridge/
import { test } from 'node:test';
import assert from 'node:assert/strict';
import http from 'node:http';
import { spawn } from 'node:child_process';
import { once } from 'node:events';
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const here = path.dirname(fileURLToPath(import.meta.url));
const script = path.join(here, '../../assets/mcp/server/index.js');

function startMock(handler) {
  const seen = [];
  const server = http.createServer((req, res) => {
    let body = '';
    req.on('data', (c) => (body += c));
    req.on('end', () => {
      seen.push({ method: req.method, url: req.url, auth: req.headers.authorization, body });
      handler(req, res, body);
    });
  });
  return new Promise((resolve) =>
    server.listen(0, '127.0.0.1', () => resolve({ server, seen, port: server.address().port })));
}

async function run(port, token, lines) {
  const child = spawn(process.execPath, [script], {
    env: { ...process.env, SCOLECT_MCP_TOKEN: token, SCOLECT_MCP_PORT: String(port) },
    stdio: ['pipe', 'pipe', 'pipe'],
  });
  let out = '';
  child.stdout.on('data', (c) => (out += c));
  for (const l of lines) child.stdin.write(l + '\n');
  child.stdin.end();
  await once(child, 'exit');
  return out.trim().split('\n').filter(Boolean).map((l) => JSON.parse(l));
}

test('forwards requests with the bearer token and relays the answer', async () => {
  const { server, seen, port } = await startMock((req, res) => {
    res.setHeader('content-type', 'application/json');
    res.end(JSON.stringify({ jsonrpc: '2.0', id: 1, result: { ok: true } }));
  });
  const out = await run(port, 'scmcp_abc', ['{"jsonrpc":"2.0","id":1,"method":"ping"}']);
  server.close();
  assert.deepEqual(out, [{ jsonrpc: '2.0', id: 1, result: { ok: true } }]);
  assert.equal(seen[0].auth, 'Bearer scmcp_abc');
  assert.equal(seen[0].url, '/mcp');
});

test('notifications get no output', async () => {
  const { server, port } = await startMock((req, res) => { res.statusCode = 202; res.end(); });
  const out = await run(port, 't', ['{"jsonrpc":"2.0","method":"notifications/initialized"}']);
  server.close();
  assert.deepEqual(out, []);
});

test('a rejected token becomes a readable error for that request id', async () => {
  const { server, port } = await startMock((req, res) => { res.statusCode = 401; res.end('Unauthorized'); });
  const out = await run(port, 'bad', ['{"jsonrpc":"2.0","id":7,"method":"tools/list"}']);
  server.close();
  assert.equal(out[0].id, 7);
  assert.match(out[0].error.message, /token/i);
});

test('an unreachable Scolect explains what to do', async () => {
  const out = await run(1, 't', ['{"jsonrpc":"2.0","id":3,"method":"ping"}']);
  assert.equal(out[0].id, 3);
  assert.match(out[0].error.message, /Scolect/);
});

test('invalid input is a parse error and does not crash', async () => {
  const { server, port } = await startMock((req, res) => res.end('{}'));
  const out = await run(port, 't', ['not json']);
  server.close();
  assert.equal(out[0].error.code, -32700);
});

test('manifest is valid JSON with the required fields', () => {
  const m = JSON.parse(readFileSync(path.join(here, '../../assets/mcp/mcpb_manifest.json'), 'utf8'));
  for (const k of ['manifest_version', 'name', 'version', 'description', 'author', 'server']) {
    assert.ok(m[k], k);
  }
  assert.equal(m.server.entry_point, 'server/index.js');
  assert.equal(m.user_config.token.sensitive, true);
});

test('a token pasted with Bearer prefix, quotes and a newline still works', async () => {
  const seen = [];
  const server = http.createServer((req, res) => {
    seen.push(req.headers.authorization);
    res.writeHead(200, { 'content-type': 'application/json' });
    res.end(JSON.stringify({ jsonrpc: '2.0', id: 1, result: {} }));
  });
  await new Promise((r) => server.listen(0, '127.0.0.1', r));
  const port = server.address().port;
  const child = spawn(process.execPath, [script], {
    env: { ...process.env, SCOLECT_MCP_TOKEN: '  Bearer "scmcp_abc"\n', SCOLECT_MCP_PORT: String(port) },
  });
  child.stdin.write(JSON.stringify({ jsonrpc: '2.0', id: 1, method: 'ping' }) + '\n');
  child.stdin.end();
  await Promise.race([once(child, 'exit'), new Promise((r) => setTimeout(r, 5000))]);
  child.kill();
  server.close();
  assert.equal(seen[0], 'Bearer scmcp_abc');
});

test('switched-off (503) and refused (403) answers are explained, not shown as raw HTTP codes', async () => {
  for (const [status, expected] of [[503, /switched off/], [403, /refused/]]) {
    const { server, port } = await startMock((req, res) => {
      res.writeHead(status, { 'content-type': 'text/plain' });
      res.end('x');
    });
    const child = spawn(process.execPath, [script], {
      env: { ...process.env, SCOLECT_MCP_TOKEN: 't', SCOLECT_MCP_PORT: String(port) },
    });
    let out = '';
    child.stdout.on('data', (d) => (out += d));
    child.stdin.write(JSON.stringify({ jsonrpc: '2.0', id: 7, method: 'tools/list' }) + '\n');
    child.stdin.end();
    await Promise.race([once(child, 'exit'), new Promise((r) => setTimeout(r, 5000))]);
    child.kill();
    server.close();
    const reply = JSON.parse(out.trim().split('\n')[0]);
    assert.equal(reply.id, 7);
    assert.match(reply.error.message, expected);
  }
});

test('a connection that drops mid-answer still gets an error reply', async () => {
  const { server, port } = await startMock((req, res) => {
    res.writeHead(200, { 'content-type': 'application/json', 'content-length': '500' });
    res.write('{"jsonrpc"');
    setTimeout(() => res.destroy(), 50);
  });
  const child = spawn(process.execPath, [script], {
    env: { ...process.env, SCOLECT_MCP_TOKEN: 't', SCOLECT_MCP_PORT: String(port) },
  });
  let out = '';
  child.stdout.on('data', (d) => (out += d));
  child.stdin.write(JSON.stringify({ jsonrpc: '2.0', id: 9, method: 'tools/list' }) + '\n');
  child.stdin.end();
  await Promise.race([once(child, 'exit'), new Promise((r) => setTimeout(r, 5000))]);
  child.kill();
  server.close();
  const reply = JSON.parse(out.trim().split('\n')[0]);
  assert.equal(reply.id, 9);
  assert.ok(reply.error);
});
