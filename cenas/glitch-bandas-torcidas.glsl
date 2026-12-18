// arquivo: cenas/glitch-bandas-torcidas.glsl
// @nome Bandas torcidas de sinal
// @estilo glitch
// @energia 4
// @combina geometrico-grade-impossivel, mandala-dupla-rotacao, explosao-chuva-de-cometas
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float row=floor((p.y+1.0)*20.0);
    float wave=sin(p.y*5.0+uPhase*0.15);
    float shift=wave*(0.04+0.28*uKick*uIntensity)+(hash(vec2(row,floor(uTime*2.0)))-0.5)*0.16*uDrop;
    vec2 q=p+vec2(shift,0.0);
    q*=rot(0.04*sin(uTime*0.3));
    float bars=abs(sin(q.x*13.0+floor(q.y*10.0)*0.55+uPhase*0.4));
    float grid=abs(sin(q.y*18.0-uPhase*0.5));
    float cuts=step(0.75,hash(floor(q*vec2(14.0,9.0))+floor(uTime*2.0)));
    vec3 col=psyPal(q.x*0.3+q.y*0.2+uTime*0.07)*glow(bars-0.12,15.0);
    col+=cosPal(grid+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.7))*glow(grid-0.08,19.0)*0.6;
    col*=1.0-0.65*cuts;
    col+=vec3(0.8,0.95,1.0)*cuts*(0.2+uAir);
    col+=vec3(1.0,0.6,0.25)*glow(length(p)-(0.95-uBeat*0.35),23.0)*uKick*uIntensity;
    col+=psyPal(q.y+uDrop)*uDrop*0.75;
    return max(col,anterior(q*rot(0.008)*(0.99))*0.8);
}
