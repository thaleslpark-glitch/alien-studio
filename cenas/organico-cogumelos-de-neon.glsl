// arquivo: cenas/organico-cogumelos-de-neon.glsl
// @nome Floresta de cogumelos neon
// @estilo organico
// @energia 4
// @combina fluido-aurora, fractal-ifs-kaleido, glitch-chuva-de-pixels
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    q.x+=0.1*sin(q.y*4.0+uPhase*0.1);
    float stem=abs(q.x-0.22*sin(q.y*3.0+uPhase*0.08));
    float cap=abs(q.y-(0.18+0.12*cos(q.x*7.0+uPhase*0.1)));
    float spots=step(0.88,hash(floor(q*vec2(24.0,18.0))+floor(uTime*0.5)));
    float spores=step(0.96,hash(floor(q*vec2(48.0,36.0))+floor(uTime*2.0)));
    float gill=abs(sin(q.x*30.0+q.y*4.0+uPhase*0.08));
    vec3 col=cosPal(q.x*0.5+uTime*0.05,vec3(0.45,0.15,0.6),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.68))*glow(cap,15.0);
    col+=psyPal(q.y*0.5+uTime*0.05)*glow(stem-0.035,19.0);
    col+=vec3(1.0,0.65,0.35)*glow(gill-0.1,20.0)*0.45;
    col+=vec3(1.0,0.9,0.5)*spots*0.35+vec3(0.5,1.0,0.8)*spores*(0.25+uAir);
    col+=vec3(0.5,0.8,1.0)*glow(length(q)-(0.9-uBeat*0.3),22.0)*uKick*uIntensity;
    col+=psyPal(q.x+uDrop)*uDrop*0.7;
    return max(col,anterior(p+vec2(0.004*sin(uPhase*0.08),0.0))*0.84);
}
