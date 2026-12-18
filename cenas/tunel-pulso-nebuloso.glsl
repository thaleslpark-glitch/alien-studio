// arquivo: cenas/tunel-pulso-nebuloso.glsl
// @nome Túnel de pulsos nebulosos
// @estilo tunel
// @energia 4
// @combina fluido-aurora, mandala-respiracao-aurora, organico-agua-viva
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    float pulse=0.12*sin(uPhase*0.3)+0.1*uBass*uIntensity;
    vec2 q=p*(1.0-pulse)*rot(uPhase*0.02);
    float r=length(q);
    float a=atan(q.y,q.x);
    float z=1.0/(r+0.14)-uPhase*0.25;
    float bands=abs(fract(z*0.13+a/TAU*3.0+0.1*sin(a*5.0))-0.5);
    float wave=abs(sin(z*0.7+3.0*sin(a*4.0-uPhase)));
    vec3 col=psyPal(z*0.1+uTime*0.04)*glow(bands-0.16,16.0);
    col+=cosPal(a/TAU+z*0.04+uTime*0.05,vec3(0.45,0.5,0.62),vec3(0.5),vec3(1.0),vec3(0.0,0.35,0.7))*glow(wave-0.12,16.0);
    col+=vec3(0.25,0.75,1.0)*glow(r,5.0)*(0.3+uAir);
    col+=vec3(0.8,0.95,1.0)*glow(r-(0.85-uBeat*0.3),22.0)*uKick*uIntensity;
    col+=psyPal(z*0.1+uDrop)*uDrop*0.8;
    return max(col,anterior(p*rot(0.006)*(0.995))*0.88);
}
