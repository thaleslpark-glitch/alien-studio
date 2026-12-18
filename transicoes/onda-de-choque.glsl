// arquivo: transicoes/onda-de-choque.glsl
// @id onda-de-choque
// @nome Onda de choque
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0);
    float r=length(c);
    float ring=abs(r-e*1.7);
    float push=0.035*glow(ring,18.0)*sin(PI*e);
    vec2 dir=c/(r+0.001);
    vec3 d=de(uv-dir*push);
    vec3 p=para(uv+dir*push);
    float m=smoothstep(e*1.5-0.12,e*1.5+0.12,r);
    return mix(d,p,m)+psyPal(r-e*1.7)*glow(ring,22.0)*sin(PI*e)*0.35;
}
