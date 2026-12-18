// arquivo: transicoes/portal-de-luz.glsl
// @id portal-de-luz
// @nome Portal de luz
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0);
    float r=length(c);
    float a=atan(c.y,c.x)/TAU;
    float edge=0.5+0.5*sin(a*9.0-r*8.0+uTime*0.5);
    float m=smoothstep(e*1.7-0.18,e*1.7+0.18,1.0-r+0.16*edge);
    vec3 d=de(uv+0.02*(1.0-e)*vec2(c.y,-c.x));
    vec3 p=para(uv-0.02*e*vec2(c.y,-c.x));
    vec3 glowCol=psyPal(a+r*0.5+uTime*0.05)*glow(r-(1.0-e),18.0);
    return mix(d,p,m)+glowCol*sin(PI*e)*0.55;
}
