// arquivo: cenas/imagem-sonho-caleidoscopico.glsl
// @nome Sonho caleidoscópico sobre a imagem
// @estilo imagem
// @energia 4
// @combina mandala-olho-cosmico, fluido-aurora, glitch-pixel-sort
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=kale(p*rot(uPhase*0.025),8.0);
    float r=length(q), a=atan(q.y,q.x);
    float warp=0.025*sin(a*8.0+uPhase*0.12)+0.02*sin(r*18.0-uTime*0.5);
    vec2 uv=0.5+q*0.45+warp*vec2(cos(a),sin(a));
    uv+=0.025*vec2(sin(q.y*8.0+uTime*0.4),cos(q.x*7.0-uTime*0.35));
    vec3 src=imagem(uv);
    float rings=abs(sin(r*18.0-uPhase*1.5));
    float lace=abs(sin(a*8.0+r*9.0-uPhase));
    vec3 col=src*(0.62+0.55*psyPal(a/TAU+uTime*0.05));
    col+=psyPal(r*0.8-uTime*0.06)*glow(abs(rings-0.1),21.0)*0.7;
    col+=cosPal(a/TAU+r*0.4+uTime*0.04,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(abs(lace-0.1),18.0)*0.45;
    col+=vec3(1.0,0.8,0.3)*glow(r-(0.9-uBeat*0.3),22.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.8)*glow(r-uDrop*1.8,6.0)*uDrop;
    return mix(col,anterior(p*rot(0.006)*(0.995))*0.85,0.28);
}
