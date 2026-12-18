// arquivo: transicoes/pixels-reorganizados.glsl
// @id pixels-reorganizados
// @nome Pixels que se reorganizam
vec3 transicao(vec2 uv, float k){
    float e=k*k*(3.0-2.0*k);
    vec2 cell=floor(uv*vec2(22.0,14.0));
    float h=hash(cell+uSeed);
    vec2 local=fract(uv*vec2(22.0,14.0));
    float delay=h*0.42;
    float m=smoothstep(delay,delay+0.58,e);
    vec2 fromUv=(cell+local)/vec2(22.0,14.0);
    vec2 toUv=(cell+mix(local,vec2(1.0)-local,m))/vec2(22.0,14.0);
    vec3 d=de(mix(uv,fromUv,1.0-m));
    vec3 p=para(mix(toUv,uv,m));
    return mix(d,p,m);
}
