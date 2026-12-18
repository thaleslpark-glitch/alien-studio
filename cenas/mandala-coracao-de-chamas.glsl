// arquivo: cenas/mandala-coracao-de-chamas.glsl
// @nome Coração de chamas radiais
// @estilo mandala
// @energia 5
// @combina explosao-supernova, tunel-lua-caleidoscopica, fluido-aurora
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.035);
    float r=length(q), a=atan(q.y,q.x);
    float flame=abs(r-(0.3+0.18*sin(a*7.0+uPhase)+0.08*sin(a*14.0-uPhase*1.2)));
    float vein=abs(sin(a*14.0+r*20.0-uPhase*2.0));
    float halo=abs(sin(r*12.0-uPhase*2.4));
    vec3 col=cosPal(a/TAU+uTime*0.09,vec3(0.55,0.22,0.08),vec3(0.5),vec3(1.0),vec3(0.0,0.15,0.3))*glow(flame,16.0);
    col+=psyPal(a/TAU+r*0.3-uPhase*0.03)*glow(abs(vein-0.12),19.0)*0.75;
    col+=vec3(1.0,0.3,0.03)*glow(abs(halo-0.1),20.0)*0.7;
    col+=vec3(1.0,0.72,0.22)*glow(r-(1.0-uBeat*0.5),27.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.3-uTime*0.1)*glow(r-uDrop*2.3,7.0)*uDrop*2.0;
    col+=vec3(1.0,0.45,0.08)*glow(r,5.0)*(0.35+uBass);
    return max(col,anterior(p*rot(0.014)*(0.985-0.012*uKick))*0.83);
}
