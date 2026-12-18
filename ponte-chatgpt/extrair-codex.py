# Extrai as respostas do Codex (arquivo rollout .jsonl) para respostas/N.txt
import json,sys,os
f=sys.argv[1]; out=os.path.join(os.path.dirname(os.path.abspath(__file__)),'respostas'); os.makedirs(out,exist_ok=True)
msgs=[]
for l in open(f,encoding='utf-8'):
    try: o=json.loads(l)
    except: continue
    p=o.get('payload',{})
    if p.get('type')=='message' and p.get('role')=='assistant':
        t=''.join(c.get('text','') for c in p.get('content',[]) if isinstance(c,dict))
        if 'arquivo:' in t: msgs.append(t)
for i,t in enumerate(msgs,1):
    open(os.path.join(out,f'{i}.txt'),'w',encoding='utf-8').write(t); print(i,len(t),t.strip()[-60:].replace('\n',' '))
