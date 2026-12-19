// GERADO por montar-extensao.py a partir do index.html. Não edite aqui.
"use strict";
// Resolução automática: engasgou, baixa; 8 s de folga, sobe um degrau. Se engasgar logo depois de subir, espera 1 min para tentar de novo.
function ajustaEscala(Q,esc,dt,min,max){
  if(dt>1)return esc;  // janela escondida não conta como engasgo
  Q.subiu=(Q.subiu||0)+dt;Q.espera=Math.max(0,(Q.espera||0)-dt);
  if(dt>1/26){Q.lento=(Q.lento||0)+dt;Q.folga=0;}else{Q.lento=Math.max(0,(Q.lento||0)-dt*0.5);Q.folga=dt<1/45?(Q.folga||0)+dt:Math.max(0,(Q.folga||0)-dt);}
  if(Q.lento>1.5&&esc>min){Q.lento=0;if(Q.degrau&&Q.subiu<10)Q.espera=60;Q.degrau=0;return Math.max(min,+(esc-0.1).toFixed(2));}
  if(Q.folga>8&&!Q.espera&&esc<max){Q.folga=0;Q.subiu=0;Q.degrau=1;return Math.min(max,+(esc+0.1).toFixed(2));}
  return esc;}
var PRESETS=[
 {name:'Mandala de águas-vivas',fam:'Psicodélico',src:'aguaviva',pal:0,strong:1,fx:{kale:[10,'none',0],feedback:[0.7,'none',0],fbZoom:[0.006,'bass',0.02],fbRot:[0.003,'kick',0.01]}},
 {name:'Rosácea de amanitas',fam:'Psicodélico',src:'amanita',pal:1,strong:1,fx:{kale:[12,'none',0],feedback:[0.8,'none',0],fbZoom:[0.02,'bass',0.03],fbRot:[0.0,'kick',0.03]}},
 {name:'Mariposa caleidoscópica',fam:'Psicodélico',src:'mariposa',pal:2,strong:1,fx:{kale:[6,'none',0],feedback:[0.5,'none',0],fbZoom:[0.004,'bass',0.015]}},
 {name:'Mariposa noturna',fam:'Psicodélico',src:'mariposa',pal:1,fx:{feedback:[0.45,'none',0],warp:[0.002,'mid',0.01]},breakFx:{kale:4}},
 {name:'Água-viva abissal',fam:'Psicodélico',src:'aguaviva',pal:0,strong:1,fx:{feedback:[0.7,'none',0],fbZoom:[-0.004,'bass',0.01],warp:[0.003,'mid',0.008]}},
 {name:'Amanita bioluz',fam:'Psicodélico',src:'amanita',pal:1,fx:{feedback:[0.5,'none',0],fbZoom:[0.003,'bass',0.01]},breakFx:{kale:8}},
 {name:'Olho que tudo vê',fam:'Psicodélico',src:'olho',pal:0,strong:1,fx:{feedback:[0.55,'none',0],fbZoom:[0.01,'kick',0.03],fbRot:[0.003,'none',0]},breakFx:{kale:6}},
 {name:'Túnel de amanitas',fam:'Psicodélico',src:'amanita',pal:2,strong:1,fx:{kale:[8,'none',0],feedback:[0.75,'none',0],fbZoom:[0.015,'kick',0.03],fbRot:[0.004,'none',0]}},
 {name:'Sinal limpo',fam:'Glitch',src:'texto',pal:3,mono:1,sections:1,fx:{split:[0.002,'kick',0.025],scan:[0.12,'pres',0.5],static:[0.02,'air',0.35]}},
 {name:'Codec',fam:'Glitch',src:'texto',pal:3,mono:1,sections:1,fx:{split:[0.002,'kick',0.025],blocks:[0,'bass',0.9],sort:[0,'mid',0.7],scan:[0.1,'pres',0.4],static:[0.02,'air',0.3]}},
 {name:'Vitral em pane',fam:'Glitch',src:'mariposa',pal:3,mono:1,sections:1,fx:{kale:[8,'none',0],split:[0.002,'kick',0.03],blocks:[0,'bass',0.5],sort:[0,'mid',0.4],scan:[0.08,'pres',0.3]}},
 {name:'Mariposa datamosh',fam:'Glitch',src:'mariposa',pal:3,mono:1,sections:1,fx:{mosh:[0.4,'none',0],split:[0.002,'kick',0.02],blocks:[0,'bass',0.5]}},
 {name:'Olho em pane',fam:'Glitch',src:'olho',pal:3,mono:1,sections:1,fx:{split:[0.003,'kick',0.03],blocks:[0,'bass',0.6],scan:[0.15,'pres',0.4],static:[0.03,'air',0.3]}},
 {name:'Derretendo',fam:'Fontes',src:'pool',pal:0,tint:0.6,fx:{warp:[0.01,'bass',0.05],feedback:[0.7,'none',0],fbZoom:[0.008,'kick',0.02]}},
 {name:'Caleidoscópio',fam:'Fontes',src:'pool',pal:2,tint:0.3,fx:{kale:[8,'none',0],feedback:[0.4,'none',0],warp:[0.0,'mid',0.02]}},
 {name:'Imagem em glitch',fam:'Fontes',src:'pool',pal:3,mono:1,sections:1,tint:0,fx:{split:[0.002,'kick',0.03],blocks:[0,'bass',0.8],sort:[0,'mid',0.6],scan:[0.1,'pres',0.4],static:[0.02,'air',0.3]}},
 {name:'Original pulsando',fam:'Fontes',src:'pool',pal:0,tint:0,fx:{feedback:[0.3,'none',0],fbZoom:[0.0,'kick',0.02],split:[0.0,'kick',0.008]}},
 {name:'Arco-íris (kitsch)',fam:'Kitsch',src:'mariposa',pal:4,kitsch:1,fx:{kale:[12,'none',0],split:[0.01,'kick',0.03],feedback:[0.8,'none',0],fbRot:[0.02,'none',0],hueSpin:[0.3,'bass',1.5]}},
];
var SRC_TYPE={rosto:1,mariposa:1,aguaviva:2,amanita:3,olho:4,texto:5,pool:5};
var NIVEIS=['Simples','Detalhado','Rico','Extremo','Infinito'],NIVEL_PADRAO=4;
var SECS=['INTRO','BUILD','DROP','BREAK'];
var SEC_COLORS=['#2f6f73','#c8a24a','#e0475f','#6b5bd6'];
var GM=[[0.45,0,0,1,0.4],[0.5,0.6,0.5,1,1],[1,1,1,1,1],[0.15,0.1,0.1,0.3,0.2]];
var PAL_NAMES=['bioluz','amanita','fumaça','mono','arco-íris'];
var PAL_SWATCH=['linear-gradient(135deg,#0F2A2E,#3FA796,#9CFFB8)','linear-gradient(135deg,#2A1F2D,#8E1B1B,#EDE6D6)','linear-gradient(135deg,#3B342C,#C8A24A,#E9E1D3)','linear-gradient(135deg,#111,#888,#fff)','linear-gradient(135deg,#f0f,#0ff,#ff0)'];
function hash1(x){var s=Math.sin(x*127.1+311.7)*43758.5453;return s-Math.floor(s);}
// ---- cenas e transições em GLSL (escritas pelo ChatGPT, carregadas das pastas cenas/ e transicoes/) ----
var CENAS={},TRANS={};
function parseMeta(code){var m={},re=/\/\/\s*@(\w+)\s+([^\n]*)/g,x;while((x=re.exec(code)))m[x[1]]=x[2].trim();return m;}
function addCena(id,code){var m=parseMeta(code);id=m.id||id;CENAS[id]={id:id,code:code,meta:m,v:(CENAS[id]?CENAS[id].v+1:1)};return CENAS[id];}
function addTransFile(code,fallbackId){code.split(/(?=\/\/\s*@id\s)/).forEach(function(part){if(!/transicao\s*\(/.test(part))return;var m=parseMeta(part),id=m.id||fallbackId;TRANS[id]={id:id,code:part,meta:m,v:(TRANS[id]?TRANS[id].v+1:1)};});}
(function(){var b=document.getElementById('transBuiltin');if(b)addTransFile(b.textContent,'dissolver');})();

function createEngine(canvas){
  var gl=canvas.getContext('webgl',{antialias:false,alpha:false,premultipliedAlpha:false,preserveDrawingBuffer:false,powerPreference:'high-performance'});
  if(!gl)throw new Error('WebGL indisponível neste navegador');
  function txt(id){return document.getElementById(id).textContent;}
  function sh(type,src){var s=gl.createShader(type);gl.shaderSource(s,src);gl.compileShader(s);
    if(!gl.getShaderParameter(s,gl.COMPILE_STATUS))console.error(gl.getShaderInfoLog(s));return s;}
  function progSrc(fsSrc,tag){var p=gl.createProgram(),fs=gl.createShader(gl.FRAGMENT_SHADER);gl.shaderSource(fs,fsSrc);gl.compileShader(fs);
    if(!gl.getShaderParameter(fs,gl.COMPILE_STATUS)){var log=gl.getShaderInfoLog(fs);console.error('['+tag+'] '+log);return {err:log};}
    gl.attachShader(p,sh(gl.VERTEX_SHADER,txt('vs')));gl.attachShader(p,fs);gl.bindAttribLocation(p,0,'aPos');gl.linkProgram(p);
    if(!gl.getProgramParameter(p,gl.LINK_STATUS))return {err:gl.getProgramInfoLog(p)};var u={},n=gl.getProgramParameter(p,gl.ACTIVE_UNIFORMS);
    for(var i=0;i<n;i++){var info=gl.getActiveUniform(p,i);u[info.name]=gl.getUniformLocation(p,info.name);}return {p:p,u:u};}
  var cache={},api={espera:false},KP=gl.getExtension('KHR_parallel_shader_compile');
  // Cena rica compila em segundo plano; enquanto não fica pronta, aparece o grau mais alto já pronto. api.espera=true (exportar) espera por ela.
  function chave(id,nv){var c=CENAS[id];return 'r'+nv+':'+(c?id+':'+c.v:id);}
  function rica(id,nv){var c=CENAS[id],k=chave(id,nv),o=cache[k];
    if(!o){var p=gl.createProgram(),fs=gl.createShader(gl.FRAGMENT_SHADER);
      gl.shaderSource(fs,c?'#define NIVEL '+nv+'\n'+(/^(fluido|organico|glitch|explosao)$/.test(c.meta.estilo)?'#define LIVRE\n':'')+txt('cenaPrelude')+'\n'+c.code+'\n'+txt('camadas')+'\nvoid main(){ vec2 p=(gl_FragCoord.xy*2.0-uRes)/uRes.y; gl_FragColor=vec4(clamp(cenaRica(p,uTime),0.0,1.0),1.0); }':fonteSrc(nv,id));
      gl.compileShader(fs);gl.attachShader(p,sh(gl.VERTEX_SHADER,txt('vs')));gl.attachShader(p,fs);gl.bindAttribLocation(p,0,'aPos');gl.linkProgram(p);o=cache[k]={pend:p,fs:fs};if(KP&&!api.espera)return null;}
    if(o.pend){if(KP&&!api.espera&&!gl.getProgramParameter(o.pend,KP.COMPLETION_STATUS_KHR))return null;
      if(!gl.getProgramParameter(o.pend,gl.LINK_STATUS)){console.error('[grau '+nv+' '+id+'] '+(gl.getShaderInfoLog(o.fs)||gl.getProgramInfoLog(o.pend)));o=cache[k]={err:1};}
      else{var u={},n=gl.getProgramParameter(o.pend,gl.ACTIVE_UNIFORMS);for(var i=0;i<n;i++){var info=gl.getActiveUniform(o.pend,i);u[info.name]=gl.getUniformLocation(o.pend,info.name);}o=cache[k]={p:o.pend,u:u,t0:0};}}
    return o.err?null:o;}
  function melhor(id,nv){var r=rica(id,nv);if(r){if(!r.t0)r.t0=performance.now();return r;}
    for(var n=nv-1;n>1;n--){var o=cache[chave(id,n)];if(o&&o.p){var alvo=cache[chave(id,nv)];if(alvo)alvo.t0=1;return o;}}return null;}
  // formas antigas (mariposa, água-viva, amanita, olho) e imagens: a imagem passa direto, sem camadas
  var FORMAS=['','srcMariposa','srcAguaViva','srcAmanita','srcOlho'];
  function fonteSrc(nv,f){return '#define NIVEL '+nv+'\n'+(f?'#define FORMA '+f+'\n':'')+txt('fsSource')+'\n'+(nv>1?txt('camadas'):'')+'\nvoid main(){ vec2 p=(gl_FragCoord.xy*2.0-uRes)/uRes.y; vec3 c; if(uType>4.5){c=srcTexture(gl_FragCoord.xy/uRes);c=c/(1.0+c)*1.25;} else c='+(nv>1?'cenaRica':'cena')+'(p,uTime); gl_FragColor=vec4(c,1.0); }';}
  function cenaProg(id){var c=CENAS[id];if(!c)return null;var k='c:'+id+':'+c.v;if(!cache[k]){cache[k]=progSrc(txt('cenaPrelude')+'\n'+c.code+'\nvoid main(){ vec2 p=(gl_FragCoord.xy*2.0-uRes)/uRes.y; gl_FragColor=vec4(clamp(cena(p,uTime),0.0,1.0),1.0); }','cena '+id);c.err=cache[k].err||null;}return cache[k].err?null:cache[k];}
  function transProg(id){var c=TRANS[id];if(!c)return null;var k='t:'+id+':'+c.v;if(!cache[k]){cache[k]=progSrc(txt('transPrelude')+'\n'+c.code+'\nvoid main(){ vec2 uv=gl_FragCoord.xy/uRes; gl_FragColor=vec4(transicao(uv,uK),1.0); }','transição '+id);c.err=cache[k].err||null;}return cache[k].err?null:cache[k];}
  function prog(fsId){var p=gl.createProgram();gl.attachShader(p,sh(gl.VERTEX_SHADER,txt('vs')));gl.attachShader(p,sh(gl.FRAGMENT_SHADER,txt(fsId)));
    gl.bindAttribLocation(p,0,'aPos');gl.linkProgram(p);var u={},n=gl.getProgramParameter(p,gl.ACTIVE_UNIFORMS);
    for(var i=0;i<n;i++){var info=gl.getActiveUniform(p,i);u[info.name]=gl.getUniformLocation(p,info.name);}return {p:p,u:u};}
  var PS,PF,PP,texObj,fbos=[],srcF=null,srcA=null,srcB=null,W=0,H=0,cur=0,lost=false,lastKey=null;
  function texParams(){[[gl.TEXTURE_MIN_FILTER,gl.LINEAR],[gl.TEXTURE_MAG_FILTER,gl.LINEAR],[gl.TEXTURE_WRAP_S,gl.CLAMP_TO_EDGE],[gl.TEXTURE_WRAP_T,gl.CLAMP_TO_EDGE]].forEach(function(a){gl.texParameteri(gl.TEXTURE_2D,a[0],a[1]);});}
  function makeFbo(w,h){var t=gl.createTexture();gl.bindTexture(gl.TEXTURE_2D,t);gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA,w,h,0,gl.RGBA,gl.UNSIGNED_BYTE,null);texParams();
    var f=gl.createFramebuffer();gl.bindFramebuffer(gl.FRAMEBUFFER,f);gl.framebufferTexture2D(gl.FRAMEBUFFER,gl.COLOR_ATTACHMENT0,gl.TEXTURE_2D,t,0);
    gl.clearColor(0,0,0,1);gl.clear(gl.COLOR_BUFFER_BIT);return {t:t,f:f};}
  function init(){PS=progSrc(fonteSrc(1),'formas');PF=prog('fsFx');PP=prog('fsPost');
    gl.bindBuffer(gl.ARRAY_BUFFER,gl.createBuffer());gl.bufferData(gl.ARRAY_BUFFER,new Float32Array([-1,-1,3,-1,-1,3]),gl.STATIC_DRAW);
    gl.enableVertexAttribArray(0);gl.vertexAttribPointer(0,2,gl.FLOAT,false,0,0);
    texObj=gl.createTexture();gl.bindTexture(gl.TEXTURE_2D,texObj);texParams();
    gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA,1,1,0,gl.RGBA,gl.UNSIGNED_BYTE,new Uint8Array([0,0,0,255]));
    gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL,true);fbos=[];srcF=srcA=srcB=null;W=H=0;lastKey=null;cache={};KP=gl.getExtension('KHR_parallel_shader_compile');}
  init();
  canvas.addEventListener('webglcontextlost',function(e){e.preventDefault();lost=true;});
  canvas.addEventListener('webglcontextrestored',function(){init();lost=false;});
  function setSize(w,h){w=Math.max(16,Math.round(w/2)*2);h=Math.max(16,Math.round(h/2)*2);if(w===W&&h===H&&fbos.length)return;
    if(!lost){fbos.concat([srcF,srcA,srcB]).forEach(function(o){if(o){gl.deleteTexture(o.t);gl.deleteFramebuffer(o.f);}});}
    canvas.width=w;canvas.height=h;W=w;H=h;fbos=[makeFbo(w,h),makeFbo(w,h)];srcF=makeFbo(w,h);srcA=makeFbo(w,h);srcB=makeFbo(w,h);}
  function clear(){fbos.forEach(function(o){gl.bindFramebuffer(gl.FRAMEBUFFER,o.f);gl.clearColor(0,0,0,1);gl.clear(gl.COLOR_BUFFER_BIT);});}
  function U(u,list){for(var k in list){if(u[k])gl.uniform1f(u[k],list[k]);}}
  // desenha a "fonte" de uma cena: uma cena GLSL (cenas/) ou uma das formas antigas
  function drawSrc(S,target){var nv=S.nivel||1,rc=nv>1&&(!S.glsl||CENAS[S.glsl])?melhor(S.glsl||FORMAS[S.type]||'srcMariposa',nv):null,cp=S.glsl?(rc||cenaProg(S.glsl)):null,P=cp||rc||PS,u=P.u;
    gl.bindFramebuffer(gl.FRAMEBUFFER,target.f);gl.viewport(0,0,W,H);gl.useProgram(P.p);
    gl.activeTexture(gl.TEXTURE0);gl.bindTexture(gl.TEXTURE_2D,texObj);gl.uniform1i(u.uTex,0);gl.uniform2f(u.uRes,W,H);
    if(cp||rc){gl.activeTexture(gl.TEXTURE1);gl.bindTexture(gl.TEXTURE_2D,fbos[cur].t);gl.uniform1i(u.uPrev,1);}
    U(u,{uTime:S.time,uPhase:S.phase,uKick:S.kick,uBass:S.bass,uMid:S.mid,uAir:S.air,uType:S.type,uPal:S.pal,uHue:S.hue,uTint:S.tint,uTexAspect:S.texAspect,
      uBeat:S.beat||0,uBar:S.bar||0,uPres:S.pres||0,uEnergy:S.energy||0,uSec:S.sec||0,uSecT:S.secT||0,uDrop:S.drop||0,uSeed:S.seed||0,uIntensity:S.intensity||1,uHasTex:S.hasTex||0,uRico:rc&&!api.espera?Math.min(1,(performance.now()-rc.t0)/900):1});
    gl.drawArrays(gl.TRIANGLES,0,3);}
  function render(fs){
    if(lost||!W)return false;
    var S=fs.src,X=fs.fx;
    if(fs.tex&&(fs.tex.dynamic||fs.tex.key!==lastKey)){gl.bindTexture(gl.TEXTURE_2D,texObj);try{gl.texImage2D(gl.TEXTURE_2D,0,gl.RGBA,gl.RGBA,gl.UNSIGNED_BYTE,fs.tex.el);}catch(e){}lastKey=fs.tex.key;}
    var tr=fs.tr,tp=tr&&tr.prev?transProg(tr.id):null;
    if(tp){drawSrc(tr.prev,srcA);drawSrc(S,srcB);gl.bindFramebuffer(gl.FRAMEBUFFER,srcF.f);gl.viewport(0,0,W,H);gl.useProgram(tp.p);var tu=tp.u;
      gl.activeTexture(gl.TEXTURE0);gl.bindTexture(gl.TEXTURE_2D,srcA.t);gl.uniform1i(tu.uFrom,0);gl.activeTexture(gl.TEXTURE1);gl.bindTexture(gl.TEXTURE_2D,srcB.t);gl.uniform1i(tu.uTo,1);
      gl.uniform2f(tu.uRes,W,H);U(tu,{uTime:S.time,uK:tr.k,uKick:S.kick,uBass:S.bass,uSeed:S.seed||0});gl.drawArrays(gl.TRIANGLES,0,3);}
    else drawSrc(S,srcF);
    var src=fbos[cur],dst=fbos[1-cur],u;
    gl.bindFramebuffer(gl.FRAMEBUFFER,dst.f);gl.useProgram(PF.p);u=PF.u;
    gl.activeTexture(gl.TEXTURE0);gl.bindTexture(gl.TEXTURE_2D,srcF.t);gl.uniform1i(u.uSrc,0);
    gl.activeTexture(gl.TEXTURE1);gl.bindTexture(gl.TEXTURE_2D,src.t);gl.uniform1i(u.uPrev,1);
    gl.uniform2f(u.uRes,W,H);gl.uniform3f(u.uAccent,1.0,0.18,0.30);
    U(u,{uTime:S.time,uSeed:X.seed,uHold:X.hold,uKale:X.kale,uWarp:X.warp,uSplit:X.split,uBlocks:X.blocks,uSort:X.sort,uScan:X.scan,uStatic:X.static,uMosh:X.mosh,
      uPoster:X.poster,uInvert:X.invert,uFeedback:X.feedback,uFbZoom:X.fbZoom,uFbRot:X.fbRot,uMono:X.mono,uKitsch:X.kitsch,uHueSpin:X.hueSpin});
    gl.drawArrays(gl.TRIANGLES,0,3);cur=1-cur;
    gl.bindFramebuffer(gl.FRAMEBUFFER,null);gl.viewport(0,0,W,H);gl.useProgram(PP.p);
    gl.activeTexture(gl.TEXTURE0);gl.bindTexture(gl.TEXTURE_2D,dst.t);gl.uniform1i(PP.u.uTex,0);gl.uniform2f(PP.u.uRes,W,H);
    U(PP.u,{uFlash:fs.post.flash,uFade:fs.post.fade});
    gl.drawArrays(gl.TRIANGLES,0,3);
    return true;}
  return Object.assign(api,{aquece:function(id,nv){if(nv>1&&!lost)rica(id,nv);},canvas:canvas,setSize:setSize,render:render,clear:clear,isLost:function(){return lost;},check:function(kind,id){var r=kind==='trans'?transProg(id):cenaProg(id);return r?null:((kind==='trans'?TRANS:CENAS)[id]||{}).err||'não existe';}});
}

