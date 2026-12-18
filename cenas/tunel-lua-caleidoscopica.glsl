// arquivo: cenas/tunel-lua-caleidoscopica.glsl
// @nome Túnel de luas caleidoscópicas
// @estilo tunel
// @energia 4
// @combina mandala-lua-caleidoscopica, organico-agua-viva, fractal-julia-flor
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=kale(p*rot(uPhase*0.025),8.0);
    float r=length(q);
    float a=atan(q.y,q.x);
    float z=1.0/(r+0.12)+uPhase*0.24;
    float orbit=abs(fract(z*0.16+a/TAU*2.0)-0.5);
    float crescent=abs(sin(a*4.0+z*0.3));
    float ripple=abs(sin(z*1.8-uTime));
    vec3 col=cosPal(z*0.08+uTime*0.04,vec3(0.38,0.36,0.64),vec3(0.5),vec3(1.0),vec3(0.0,0.2,0.48))*glow(orbit-0.13,18.0);
    col+=psyPal(a/TAU+z*0.05)*glow(crescent-0.16,15.0);
    col+=psyPal(z*0.1-uTime*0.05)*glow(ripple-0.12,22.0)*0.5;
    col+=vec3(0.55,0.8,1.0)*glow(r,6.0)*(0.25+uAir);
    col+=vec3(0.9,0.75,1.0)*glow(r-(0.8-uBeat*0.3),24.0)*uKick*uIntensity;
    col+=psyPal(z*0.1+uDrop)*uDrop;
    return max(col,anterior(p*rot(-0.008)*(0.99))*0.82);
}
