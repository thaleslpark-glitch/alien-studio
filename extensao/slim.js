'use strict';
// alien·studio slim: visualizer + passar as músicas. O motor (motor.js) e as cenas (dados.json) vêm do
// estúdio completo: rode `python montar-extensao.py` depois de mexer em index.html, cenas/ ou transicoes/.
const $ = s => document.querySelector(s);
const COMPLETA = 'https://thaleslpark-glitch.github.io/alien-studio/';
const SITES = [
  { nome: 'YouTube Music', re: /^https:\/\/music\.youtube\.com\//, casa: 'https://music.youtube.com/', busca: 'https://music.youtube.com/search?q=' },
  { nome: 'YouTube', re: /^https:\/\/(www\.youtube\.com|youtube\.com|youtu\.be)\//, casa: 'https://www.youtube.com/', busca: 'https://www.youtube.com/results?search_query=' },
  { nome: 'SoundCloud', re: /^https:\/\/(on\.)?soundcloud\.com\//, casa: 'https://soundcloud.com/', busca: 'https://soundcloud.com/search/sounds?q=' },
  { nome: 'Spotify', re: /^https:\/\/open\.spotify\.com\//, casa: 'https://open.spotify.com/', busca: 'https://open.spotify.com/search/' },
  { nome: 'Bandcamp', re: /^https:\/\/([\w-]+\.)?bandcamp\.com\//, casa: 'https://bandcamp.com/', busca: 'https://bandcamp.com/search?item_type=t&q=' },
  { nome: 'Deezer', re: /^https:\/\/www\.deezer\.com\//, casa: 'https://www.deezer.com/', busca: 'https://www.deezer.com/search/' }
];
const ESTILOS = { mandala: 'Mandala', misto: 'Misto', tunel: 'Túnel', fluido: 'Fluido', fractal: 'Fractal', explosao: 'Explosão', geometrico: 'Geometria', organico: 'Orgânico', glitch: 'Glitch' };
const CFG = Object.assign({ estilo: 'mandala', site: 'YouTube Music' }, JSON.parse(localStorage.getItem('slim') || '{}'));
const salvaCfg = () => localStorage.setItem('slim', JSON.stringify(CFG));
const siteDe = url => SITES.find(s => s.re.test(url || ''));

let avisoT = 0;
function aviso(t, ms = 3500) {
  const s = document.createElement('span'); s.textContent = t; $('#aviso').replaceChildren(s); $('#aviso').style.opacity = 1;
  clearTimeout(avisoT); avisoT = setTimeout(() => { $('#aviso').style.opacity = 0; }, ms);
}

// ---------------------------------------------------------------- som
const SOM = { tabId: null, stream: null, ctx: null, an: null, fb: null };
const BANDAS = [[30, 120], [90, 300], [300, 2000], [2000, 6000], [6000, 16000]];
function pararSom() {
  if (SOM.stream) SOM.stream.getTracks().forEach(t => t.stop());
  if (SOM.ctx) SOM.ctx.close();
  Object.assign(SOM, { tabId: null, stream: null, ctx: null, an: null });
}
let vezDeOuvir = Promise.resolve();   // um pedido por vez: clicar duas vezes no ícone não derruba a captura
function ouvir(tabId) { return (vezDeOuvir = vezDeOuvir.then(() => ligaSom(tabId))); }
async function ligaSom(tabId) {
  if (SOM.tabId === tabId && SOM.an) return true;
  pararSom();
  try {
    const id = await chrome.tabCapture.getMediaStreamId({ targetTabId: tabId });
    const st = await navigator.mediaDevices.getUserMedia({ audio: { mandatory: { chromeMediaSource: 'tab', chromeMediaSourceId: id } } });
    const ctx = new AudioContext({ latencyHint: 'interactive' }), fonte = ctx.createMediaStreamSource(st), an = ctx.createAnalyser();
    an.fftSize = 2048; an.smoothingTimeConstant = 0.3; fonte.connect(an);
    fonte.connect(ctx.destination);   // a captura cala a aba: aqui o som volta para as caixas
    Object.assign(SOM, { tabId, stream: st, ctx, an, fb: new Float32Array(an.frequencyBinCount) });
    V.pico = [1e-4, 1e-4, 1e-4, 1e-4, 1e-4];
    st.getAudioTracks()[0].onended = () => { if (SOM.stream === st) { pararSom(); aviso('Parei de ouvir a aba. Clique no ícone do alien nela para voltar.', 6000); } };
    await Promise.race([ctx.resume(), new Promise(r => setTimeout(r, 600))]);
    if (ctx.state !== 'running') aviso('Clique aqui na janela para ligar o som.', 8000);
    return true;
  } catch (e) {
    console.warn('ouvir', e);
    aviso('Para o visual reagir, clique no ícone do alien na aba da música.', 6000);
    return false;
  }
}
addEventListener('pointerdown', () => { if (SOM.ctx && SOM.ctx.state === 'suspended') SOM.ctx.resume(); });

// ---------------------------------------------------------------- visual
const V = {
  D: null, dir: null, eng: null, t0: 0, t: 0, last: -1, escala: 0.7, fps: {}, bpm: 128, prox: null, trocas: 0,
  pico: [1e-4, 1e-4, 1e-4, 1e-4, 1e-4], y: [0, 0, 0, 0, 0], grave: [0, 0, 0], fm: 0.02, fv: 0.0004, kickT: -9, kicks: [],
  comp: -1, sec: 0, cand: 0, candN: 0, teveDrop: false, cenaComp: 0, cheios: [], agudos: []
};
const RECO = {};
const FR = 100, MAX = 1200;   // a cada 20 min o relógio recomeça: pouca memória, dá para deixar a noite toda

function novoRelogio(preset) {
  const mk = () => new Float32Array(MAX * FR);
  V.D = {
    live: true, dur: MAX, fr: FR, env: { kick: mk(), bass: mk(), mid: mk(), pres: mk(), air: mk() }, bpm: V.bpm, off: 0, barLen: 240 / V.bpm, sec: [V.sec],
    settings: { intensity: 1, fadeIO: false, pal: -1, nivel: CFG.nivel },
    scenes: [{ t0: 0, t1: MAX, preset, pal: -1, k: 1, trans: 'corte', img: Math.floor(Math.random() * 997) }]
  };
  V.dir = createDirector(V.D);
  Object.assign(V, { t0: performance.now(), t: 0, last: -1, comp: -1, kickT: -9, kicks: [], cenaComp: 0 });
}
function sorteia(lista, peso) {
  const w = lista.map(peso); let r = Math.random() * w.reduce((a, b) => a + b, 0);
  for (let i = 0; i < lista.length; i++) { r -= w[i]; if (r <= 0) return lista[i]; }
  return lista[lista.length - 1];
}
// escolhe e já compila a próxima cena e a transição, para a troca não travar
function preparar() {
  const S = V.D.scenes, atual = S[S.length - 1].preset, pa = PRESETS[atual];
  for (let tent = 0; tent < 8; tent++) {
    const ok = PRESETS.map((p, i) => i).filter(i => i !== atual && !PRESETS[i].ruim);
    const doEstilo = ok.filter(i => CFG.estilo === 'misto' || PRESETS[i].estilo === CFG.estilo);
    const i = sorteia(doEstilo.length ? doEstilo : ok, i => {
      const p = PRESETS[i];
      return 1 + (RECO[pa.cena + '>' + p.cena] ? 1.2 : 0) + (pa.combina.includes(p.cena) || pa.combina.includes(p.estilo) ? 0.6 : 0)
        + (p.recente && V.trocas - p.recente < 4 ? -0.85 : 0);
    });
    if (V.eng.check('cena', PRESETS[i].cena)) { PRESETS[i].ruim = 1; continue; }
    const rec = RECO[pa.cena + '>' + PRESETS[i].cena], ids = Object.keys(TRANS).filter(id => !TRANS[id].err);
    let tr = TRANS[rec] && Math.random() < 0.7 ? rec : ids[Math.floor(Math.random() * ids.length)];
    if (tr && V.eng.check('trans', tr)) tr = 'dissolver';
    V.eng.aquece(PRESETS[i].cena, CFG.nivel);   // a versão rica compila em segundo plano
    V.prox = { preset: i, trans: tr || 'corte' };
    return;
  }
}
function trocaCena(trans) {
  const S = V.D.scenes, a = S[S.length - 1];
  if (V.t - a.t0 < 0.3) return;
  if (!V.prox) preparar();
  if (!V.prox) return;
  a.t1 = V.t;
  S.push({ t0: V.t, t1: MAX, preset: V.prox.preset, pal: -1, k: 1, trans: trans || V.prox.trans, img: Math.floor(Math.random() * 997) });
  PRESETS[V.prox.preset].recente = ++V.trocas; V.cenaComp = Math.floor(V.t / V.D.barLen); V.prox = null;
  setTimeout(() => { if (!V.prox) preparar(); }, 2600);   // depois da transição
}
function acertaBpm() {
  const k = V.kicks, iv = [];
  for (let i = 1; i < k.length; i++) { const x = k[i] - k[i - 1]; if (x > 0.3 && x < 0.75) iv.push(x); }
  if (iv.length < 10) return;
  iv.sort((a, b) => a - b);
  const med = iv[iv.length >> 1], perto = iv.filter(x => Math.abs(x - med) < med * 0.06);
  if (perto.length < iv.length * 0.5) return;
  const b = Math.round(60 / (perto.reduce((a, c) => a + c, 0) / perto.length));
  if (b >= 60 && b <= 200 && Math.abs(b - V.bpm) >= 1) { V.bpm = V.D.bpm = b; V.D.barLen = 240 / b; }
}
function medeSom(t, dt) {
  const E = V.D.env, i = Math.min(MAX * FR - 1, Math.floor(t * FR));
  if (i <= V.last) return;
  const v = [0, 0, 0, 0, 0]; let kick = 0;
  if (SOM.an) {
    const fb = SOM.fb, hz = SOM.ctx.sampleRate / SOM.an.fftSize;
    SOM.an.getFloatFrequencyData(fb);
    BANDAS.forEach(([lo, hi], k) => {
      const a = Math.max(1, Math.floor(lo / hz)), b = Math.min(fb.length - 1, Math.ceil(hi / hz)); let p = 0;
      for (let j = a; j <= b; j++) p += Math.pow(10, fb[j] / 10);
      const amp = Math.sqrt(p / (b - a + 1));
      V.pico[k] = Math.max(amp, V.pico[k] * Math.exp(-dt / 25), 1e-4);
      v[k] = Math.min(1, amp / (V.pico[k] * 0.92));
    });
    V.grave.push(v[0]); V.grave.shift();
    const d = Math.max(0, v[0] - V.grave[0]);
    V.fm += (d - V.fm) * 0.02; V.fv += ((d - V.fm) ** 2 - V.fv) * 0.02;
    if (d > Math.max(0.08, V.fm + 1.5 * Math.sqrt(V.fv)) && v[0] > 0.3 && t - V.kickT > 0.24) {
      V.kickT = t; V.kicks.push(t); if (V.kicks.length > 48) V.kicks.shift(); acertaBpm();
    }
    kick = Math.exp(-5 * (t - V.kickT));
  } else if (MUS.alvo == null || MUS.tocando) {   // sem ouvir: pulsa no BPM
    const b = 60 / V.bpm; kick = Math.exp(-5 * (t % b));
    v[1] = 0.5 + 0.35 * kick; v[2] = 0.45 + 0.2 * Math.sin(t * 0.9); v[3] = 0.35; v[4] = 0.3 + 0.25 * Math.sin(t * 1.7) ** 2;
  }
  for (let j = V.last + 1; j <= i; j++) {
    for (let k = 1; k < 5; k++) { const y = V.y[k]; V.y[k] = y + (v[k] - y) * Math.min(1, 0.01 * (v[k] > y ? 30 : 6)); }
    E.kick[j] = kick; E.bass[j] = V.y[1]; E.mid[j] = V.y[2]; E.pres[j] = V.y[3]; E.air[j] = V.y[4];
  }
  V.last = i; partes(t);
}
// intro, build, drop e break ao vivo, compasso a compasso (mesma ideia do estúdio completo)
function partes(t) {
  const D = V.D, E = D.env, c = Math.floor(t / D.barLen);
  if (c === V.comp) return;
  if (V.comp >= 0 && c > V.comp) {
    const t0 = t - D.barLen, i0 = Math.max(0, Math.floor(t0 * FR)), i1 = Math.floor(t * FR), n = Math.max(1, i1 - i0);
    let g = 0, a = 0, s;
    for (let i = i0; i < i1; i++) { g += E.bass[i] + E.mid[i] + 0.5 * E.pres[i]; a += (E.pres[i] + E.air[i]) / 2; }
    g /= n; a /= n;
    if (!SOM.an) s = 2;
    else if (V.kicks.filter(k => k >= t0).length >= 2) {
      V.cheios.push(g); if (V.cheios.length > 64) V.cheios.shift();
      const o = [...V.cheios].sort((x, y) => x - y);
      s = V.cheios.length >= 2 && g >= 0.75 * o[Math.floor(o.length * 0.85)] ? 2 : 0;
    } else {
      const a4 = V.agudos.length >= 4 ? V.agudos[V.agudos.length - 4] : a;
      s = (a > a4 * 1.08 + 0.02 || V.sec === 1) && V.sec !== 3 ? 1 : (V.teveDrop ? 3 : 0);
    }
    V.agudos.push(a); if (V.agudos.length > 16) V.agudos.shift();
    if (s === V.sec) V.candN = 0; else if (s === V.cand) V.candN++; else { V.cand = s; V.candN = 1; }
    const ant = V.sec, drop = s === 2 && (ant === 1 || ant === 3);
    if (s !== ant && (V.candN >= 2 || drop)) {
      V.sec = s; V.candN = 0; if (s === 2) V.teveDrop = true;
      if (c - V.cenaComp >= 2) trocaCena(drop ? 'flash' : null);
    } else if (c - V.cenaComp >= 16) trocaCena();
  }
  if (D.sec.length > c + 1) D.sec.length = c + 1;
  while (D.sec.length <= c) D.sec.push(V.sec);
  D.sec[c] = V.sec; V.comp = c;
}
let ultimo = performance.now();
function quadro(agora) {
  requestAnimationFrame(quadro);
  const real = (agora - ultimo) / 1000, dt = Math.min(0.2, real); ultimo = agora; V.t = Math.max(0, (agora - V.t0) / 1000);
  if (V.t > MAX - 5) { const S = V.D.scenes; novoRelogio(S[S.length - 1].preset); return; }
  medeSom(V.t, dt);
  if (real < 1) {   // PC lento: baixa a resolução sozinho e sobe quando sobra folga (real >= 1 é só a janela que estava escondida)
    V.escala = ajustaEscala(V.fps, V.escala, dt, 0.3, 1);
  }
  V.eng.setSize(innerWidth * V.escala, innerHeight * V.escala);
  V.eng.render(V.dir.state(V.t, { pool: [] }));
}

// ---------------------------------------------------------------- música (a aba que está tocando)
const MUS = { alvo: null, titulo: '', tocando: false, podeIr: false, url: '', fila: [], tocarAte: 0, trocando: 0 };
async function manda(cmd, valor) {
  if (MUS.alvo == null) { mostraVazio(); return null; }
  try {
    const [r] = await chrome.scripting.executeScript({ target: { tabId: MUS.alvo }, world: 'MAIN', func: controleDaAba, args: [cmd || '', valor == null ? null : valor] });
    return r && r.result;
  } catch (e) {
    const viva = await chrome.tabs.get(MUS.alvo).catch(() => null);
    if (!viva) { MUS.alvo = null; pararSom(); mostraVazio(); }
    return null;
  }
}
async function comando(cmd, valor) {
  if (cmd === 'prox' && MUS.fila.length) { tocaLink(MUS.fila.shift()); return; }
  if (await manda(cmd, valor)) setTimeout(atualiza, 350);
}
let lendo = false;
async function atualiza() {
  if (lendo || MUS.alvo == null) return;
  lendo = true;
  try {
    const r = await manda(''); if (!r) return;
    if (r.titulo !== MUS.titulo) { if (MUS.titulo) trocaCena(); MUS.titulo = r.titulo; document.title = r.titulo + ' · alien·studio'; }
    Object.assign(MUS, { tocando: r.tocando, podeIr: r.podeIr, url: r.url });
    $('#titulo').textContent = r.titulo; $('#artista').textContent = r.artista; $('#vazio').classList.add('fora');
    $('#playIc').setAttribute('d', r.tocando ? 'M6 4.5h4v15H6zM14 4.5h4v15h-4z' : 'M7 4.5v15l13-7.5z');
    $('#barra i').style.width = r.dur ? Math.min(100, r.pos / r.dur * 100) + '%' : '0';
    if (r.tocando) MUS.tocarAte = 0; else if (Date.now() < MUS.tocarAte) await manda('play');
    if (MUS.fila.length && r.dur > 5 && r.dur - r.pos < 1.3 && Date.now() > MUS.trocando) tocaLink(MUS.fila.shift());
  } finally { lendo = false; }
}
function mostraVazio() {
  $('#vazio').classList.remove('fora'); $('#titulo').textContent = 'Nenhuma música'; $('#artista').textContent = '';
  MUS.titulo = ''; MUS.tocando = false; document.body.classList.remove('parado');
  $('#playIc').setAttribute('d', 'M7 4.5v15l13-7.5z'); $('#barra i').style.width = '0';
}
// abre o endereço na aba da música (ou numa aba nova, se ainda não houver uma)
async function abre(url, tocar) {
  MUS.trocando = Date.now() + 8000; MUS.tocarAte = tocar ? Date.now() + 20000 : 0;
  if (MUS.alvo != null) await chrome.tabs.update(MUS.alvo, { url });
  else {
    const normal = (await chrome.windows.getAll({ windowTypes: ['normal'] }))[0];
    const t = normal ? await chrome.tabs.create({ windowId: normal.id, url }) : (await chrome.windows.create({ url })).tabs[0];
    MUS.alvo = t.id; $('#vazio').classList.add('fora');
  }
  if (!SOM.an) aviso('Quando tocar, clique no ícone do alien naquela aba: o visual passa a reagir ao som.', 8000);
}
async function mostraAba() {
  const t = await chrome.tabs.update(MUS.alvo, { active: true }); await chrome.windows.update(t.windowId, { focused: true });
}
async function tocaLink(url) { await abre(url, true); desenhaFila(); }
function desenhaFila() {
  const f = $('#fila'), s = document.createElement('span'), b = document.createElement('button'), n = MUS.fila.length;
  f.classList.toggle('fora', !n); s.textContent = n === 1 ? '1 música na fila' : n + ' músicas na fila';
  b.type = 'button'; b.textContent = 'Limpar'; b.onclick = () => { MUS.fila = []; desenhaFila(); }; f.replaceChildren(s, b);
}
async function recebeAlvo(a) {
  if (a && a.ouvir) { MUS.alvo = a.tabId; MUS.titulo = ''; if (await ouvir(a.tabId)) aviso('Ouvindo esta aba.'); }
  else if (MUS.alvo == null) {
    const abas = await chrome.tabs.query({ url: chrome.runtime.getManifest().host_permissions }), t = abas.find(x => x.audible) || abas[0];
    if (t) { MUS.alvo = t.id; aviso('Achei a música em outra aba. Clique no ícone do alien nela para o visual reagir.', 8000); } else mostraVazio();
  }
  atualiza();
}

// ---------------------------------------------------------------- tela
$('#ant').onclick = () => comando('ant'); $('#prox').onclick = () => comando('prox'); $('#play').onclick = () => comando('playpause');
$('#visual').onclick = () => trocaCena();
const cheia = () => { if (document.fullscreenElement) document.exitFullscreen(); else document.documentElement.requestFullscreen(); };
$('#cheia').onclick = cheia; $('#tela').ondblclick = cheia;
$('#barra').onclick = e => { if (!MUS.podeIr) return; const r = $('#barra').getBoundingClientRect(); comando('ir', (e.clientX - r.left) / r.width); };
for (const [id, nome] of Object.entries(ESTILOS)) $('#estilo').add(new Option(nome, id));
$('#estilo').value = CFG.estilo;
$('#estilo').onchange = e => { CFG.estilo = e.target.value; salvaCfg(); V.prox = null; trocaCena(); e.target.blur(); };
function mudaNivel(n) {
  CFG.nivel = n; salvaCfg(); $('#nivel').value = n;
  if (V.D) { V.D.settings.nivel = n; if (V.prox) V.eng.aquece(PRESETS[V.prox.preset].cena, n); }
  aviso('Complexidade ' + n + ' de 5 · ' + NIVEIS[n - 1], 1600);
}
$('#nivel').onchange = e => { mudaNivel(+e.target.value); e.target.blur(); };
function irMandala() { $('#estilo').value = CFG.estilo = 'mandala'; salvaCfg(); V.prox = null; trocaCena(); }
$('#mandala').onclick = irMandala;
for (const s of SITES) {
  const b = document.createElement('button'); b.textContent = s.nome;
  b.onclick = () => { CFG.site = s.nome; salvaCfg(); abre(s.casa, false); }; $('#sites').append(b);
}
const ehLink = s => /^https?:\/\/\S+$/.test(s);
$('#campo').oninput = e => { $('#bIr').textContent = ehLink(e.target.value.trim()) ? (MUS.tocando ? 'Pôr na fila' : 'Tocar') : 'Buscar'; };
$('#busca').onsubmit = async e => {
  e.preventDefault(); const q = $('#campo').value.trim();
  if (!q) { $('#campo').focus(); return; }
  if (ehLink(q)) {
    const url = q.replace(/^http:/, 'https:');
    if (!siteDe(url)) { aviso('Use um link do YouTube, SoundCloud, Spotify, Bandcamp ou Deezer.'); return; }
    if (MUS.tocando) { MUS.fila.push(url); desenhaFila(); } else tocaLink(url);
  } else {
    const s = siteDe(MUS.url) || SITES.find(s => s.nome === CFG.site) || SITES[0];
    await abre(s.busca + encodeURIComponent(q), false); mostraAba();
  }
  $('#campo').value = ''; $('#bIr').textContent = 'Buscar';
};
$('#completa').onclick = async () => {
  if (MUS.tocando) await manda('playpause');
  const url = COMPLETA + (siteDe(MUS.url) ? '#link=' + encodeURIComponent(MUS.url) : '');
  const normal = (await chrome.windows.getAll({ windowTypes: ['normal'] }))[0];
  if (normal) { await chrome.tabs.create({ windowId: normal.id, url }); chrome.windows.update(normal.id, { focused: true }); } else chrome.windows.create({ url });
};
let paradoT = 0;
function mexeu() {
  document.body.classList.remove('parado'); clearTimeout(paradoT);
  paradoT = setTimeout(() => { if (MUS.alvo != null) document.body.classList.add('parado'); }, 2600);
}
addEventListener('mousemove', mexeu); addEventListener('keydown', mexeu); mexeu();
addEventListener('keydown', e => {
  if (/INPUT|SELECT/.test(e.target.tagName) || e.ctrlKey || e.altKey || e.metaKey) return;
  const k = e.key.toLowerCase();
  if (e.code === 'Space') { e.preventDefault(); if (e.target.blur) e.target.blur(); comando('playpause'); }
  else if (k === 'arrowright') comando('prox'); else if (k === 'arrowleft') comando('ant');
  else if (k === 'n') trocaCena(); else if (k === 'm') irMandala(); else if (/^[1-5]$/.test(k)) mudaNivel(+k); else if (k === 'f') cheia();
});
let tamT = 0;
addEventListener('resize', () => {
  clearTimeout(tamT);
  tamT = setTimeout(() => { if (!document.fullscreenElement && outerWidth > 200 && outerWidth < screen.availWidth) chrome.storage.local.set({ tam: { width: outerWidth, height: outerHeight } }); }, 500);
});

// ---------------------------------------------------------------- começo
(async () => {
  const d = await (await fetch('dados.json')).json();
  for (const [id, txt] of Object.entries(d.shaders)) { const s = document.createElement('script'); s.type = 'text/plain'; s.id = id; s.textContent = txt; document.head.append(s); }
  await new Promise((ok, ruim) => { const s = document.createElement('script'); s.src = 'motor.js'; s.onload = ok; s.onerror = ruim; document.head.append(s); });
  if (!(CFG.nivel >= 1 && CFG.nivel <= 5)) CFG.nivel = NIVEL_PADRAO;
  NIVEIS.forEach((x, i) => $('#nivel').add(new Option('✦ ' + x, i + 1))); $('#nivel').value = CFG.nivel;
  PRESETS.length = 0;
  for (const c of d.cenas) {
    const x = addCena(c.id, c.code), m = x.meta; if (m.estilo === 'imagem') continue;
    PRESETS.push({ name: m.nome || x.id, src: 'glsl', cena: x.id, estilo: m.estilo || 'misto', combina: (m.combina || '').split(/[,\s]+/).filter(Boolean), pal: 0, fx: {} });
  }
  for (const t of d.transicoes) addTransFile(t.code, t.id);
  for (const p of d.pares) RECO[p.de + '>' + p.para] = p.transicao || 1;
  V.eng = createEngine($('#tela'));
  const ini = PRESETS.map((p, i) => i).filter(i => CFG.estilo === 'misto' || PRESETS[i].estilo === CFG.estilo);
  novoRelogio(ini[Math.floor(Math.random() * ini.length)] || 0);
  requestAnimationFrame(quadro); setTimeout(preparar, 1500);
  chrome.storage.session.onChanged.addListener(m => { if (m.alvo) recebeAlvo(m.alvo.newValue); });
  setInterval(atualiza, 1000);
  await recebeAlvo((await chrome.storage.session.get('alvo')).alvo);
})().catch(e => { console.error(e); aviso('Não deu para ligar o visual: ' + e.message, 15000); });
