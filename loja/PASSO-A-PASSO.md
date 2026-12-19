# Publicar o alien·studio slim na Chrome Web Store

Arquivos desta pasta: `alien-studio-loja.zip` (o pacote), `imagens/` e este guia. Copie e cole cada campo.

## Parte 1: cadastro (só você pode fazer)
1. Abra https://chrome.google.com/webstore/devconsole com a conta Google que vai ser a dona. **O e-mail não pode ser trocado depois.**
2. Aceite os termos e pague a taxa única. O valor aparece na tela antes do pagamento.
3. Em **Conta**, preencha o nome do editor (aparece para todo mundo) e verifique o e-mail de contato. Se pedir, ligue a verificação em duas etapas do Google.

## Parte 2: enviar
1. **Adicionar novo item** → escolha `alien-studio-loja.zip`.
2. Preencha as abas com os textos abaixo.
3. **Enviar para revisão.** O prazo da resposta é da loja.

---

## Aba "Página na loja"

**Idioma:** Português (Brasil)
**Categoria:** Entretenimento (ou a mais próxima que aparecer)

**Descrição:**

```
O alien·studio slim transforma a música que está tocando no navegador em mandalas, túneis e fractais que se movem no ritmo.

Dê o play, clique no ícone do alien naquela aba e pronto: abre uma janelinha com o visual reagindo ao som.

O que dá para fazer:
• Ver o visual reagir à batida, aos graves e aos agudos, ao vivo
• Tocar, pausar e passar as músicas pela própria janelinha
• Buscar uma música ou colar links para montar uma fila
• Trocar de estilo: mandala, túnel, fluido, fractal, explosão, geometria, orgânico e glitch
• Escolher a complexidade do visual em 5 graus, do simples ao infinito
• Abrir em tela cheia

Atalhos: ← e → passam as músicas, espaço pausa, N troca o visual, M vai para uma mandala, 1 a 5 mudam a complexidade e F abre a tela cheia. Alt+Shift+V abre a extensão.

Os botões de música funcionam em YouTube, YouTube Music, SoundCloud, Spotify, Bandcamp e Deezer. Nas outras abas com som, o visual reage do mesmo jeito. Alguns sites pedem login para tocar.

Privacidade: o som é analisado só no seu computador. Nada é gravado nem enviado. Sem cadastro e sem anúncios.

O alien·studio é um projeto independente, sem ligação com os sites citados.

Aviso: alguns visuais piscam e se movem rápido, o que pode incomodar pessoas com epilepsia fotossensível.
```

**Imagens:** capturas `imagens/1.png` a `4.png` (nessa ordem), bloco pequeno `imagens/bloco-440x280.png`, letreiro `imagens/letreiro-1400x560.png`. O ícone já vai dentro do pacote.
**URL da página inicial:** https://thaleslpark-glitch.github.io/alien-studio/
**URL de suporte:** https://github.com/thaleslpark-glitch/alien-studio/issues
**Conteúdo adulto:** não

## Aba "Privacidade"

**Finalidade única:**

```
Mostrar um visualizador de música que reage ao som da aba em que o usuário clicou no ícone, com os botões para tocar, pausar e passar a música dessa aba.
```

**Justificativas das permissões:**

activeTab
```
Dá acesso apenas à aba em que o usuário clicou no ícone da extensão, para que o visual reaja ao som dessa aba.
```
tabCapture
```
Captura o áudio da aba em que o usuário clicou no ícone. O áudio é analisado em tempo real, no próprio computador, para mover o visual. Não é gravado nem transmitido.
```
scripting
```
Executa na aba da música uma função incluída no pacote que lê o título, o artista e o tempo da faixa e aciona os botões tocar, pausar, anterior e próxima do próprio site, quando o usuário usa os controles da extensão.
```
storage
```
Guarda localmente o tamanho da janela do visualizador e, durante a sessão, qual aba está tocando.
```
Permissão de host
```
Os sites listados são os serviços de música compatíveis. O acesso permite mostrar a faixa atual e acionar os controles do player mesmo depois que a página muda de música. A extensão não acessa outros sites por conta própria.
```

**Código remoto:** Não, não estou usando código remoto.

**Uso de dados:** a extensão não coleta nem transmite dados, então não marque nenhum tipo de dado. Depois marque as declarações de conformidade, se concordar com elas (são suas, como dono).
Se a loja considerar que ler a faixa atual conta como dado tratado, marque **Conteúdo do site** e reenvie: a política de privacidade já explica esse uso.

**URL da política de privacidade:** https://thaleslpark-glitch.github.io/alien-studio/privacidade/

## Aba "Distribuição"
Gratuito · Pública · Todas as regiões

## Aba "Instruções de teste"

```
Não precisa de conta. 1) Abra um vídeo de música no YouTube e dê o play. 2) Clique no ícone da extensão nessa aba. 3) A janela do visualizador abre e reage ao som. 4) Teste os botões de pausar, anterior e próxima.
```

---

## Depois de aprovada
Mande o link da loja para o Claude: o botão do site de instalação passa a abrir a loja, com um clique para instalar.

## Para enviar uma versão nova
Aumente a `version` em `extensao/manifest.json`, rode `python montar-extensao.py` e envie o novo `alien-studio-loja.zip` na aba Pacote.
