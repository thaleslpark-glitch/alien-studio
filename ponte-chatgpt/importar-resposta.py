# Lê as respostas coladas do ChatGPT (um .txt) e separa os blocos de código em arquivos dentro de entrega/.
# Uso: python importar-resposta.py resposta.txt   (pode passar vários .txt)
import os, re, sys
AQUI = os.path.dirname(os.path.abspath(__file__))
SAIDA = os.path.join(AQUI, "entrega")
bloco = re.compile(r"```[^\n]*\n(.*?)```", re.S)
cab = re.compile(r"^\s*(?://|#|<!--)?\s*ar(?:qu|ch)ivo:\s*([\w./-]+)\s*(?:-->)?\s*$", re.I)
n = 0
for arq in sys.argv[1:]:
    txt = open(arq, encoding="utf-8").read()
    for m in bloco.finditer(txt):
        linhas = m.group(1).split("\n")
        c = cab.match(linhas[0]) if linhas else None
        if not c: continue
        rel = c.group(1).replace("\\", "/").lstrip("/")
        if ".." in rel: continue
        corpo = "\n".join(linhas[1:]) if not rel.endswith(".glsl") else "\n".join(linhas)
        dest = os.path.join(SAIDA, rel)
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        open(dest, "w", encoding="utf-8").write(corpo.rstrip() + "\n")
        n += 1; print("ok", rel)
print(n, "arquivo(s) em", SAIDA)
