# Contrato v1 · cenas e transições do alien·studio

O alien·studio (`index.html`) é um editor de vídeo de música em WebGL1. Ele já faz:
- a análise do som (BPM, partes intro/build/drop/break, kick e bandas);
- a linha do tempo e a exportação MP4/WebM/HTML;
- o modo ao vivo.

**Os visuais vêm de arquivos GLSL soltos**, um por cena, que o estúdio carrega sozinho das pastas `cenas/` e `transicoes/`. Você só escreve esses arquivos. O Claude integra e testa.

## 1. Arquivo de cena: `cenas/<id>.glsl`

```glsl
// @nome Mandala de fogo líquido     ← nome que aparece na galeria (português)
// @estilo mandala                   ← um dos estilos da seção 4
// @energia 4                        ← 1 calma … 5 explosiva (as de 4 e 5 vão para os drops)
// @combina tunel, fluido, explosao  ← estilos ou ids de cenas que ficam bem DEPOIS desta
// @autor ChatGPT
vec3 cena(vec2 p, float t){
  // p: coordenada centrada; y vai de -1 a 1 e x de -aspecto a +aspecto (a tela toda, inclusive 9:16)
  // t: segundos (o mesmo que uTime)
  return vec3(...);   // cor final RGB, 0..1 (o estúdio faz clamp)
}
```

- Escreva **só funções e constantes**. Não declare `precision`, `uniform` nem `main`: o estúdio monta isso.
- Pode criar funções auxiliares, com nomes únicos por arquivo.
- O `id` é o nome do arquivo, sem `.glsl`, em minúsculas e sem acento (`mandala-fogo-liquido`).

### O que a cena recebe (já declarado)

| Nome | O que é |
|---|---|
| `uRes` | tamanho da tela em pixels |
| `uTime` | segundos desde o início |
| `uPhase` | relógio que acelera quando o grave está forte: use para girar e avançar |
| `uBeat`, `uBar` | fase da batida e do compasso, 0..1 (0 = em cima da batida) |
| `uKick` | 1 no bumbo, cai rápido |
| `uBass`, `uMid`, `uPres`, `uAir` | grave, médio, presença e agudo, 0..1 suavizados |
| `uEnergy` | energia geral, 0..1 |
| `uSec`, `uSecT` | parte da música (0 intro, 1 build, 2 drop, 3 break) e segundos desde que ela começou |
| `uDrop` | 1 no instante em que o drop entra, cai para 0 em ~2 s: **explosões aqui** |
| `uHue` | deslocamento de tom do usuário, 0..1 (já entra em `cosPal` e `psyPal`) |
| `uSeed` | número diferente a cada cena: varie gomos, formas e cores com ele |
| `uIntensity` | quanto o usuário quer de reação (~0,3 a 1,8): multiplique os movimentos do som por ele |
| `uPrev` / `anterior(p)` | o quadro anterior: rastros, feedback, datamosh, zoom infinito |
| `uTex` / `imagem(p)`, `uHasTex` | imagem da pasta `fontes/` (estilo `imagem`), com `uHasTex` = 1 se existir |

### Funções prontas

- **Ruído e aleatório:** `hash(vec2)`, `hash1(float)`, `noise(vec2)`, `fbm(vec2)` (5 oitavas).
- **Geometria:** `rot(a)` (mat2), `kale(p, n)` (caleidoscópio de n gomos), `toPolar(p)`, `glow(d, k)` = exp(-|d|·k).
- **Cor:** `hsv(h, s, v)`, `cosPal(t, a, b, c, d)` (degradê de Inigo Quilez, com `uHue`), `psyPal(t)` (arco-íris psicodélico).
- **Constantes:** `TAU`, `PI`.

## 2. Arquivo de transição: `transicoes/<id>.glsl`

Pode ter várias transições no mesmo arquivo; cada uma começa com `// @id`:

