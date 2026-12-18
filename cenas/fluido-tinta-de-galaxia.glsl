// arquivo: cenas/fluido-tinta-de-galaxia.glsl
// @nome Tinta de galáxia
// @estilo fluido
// @energia 4
// @combina mandala-flor-do-vortice, fractal-julia-flor, tunel-anel-de-fogo
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(0.04*sin(uTime*0.3)+uPhase*0.018);
    float r=length(q);
    float a=atan(q.y,q.x);
    float warp=sin(q.x*4.0+uPhase*0.15)+cos(q.y*5.0-uPhase*0.13);
    float swirl=sin(a*3.0+log(r+0.12)*4.0-uPhase*0.04+warp);
    float eddy=abs(sin(warp*1.8+swirl));
    float veins=abs(sin(a*7.0+warp*3.0+uTime*0.2));
    vec3 col=cosPal(swirl*0.18+uTime*0.06,vec3(0.2,0.08,0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.35,0.7))*glow(eddy-0.08,13.0);
    col+=psyPal(a/TAU+warp*0.12+uTime*0.05)*glow(veins-0.12,19.0)*0.6;
    col+=vec3(0.6,0.8,1.0)*glow(r,5.0)*(0.2+uAir);
    col+=vec3(1.0,0.55,0.2)*glow(r-(0.9-uBeat*0.4),22.0)*uKick*uIntensity;
    col+=psyPal(swirl+uDrop)*uDrop;
    return max(col,anterior(p*rot(0.01)*(0.99))*0.87);
}
