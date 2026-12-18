// arquivo: cenas/fluido-oleo-neon.glsl
// @nome Óleo neon em movimento
// @estilo fluido
// @energia 5
// @combina mandala-dupla-rotacao, tunel-cristal, glitch-chuva-de-pixels
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    q+=0.12*vec2(sin(p.y*4.0+uPhase*0.25),cos(p.x*3.0-uPhase*0.2));
    q+=0.06*vec2(sin(p.y*9.0-uTime*0.7),sin(p.x*7.0+uTime*0.6));
    float a=atan(q.y,q.x);
    float r=length(q);
    float bands=abs(sin(q.x*8.0+q.y*6.0+2.5*sin(a*3.0+uPhase*0.15)));
    float vein=abs(sin(q.y*18.0+sin(q.x*7.0-uPhase*0.2)));
    vec3 col=psyPal(a/TAU+r*0.7+uTime*0.08)*glow(bands-0.12,11.0);
    col+=cosPal(q.x*0.7-q.y+uTime*0.07,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.33,0.67))*glow(vein-0.13,18.0)*0.65;
    col+=vec3(1.0,0.4,0.85)*glow(r-(0.8-uBeat*0.4),20.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.8)*glow(r-uDrop*1.8,6.0)*uDrop;
    vec3 prev=anterior(p+0.012*vec2(sin(uPhase*0.1),cos(uPhase*0.1)));
    return max(col,prev*0.88)*(0.75+0.45*uEnergy);
}
