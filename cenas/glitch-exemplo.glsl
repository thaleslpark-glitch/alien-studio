// @nome Sinal quebrado (exemplo)
// @estilo glitch
// @energia 4
// @combina explosao, geometrico
// @autor Claude (exemplo do contrato: o ChatGPT faz as definitivas)
// Glitch que ocupa a tela toda (não só o meio): faixas horizontais que deslizam no kick,
// blocos que "quebram" em lugares aleatórios a cada batida, RGB separado e quadro anterior arrastado.
vec3 cena(vec2 p, float t){
  float beatId = floor(uTime / max(0.2, 60.0/140.0));
  float band = floor((p.y + 1.0) * (6.0 + 18.0*uMid));
  float shift = (hash(vec2(band, beatId)) - 0.5) * 1.2 * uKick * uIntensity;
  vec2 q = p + vec2(shift, 0.0);
  // blocos que se deslocam em qualquer lugar da tela
  vec2 cell = floor(q * vec2(6.0, 4.0) + hash1(beatId) * 7.0);
  float h = hash(cell + beatId);
  if (h > 0.82 - 0.3*uBass) q += (vec2(hash(cell*1.7), hash(cell*2.3)) - 0.5) * 0.6;
  // padrão de base: grade que corre + ondas
  float g = abs(sin(q.x*14.0 + uPhase*2.0)) * abs(sin(q.y*9.0 - uPhase));
  vec3 base = mix(vec3(0.02), hsv(0.95 + uHue, 0.9, 1.0), smoothstep(0.92, 1.0, g));
  base += vec3(0.9) * step(0.985, hash(floor(q*vec2(80.0, 3.0)) + uTime)) * uAir;   // faíscas
  // RGB separado lendo o quadro anterior
  float s = 0.015 + 0.05*uKick;
  vec3 prev = vec3(anterior(q + vec2(s, 0.0)).r, anterior(q).g, anterior(q - vec2(s, 0.0)).b);
  vec3 col = max(base, prev * 0.9);
  // linhas de TV e chuvisco
  col *= 0.85 + 0.15*sin(gl_FragCoord.y*1.5);
  col += (hash(p*uTime) - 0.5) * 0.12 * uAir;
  col += vec3(1.0) * uDrop * step(0.5, hash(vec2(band, uTime)));
  return col;
}
