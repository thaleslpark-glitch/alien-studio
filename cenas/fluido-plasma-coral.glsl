// arquivo: cenas/fluido-plasma-coral.glsl
// @nome Plasma coral iridescente
// @estilo fluido
// @energia 5
// @combina organico-mariposas-neon, mandala-serpentes-de-luz, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    q+=0.1*vec2(sin(p.y*6.0+uPhase*0.2),sin(p.x*5.0-uPhase*0.17));
    float f=sin(q.x*6.0+uPhase*0.1)+cos(q.y*7.0-uPhase*0.12);
    float g=sin((q.x+q.y)*5.0+2.0*sin(q.x*3.0-uTime*0.4));
    float fil=abs(sin(f*2.0+g*1.4));
    float cells=abs(sin(q.x*9.0+sin(q.y*8.0+uPhase*0.1)));
    vec3 col=psyPal(f*0.16+g*0.15+uTime*0.06)*glow(fil-0.08,14.0);
    col+=cosPal(g*0.18+uTime*0.05,vec3(0.5,0.16,0.25),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.55))*glow(cells-0.12,20.0)*0.7;
    col+=vec3(1.0,0.3,0.18)*glow(length(q)-(0.9-uBeat*0.35),22.0)*uKick*uIntensity;
    col+=psyPal(f*0.2+uDrop)*uDrop*0.8;
    return max(col,anterior(p*rot(0.006)*(0.995))*0.85);
}
