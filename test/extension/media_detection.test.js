// Run with: node --test test/extension/
// Loads the real _probeTabMedia / _isMediaPlayingInActiveTab out of
// web/background.js and runs them against a fake `chrome`.
const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const src = fs.readFileSync(path.join(__dirname, '../../web/background.js'), 'utf8');
const start = src.indexOf('// Tabs waiting for a MEDIA_REPLY');
const end = src.indexOf('chrome.idle.onStateChanged.addListener');
assert.ok(start > 0 && end > start, 'media functions found in background.js');
const handlerStart = src.indexOf("if (msg.type === 'MEDIA_REPLY') {");
const handler = src.slice(handlerStart, src.indexOf('}\n', src.indexOf('return false;', handlerStart)) + 2);

function load({ tabs = [], audibleAll = [], frames = {} }) {
  // frames: { tabId: true | false }  -> does some frame of that tab answer?
  const sent = [];
  const sandbox = { console, setTimeout, clearTimeout, Promise };
  sandbox.chrome = {
    tabs: {
      query: async q => (q.audible ? audibleAll : tabs),
      sendMessage: async (tabId, msg) => {
        sent.push([tabId, msg.type]);
        if (msg.type === 'PROBE_MEDIA' && frames[tabId]) {
          // a frame answers a moment later, like a real content script
          setTimeout(() => onMessage({ type: 'MEDIA_REPLY', playing: true }, { tab: { id: tabId } }), 5);
        }
      },
    },
  };
  vm.createContext(sandbox);
  vm.runInContext(src.slice(start, end), sandbox);
  vm.runInContext(`globalThis.onMessage = (msg, sender) => { ${handler} };`, sandbox);
  const onMessage = sandbox.onMessage;
  return { fn: sandbox._isMediaPlayingInActiveTab, sent };
}

test('the front tab making sound counts', async () => {
  const { fn } = load({ tabs: [{ id: 1, audible: true }] });
  assert.strictEqual(await fn(), true);
});

test('sound in some OTHER tab does not make the front tab "playing"', async () => {
  const { fn } = load({ tabs: [{ id: 1, audible: false }], audibleAll: [{ id: 2 }] });
  assert.strictEqual(await fn(), false);
});

test('muted video is found by the frame probe', async () => {
  const { fn, sent } = load({ tabs: [{ id: 1, audible: false }], frames: { 1: true } });
  assert.strictEqual(await fn(), true);
  assert.deepStrictEqual(sent, [[1, 'PROBE_MEDIA']]);
});

test('nothing playing anywhere answers false after the wait', async () => {
  const { fn } = load({ tabs: [{ id: 1, audible: false }], frames: {} });
  assert.strictEqual(await fn(), false);
});

test('a page that cannot be reached (no content script) is not an error', async () => {
  const { fn } = load({ tabs: [{ id: 1, audible: false }] });
  assert.strictEqual(await fn(), false);
});

test('a reply from another tab is ignored', async () => {
  const { fn } = load({ tabs: [{ id: 1, audible: false }], frames: { 2: true } });
  assert.strictEqual(await fn(), false);
});
