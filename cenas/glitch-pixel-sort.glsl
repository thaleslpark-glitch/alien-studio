// arquivo: cenas/glitch-pixel-sort.glsl
// @nome Pixel sort em arco-íris
// @estilo glitch
// @energia 4
// @combina geometrico-grade-impossivel, fractal-mandelbrot-neon, tunel-cristal
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float band=floor((p.y+1.0)*18.0);
    float tick=floor(uTime*3.0);
    float h=hash(vec2(band,tick));
    float sort=step(0.62,h)*(0.08+0.45*uKick*uIntensity+0.2*uDrop);
    vec2 q=p+vec2(sort*(hash(vec2(band,2.0))-0.5),0.0);
    float quant=floor((q.x+1.0)*42.0)/42.0;
    float smear=abs(fract(quant*5.0+q.y*2.0+uPhase*0.05)-0.5);
    float scan=abs(fract((q.y+1.0)*64.0)-0.5);
    float blocks=step(0.68,hash(floor(q*vec2(12.0,10.0))+tick));
    vec3 col=psyPal(quant*0.5+q.y*0.35+uTime*0.06)*glow(smear-0.12,16.0);
    col+=cosPal(scan*2.0+uTime*0.04,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.25,0.6))*glow(scan-0.06,18.0)*0.4;
    col+=psyPal(q.x+q.y+uTime*0.04)*blocks*0.35;
    col+=vec3(1.0,0.8,0.3)*glow(length(p)-(0.9-uBeat*0.3),22.0)*uKick*uIntensity;
    vec3 prev=vec3(anterior(q+vec2(0.025,0.0)).r,anterior(q).g,anterior(q-vec2(0.025,0.0)).b);
    return max(col,prev*0.82)+psyPal(q.y+uDrop)*uDrop*0.6;
}
