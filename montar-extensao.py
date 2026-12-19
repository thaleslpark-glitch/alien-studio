# Monta a extensão a partir do estúdio: copia o motor do index.html e junta cenas, transições e combos.
# Rode depois de mexer em index.html, cenas/, transicoes/ ou combos.json. Também gera o .zip da extensão.
import json, os, re, zipfile

P = os.path.dirname(os.path.abspath(__file__))
X = os.path.join(P, "extensao")

def ler(*c):
    with open(os.path.join(P, *c), encoding="utf-8") as f: return f.read()
def gravar(nome, txt):
    with open(os.path.join(X, nome), "w", encoding="utf-8", newline="\n") as f: f.write(txt)

html = ler("index.html")
def bloco(i): return re.search(r'<script id="%s"[^>]*>\n?(.*?)</script>' % i, html, re.S).group(1)
def pasta(d): return [{"id": os.path.splitext(f)[0], "code": ler(d, f)} for f in sorted(os.listdir(os.path.join(P, d))) if f.endswith((".glsl", ".frag"))]

gravar("motor.js", "// GERADO por montar-extensao.py a partir do index.html. Não edite aqui.\n" + bloco("engine"))
dados = {"shaders": {i: bloco(i) for i in ("vs", "cenaPrelude", "transPrelude", "transBuiltin", "fsSource", "fsFx", "fsPost")},
         "cenas": pasta("cenas"), "transicoes": pasta("transicoes"),
         "pares": [{k: p[k] for k in ("de", "para", "transicao") if k in p} for p in json.loads(ler("combos.json"))["pares"]]}
gravar("dados.json", json.dumps(dados, ensure_ascii=False))
z = os.path.join(P, "alien-studio-extensao.zip")
with zipfile.ZipFile(z, "w", zipfile.ZIP_DEFLATED) as f:
    for r, _, fs in os.walk(X):
        for n in fs:
            c = os.path.join(r, n); f.write(c, os.path.join("alien-studio-extensao", os.path.relpath(c, X)))
print(len(dados["cenas"]), "cenas,", len(dados["transicoes"]), "transicoes,", os.path.getsize(z) // 1024, "KB no zip")
