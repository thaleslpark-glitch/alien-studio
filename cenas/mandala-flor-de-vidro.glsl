// arquivo: cenas/mandala-flor-de-vidro.glsl
// @nome Flor de vidro iridescente
// @estilo mandala
// @energia 4
// @combina geometrico-flor-de-metatron, tunel-cristal, organico-mariposas-neon
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=kale(p*rot(-uPhase*0.04),8.0);
    float r=length(q), a=atan(q.y,q.x);
    float petal=abs(q.y-(0.32*sin(q.x*5.0+uPhase*0.4)));
    float ribs=abs(sin(q.x*26.0+uPhase+sin(q.y*10.0)));
    float rim=abs(sin(r*16.0-uPhase*1.6));
    vec3 col=cosPal(q.x*1.4+q.y*0.9+uTime*0.06,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.35,0.7))*glow(petal,17.0);
    col+=psyPal(a/TAU+q.x*0.5+uTime*0.04)*glow(abs(ribs-0.1),22.0)*0.65;
    col+=psyPal(r*0.8-uTime*0.06)*glow(abs(rim-0.08),21.0)*0.6;
    col+=vec3(0.7,0.9,1.0)*glow(petal-0.025,40.0);
    col+=vec3(0.4,0.9,1.0)*glow(r-(0.95-uBeat*0.4),25.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.7)*glow(r-uDrop*1.7,6.0)*uDrop;
    return max(col,anterior(p*rot(0.01)*(0.99))*0.8);
}
