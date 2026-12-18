// arquivo: cenas/tunel-cristal.glsl
// @nome Túnel de cristal prismático
// @estilo tunel
// @energia 5
// @combina mandala-cristal-prismatico, explosao-supernova, fluido-oleo-neon
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.035);
    float r=length(q);
    float a=atan(q.y,q.x);
    float z=1.0/(r+0.08)-uPhase*0.35;
    float facets=abs(sin(a*12.0+sin(z*0.45)*1.5));
    float rings=abs(fract(z*0.18)-0.5);
    float spokes=abs(sin(a*12.0+z*0.12));
    vec3 col=psyPal(z*0.12+uTime*0.08)*glow(rings-0.12,20.0);
    col+=cosPal(a/TAU+z*0.04+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.33,0.67))*glow(facets-0.12,16.0);
    col+=psyPal(z*0.08)*glow(spokes-0.08,24.0)*0.55;
    col+=vec3(1.0,0.75,0.35)*glow(r-(0.9-uBeat*0.35),24.0)*uKick*uIntensity;
    col+=psyPal(z*0.12+uDrop)*uDrop*0.75;
    return max(col,anterior(p*rot(0.01)*(0.99))*0.8);
}
