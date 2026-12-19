# Protótipo 06 · Estúdio de vídeo (alien·studio)

Você escolhe uma música. O estúdio monta um vídeo psicodélico ou glitch sincronizado com ela, e você exporta.

## Abrir
Dois cliques em **`Abrir Estudio.vbs`**.
- Ele liga um servidor local escondido (`servidor.py`, só no seu PC, que fecha sozinho 10 min depois de você fechar o estúdio).
- Depois abre o Chrome como um app.
- O servidor é necessário para o YouTube tocar, para gravar e para carregar as pastas.

As janelinhas de **dicas** aparecem na primeira vez; o botão **?** no topo traz de volta.

## ⛶ Visualizer em tela cheia
O botão fica **ao lado do nome alien·studio** (tecla **F**). Funciona até sem música: o visual segue o BPM.
- Com música tocando, ele reage ao som.
- **N** troca o visual; **Esc** ou **F** sai.
- 👍/👎 ensinam o estúdio.

## 🌐 Tocar da internet (ao vivo)
1. Cole o link do YouTube, YouTube Music, SoundCloud ou Spotify e aperte **▶ Tocar aqui**. Também dá para arrastar o link de outra aba. A música toca numa janelinha que você pode arrastar.
2. **🎧 Ouvir esta janela.** O Chrome pergunta o que compartilhar: escolha esta aba e deixe *Compartilhar áudio* ligado. Para o app do Spotify, use **Ouvir o PC** (Tela inteira + áudio do sistema).
3. As cenas trocam sozinhas pelas partes da música. **N** troca na hora e o clique num preset usa ele agora. Se o BPM vier errado, aperte **T** no tempo da música ou digite o BPM.
4. **⏺ Gravar vídeo** grava o que está na tela com o som e salva MP4 em Downloads.

Sem login, o Spotify toca só 30 s; entre na conta pela janelinha.

## 🎛 Editor de presets (estilo Milkdrop)
- Escolha a forma, a paleta e cada efeito: base, faixa do som que mexe e quanto mexe.
- **🎲 Aleatório** e **🧬 Mutar** sorteiam combinações.
- **💾 Salvar** põe o preset na família *Meus*. **⇩ .json** baixa o arquivo para a pasta `presets/`.

## 🌀 Cenas GLSL e a ponte com o ChatGPT
Os visuais novos são arquivos `.glsl` na pasta **`cenas/`**, um por cena, e as transições ficam em **`transicoes/`**. O estúdio carrega tudo sozinho ao abrir.
- O **estilo** de cada cena aparece na **Direção**; o padrão é *Mandala psicodélica*.
- Entre as cenas há transições fluidas (*dissolver*, *mergulho*, *espiral*, *derreter* e as que vierem). O drop entra com flash.
- **👍/👎 "combina?"**, no transporte e na tela cheia, ensina quais passagens você gosta. Isso vai para `gosto.json` e muda o sorteio.
- O `combos.json` traz as recomendações de pares escritas pelo ChatGPT.

