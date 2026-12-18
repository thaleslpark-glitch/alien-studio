// arquivo: cenas/fractal-julia-flor.glsl
// @nome Flor de Julia caleidoscópica
// @estilo fractal
// @energia 5
// @combina mandala-fractal-lotus, tunel-lua-caleidoscopica, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 z=p*1.25;
    z*=rot(uPhase*0.02);
    float trap=1.0;
    float iter=0.0;
    for(int i=0;i<7;i++){
        z=vec2(z.x*z.x-z.y*z.y,2.0*z.x*z.y)+vec2(-0.38+0.08*sin(uTime*0.2),0.62+0.06*cos(uTime*0.17));
        z=abs(z);
        trap=min(trap,abs(length(z)-0.45));
        iter+=1.0;
    }
    float edge=glow(trap,20.0);
    float bands=0.5+0.5*sin(iter*0.7+log(length(z)+0.1)*5.0-uPhase*0.08);
    vec3 col=psyPal(iter*0.13+bands*0.25+uTime*0.06)*edge;
    col+=cosPal(bands+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.65))*glow(trap-0.04,25.0);
    col+=vec3(1.0,0.65,0.25)*glow(length(p)-(0.9-uBeat*0.4),24.0)*uKick*uIntensity;
    col+=psyPal(length(p)-uDrop*1.8)*glow(length(p)-uDrop*1.8,6.0)*uDrop;
    return max(col,anterior(p*rot(0.008)*(0.99))*0.82);
}
