// arquivo: cenas/mandala-lotus-de-fogo.glsl
// @nome Lótus de fogo líquido
// @estilo mandala
// @energia 5
// @combina tunel-cristal, fluido-aurora, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float kick = uKick*uIntensity;
    vec2 q = p*rot(0.12*sin(uPhase*0.3)+uPhase*0.025);
    q *= 1.0-0.12*kick;
    float r = length(q);
    float a = atan(q.y,q.x);
    float n = 12.0+4.0*floor(hash1(uSeed)*2.0);
    float pet = abs(sin(a*n*0.5+2.2*sin(r*4.0-uPhase*0.7)+uPhase));
    float rings = abs(sin(r*16.0-uPhase*2.2-uBass*3.0));
    float edge = min(abs(pet-0.26),abs(rings-0.12));
    vec3 col = psyPal(r*0.9-uPhase*0.08+pet*0.25)*glow(edge,10.0);
    col += psyPal(a/TAU+r*0.4+uTime*0.07)*glow(abs(pet-0.62),15.0);
    float shock = glow(r-(1.6-uBeat*1.1),22.0)*kick;
    col += vec3(1.0,0.42,0.08)*shock;
    col += psyPal(r-uDrop*2.0-uTime*0.15)*glow(r-uDrop*2.0,6.0)*uDrop*1.8;
    vec3 prev = anterior(p*rot(0.008+uBass*0.025)*(0.99-0.012*kick));
    return max(col,prev*0.84)*(0.7+0.6*uEnergy);
}
