// arquivo: transicoes/chuva-de-glitch.glsl
// @id chuva-de-glitch
// @nome Chuva de glitch
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    float row=floor(uv.y*32.0);
    float h=hash(vec2(row,uSeed));
    float offset=(h-0.5)*0.08*sin(PI*e);
    vec2 shifted=uv+vec2(offset,0.0);
    float n=noise(uv*vec2(7.0,18.0)+uTime*0.2);
    float m=smoothstep(e-0.18,e+0.18,uv.x+0.18*(n-0.5));
    vec3 d=de(mix(uv,shifted,1.0-e));
    vec3 p=para(mix(shifted,uv,e));
    return mix(d,p,m);
}
