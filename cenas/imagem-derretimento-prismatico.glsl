// arquivo: cenas/imagem-derretimento-prismatico.glsl
// @nome Derretimento prismático da imagem
// @estilo imagem
// @energia 5
// @combina fluido-tinta-de-galaxia, glitch-datamosh-infinito, explosao-onda-de-choque
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    float melt=0.07*sin(q.x*7.0+uPhase*0.12)+0.04*sin(q.x*17.0-uTime*0.35);
    float tear=0.03*sin(q.y*11.0+uPhase*0.08);
    q.y+=melt+tear+uKick*uIntensity*0.025*sin(q.x*24.0);
    q.x+=0.035*sin(q.y*8.0-uPhase*0.1);
    float split=0.008+0.025*uKick+0.025*uDrop;
    vec2 uv=0.5+q*0.48;
    vec3 src=vec3(imagem(uv+vec2(split,0.0)).r,imagem(uv).g,imagem(uv-vec2(split,0.0)).b);
    float bands=abs(sin(q.y*16.0+uPhase*0.3));
    float ripple=abs(sin(length(q)*20.0-uPhase*1.4));
    vec3 col=src*(0.75+0.35*psyPal(q.x*0.25+q.y*0.3+uTime*0.05));
    col+=psyPal(q.y*0.5+uTime*0.05)*glow(bands-0.1,17.0)*0.55;
    col+=cosPal(ripple+uTime*0.06,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.3,0.67))*glow(ripple-0.08,21.0)*0.5;
    col+=vec3(1.0,0.75,0.3)*glow(length(q)-(0.9-uBeat*0.35),23.0)*uKick*uIntensity;
    col+=psyPal(length(q)-uDrop*1.8)*glow(length(q)-uDrop*1.8,6.0)*uDrop;
    return max(col,anterior(p+vec2(0.006*sin(uPhase*0.1),0.0))*0.78);
}