**Ida para o ChatGPT (Codex, que lê o PC):** cole o texto de `ponte-chatgpt\COMANDO.txt`, sem anexo nenhum. Ele mesmo:
1. lê o contrato, os exemplos e o seu `gosto.json`;
2. escreve tudo em `ponte-chatgpt\entrega\`;
3. no fim, responde com uma mensagem pronta para colar no Claude.

**Volta:** cole essa mensagem no Claude. O Claude:
1. lê `entrega\PARA-O-CLAUDE.md`;
2. copia para `cenas/` e `transicoes/`;
3. corrige o que não compilar (a lista fica em `CENA_ERROS` no console);
4. implementa os pedidos do motor e mostra o resultado.

*Só para o ChatGPT do site, que não lê o PC:* `Montar kit.bat` gera um `kit-visualizer.zip` para anexar.

## Pastas que abrem sozinhas
| Pasta | O que entra |
|---|---|
| `fontes/` | imagens ou vídeos (fonte dos presets "Fontes" e das cenas de estilo `imagem`) |
| `presets/` | presets `.json` do editor |
| `cenas/` | cenas `.glsl` |
| `transicoes/` | transições `.glsl` |

## Fluxo em 3 passos
1. **Música:** arraste o arquivo (MP3, WAV, FLAC, OGG, M4A) ou clique em *Escolher música*. O estúdio:
   - acha o BPM;
   - mapeia os compassos;
   - marca as partes (**INTRO**, **BUILD**, **DROP**, **BREAK**);
   - corta as cenas no tempo (frases de 16 compassos);
   - dá um preset a cada cena.
2. **Cenas e presets:**
   - **Direção** (barra de cima) troca o estilo do vídeo inteiro: Misto (glitch → psicodelia), Psicodélico, Glitch, Minhas imagens ou Surpresa.
   - **✦ Complexidade** (teclas 1 a 5): Simples, Detalhado, Rico, Extremo e Infinito. Vale para todas as cenas e para o vídeo exportado. O padrão é Extremo.
   - **🌀 Mandala** (tecla M) vai direto para uma mandala, de qualquer visual.
   - **🎲 Variar** (tecla V) sorteia outra combinação. Cada clique gera um vídeo diferente.
   - Clique numa cena da linha do tempo e depois num preset da galeria para trocar. Duplo clique no preset aplica a todas as cenas da mesma parte.
   - Arraste a borda entre duas cenas para mudar o corte; ele gruda na batida, e com Alt fica livre. Para cortar no cursor, tecla **C** (botão ✂). Para juntar com a anterior, **Del**.
   - Painel direito, para a cena selecionada: paleta, intensidade da reação ao som e a entrada (Corte, ⚡ Flash ou ◐ Surgir).
   - Painel direito, para o projeto: artista, título, texto na tela, paleta geral, surgir e sumir do preto, e barra de progresso.
   - Formato no topo: **16:9** (YouTube), **9:16** (Reels/TikTok/Shorts), **1:1** e **4:5** (feed).
3. **Exportar** (tecla E): escolha o formato, o tamanho, os quadros por segundo, a qualidade e o trecho.

O projeto salva sozinho: reabrir a mesma música traz as cenas de volta. **Ctrl+Z** desfaz.

## Formatos de exportação
| Formato | O que sai | Uso |
|---|---|---|
| **MP4** (recomendado) | H.264 + AAC (ou Opus, se o navegador não tiver AAC) | Instagram, WhatsApp, YouTube, TV |
| **WebM** | VP9 + Opus | web, YouTube |
| **HTML** | 1 arquivo com o visual + a música dentro (áudio em Opus) | abre em qualquer navegador, sem o estúdio |
| **Imagem** | PNG do quadro atual no tamanho do vídeo | capa, miniatura |
| **Outros** (MOV, MKV, AVI, GIF, MP4 H.265, MP3) | arraste o vídeo exportado em cima de **`Converter formatos.bat`** | editores, prévia em GIF, só o áudio |

- O vídeo é **desenhado quadro a quadro** (WebCodecs), não gravado da tela. Sai liso a 30 ou 60 fps mesmo se a prévia estiver travando na Vega 8; só leva mais tempo.
- Na janela de exportação aparecem o progresso, a velocidade e o tempo que falta.
- Use **"15 s de teste no cursor"** para conferir antes de exportar a música inteira.
- Os arquivos vão para a pasta **Downloads**.

## Aba Música: buscar na internet
Escreva o nome e clique em **YouTube Music, Spotify, SoundCloud, YouTube ou Bandcamp**. A busca abre no site, numa aba nova.

O vídeo precisa do **arquivo de áudio**. Spotify e YouTube Music só tocam, não deixam baixar. Bons caminhos:
- a sua faixa exportada do Ableton;
- uma compra no Bandcamp;
- o download liberado pelo artista no SoundCloud;
- a sua extensão Baixar Áudio, para músicas suas ou com permissão.

## Aba Mídia
- Arraste imagens ou vídeos: viram fonte dos presets da família **Fontes** (Derretendo, Caleidoscópio, Imagem em glitch, Original pulsando).
- Carregue presets próprios em **.json**, no mesmo formato do protótipo 04.

## Atalhos
Espaço tocar · C cortar · Del juntar · ←/→ um compasso · ↑/↓ cena anterior/próxima · V variar · E exportar · Ctrl+Z desfazer

## Testado (18/12/2026, com o demo de 145 BPM)
- **Análise:** BPM 145 exato e 40 compassos. As partes INTRO 1–8, BUILD 9–16, DROP 17–32 e BREAK 33–40 batem com o demo, e as cenas cortam nos compassos 9, 17 e 33.
- **MP4** 720p30 (H.264 + Opus) e **WebM** (VP9 + Opus): lidos inteiros pelo ffmpeg, sem erro de decodificação.
- **HTML** exportado: abre e toca sozinho (`exemplo-exportado.html`, 1,8 MB).
- **PNG** vertical 9:16 com artista e título.
- **`Converter formatos.bat`:** gerou os 7 formatos.

## Não testado
- O AAC no MP4: o navegador de teste não tinha AAC, mas o Chrome do Windows costuma ter. Se não tiver, o MP4 sai com Opus, e o conversor gera a versão AAC.
- A velocidade real de exportação na Vega 8.
- Uma música inteira real.
- Vídeos usados como fonte.