// fonte "texto" do glitch: o título da música + grade + rastros do som
function makeTextSource(){
  var c=document.createElement('canvas');c.width=640;c.height=360;var x=c.getContext('2d');
  return {canvas:c,draw:function(F,t,info){
    x.fillStyle='#000';x.fillRect(0,0,640,360);x.strokeStyle='rgba(255,255,255,0.07)';x.beginPath();
    for(var gx=0;gx<=640;gx+=32){x.moveTo(gx+.5,0);x.lineTo(gx+.5,360);}for(var gy=0;gy<=360;gy+=32){x.moveTo(0,gy+.5);x.lineTo(640,gy+.5);}x.stroke();
    var f=F(t);x.strokeStyle='rgba(255,255,255,0.35)';x.beginPath();x.arc(320,166,70+f.bass*40,0,Math.PI*2);x.stroke();
    var title=(info.title||'alien_addiction').slice(0,26);x.fillStyle='#fff';x.textAlign='center';x.textBaseline='middle';
    x.font='bold '+Math.min(54,Math.floor(1000/Math.max(8,title.length)))+'px Consolas,monospace';x.fillText(title,320,166);
    x.font='13px Consolas,monospace';x.fillStyle='rgba(255,255,255,.75)';x.fillText('[ '+SECS[info.sec]+' ]  '+(info.bpm?info.bpm.toFixed(1)+' BPM':'— BPM'),320,214);
    x.textAlign='left';x.font='10px Consolas,monospace';
    ['kick','bass','mid','air'].forEach(function(k,r){var y0=282+r*18;x.fillStyle='rgba(255,255,255,.5)';x.fillText(k,12,y0);x.strokeStyle='rgba(255,255,255,.8)';x.beginPath();
      for(var i=0;i<150;i++){var px=50+i*3.8,py=y0+5-Math.min(1,F(t-3+i*0.02)[k])*12;if(i)x.lineTo(px,py);else x.moveTo(px,py);}x.stroke();});
  }};
}

