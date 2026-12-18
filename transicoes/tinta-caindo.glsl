// arquivo: transicoes/tinta-caindo.glsl
// @id tinta-caindo
// @nome Cortina de tinta
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    float n=noise(vec2(uv.x*8.0+uTime*0.1,0.0))*0.16;
    float edge=e*1.35-0.18+n+0.035*sin(uv.x*31.0+uTime);
    float m=smoothstep(edge-0.025,edge+0.025,uv.y);
    vec3 d=de(uv+vec2(0.0,e*0.12));
    vec3 p=para(uv-vec2(0.0,(1.0-e)*0.12));
    return mix(d,p,m);
}
