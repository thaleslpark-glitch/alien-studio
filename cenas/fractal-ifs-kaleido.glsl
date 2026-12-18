// arquivo: cenas/fractal-ifs-kaleido.glsl
// @nome IFS caleidoscópico de neon
// @estilo fractal
// @energia 5
// @combina mandala-fractal-lotus, glitch-chuva-de-pixels, tunel-cristal
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 z=kale(p*1.35,7.0);
    z*=rot(uPhase*0.02);
    float trap=1.0;
    float orbit=0.0;
    for(int i=0;i<7;i++){
        z=abs(z);
        z=z*1.72-vec2(0.72+0.08*sin(uTime*0.2),0.48);
        z*=rot(0.18*sin(uPhase*0.05)+0.25);
        trap=min(trap,abs(z.x-z.y));
        orbit+=length(z)*0.04;
    }
    float veins=abs(sin(orbit*8.0+uPhase*0.12));
    vec3 col=psyPal(orbit+uTime*0.08)*glow(trap-0.04,20.0);
    col+=cosPal(atan(z.y,z.x)/TAU+orbit+uTime*0.04,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.28,0.62))*glow(veins-0.1,20.0)*0.7;
    col+=vec3(1.0,0.65,0.25)*glow(length(p)-(0.95-uBeat*0.45),24.0)*uKick*uIntensity;
    col+=psyPal(orbit+uDrop)*uDrop*0.9;
    return max(col,anterior(p*rot(0.01)*(0.985))*0.83);
}