// O DIRETOR: dado o tempo t, decide tudo o que aparece (mesma conta na prévia, no vídeo e no HTML exportado)
function createDirector(D){
  // funciona com a música inteira já analisada e também AO VIVO (env, sec e cenas crescendo enquanto toca)
  var fr=D.fr||100,E=D.env,n=E.bass.length;
  var cum=new Float32Array(n+1),cumN=0;
  function cumAt(i){i=Math.max(0,Math.min(n,i));while(cumN<i){cum[cumN+1]=cum[cumN]+E.bass[cumN]/fr;cumN++;}return cum[i];}
  function S(a,t){var x=t*fr,i=Math.floor(x);if(i<0)return a[0]||0;if(i>=a.length-1)return a[a.length-1]||0;var f=x-i;return a[i]*(1-f)+a[i+1]*f;}
  function F(t){return {kick:S(E.kick,t),bass:S(E.bass,t),mid:S(E.mid,t),pres:S(E.pres,t),air:S(E.air,t)};}
  function secs(){return D.sec&&D.sec.length?D.sec:[D.live?0:2];}
  function barAt(t){var s=secs();return Math.max(0,Math.min(s.length-1,Math.floor((t-(D.off||0))/(D.barLen||2))));}
  function secInfo(t){var s=secs(),b=barAt(t),r=b;while(r>0&&s[r-1]===s[b])r--;return {sec:s[b],start:Math.max(0,(D.off||0)+r*(D.barLen||2)),prev:r>0?s[r-1]:-1,bar:b};}
  function sceneAt(t){var s=D.scenes,lo=0,hi=s.length-1;while(lo<hi){var m=(lo+hi+1)>>1;if(s[m].t0<=t)lo=m;else hi=m-1;}return s[lo];}
  var textSrc=null;
  function fxVal(p,name,def,f,k){var v=p.fx[name];if(!v)return def;var band=v[1]==='none'?0:(f[v[1]]||0);return v[0]+v[2]*band*k;}
  function state(t,ctx){
    ctx=ctx||{};var sc=sceneAt(t),p=PRESETS[sc.preset]||PRESETS[0],set=D.settings||{};
    var f=F(t),k=(sc.k==null?1:sc.k)*(set.intensity==null?1:set.intensity);
    var si=secInfo(t),sec=si.sec,dts=t-si.start;
    var ci=t*fr,c0=Math.floor(ci),phase=0.35*t+0.5*(cumAt(c0)+(cumAt(c0+1)-cumAt(c0))*(ci-c0));
    var beat=(D.barLen||2)/4,tick=Math.floor((t-(D.off||0))/(beat/4)),seed=hash1(tick)*100;
    var bp=sec===1?Math.min(1,dts/12):0;
    var hold=(p.sections&&sec===1&&hash1(tick+0.37)<bp*0.4)?1:0;
    var invert=(sec===2&&(si.prev===1||si.prev===3)&&dts<1.5)?Math.exp(-6*dts):0;
    var mosh=(p.sections&&sec===3)?Math.min(1,dts*0.8):0;
    var build=(p.sections&&sec===1)?bp:0;
    var G=p.sections?GM[sec]:[1,1,1,1,1];
    var kale=(sec===3&&p.breakFx)?p.breakFx.kale:fxVal(p,'kale',0,f,k);
    var st=t-sc.t0,flash=sc.trans==='flash'?Math.exp(-7*st):0,fade=1;
    if(sc.trans==='fade')fade*=Math.min(1,st/0.8);
    if(set.fadeIO!==false&&!D.live)fade*=Math.max(0,Math.min(1,t/1.5,(D.dur-t)/2.0));
    var kk=Math.min(1.6,k),bl=D.barLen||2,tb=(t-(D.off||0))/bl;
    var drop=(sec===2&&(si.prev===1||si.prev===3))?Math.exp(-1.6*dts):0,energy=Math.min(1,(f.bass+f.mid+f.pres+f.air)/3);
    function mkSrc(sc2,p2,tex2){var pal=(sc2.pal!=null&&sc2.pal>=0)?sc2.pal:((set.pal!=null&&set.pal>=0&&!p2.mono&&!p2.kitsch)?set.pal:(p2.pal||0));
      var k2=Math.min(1.6,(sc2.k==null?1:sc2.k)*(set.intensity==null?1:set.intensity));
      return {time:t,phase:phase,kick:Math.min(1.5,f.kick*k2),bass:Math.min(1.5,f.bass*k2),mid:Math.min(1.5,f.mid*k2),air:Math.min(1.5,f.air*k2),pres:Math.min(1.5,f.pres*k2),
        type:tex2?5:(SRC_TYPE[p2.src]||0),pal:pal,hue:p2.src==='glsl'?((set.hue||0)+(sc2.hue||0)):0.03*Math.sin(phase*0.05),tint:p2.tint||0,texAspect:tex2?tex2.aspect:16/9,
        glsl:p2.src==='glsl'?p2.cena:null,beat:((tb*4)%1+1)%1,bar:(tb%1+1)%1,energy:energy,sec:sec,secT:dts,drop:drop,seed:hash1(sc2.t0*7.3+(sc2.img||0))*100,
        intensity:k2,hasTex:tex2?1:0,nivel:tex2?1:(set.nivel||1)};}
    var type=SRC_TYPE[p.src],tex=null,texAspect=16/9,tint=p.tint||0;
    if(p.src==='texto'){if(!textSrc)textSrc=makeTextSource();textSrc.draw(F,t,{title:set.title,sec:sec,bpm:D.bpm});tex={el:textSrc.canvas,dynamic:true,key:'texto'};}
    else if(p.src==='pool'){var pool=ctx.pool||[];if(pool.length){var it=pool[(sc.img||0)%pool.length];if(p.img){for(var q=0;q<pool.length;q++)if(pool[q].name===p.img||pool[q].url===p.img){it=pool[q];break;}}tex={el:it.el,dynamic:!!it.video,key:it};texAspect=it.aspect||16/9;}else{type=1;}}
    if(p.src==='pool'&&!tex)type=1;
    var src=mkSrc(sc,p,tex?{aspect:texAspect}:null);if(p.src==='pool'&&!tex)src.type=1;
    // transição fluida: a cena anterior continua viva e se mistura com a nova
    var tr=null;if(TRANS[sc.trans]){var ix=D.scenes.indexOf(sc),pv=ix>0?D.scenes[ix-1]:null,td=sc.transDur||Math.max(0.8,Math.min(2.4,bl));
      if(pv&&st<td){var pp=PRESETS[pv.preset]||PRESETS[0],x=st/td;tr={id:sc.trans,k:x*x*(3-2*x),prev:mkSrc(pv,pp,pp.src==='pool'&&tex?{aspect:texAspect}:null)};}}
    return {scene:sc,preset:p,sec:sec,f:f,src:src,tr:tr,
      fx:{seed:seed,hold:hold,kale:kale,warp:fxVal(p,'warp',0,f,k),split:fxVal(p,'split',0,f,k)*(p.fx.split?G[0]:1),blocks:fxVal(p,'blocks',0,f,k)*G[1],sort:fxVal(p,'sort',0,f,k)*G[2],
        scan:Math.min(0.8,fxVal(p,'scan',0,f,k)*G[3]),static:fxVal(p,'static',0,f,k)*G[4],mosh:Math.max(mosh,fxVal(p,'mosh',0,f,k)),poster:build,invert:invert,
        feedback:Math.min(0.95,fxVal(p,'feedback',0,f,k)),fbZoom:fxVal(p,'fbZoom',0,f,k),fbRot:fxVal(p,'fbRot',0,f,k)*Math.sin(phase*0.1+1.0),mono:p.mono?1:0,kitsch:p.kitsch?1:0,
        hueSpin:p.fx.hueSpin?(phase*0.5+fxVal(p,'hueSpin',0,f,k)):0},
      post:{flash:flash,fade:fade},tex:tex};
  }
  return {state:state,F:F,sceneAt:sceneAt,secInfo:secInfo,barAt:barAt};
}

