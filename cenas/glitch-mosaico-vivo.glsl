// arquivo: cenas/glitch-mosaico-vivo.glsl
// @nome Mosaico vivo em pane
// @estilo glitch
// @energia 5
// @combina fractal-ifs-kaleido, explosao-flor-de-faiscas, geometrico-grade-impossivel
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float tick=floor(uTime*2.0);
    vec2 cell=floor(p*vec2(10.0,8.0));
    float h=hash(cell+tick);
    vec2 q=p;
    if(h>0.76-0.22*uKick) q+=vec2(hash(cell*1.3),hash(cell*2.1))*0.28-0.14;
    vec2 local=fract(q*vec2(10.0,8.0))-0.5;
    float diamond=abs(abs(local.x)+abs(local.y)-0.28);
    float cross=abs(local.x*local.y);
    float gate=step(0.62,h);
    float hue=hash(cell*1.7)+uTime*0.08+uHue;
    vec3 col=psyPal(hue+local.x*0.3)*glow(diamond-0.04,19.0)*gate;
    col+=cosPal(hue+local.y*0.4,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.68))*glow(cross-0.015,22.0)*(1.0-gate*0.4);
    col+=vec3(0.9,0.95,1.0)*step(0.93,hash(cell+tick+4.0))*(0.2+uAir);
    vec3 prev=anterior(q+vec2(0.012*uKick,0.0));
    col=max(col,prev*0.78);
    col+=psyPal(length(p)-uDrop*1.8)*glow(length(p)-uDrop*1.8,6.0)*uDrop;
    return col;
}
