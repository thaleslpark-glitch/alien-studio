// arquivo: cenas/mandala-serpentes-de-luz.glsl
// @nome Serpentes de luz entrelaçadas
// @estilo mandala
// @energia 4
// @combina fluido-oleo-neon, tunel-lua-caleidoscopica, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.025);
    float r=length(q), a=atan(q.y,q.x);
    float s1=abs(sin(a*5.0+r*7.0-uPhase));
    float s2=abs(sin(a*5.0-r*8.0+uPhase*1.2+PI));
    float rings=abs(sin(r*18.0-uPhase*2.0));
    float cross=abs(s1-s2);
    vec3 col=psyPal(a/TAU+r*0.5+uTime*0.07)*glow(s1-0.12,18.0);
    col+=cosPal(a/TAU-r*0.4-uTime*0.06,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.15,0.4,0.65))*glow(s2-0.12,18.0);
    col+=psyPal(r-uTime*0.08)*glow(abs(rings-0.08),23.0)*0.6;
    col+=vec3(1.0,0.85,0.3)*glow(cross-0.04,25.0)*0.55;
    col+=vec3(1.0,0.4,0.1)*glow(r-(1.0-uBeat*0.45),24.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.0)*glow(r-uDrop*2.0,7.0)*uDrop*1.3;
    return max(col,anterior(p*rot(0.012)*(0.985))*0.82);
}
