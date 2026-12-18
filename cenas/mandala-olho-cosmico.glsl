// arquivo: cenas/mandala-olho-cosmico.glsl
// @nome Olho cósmico de mil pétalas
// @estilo mandala
// @energia 4
// @combina geometrico-flor-de-metatron, tunel-lua-caleidoscopica, fractal-julia-flor
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(-uPhase*0.035+0.08*sin(uTime*0.4));
    float r=length(q);
    float a=atan(q.y,q.x);
    float n=14.0;
    float w=a*n+1.7*sin(r*5.0-uPhase*0.5);
    float iris=abs(r-(0.44+0.18*cos(w)));
    float lashes=abs(sin(w*0.5+r*8.0));
    float rings=abs(sin(r*22.0-uPhase*2.0));
    vec3 col=cosPal(w/TAU+uTime*0.08,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.2,0.4))*glow(iris,16.0);
    col+=psyPal(a/TAU+uPhase*0.04)*glow(abs(lashes-0.2),17.0)*0.7;
    col+=psyPal(r*0.8-uTime*0.1)*glow(abs(rings-0.08),24.0)*0.5;
    col+=vec3(0.55,0.8,1.0)*glow(r,8.0)*(0.3+uAir);
    col+=vec3(1.0,0.25,0.55)*glow(r-(0.85+uKick*0.16),20.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.8)*glow(r-uDrop*1.8,7.0)*uDrop;
    return max(col,anterior(p*rot(0.01)*(0.99))*0.82);
}
