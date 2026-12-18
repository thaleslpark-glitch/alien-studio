// arquivo: cenas/mandala-flor-do-vortice.glsl
// @nome Flor do vórtice infinito
// @estilo mandala
// @energia 5
// @combina tunel-lua-caleidoscopica, fractal-julia-flor, explosao-supernova
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.055);
    float r=length(q), a=atan(q.y,q.x);
    float spiral=abs(fract(a/TAU*4.0+log(r+0.08)*1.2-uPhase*0.04)-0.5);
    float bloom=abs(sin(a*8.0+3.0*sin(r*5.0-uPhase)));
    float ring=abs(sin(r*20.0-uPhase*2.2));
    vec3 col=psyPal(spiral*2.0+uTime*0.08)*glow(spiral-0.12,24.0);
    col+=cosPal(a/TAU+r*0.5-uTime*0.06,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.6))*glow(abs(bloom-0.12),18.0);
    col+=psyPal(r-uTime*0.08)*glow(abs(ring-0.1),22.0)*0.65;
    col+=vec3(1.0,0.65,0.2)*glow(r-(1.0-uBeat*0.55),27.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.0-uTime*0.1)*glow(r-uDrop*2.0,6.0)*uDrop*1.7;
    return max(col,anterior(p*rot(0.014)*(0.985-0.012*uKick))*0.84);
}
