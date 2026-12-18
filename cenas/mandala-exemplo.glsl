// @nome Mandala de lótus (exemplo)
// @estilo mandala
// @energia 3
// @combina tunel, fluido, geometrico
// @autor Claude (exemplo do contrato: o ChatGPT faz as definitivas)
// Mandala em camadas: pétalas que respiram com o grave, anéis que explodem no kick,
// cores em degradê que giram com o tempo e um rastro do quadro anterior que deixa tudo fluido.
vec3 cena(vec2 p, float t){
  float n = 8.0 + 4.0*floor(hash1(uSeed)*3.0);          // 8, 12 ou 16 gomos (muda a cada cena)
  vec2 q = p * rot(uPhase*0.08);
  q *= 1.0 - 0.18*uKick*uIntensity;                       // "soco" no centro a cada bumbo
  vec2 k = kale(q, n);
  float r = length(q), a = atan(k.y, k.x);
  // pétalas
  float pet = abs(sin(a*n*0.5 + r*6.0 - uPhase*1.2));
  float ring = abs(sin(r*18.0 - uPhase*3.0 - uBass*4.0));
  float lotus = smoothstep(0.5, 0.0, abs(k.x - 0.35 - 0.12*sin(k.y*n + uPhase))) ;
  float d = min(pet, ring);
  vec3 col = psyPal(r*0.8 - uPhase*0.05 + 0.15*pet) * glow(d, 6.0 + 10.0*(1.0-uMid));
  col += psyPal(0.5 + a*0.3 + uTime*0.03) * lotus * (0.35 + 0.8*uBass);
  // anéis de choque no kick e explosão no drop
  float shock = glow(r - (1.0 - uBeat)*1.6, 18.0) * uKick;
  col += vec3(1.0, 0.85, 0.6) * shock * 0.9;
  col += psyPal(r - uTime*0.2) * glow(r - uDrop*2.2, 5.0) * uDrop * 2.0;
  // brilho do centro
  col += psyPal(uTime*0.05) * glow(r, 7.0) * (0.4 + uAir);
  // rastro: mistura com o quadro anterior girado e ampliado de leve
  vec3 prev = anterior(p * rot(0.01 + 0.02*uBass) * (0.985 - 0.01*uKick));
  col = max(col, prev * (0.82 + 0.1*uEnergy));
  return col * (0.6 + 0.6*uEnergy);
}
