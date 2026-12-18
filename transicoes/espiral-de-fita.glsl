// arquivo: transicoes/espiral-de-fita.glsl
// @id espiral-de-fita
// @nome Espiral de fita
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0);
    float r=length(c);
    float a=atan(c.y,c.x);
    float twist=(1.0-e)*1.8+e*1.8;
    vec2 wa=0.5+vec2(cos(a+twist*(1.0-e)),sin(a+twist*(1.0-e)))*r;
    vec2 wb=0.5+vec2(cos(a-twist*e),sin(a-twist*e))*r;
    float stripe=0.5+0.5*sin(a*5.0+r*12.0-uTime);
    float m=smoothstep(e*1.35-0.2,e*1.35+0.2,fract(a/TAU+r*0.7));
    vec3 d=de(mix(uv,wa,1.0-e*0.35));
    vec3 p=para(mix(wb,uv,e*0.35));
    return mix(d,p,m)+psyPal(stripe+uTime*0.05)*glow(stripe-0.95,20.0)*sin(PI*e)*0.3;
}
