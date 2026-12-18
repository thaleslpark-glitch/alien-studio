// arquivo: cenas/mandala-lua-caleidoscopica.glsl
// @nome Lua caleidoscópica
// @estilo mandala
// @energia 4
// @combina tunel-cristal, geometrico-flor-de-metatron, organico-agua-viva
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=kale(p*rot(uPhase*0.03),10.0);
    float r=length(q), a=atan(q.y,q.x);
    float moon=abs(r-(0.58+0.16*cos(a*5.0+uPhase*0.4)));
    float crater=abs(sin(r*28.0+a*3.0-uPhase));
    float orbital=abs(sin(r*13.0-uPhase*1.5));
    vec3 col=cosPal(a/TAU+r*0.4+uTime*0.05,vec3(0.35,0.35,0.65),vec3(0.5),vec3(1.0),vec3(0.0,0.2,0.45))*glow(moon,16.0);
    col+=psyPal(a/TAU+uTime*0.04)*glow(abs(crater-0.12),19.0)*0.6;
    col+=psyPal(r-uTime*0.07)*glow(abs(orbital-0.08),22.0)*0.65;
    col+=vec3(0.55,0.8,1.0)*glow(r,7.0)*(0.2+uAir);
    col+=vec3(0.9,0.75,1.0)*glow(r-(1.0-uBeat*0.4),24.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.8)*glow(r-uDrop*1.8,6.0)*uDrop;
    return max(col,anterior(p*rot(0.007)*(0.99))*0.83);
}
