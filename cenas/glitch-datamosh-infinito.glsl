// arquivo: cenas/glitch-datamosh-infinito.glsl
// @nome Datamosh de horizonte líquido
// @estilo glitch
// @energia 5
// @combina mandala-flor-do-vortice, fluido-tinta-de-galaxia, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(0.015*sin(uTime*0.4)+uKick*0.06);
    float band=floor((q.y+1.0)*10.0);
    float drift=(hash(vec2(band,floor(uTime*1.5)))-0.5)*(0.08+uKick*0.45+uDrop*0.3);
    q.x+=drift;
    float r=length(q);
    float a=atan(q.y,q.x);
    float spiral=abs(fract(a/TAU+log(r+0.1)*1.3-uPhase*0.025)-0.5);
    float smear=abs(sin(q.x*6.0+q.y*4.0+uTime*0.6));
    float block=step(0.72,hash(floor(q*vec2(9.0,7.0))+floor(uTime*2.0)));
    vec3 col=psyPal(a/TAU+r*0.4+uTime*0.06)*glow(spiral-0.12,20.0);
    col+=cosPal(smear+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(smear-0.1,15.0)*0.55;
    vec3 prev=anterior(q*rot(0.012)*(0.99-0.02*uKick));
    col=max(col,prev*0.9);
    col+=psyPal(q.x+q.y+uTime*0.08)*block*(0.3+uDrop);
    col+=psyPal(r-uDrop*2.0)*glow(r-uDrop*2.0,6.0)*uDrop;
    return col;
}
