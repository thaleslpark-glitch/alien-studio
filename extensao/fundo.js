// Um clique no ícone: guarda qual aba está tocando e abre (ou foca) a janelinha do visualizer.
// É o clique que dá à extensão o direito de ouvir aquela aba, sem a janela de "compartilhar".
const SITES = /^https:\/\/(www\.youtube\.com|music\.youtube\.com|soundcloud\.com|open\.spotify\.com|([\w-]+\.)?bandcamp\.com|www\.deezer\.com)\//;

async function janelaSlim() {
  const [c] = await chrome.runtime.getContexts({ contextTypes: ['TAB'], documentUrls: [chrome.runtime.getURL('slim.html')] });
  return c ? c.windowId : null;
}

chrome.action.onClicked.addListener(async tab => {
  const temSom = /^https?:/.test(tab.url || '') && (SITES.test(tab.url) || tab.audible);
  await chrome.storage.session.set({ alvo: { tabId: temSom ? tab.id : null, ouvir: !!temSom, n: Date.now() } });
  const aberta = await janelaSlim();
  if (aberta != null) { await chrome.windows.update(aberta, { focused: true }); return; }
  const { tam = { width: 440, height: 700 } } = await chrome.storage.local.get('tam');
  await chrome.windows.create({ url: 'slim.html', type: 'popup', width: tam.width, height: tam.height });
});
