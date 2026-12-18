// arquivo: cenas/organico-agua-viva.glsl
// @nome Água-viva de luz viva
// @estilo organico
// @energia 3
// @combina tunel-pulso-nebuloso, mandala-respiracao-aurora, fluido-aurora
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    q.y+=0.12*sin(q.x*5.0-uPhase*0.13);
    float r=length(q-vec2(0.0,0.18));
    float a=atan(q.y-0.18,q.x);
    float bell=abs(r-(0.3+0.09*cos(a*5.0+uPhase*0.12)));
    float tentacle=abs(sin(q.x*18.0+2.0*sin(q.y*4.0+uPhase*0.15)));
    float curtain=abs(sin(q.x*11.0+sin(q.y*7.0-uPhase*0.1)));
    vec3 col=cosPal(a/TAU+uTime*0.05,vec3(0.15,0.5,0.75),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.68))*glow(bell,15.0);
    col+=psyPal(q.y*0.45+uTime*0.06)*glow(tentacle-0.12,17.0)*0.65;
    col+=vec3(0.3,1.0,0.9)*glow(curtain-0.1,18.0)*0.5;
    col+=vec3(0.55,0.8,1.0)*glow(length(q),5.0)*(0.18+uAir);
    col+=vec3(0.9,0.75,1.0)*glow(length(q)-(0.9-uBeat*0.3),22.0)*uKick*uIntensity;
    col+=psyPal(q.y+uDrop)*uDrop*0.7;
    return max(col,anterior(p*rot(0.005)*(0.996))*0.88);
}
