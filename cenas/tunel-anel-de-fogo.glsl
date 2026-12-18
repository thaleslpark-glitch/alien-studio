// arquivo: cenas/tunel-anel-de-fogo.glsl
// @nome Túnel de anéis de fogo
// @estilo tunel
// @energia 5
// @combina mandala-coracao-de-chamas, explosao-supernova, fluido-aurora
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.03+0.1*sin(uTime*0.4));
    float r=length(q);
    float a=atan(q.y,q.x);
    float z=1.0/(r+0.1)-uPhase*0.4;
    float ring=abs(fract(z*0.15)-0.5);
    float flame=abs(sin(a*7.0+z*0.25+1.2*sin(a*3.0-uPhase)));
    float vein=abs(sin(z*0.8+a*4.0));
    vec3 col=cosPal(z*0.13+uTime*0.07,vec3(0.65,0.18,0.03),vec3(0.5),vec3(1.0),vec3(0.0,0.1,0.25))*glow(ring-0.13,18.0);
    col+=psyPal(a/TAU+z*0.06+uTime*0.04)*glow(flame-0.1,18.0);
    col+=vec3(1.0,0.35,0.03)*glow(vein-0.1,20.0)*0.65;
    col+=vec3(1.0,0.8,0.28)*glow(r-(0.9-uBeat*0.4),25.0)*uKick*uIntensity;
    col+=psyPal(z*0.1+uDrop)*uDrop*1.2;
    return max(col,anterior(p*rot(0.012)*(0.985-0.01*uKick))*0.84);
}
