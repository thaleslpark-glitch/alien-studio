// arquivo: cenas/glitch-rgb-deslocado.glsl
// @nome RGB deslocado em tempestade
// @estilo glitch
// @energia 5
// @combina explosao-onda-de-choque, fluido-oleo-neon, mandala-coracao-de-chamas
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float row=floor((p.y+1.0)*15.0);
    float beat=floor(uTime*2.5);
    float shift=(hash(vec2(row,beat))-0.5)*(0.04+0.4*uKick*uIntensity+0.3*uDrop);
    vec2 q=p+vec2(shift,0.0);
    float wave=abs(sin(q.x*15.0+q.y*7.0+uPhase*0.6));
    float block=step(0.8,hash(floor(q*vec2(10.0,8.0))+beat));
    float s=0.012+uKick*0.05+uDrop*0.025;
    float r=anterior(q+vec2(s,0.0)).r;
    float g=anterior(q).g;
    float b=anterior(q-vec2(s,0.0)).b;
    vec3 col=vec3(r,g,b)*0.82;
    col+=psyPal(q.x*0.3+q.y*0.25+uTime*0.08)*glow(wave-0.1,14.0);
    col+=psyPal(q.y*0.6+uTime*0.04)*block*0.5;
    col+=vec3(1.0,0.85,0.4)*glow(length(p)-(0.85-uBeat*0.3),24.0)*uKick*uIntensity;
    col+=psyPal(q.x+uDrop)*uDrop*0.9;
    return col;
}
