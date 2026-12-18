// arquivo: cenas/mandala-coroa-de-espinhos.glsl
// @nome Coroa de espinhos cromáticos
// @estilo mandala
// @energia 5
// @combina explosao-supernova, fractal-julia-flor, geometrico-flor-de-metatron
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(uPhase*0.04);
    float r=length(q), a=atan(q.y,q.x);
    float spike=abs(r-(0.52+0.28*pow(abs(cos(a*9.0+uPhase)),5.0)));
    float inner=abs(r-(0.25+0.11*sin(a*18.0-uPhase)));
    float mesh=abs(sin(a*18.0+r*14.0+uPhase*1.3));
    vec3 col=psyPal(a/TAU+r*0.5-uTime*0.06)*glow(spike,15.0);
    col+=cosPal(a/TAU-r*0.3+uTime*0.08,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.25,0.55))*glow(inner,18.0);
    col+=psyPal(r+uTime*0.08)*glow(abs(mesh-0.1),22.0)*0.65;
    col+=vec3(1.0,0.75,0.25)*glow(r-(1.15-uBeat*0.5),26.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*2.2)*glow(r-uDrop*2.2,6.0)*uDrop*1.8;
    return max(col,anterior(p*rot(0.015)*(0.985-0.01*uKick))*0.8);
}
