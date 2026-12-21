#!/usr/bin/env node
'use strict';

// Scolect bridge for Claude Desktop.
//
// Claude Desktop runs local MCP servers over stdio, but Scolect serves MCP
// over HTTP on this computer. This script reads JSON-RPC messages from stdin,
// forwards each one to http://127.0.0.1:<port>/mcp with the user's token, and
// writes the answers to stdout. It has no dependencies and talks only to
// 127.0.0.1.

const readline = require('node:readline');

// Tolerate a pasted "Bearer " prefix, quotes or stray whitespace/newlines.
const token = (process.env.SCOLECT_MCP_TOKEN || '')
  .trim()
  .replace(/^bearer\s+/i, '')
  .replace(/^["']|["']$/g, '')
  .trim();
const rawPort = Number(process.env.SCOLECT_MCP_PORT);
const port = Number.isInteger(rawPort) && rawPort >= 1 && rawPort <= 65535 ? rawPort : 46100;
const url = process.env.SCOLECT_MCP_URL || `http://127.0.0.1:${port}/mcp`;
const timeoutMs = 75000; // write tools wait for the user to approve

function send(message) {
  process.stdout.write(JSON.stringify(message) + '\n');
}

function rpcError(id, code, message) {
  return { jsonrpc: '2.0', id: id === undefined ? null : id, error: { code, message } };
}

let pending = 0;
let inputClosed = false;
function maybeExit() {
  if (inputClosed && pending === 0) process.exit(0);
}

async function forward(line) {
  let message;
  try {
    message = JSON.parse(line);
  } catch {
    send(rpcError(null, -32700, 'Parse error'));
    return;
  }
  const isObject = message && typeof message === 'object' && !Array.isArray(message);
  const isRequest = isObject && 'id' in message && typeof message.method === 'string';
  // Responses from the client (no method) have nothing to forward to.
  if (isObject && typeof message.method !== 'string') return;
  const id = isObject ? message.id : null;

  let res;
  try {
    res = await fetch(url, {
      method: 'POST',
      headers: {
        'content-type': 'application/json',
        accept: 'application/json',
        authorization: `Bearer ${token}`,
      },
      body: line,
      signal: AbortSignal.timeout(timeoutMs),
    });
  } catch {
    if (isRequest) {
      send(rpcError(id, -32000,
        `Cannot reach Scolect on 127.0.0.1:${port}. Open the Scolect app and turn on "Let AI assistants connect" in AI settings, MCP server.`));
    }
    return;
  }

  if (res.status === 202) return; // notification accepted

  let text;
  try {
    text = await res.text();
  } catch {
    if (isRequest) send(rpcError(id, -32000, 'The connection to Scolect was interrupted. Try again.'));
    return;
  }
  if (res.status === 503) {
    if (isRequest) {
      send(rpcError(id, -32000,
        'Assistant access is switched off in Scolect. Turn it on in AI settings, MCP server.'));
    }
    return;
  }
  if (res.status === 403) {
    if (isRequest) send(rpcError(id, -32000, 'Scolect refused this request (wrong host or origin).'));
    return;
  }
  if (res.status === 401) {
    if (isRequest) {
      send(rpcError(id, -32000,
        'Scolect rejected the token. Create a new one in Scolect (AI settings, MCP server) and update this extension.'));
    }
    return;
  }
  if (res.status === 429) {
    if (isRequest) send(rpcError(id, -32000, 'Scolect is rate limiting this connection. Try again in a moment.'));
    return;
  }

  try {
    const parsed = JSON.parse(text);
    if (parsed && parsed.jsonrpc === '2.0') {
      send(parsed);
      return;
    }
  } catch {
    // fall through
  }
  if (isRequest) {
    send(rpcError(id, -32000, `Scolect returned HTTP ${res.status}.`));
  }
}

// If the client goes away while we are writing, stop quietly.
process.stdout.on('error', () => process.exit(0));

const rl = readline.createInterface({ input: process.stdin, terminal: false });
rl.on('line', (line) => {
  if (!line.trim()) return;
  pending++;
  forward(line)
    .catch(() => {})
    .finally(() => {
      pending--;
      maybeExit();
    });
});
rl.on('close', () => {
  inputClosed = true;
  maybeExit();
});