// junta o quadro do WebGL com o texto (artista e título) e a barra de progresso
function composeFrame(c2,glCanvas,w,h,t,D){
  c2.drawImage(glCanvas,0,0,w,h);
  var set=D.settings||{},mode=set.textMode||'intro',title=set.title||'',artist=set.artist||'';
  var a=0;if(mode==='always')a=1;else if(mode==='intro')a=Math.max(0,Math.min(1,(t-1.0)/1.2,(8.0-t)/1.2));
  if(set.fadeIO!==false)a*=Math.max(0,Math.min(1,(D.dur-t)/2));
  if(a>0.01&&(title||artist)){
    var s=Math.min(w,h),vertical=h>w*1.1,m=s*0.07;
    c2.save();c2.globalAlpha=a;c2.textBaseline='alphabetic';c2.shadowColor='rgba(0,0,0,.65)';c2.shadowBlur=s*0.03;
    c2.textAlign=vertical?'center':'left';var x=vertical?w/2:m,y=h-m*(vertical?2.2:1);
    if(title){c2.fillStyle='#f2fbf7';c2.font='300 '+Math.round(s*0.062)+'px "Segoe UI Light","Segoe UI",Inter,system-ui,sans-serif';
      if('letterSpacing' in c2)c2.letterSpacing=Math.round(s*0.004)+'px';c2.fillText(title,x,y);}
    if(artist){c2.fillStyle='rgba(156,255,184,.85)';c2.font='600 '+Math.round(s*0.022)+'px "Segoe UI",Inter,system-ui,sans-serif';
      if('letterSpacing' in c2)c2.letterSpacing=Math.round(s*0.008)+'px';c2.fillText(artist.toUpperCase(),x,y-(title?s*0.075:0));}
    c2.restore();}
  if(set.progress){c2.save();c2.globalAlpha=0.85;c2.fillStyle='rgba(255,255,255,.12)';var bh=Math.max(2,Math.round(h*0.004));c2.fillRect(0,h-bh,w,bh);
    c2.fillStyle='#9CFFB8';c2.fillRect(0,h-bh,w*Math.min(1,t/D.dur),bh);c2.restore();}
}
