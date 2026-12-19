# alien·studio — visualizer psicodélico

**Abrir online:** https://thaleslpark-glitch.github.io/alien-studio/

Visualizer de música feito em WebGL, com 44 cenas GLSL (mandalas, túneis, fluidos, fractais, explosões, glitch…) e 14 transições. Ele reage ao som.

## Usar com música online (sem baixar nada)
1. Cole um link do **YouTube**, do **SoundCloud** ou do **Spotify** e clique em **Tocar**. A música toca dentro do estúdio, numa janelinha.
2. Clique em **Ouvir esta janela** e marque **"compartilhar áudio da guia"**. É assim que o visual passa a reagir ao som. Sem isso, ele segue um BPM fixo (aperte **T** no ritmo para acertar).
3. Clique em **⛶ Visualizer** (ou aperte **F**) para a tela cheia. **N** troca de cena.
4. **👍/👎 "combina?"** ensina o estúdio quais cenas e transições combinam (fica salvo no navegador).
5. **Gravar vídeo** grava a tela com o som.

O Spotify só toca o trecho de 30 s quando você não está logado nele no navegador.

## Extensão do Chrome (modo slim)
Um player pequeno com o visualizer: um clique no ícone e ele ouve a aba da música, sem a janela de "compartilhar". Funciona com YouTube, YouTube Music, SoundCloud, Spotify, Bandcamp e Deezer.

**Instalar:** baixe [alien-studio-extensao.zip](https://thaleslpark-glitch.github.io/alien-studio/alien-studio-extensao.zip) e extraia. Em `chrome://extensions`, ligue o **Modo do desenvolvedor**, clique em **Carregar sem compactação** e escolha a pasta. (Quem tem o repositório pode escolher direto a pasta `extensao/`.)

**Usar:** dê o play na música e clique no ícone do alien **naquela aba** (ou `Alt+Shift+V`). Na janelinha: `←` `→` passam as músicas, espaço pausa, `N` troca o visual, `F` tela cheia. Colar um link com música tocando põe na fila. **Completa ↗** abre o estúdio inteiro numa página, já com a música (links do Bandcamp e do Deezer só tocam no modo slim).

Depois de mexer no motor, nas cenas ou nas transições, rode `python montar-extensao.py`.

## Programa no PC
Abra o [site](https://thaleslpark-glitch.github.io/alien-studio/) no Chrome ou no Edge e clique em **⬇ Instalar no PC**. Ele ganha janela própria e ícone no menu Iniciar, se atualiza sozinho e abre sem internet para usar com músicas do PC.

## Versão local (com mais funções)
`Abrir Estudio.vbs` abre a versão local (servidor em 127.0.0.1:8766). Ela também lê `fontes/` e `presets/` e salva o gosto em `gosto.json`.

## Pastas
- `cenas/`, `transicoes/`: shaders no formato de `ponte-chatgpt/CONTRATO.md`.
- `combos.json`: pares de cenas e transições recomendados.
- `lista.json`: o que existe nas pastas. Rode `python gerar-lista.py` depois de adicionar cenas.
