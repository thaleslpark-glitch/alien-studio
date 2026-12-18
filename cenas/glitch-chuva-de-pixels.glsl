// arquivo: cenas/glitch-chuva-de-pixels.glsl
// @nome Chuva de pixels cromáticos
// @estilo glitch
// @energia 5
// @combina explosao-chuva-de-cometas, fractal-ifs-kaleido, mandala-fractal-lotus
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float beat=floor(uTime*2.0);
    float row=floor((p.y+1.0)*24.0);
    float shift=(hash(vec2(row,beat))-0.5)*(0.12+0.65*uKick*uIntensity+0.25*uDrop);
    vec2 q=p+vec2(shift,0.0);
    vec2 cell=floor(q*vec2(18.0,14.0)+hash1(beat)*9.0);
    float h=hash(cell+beat);
    if(h>0.78-0.2*uBass) q+=(vec2(hash(cell*1.7),hash(cell*2.3))-0.5)*(0.1+0.35*uKick);
    float grid=abs(sin(q.x*22.0+uPhase*0.7))*abs(sin(q.y*16.0-uPhase*0.45));
    float bars=abs(sin(q.x*8.0+floor(q.y*12.0)*0.2+uTime));
    vec3 col=psyPal(q.x*0.25+q.y*0.2+uTime*0.08)*glow(grid-0.72,8.0);
    col+=cosPal(bars+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.67))*step(0.76,bars)*0.6;
    col+=vec3(0.9,0.95,1.0)*step(0.94,hash(floor(q*vec2(70.0,45.0))+beat))*(0.2+uAir);
    vec3 prev=vec3(anterior(q+vec2(0.018+uKick*0.035,0.0)).r,anterior(q).g,anterior(q-vec2(0.018+uKick*0.035,0.0)).b);
    col=max(col,prev*0.84);
    col+=psyPal(q.y+uDrop)*uDrop*step(0.5,hash(vec2(row,beat)))*0.8;
    return col*(0.8+0.35*uEnergy);
}
