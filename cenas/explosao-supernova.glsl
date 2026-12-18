// archivo: cenas/explosao-supernova.glsl
// @nome Supernova de arco-íris
// @estilo explosao
// @energia 5
// @combina mandala-coracao-de-chamas, tunel-anel-de-fogo, glitch-chuva-de-pixels
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.02);
    float r=length(q), a=atan(q.y,q.x);
    float pulse=uDrop*(1.5+0.3*sin(uTime*8.0))+uKick*uIntensity*0.35;
    float shock=abs(r-(0.25+uBeat*1.5+pulse));
    float rays=abs(sin(a*18.0+uPhase*0.8+2.0*sin(a*5.0)));
    float shards=abs(sin(a*31.0+r*12.0-uPhase));
    vec3 col=psyPal(a/TAU+r*0.35+uTime*0.1)*glow(shock,18.0)*(0.8+uKick*uIntensity+uDrop);
    col+=cosPal(rays+uTime*0.08,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.25,0.6))*glow(shards-0.12,17.0)*0.8;
    col+=vec3(1.0,0.82,0.38)*glow(r-(0.35+uKick*0.9),25.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.4)*glow(r-uDrop*2.4,7.0)*uDrop*2.0;
    col+=vec3(1.0,0.45,0.12)*glow(r,5.0)*(0.25+uBass);
    return max(col,anterior(p*rot(0.012)*(0.985-0.015*uKick))*0.78);
}
