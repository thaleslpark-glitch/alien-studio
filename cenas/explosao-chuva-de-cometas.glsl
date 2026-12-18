// arquivo: cenas/explosao-chuva-de-cometas.glsl
// @nome Chuva de cometas explosivos
// @estilo explosao
// @energia 5
// @combina glitch-chuva-de-pixels, tunel-cristal, mandala-serpentes-de-luz
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    q.x+=0.18*sin(p.y*3.0+uPhase*0.12);
    float band=floor((q.y+1.0)*12.0);
    float seed=hash1(band+uSeed);
    float lane=fract(q.x*5.0+uPhase*0.08+seed);
    float tail=abs(lane-0.5);
    float streak=glow(tail-0.04,35.0)*step(0.48,hash1(band+floor(uTime*2.0)));
    float star=step(0.94,hash(floor(q*vec2(32.0,22.0))+floor(uTime*3.0)));
    float r=length(q);
    vec3 col=psyPal(q.y*0.5+uTime*0.08)*streak*(0.4+uAir+uDrop);
    col+=vec3(0.7,0.9,1.0)*star*(0.4+uAir);
    col+=psyPal(atan(q.y,q.x)/TAU+uPhase*0.04)*glow(r-(0.35+uBeat*1.3+uDrop),20.0)*(uKick*uIntensity+uDrop);
    col+=vec3(1.0,0.75,0.25)*glow(r-(0.9-uBeat*0.35),24.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.0)*glow(r-uDrop*2.0,6.0)*uDrop;
    return max(col,anterior(p+vec2(0.0,-0.012))*0.82);
}
