// Avisa a página de instalação que a extensão já está no navegador (e em qual versão).
document.documentElement.dataset.slim = chrome.runtime.getManifest().version;
window.dispatchEvent(new Event('alien-slim'));
