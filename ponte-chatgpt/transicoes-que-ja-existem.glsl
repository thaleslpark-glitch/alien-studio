// Transições que já vêm no estúdio (exemplos do formato). Não repita estes ids.
// @id dissolver
// @nome Dissolver em fumaça
vec3 transicao(vec2 uv,float k){ float n=noise(uv*6.0+uTime*0.3)*0.6+noise(uv*17.0)*0.4; float m=smoothstep(k*1.3-0.3,k*1.3,n); return mix(para(uv),de(uv),m); }
// @id zoom
// @nome Mergulho (zoom)
vec3 transicao(vec2 uv,float k){ vec2 c=uv-0.5; float e=k*k*(3.0-2.0*k); vec3 a=vec3(0),b=vec3(0);
  for(int i=0;i<8;i++){ float f=float(i)/8.0; a+=de(0.5+c*(1.0-e*0.6*f)); b+=para(0.5+c*(1.0+(1.0-e)*0.8*f)); }
  return mix(a/8.0,b/8.0,e); }
// @id espiral
// @nome Espiral
vec3 transicao(vec2 uv,float k){ vec2 c=(uv-0.5)*vec2(uRes.x/uRes.y,1.0); float a=atan(c.y,c.x)/TAU+0.5,r=length(c);
  float m=smoothstep(0.0,0.08,fract(a+r*1.5)-1.0+k*1.25); return mix(de(uv),para(uv),clamp(m+step(0.98,k),0.0,1.0)); }
// @id derreter
// @nome Derreter
vec3 transicao(vec2 uv,float k){ float off=noise(vec2(uv.x*9.0,0.0))*0.5+0.5; float y=uv.y+k*(1.0+off)*1.2;
  vec3 a=y>1.0?para(uv):de(vec2(uv.x,uv.y+k*off*0.6)); return mix(a,para(uv),smoothstep(0.75,1.0,k)); }
