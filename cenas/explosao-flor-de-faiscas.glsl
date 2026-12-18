// arquivo: cenas/explosao-flor-de-faiscas.glsl
// @nome Flor explosiva de faíscas
// @estilo explosao
// @energia 5
// @combina mandala-coroa-de-espinhos, geometrico-flor-de-metatron, glitch-chuva-de-pixels
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.025);
    float r=length(q), a=atan(q.y,q.x);
    float petals=abs(sin(a*11.0+uPhase*0.35+r*5.0));
    float rays=abs(sin(a*29.0+uTime*2.0+r*9.0));
    float spark=step(0.91,hash(floor(q*vec2(38.0,27.0))+floor(uTime*4.0)));
    float burst=uDrop*(0.7+0.3*sin(uTime*7.0))+uKick*uIntensity*0.25;
    float ring=abs(r-(0.4+burst+0.12*sin(a*11.0+uPhase)));
    vec3 col=psyPal(a/TAU+r*0.5+uTime*0.08)*glow(abs(petals-0.12),18.0);
    col+=cosPal(rays+uTime*0.06,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(ring,24.0)*(0.5+uDrop);
    col+=vec3(1.0,0.9,0.55)*spark*(0.3+uAir+uDrop);
    col+=vec3(1.0,0.65,0.2)*glow(r-(0.95-uBeat*0.4),25.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.0)*glow(r-uDrop*2.0,7.0)*uDrop*1.4;
    return max(col,anterior(p*rot(0.012)*(0.985))*0.8);
}
