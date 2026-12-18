# Gera lista.json (o que tem em cenas/, transicoes/, fontes/ e presets/) para o estúdio funcionar sem servidor, por exemplo no GitHub Pages.
import json, os
PASTA = os.path.dirname(os.path.abspath(__file__))
IMG = (".png", ".jpg", ".jpeg", ".webp", ".gif", ".mp4", ".webm")
out = {}
for sub, ext in (("fontes", IMG), ("presets", (".json",)), ("cenas", (".glsl", ".frag")), ("transicoes", (".glsl", ".frag"))):
    d = os.path.join(PASTA, sub)
    out[sub] = sorted(f for f in os.listdir(d) if f.lower().endswith(ext)) if os.path.isdir(d) else []
open(os.path.join(PASTA, "lista.json"), "w", encoding="utf-8").write(json.dumps(out, indent=1, ensure_ascii=False))
print({k: len(v) for k, v in out.items()})
