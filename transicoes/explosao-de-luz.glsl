// arquivo: transicoes/explosao-de-luz.glsl
// @id explosao-de-luz
// @nome Explosão de luz
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0);
    float r=length(c);
    float a=atan(c.y,c.x);
    float radius=0.02+e*1.65;
    float edge=smoothstep(radius+0.12,radius-0.12,r+0.08*sin(a*17.0+uTime));
    vec3 d=de(uv);
    vec3 p=para(uv);
    vec3 flash=vec3(1.0,0.7,0.28)*glow(r-radius,22.0)*sin(PI*e);
    return mix(d,p,edge)+flash;
}
