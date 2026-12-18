// arquivo: cenas/organico-mariposas-neon.glsl
// @nome Mariposas bioluminescentes
// @estilo organico
// @energia 4
// @combina fluido-plasma-coral, geometrico-flor-de-metatron, mandala-flor-de-vidro
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(0.05*sin(uTime*0.3));
    float r=length(q), a=atan(q.y,q.x);
    float wing=abs(q.y-0.28*sin(q.x*5.0+uPhase*0.12)*cos(q.x*2.0));
    float vein=abs(sin(q.x*17.0+sin(q.y*10.0+uPhase*0.1)));
    float antenna=abs(sin(a*16.0+uPhase*0.08+r*8.0));
    float flutter=0.5+0.5*sin(uPhase*0.35+sin(q.x*3.0));
    vec3 col=cosPal(q.x*0.5+q.y*0.7+uTime*0.05,vec3(0.35,0.15,0.7),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(wing,14.0)*flutter;
    col+=psyPal(a/TAU+uTime*0.05)*glow(vein-0.1,20.0)*0.7;
    col+=vec3(0.5,1.0,0.8)*glow(antenna-0.12,18.0)*0.5;
    col+=vec3(1.0,0.65,0.3)*glow(r-(0.95-uBeat*0.3),22.0)*uKick*uIntensity;
    col+=psyPal(q.x+uDrop)*uDrop*0.8;
    return max(col,anterior(p*rot(0.006)*(0.995))*0.86);
}
