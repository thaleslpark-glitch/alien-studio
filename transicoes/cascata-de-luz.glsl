// arquivo: transicoes/cascata-de-luz.glsl
// @id cascata-de-luz
// @nome Cascata de luz
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    float n=noise(vec2(uv.x*12.0,uv.y*3.0+uTime*0.15));
    float front=e*1.45-0.2+0.07*sin(uv.x*18.0+uTime*0.3)+0.1*n;
    float m=smoothstep(front-0.03,front+0.03,uv.y);
    vec2 drift=vec2(0.035*sin(uv.y*9.0+uTime),-0.025*sin(uv.x*10.0+uTime));
    vec3 d=de(uv+drift*(1.0-e));
    vec3 p=para(uv-drift*e);
    vec3 light=psyPal(uv.x+uTime*0.06)*glow(uv.y-front,18.0)*sin(PI*e);
    return mix(d,p,m)+light*0.35;
}
