# Monta a extensão a partir do estúdio: copia o motor do index.html e junta cenas, transições e combos.
# Também gera alien-studio-portatil.html (o estúdio inteiro num arquivo só, abre com 2 cliques).
# Rode depois de mexer em index.html, cenas/, transicoes/ ou combos.json. Também gera o .zip da extensão.
import json, os, re, zipfile
from urllib.parse import quote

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
dados = {"shaders": {i: bloco(i) for i in ("vs", "camadas", "cenaPrelude", "transPrelude", "transBuiltin", "fsSource", "fsFx", "fsPost")},
         "cenas": pasta("cenas"), "transicoes": pasta("transicoes"),
         "pares": [{k: p[k] for k in ("de", "para", "transicao") if k in p} for p in json.loads(ler("combos.json"))["pares"]]}
gravar("dados.json", json.dumps(dados, ensure_ascii=False))
z = os.path.join(P, "alien-studio-extensao.zip")
with zipfile.ZipFile(z, "w", zipfile.ZIP_DEFLATED) as f:
    for r, _, fs in os.walk(X):
        for n in fs:
            c = os.path.join(r, n); f.write(c, os.path.relpath(c, X))  # manifest na raiz: o Chrome exige para instalar arrastando o zip
# pacote da Chrome Web Store: sem a chave fixa (a loja cria a dela) e sem a parte que conversa com a página de instalação
m = json.loads(ler("extensao", "manifest.json"))
m.pop("key"); m.pop("content_scripts")
m["host_permissions"] = [h for h in m["host_permissions"] if "github.io" not in h]
os.makedirs(os.path.join(P, "loja"), exist_ok=True)
with zipfile.ZipFile(os.path.join(P, "loja", "alien-studio-loja.zip"), "w", zipfile.ZIP_DEFLATED) as f:
    for r, _, ns in os.walk(X):
        for n in ns:
            c = os.path.join(r, n); rel = os.path.relpath(c, X).replace(os.sep, "/")
            if rel == "aviso.js": continue
            if rel == "manifest.json": f.writestr(rel, json.dumps(m, ensure_ascii=False, indent=2))
            elif rel == "fundo.js": f.writestr(rel, ler("extensao", "fundo.js").split("// Acabou de instalar")[0].rstrip() + "\n")
            else: f.write(c, rel)

# lista que a página de instalação usa para gravar a extensão direto numa pasta, sem baixar zip
fs = sorted(os.path.relpath(os.path.join(r, n), X).replace(os.sep, "/") for r, _, ns in os.walk(X) for n in ns)
with open(os.path.join(P, "instalar", "extensao.json"), "w", encoding="utf-8", newline="\n") as f:
    json.dump({"versao": json.loads(ler("extensao", "manifest.json"))["version"], "arquivos": fs}, f, indent=1)

# portátil: os arquivos que o site busca pela rede vão embutidos na página
L = json.loads(ler("lista.json"))
emb = {"lista.json": ler("lista.json"), "combos.json": ler("combos.json")}
for d in ("cenas", "transicoes"):
    for n in L[d]: emb[d + "/" + quote(n, safe="!'()*")] = ler(d, n)
troca = "<script>window.EMBUTIDO=1;{const E=%s,F=window.fetch;window.fetch=(u,o)=>E[u]!=null?Promise.resolve(new Response(E[u])):F(u,o)}</script>" % json.dumps(emb, ensure_ascii=False).replace("</", "<\\/")
port = re.sub(r'<link rel="manifest"[^>]*><link rel="icon"[^>]*>', lambda m: troca, html, count=1)
assert troca in port
with open(os.path.join(P, "alien-studio-portatil.html"), "w", encoding="utf-8", newline="\n") as f: f.write(port)
print(len(dados["cenas"]), "cenas,", len(dados["transicoes"]), "transicoes,", os.path.getsize(z) // 1024, "KB no zip")
