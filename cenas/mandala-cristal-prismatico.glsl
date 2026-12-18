// arquivo: cenas/mandala-cristal-prismatico.glsl
// @nome Mandala de cristal prismático
// @estilo mandala
// @energia 4
// @combina tunel-cristal, geometrico-flor-de-metatron, fractal-julia-flor
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=kale(p*rot(uPhase*0.045),12.0);
    float r=length(q);
    float a=atan(q.y,q.x);
    float facet=abs(q.x-0.48-0.12*cos(q.y*18.0+uPhase));
    float star=abs(sin(a*6.0+r*12.0-uPhase));
    float ring=abs(sin(r*19.0-uPhase*2.0));
    vec3 col=cosPal(q.x*1.3+q.y*0.8+uTime*0.09,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.33,0.67))*glow(facet,18.0);
    col+=psyPal(a/TAU+r*0.4-uTime*0.05)*glow(abs(star-0.12),20.0);
    col+=psyPal(r*0.7+uTime*0.07)*glow(abs(ring-0.1),24.0)*0.7;
    col+=vec3(0.8,0.95,1.0)*glow(facet-0.025,45.0)*0.7;
    col+=vec3(0.5,0.9,1.0)*glow(r-(0.9-uBeat*0.3),24.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.1)*glow(r-uDrop*2.1,6.0)*uDrop*1.2;
    return max(col,anterior(p*rot(-0.012)*(0.99))*0.78);
}
