// arquivo: cenas/geometrico-grade-impossivel.glsl
// @nome Grade impossível em rotação
// @estilo geometrico
// @energia 5
// @combina glitch-pixel-sort, mandala-dupla-rotacao, tunel-cristal
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p*rot(0.08*sin(uTime*0.25)+uPhase*0.018);
    float bend=0.15*sin(q.y*4.0+uPhase*0.12);
    q.x+=bend;
    vec2 cell=abs(fract(q*vec2(7.0,6.0)+0.5)-0.5);
    float grid=min(abs(cell.x-0.08),abs(cell.y-0.08));
    float diag=abs(fract((q.x+q.y)*5.0+uPhase*0.025)-0.5);
    float diamond=abs(abs(q.x)+abs(q.y)-0.62);
    float pulse=0.5+0.5*sin(uPhase*0.15+floor(q.x*7.0+q.y*6.0));
    vec3 col=psyPal(q.x*0.4-q.y*0.3+uTime*0.06)*glow(grid,24.0)*(0.5+pulse);
    col+=cosPal(diag+uTime*0.05,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.27,0.6))*glow(diag-0.08,20.0);
    col+=psyPal(q.x+q.y+uTime*0.05)*glow(diamond-0.04,18.0)*0.75;
    col+=vec3(1.0,0.7,0.3)*glow(length(p)-(0.95-uBeat*0.35),24.0)*uKick*uIntensity;
    col+=psyPal(length(p)-uDrop*1.8)*glow(length(p)-uDrop*1.8,6.0)*uDrop;
    return max(col,anterior(p*rot(-0.01)*(0.99))*0.82);
}
