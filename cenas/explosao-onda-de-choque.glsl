// arquivo: cenas/explosao-onda-de-choque.glsl
// @nome Onda de choque prismática
// @estilo explosao
// @energia 5
// @combina mandala-lotus-de-fogo, tunel-anel-de-fogo, fluido-plasma-coral
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(0.05*sin(uTime*0.3));
    float r=length(q);
    float a=atan(q.y,q.x);
    float kickWave=abs(r-(1.0-uBeat*1.25));
    float dropWave=abs(r-(uDrop*2.1+0.08*sin(a*8.0+uTime*2.0)));
    float rings=abs(sin(r*16.0-uPhase*2.0));
    float spokes=abs(sin(a*20.0+r*7.0-uPhase));
    vec3 col=psyPal(a/TAU+r*0.4+uTime*0.06)*glow(kickWave,30.0)*uKick*uIntensity;
    col+=cosPal(r*0.6-uTime*0.08,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(dropWave,22.0)*uDrop*2.0;
    col+=psyPal(r-uTime*0.08)*glow(abs(rings-0.1),22.0)*0.7;
    col+=vec3(1.0,0.85,0.4)*glow(spokes-0.08,19.0)*0.5;
    col+=vec3(1.0,0.35,0.08)*glow(r,6.0)*(0.2+uBass);
    return max(col,anterior(p*rot(0.01)*(0.99-0.015*uKick))*0.82);
}
