// arquivo: cenas/fractal-mandelbrot-neon.glsl
// @nome Mandelbrot neon pulsante
// @estilo fractal
// @energia 4
// @combina mandala-cristal-prismatico, tunel-cristal, geometrico-flor-de-metatron
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 c=p*1.35+vec2(-0.45,0.0);
    c*=rot(uPhase*0.015);
    vec2 z=vec2(0.0);
    float trap=1.0;
    float iter=0.0;
    for(int i=0;i<8;i++){
        z=vec2(z.x*z.x-z.y*z.y,2.0*z.x*z.y)+c;
        trap=min(trap,abs(z.x*z.y));
        iter+=1.0;
    }
    float edge=glow(min(trap,abs(length(z)-1.0)),18.0);
    float bands=0.5+0.5*cos(iter*0.8+length(z)*2.0-uTime*0.08);
    vec3 col=cosPal(iter*0.12+bands*0.3+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.33,0.67))*edge;
    col+=psyPal(atan(z.y,z.x)/TAU+uTime*0.04)*glow(trap-0.025,24.0)*0.7;
    col+=vec3(0.3,0.85,1.0)*glow(length(p)-(0.85-uBeat*0.3),22.0)*uKick*uIntensity;
    col+=psyPal(iter*0.15+uDrop)*uDrop*0.7;
    return max(col,anterior(p*rot(-0.006)*(0.995))*0.84);
}
