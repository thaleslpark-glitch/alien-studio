// arquivo: transicoes/torcao-cromatica.glsl
// @id torcao-cromatica
// @nome Torção cromática
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0);
    float r=length(c);
    float a=atan(c.y,c.x);
    float twist=(1.0-e)*2.2*exp(-r*1.3)+e*2.2*exp(-r*1.3);
    vec2 wa=0.5+vec2(cos(a+twist*(1.0-e)),sin(a+twist*(1.0-e)))*r;
    vec2 wb=0.5+vec2(cos(a-twist*e),sin(a-twist*e))*r;
    return mix(de(mix(uv,wa,1.0-e)),para(mix(wb,uv,e)),e);
}
