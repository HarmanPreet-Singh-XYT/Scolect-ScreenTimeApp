// Scolect – media probe, injected into every frame of every page.
// The background worker broadcasts PROBE_MEDIA to a tab; each frame that has
// something playing answers with MEDIA_REPLY. (A plain reply to the broadcast
// would only ever come from one frame, so embedded players would be missed.)

(function () {
  if (window.__scolectMediaProbe) return;

  // A playing <video>/<audio>. A muted video counts only when it is big enough
  // to be what the person is watching, so decorative background loops and
  // muted ads do not count as "watching".
  function isMediaPlaying(doc) {
    const els = doc.querySelectorAll('video, audio');
    for (const el of els) {
      if (el.paused || el.ended) continue;
      if (!(el.readyState >= 2 || el.currentTime > 0)) continue;
      const silent = el.muted || el.volume === 0;
      if (!silent) return true;
      if (el.tagName === 'VIDEO') {
        const r = el.getBoundingClientRect();
        if (r.width >= 240 && r.height >= 135) return true;
      }
    }
    return false;
  }

  window.__scolectMediaProbe = isMediaPlaying;

  if (typeof chrome === 'undefined' || !chrome.runtime?.onMessage) return;
  chrome.runtime.onMessage.addListener(msg => {
    if (msg && msg.type === 'PROBE_MEDIA' && isMediaPlaying(document)) {
      chrome.runtime.sendMessage({ type: 'MEDIA_REPLY', playing: true }).catch?.(() => {});
    }
  });
})();
