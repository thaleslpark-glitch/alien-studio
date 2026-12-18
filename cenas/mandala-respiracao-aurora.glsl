// arquivo: cenas/mandala-respiracao-aurora.glsl
// @nome Respiração de aurora
// @estilo mandala
// @energia 3
// @combina fluido-oleo-neon, organico-agua-viva, tunel-cristal
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float breath=0.12*sin(uPhase*0.35)+0.12*uBass*uIntensity;
    vec2 q=p*rot(0.04*sin(uTime*0.35)+uPhase*0.02);
    q*=1.0-breath-0.08*uKick*uIntensity;
    float r=length(q), a=atan(q.y,q.x);
    float pet=abs(sin(a*6.0+1.6*sin(r*4.0-uPhase*0.5)));
    float tendril=abs(sin(a*12.0+r*9.0-uPhase));
    float halo=abs(sin(r*14.0-uPhase*1.3));
    vec3 col=cosPal(a/TAU+r*0.4+uTime*0.04,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(abs(pet-0.18),14.0);
    col+=psyPal(r*0.8-uTime*0.04)*glow(abs(tendril-0.12),17.0)*0.65;
    col+=psyPal(a/TAU-uTime*0.05)*glow(abs(halo-0.1),20.0)*0.45;
    col+=vec3(0.3,0.9,1.0)*glow(r,5.0)*(0.25+uAir);
    col+=vec3(1.0,0.45,0.2)*glow(r-(1.2-uBeat*0.35),22.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.5)*glow(r-uDrop*1.5,6.0)*uDrop*0.8;
    return max(col,anterior(p*rot(0.006)*(0.995))*0.86)*(0.75+0.35*uEnergy);
}
