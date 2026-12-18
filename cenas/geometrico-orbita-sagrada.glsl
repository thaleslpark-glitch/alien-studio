// archivo: cenas/geometrico-orbita-sagrada.glsl
// @nome Órbitas sagradas
// @estilo geometrico
// @energia 4
// @combina mandala-olho-cosmico, tunel-lua-caleidoscopica, fractal-mandelbrot-neon
// @autor ChatGPT
vec3 cena(vec2 p, float t){
    vec2 q=p;
    float r=length(q), a=atan(q.y,q.x);
    float orbit1=abs(r-(0.38+0.18*cos(a*3.0+uPhase*0.12)));
    float orbit2=abs(r-(0.55+0.17*cos(a*5.0-uPhase*0.1+PI)));
    float nodes=abs(sin(a*12.0+uPhase*0.08));
    float web=abs(sin(a*6.0+r*15.0-uPhase*0.4));
    vec3 col=cosPal(a/TAU+r*0.6+uTime*0.06,vec3(0.5),vec3(0.5),vec3(1.0),vec3(0.0,0.33,0.67))*glow(orbit1,17.0);
    col+=psyPal(a/TAU-r*0.5-uTime*0.04)*glow(orbit2,17.0);
    col+=psyPal(r+uTime*0.07)*glow(abs(nodes-0.1),22.0)*0.55;
    col+=vec3(0.8,0.95,1.0)*glow(web-0.08,20.0)*0.55;
    col+=vec3(1.0,0.8,0.25)*glow(r-(0.9-uBeat*0.35),24.0)*uKick*uIntensity;
    col+=psyPal(r-uDrop*1.7)*glow(r-uDrop*1.7,6.0)*uDrop;
    return max(col,anterior(p*rot(0.007)*(0.99))*0.84);
}
