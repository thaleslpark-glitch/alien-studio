// arquivo: cenas/fluido-aurora.glsl
// @nome Aurora líquida
// @estilo fluido
// @energia 4
// @combina mandala-respiracao-aurora, tunel-pulso-nebuloso, organico-agua-viva
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    q.x+=0.16*sin(p.y*4.0-uPhase*0.18)+0.08*sin(p.y*10.0+uTime*0.5);
    q.y+=0.12*sin(p.x*3.0+uPhase*0.16)+0.06*cos(p.x*8.0-uTime*0.6);
    float wave=abs(sin(q.x*5.0+q.y*3.0+2.0*sin(q.y*4.0-uPhase*0.2)));
    float filament=abs(sin(q.x*13.0+sin(q.y*7.0+uPhase*0.15)));
    float cloud=0.5+0.5*sin(q.x*3.0-q.y*4.0+uTime*0.15);
    vec3 col=cosPal(cloud+uTime*0.06,vec3(0.2,0.55,0.8),vec3(0.5),vec3(1.0),vec3(0.0,0.25,0.6))*glow(wave-0.12,12.0);
    col+=psyPal(q.y*0.4+q.x*0.2+uTime*0.05)*glow(filament-0.1,18.0)*0.7;
    col+=vec3(0.3,1.0,0.85)*glow(length(q)-0.7,6.0)*0.25;
    col+=vec3(0.9,0.6,0.25)*glow(length(q)-(0.85-uBeat*0.35),22.0)*uKick*uIntensity;
    col+=psyPal(q.x+uDrop)*uDrop*0.6;
    return max(col,anterior(p+vec2(0.006*sin(uPhase*0.1),0.0))*0.86);
}
