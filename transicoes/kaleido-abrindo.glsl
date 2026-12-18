// arquivo: transicoes/kaleido-abrindo.glsl
// @id kaleido-abrindo
// @nome Caleidoscópio que se abre
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0);
    float a=atan(c.y,c.x);
    float r=length(c);
    float fold=abs(fract(a/TAU*8.0+0.5)-0.5);
    vec2 w=0.5+vec2(cos(a+fold*e*1.2),sin(a+fold*e*1.2))*r*(1.0+0.35*(1.0-e));
    float m=smoothstep(e*1.4-0.15,e*1.4+0.15,r+0.12*sin(a*8.0+uTime));
    return mix(de(mix(uv,w,1.0-e)),para(mix(w,uv,e)),m);
}