```glsl
// @id portal-de-luz
// @nome Portal de luz
vec3 transicao(vec2 uv, float k){   // uv 0..1 na tela; k vai de 0 a 1 com curva suave
  return mix(de(uv), para(uv), k);  // de() = cena que sai · para() = cena que entra
}
```

- Também recebem `uRes`, `uTime`, `uKick`, `uBass`, `uSeed`, `hash`, `noise` e `rot`.
- A transição dura ~1 compasso (0,8 a 2,4 s), e **as duas cenas continuam se mexendo** durante ela.
- **Regra:** em `k=0` a tela é 100% `de(uv)`, e em `k=1` é 100% `para(uv)`.
- **Já existem:** `dissolver`, `zoom`, `espiral` e `derreter`. Não repita esses ids.

## 3. Recomendações: `combos.json`

```json
{ "pares": [ {"de":"mandala-fogo-liquido","para":"tunel-cristal","transicao":"portal-de-luz","porque":"o centro da mandala vira a boca do túnel"} ],
  "sequencias": [ {"nome":"Jornada da mandala","cenas":["...","..."],"transicoes":["...","..."],"partes":"intro→build→drop→break"} ] }
```

O estúdio dá peso maior a esses pares quando sorteia as cenas. Os 👍/👎 do Thales ficam em `gosto.json` (pares de nomes e notas): **leia antes** e faça mais do que ele marcou 👍.

## 4. Estilos (`@estilo`)

| Estilo | Para que serve |
|---|---|
| `mandala` | **O padrão e o mais importante.** Simetria radial, pétalas, anéis, camadas girando em sentidos opostos. |
| `tunel` | mergulho infinito, anéis vindo na direção da câmera, vórtice |
| `fluido` | tinta, óleo, plasma, domain warping, ferrofluido |
| `fractal` | Julia, Mandelbox 2D, Kaleidoscopic IFS, zoom infinito |
| `explosao` | partículas, supernovas, ondas de choque, fogos (vivem de `uKick` e `uDrop`) |
| `geometrico` | geometria sagrada, flor da vida, metatron, grades que dobram |
| `organico` | cogumelos, olhos, flores, células, mariposas, água-viva (o universo da arte: bioluminescência) |
| `glitch` | datamosh, pixel sort, RGB separado, blocos e faixas. **A tela toda, não só o meio.** |
| `imagem` | transforma a imagem de `fontes/` com `imagem(p)`: derreter, caleidoscopiar, glitchar |

## 5. Regras de qualidade

1. **Exagerado:** cores saturadas, degradês que mudam de tom o tempo todo, brilho (glow), camadas, profundidade.
2. **Vivo com o som:**
   - kick = soco ou onda de choque;
   - grave = respiração ou zoom;
   - médio = detalhe ou rotação;
   - agudo = faíscas ou cintilância;
   - `uDrop` = explosão de cor e luz;
   - `uSec` muda o caráter: intro contida, build crescendo, drop no máximo, break flutuando.
3. **Tela inteira:** nada de uma forma pequena parada no centro. Use bordas, cantos, movimento lateral, `uSeed` para variar a composição.
4. **Fluido:** use `anterior(p)` para rastros e feedback. Evite piscar duro, a não ser no drop.
5. **Leve:** o PC do Thales tem vídeo integrado (Radeon Vega 8). Por pixel:
   - no máximo ~64 voltas de laço somando tudo;
   - `fbm` no máximo 2 vezes;
   - nada de raymarching 3D pesado.
6. **WebGL1 / GLSL ES 1.00:**
   - laços `for` com limite constante;
   - sem `texture()` (use `texture2D`);
   - sem `int` dividido por `float` sem conversão;
   - sem arrays dinâmicos;
   - floats sempre com ponto (`1.0`, nunca `1`).
7. Cada arquivo funciona sozinho e não depende de outro.

Os exemplos `cenas/mandala-exemplo.glsl` e `cenas/glitch-exemplo.glsl` mostram o formato. A qualidade de vocês tem que ser **muito** maior.
