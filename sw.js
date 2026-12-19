// App instalado no PC: sempre tenta a versão nova da internet; sem internet, abre a última que funcionou.
const CACHE = 'alien-studio-v1';
self.addEventListener('install', e => e.waitUntil((async () => {
  const c = await caches.open(CACHE), L = await (await fetch('lista.json', { cache: 'no-cache' })).json();
  const arq = ['./', 'lista.json', 'combos.json', 'app.webmanifest', 'icones/192.png', 'icones/512.png',
    ...L.cenas.map(f => 'cenas/' + encodeURIComponent(f)), ...L.transicoes.map(f => 'transicoes/' + encodeURIComponent(f))];
  await c.addAll(arq.map(u => new Request(u, { cache: 'no-cache' })));
  self.skipWaiting();
})()));
self.addEventListener('activate', e => e.waitUntil((async () => {
  for (const k of await caches.keys()) if (k.startsWith('alien-studio-') && k !== CACHE) await caches.delete(k);
  await self.clients.claim();
})()));
self.addEventListener('fetch', e => {
  const u = new URL(e.request.url);
  if (e.request.method !== 'GET' || !u.href.startsWith(self.registration.scope) || u.pathname.includes('/__')) return;
  e.respondWith((async () => {
    const c = await caches.open(CACHE);
    try { const r = await fetch(e.request, { cache: 'no-cache' }); if (r.ok) e.waitUntil(c.put(e.request, r.clone())); return r; }
    catch (err) { const g = await c.match(e.request, { ignoreSearch: true }); if (g) return g; throw err; }
  })());
});
