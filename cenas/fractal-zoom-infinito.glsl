// arquivo: cenas/fractal-zoom-infinito.glsl
// @nome Zoom fractal infinito
// @estilo fractal
// @energia 4
// @combina tunel-cristal, mandala-flor-do-vortice, fluido-tinta-de-galaxia
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float zoom=1.0+0.28*sin(uPhase*0.08)+0.18*uBass*uIntensity;
    vec2 z=p*zoom*rot(uPhase*0.018);
    float trap=1.0;
    float rings=0.0;
    for(int i=0;i<6;i++){
        z=abs(z);
        z=z*1.9-vec2(0.86,0.62);
        z*=rot(0.25+0.08*sin(uTime*0.2));
        trap=min(trap,abs(length(z)-0.55));
        rings+=length(z)*0.08;
    }
    float edge=glow(trap-0.04,21.0);
    float hue=rings+log(length(z)+0.1)*0.08-uTime*0.05;
    vec3 col=cosPal(hue,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.66))*edge;
    col+=psyPal(rings+uTime*0.06)*glow(abs(sin(hue*9.0))-0.08,22.0)*0.55;
    col+=vec3(0.9,0.72,0.3)*glow(length(p)-(0.9-uBeat*0.35),23.0)*uKick*uIntensity;
    col+=psyPal(rings+uDrop)*uDrop*0.8;
    return max(col,anterior(p*rot(0.009)*(0.99-0.01*uKick))*0.86);
}
