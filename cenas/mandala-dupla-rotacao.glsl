// arquivo: cenas/mandala-dupla-rotacao.glsl
// @nome Mandala de órbitas contrárias
// @estilo mandala
// @energia 4
// @combina tunel-lua-caleidoscopica, fluido-oleo-neon, geometrico-flor-de-metatron
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    vec2 qa=q*rot(uPhase*0.07);
    vec2 qb=q*rot(-uPhase*0.11+0.2*sin(uTime*0.3));
    float ra=length(qa), rb=length(qb);
    float aa=atan(qa.y,qa.x), ab=atan(qb.y,qb.x);
    float x=abs(sin(aa*8.0+ra*12.0-uPhase));
    float y=abs(sin(ab*12.0-rb*10.0+uPhase*1.4));
    float ringA=abs(sin(ra*17.0-uPhase*2.0));
    float ringB=abs(sin(rb*23.0+uPhase*1.6));
    vec3 col=psyPal(aa/TAU+ra*0.5+uTime*0.06)*glow(abs(x-0.12),18.0);
    col+=cosPal(ab/TAU-rb*0.5-uTime*0.08,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.1,0.3,0.5))*glow(abs(y-0.16),19.0);
    col+=psyPal(ra-rb+uTime*0.04)*(glow(abs(ringA-0.08),22.0)+glow(abs(ringB-0.08),22.0))*0.6;
    col+=vec3(1.0,0.8,0.25)*glow(ra-(1.0-uBeat*0.4),24.0)*uKick*uIntensity;
    col+=psyPal(rb-uDrop*2.0)*glow(rb-uDrop*2.0,6.0)*uDrop;
    return max(col,anterior(p*rot(0.008)*(0.99))*0.8);
}
