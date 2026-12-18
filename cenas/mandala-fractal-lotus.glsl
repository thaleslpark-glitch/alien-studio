// arquivo: cenas/mandala-fractal-lotus.glsl
// @nome Lótus fractal sem fim
// @estilo mandala
// @energia 5
// @combina fractal-julia-flor, tunel-lua-caleidoscopica, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*(1.0+0.08*sin(uPhase*0.2));
    q*=rot(uPhase*0.03);
    float r=length(q);
    float a=atan(q.y,q.x);
    float n=10.0;
    float pet=abs(sin(a*n*0.5+r*5.0-uPhase));
    float fold=abs(fract(log(r+0.08)*2.2-a/TAU*n+uPhase*0.08)-0.5);
    float lace=abs(sin(a*n+r*18.0+2.0*sin(a*n*0.5-uPhase)));
    vec3 col=psyPal(r*0.6-uPhase*0.07+pet*0.2)*glow(abs(pet-0.22),17.0);
    col+=cosPal(fold*2.0+uTime*0.08,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.1,0.25))*glow(fold-0.12,22.0);
    col+=psyPal(a/TAU+uTime*0.06)*glow(abs(lace-0.12),23.0)*0.6;
    col+=vec3(1.0,0.55,0.12)*glow(r-(1.1-uBeat*0.6),25.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.8)*glow(r-uDrop*1.8,7.0)*uDrop*1.7;
    return max(col,anterior(q*rot(0.013)*(0.985-0.01*uKick))*0.84);
}
