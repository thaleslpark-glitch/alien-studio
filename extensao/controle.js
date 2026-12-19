// Roda dentro da aba da música: obedece o comando e devolve o que está tocando.
// Precisa ser uma função independente, porque o Chrome a copia para a página.
function controleDaAba(cmd, valor) {
  const h = location.hostname, $ = s => document.querySelector(s);
  const B = h === 'music.youtube.com'
    ? { prox: 'ytmusic-player-bar .next-button', ant: 'ytmusic-player-bar .previous-button', play: 'ytmusic-player-bar #play-pause-button' }
    : h === 'www.youtube.com' ? { prox: '.ytp-next-button', ant: '.ytp-prev-button' }
    : h === 'soundcloud.com' ? { prox: '.skipControl__next', ant: '.skipControl__previous', play: '.playControl' }
    : h === 'open.spotify.com' ? { prox: '[data-testid="control-button-skip-forward"]', ant: '[data-testid="control-button-skip-back"]', play: '[data-testid="control-button-playpause"]' }
    : h.endsWith('bandcamp.com') ? { prox: '.nextbutton', ant: '.prevbutton', play: '.playbutton' }
    : h === 'www.deezer.com' ? { prox: '[data-testid="next_track_button"]', ant: '[data-testid="previous_track_button"]', play: '[data-testid="play_button_pause"],[data-testid="play_button_play"]' } : {};
  const midias = [...document.querySelectorAll('video,audio')];
  const m = midias.find(x => !x.paused && x.currentTime > 0) || midias.find(x => x.duration > 1) || null;
  const ms = navigator.mediaSession, md = ms && ms.metadata;
  const seg = s => { const p = String(s || '').replace('-', '').split(':').map(Number); return p.length > 1 && p.every(Number.isFinite) ? p.reduce((a, b) => a * 60 + b, 0) : 0; };
  const tocando = () => {
    if (h === 'soundcloud.com') { const b = $('.playControl'); return !!b && b.classList.contains('playing'); }
    if (h === 'www.deezer.com' && $(B.play)) return !!$('[data-testid="play_button_pause"]');
    if (m) return !m.paused;
    return !!ms && ms.playbackState === 'playing';
  };
  const clica = s => { const e = s && $(s); if (!e || e.disabled) return false; e.click(); return true; };
  if (cmd === 'playpause' || cmd === 'play') {
    if (cmd === 'playpause' || !tocando()) {
      if (B.play && clica(B.play)) { /* botão do site */ }
      else if (m) { if (m.paused) m.play().catch(() => {}); else m.pause(); }
    }
  } else if (cmd === 'prox') {
    if (!clica(B.prox) && m && Number.isFinite(m.duration)) m.currentTime = m.duration;
  } else if (cmd === 'ant') {
    if (h === 'www.youtube.com') {          // fora de playlist o botão "anterior" do YouTube fica escondido
      const b = $(B.ant);
      if (m && m.currentTime > 5) m.currentTime = 0;
      else if (b && b.offsetParent) b.click();
      else history.back();
    } else if (!clica(B.ant) && m) m.currentTime = 0;
  } else if (cmd === 'ir' && m && Number.isFinite(m.duration)) m.currentTime = m.duration * valor;

  let pos = m ? m.currentTime : 0, dur = m && Number.isFinite(m.duration) ? m.duration : 0;
  if (!dur && h === 'soundcloud.com') {
    const p = $('.playbackTimeline__progressWrapper');
    if (p) { pos = +p.getAttribute('aria-valuenow') || 0; dur = +p.getAttribute('aria-valuemax') || 0; }
  }
  if (h === 'open.spotify.com') {
    const a = $('[data-testid="playback-position"]'), b = $('[data-testid="playback-duration"]');
    if (a && b) { pos = seg(a.textContent); dur = seg(b.textContent); }
  }
  return {
    titulo: (md && md.title) || document.title.replace(/ - YouTube( Music)?$/, ''), artista: (md && md.artist) || '',
    tocando: tocando(), pos, dur, podeIr: !!m && Number.isFinite(m.duration) && h !== 'open.spotify.com', url: location.href
  };
}
