// arquivo: cenas/geometrico-flor-de-metatron.glsl
// @nome Flor de Metatron em neon
// @estilo geometrico
// @energia 4
// @combina mandala-cristal-prismatico, fractal-ifs-kaleido, organico-mariposas-neon
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.025);
    float r=length(q), a=atan(q.y,q.x);
    float spokes=abs(sin(a*6.0));
    float circles=abs(sin(r*13.0+2.0*cos(a*6.0)-uPhase*0.5));
    float lattice=abs(sin(q.x*8.0+q.y*4.62)*sin(q.y*9.24-uPhase*0.2));
    float rings=abs(sin(r*21.0-uPhase*1.7));
    vec3 col=cosPal(a/TAU+r*0.5+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(circles-0.1,18.0);
    col+=psyPal(a/TAU+uTime*0.07)*glow(spokes-0.08,20.0)*0.65;
    col+=psyPal(q.x+q.y+uTime*0.04)*glow(lattice-0.08,24.0)*0.5;
    col+=psyPal(r-uTime*0.06)*glow(abs(rings-0.08),22.0)*0.6;
    col+=vec3(0.4,0.9,1.0)*glow(r-(0.9-uBeat*0.35),23.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.8)*glow(r-uDrop*1.8,6.0)*uDrop;
    return max(col,anterior(p*rot(0.008)*(0.99))*0.82);
}
