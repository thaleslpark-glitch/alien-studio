# Servidor local do alien·studio (só no próprio PC: 127.0.0.1).
# Por que existe: o YouTube não toca dentro de um arquivo aberto direto do disco (file://),
# e o navegador só deixa gravar e exportar vídeo numa página "segura" (localhost conta).
# Também lista as pastas fontes/ e presets/ para o estúdio carregar sozinho.
import http.server, json, os, socket, sys, threading, time

PORTA = 8766
PASTA = os.path.dirname(os.path.abspath(__file__))
IMG = (".png", ".jpg", ".jpeg", ".webp", ".gif", ".mp4", ".webm")
ultimo = [time.time()]

def em_uso():
    s = socket.socket()
    try:
        s.bind(("127.0.0.1", PORTA)); return False
    except OSError:
        return True
    finally:
        s.close()

class H(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *a, **k): super().__init__(*a, directory=PASTA, **k)
    def log_message(self, *a): pass
    def end_headers(self):
        self.send_header("Cache-Control", "no-store"); super().end_headers()
    def do_GET(self):
        ultimo[0] = time.time()
        if self.path.startswith("/__lista"):
            out = {}
            for sub, ext in (("fontes", IMG), ("presets", (".json",)), ("cenas", (".glsl", ".frag")), ("transicoes", (".glsl", ".frag"))):
                d = os.path.join(PASTA, sub)
                out[sub] = sorted(f for f in os.listdir(d) if f.lower().endswith(ext)) if os.path.isdir(d) else []
            b = json.dumps(out).encode()
            self.send_response(200); self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(b))); self.end_headers(); self.wfile.write(b); return
        if self.path.startswith("/__vivo"):  # a página avisa que continua aberta
            self.send_response(204); self.end_headers(); return
        super().do_GET()

def _post(self):
    ultimo[0] = time.time()
    if self.path.startswith("/__gosto"):  # o que você marcou 👍/👎 fica salvo em gosto.json (o ChatGPT e o Claude leem)
        n = int(self.headers.get("Content-Length", 0))
        if n < 5_000_000:
            data = self.rfile.read(n)
            json.loads(data)
            with open(os.path.join(PASTA, "gosto.json"), "wb") as f: f.write(data)
        self.send_response(204); self.end_headers(); return
    self.send_response(404); self.end_headers()
H.do_POST = _post

def vigia():  # fecha sozinho 10 min depois que o estúdio for fechado
    while True:
        time.sleep(60)
        if time.time() - ultimo[0] > 600: os._exit(0)

if __name__ == "__main__":
    if em_uso(): sys.exit(0)
    for sub in ("fontes", "presets", "cenas", "transicoes"): os.makedirs(os.path.join(PASTA, sub), exist_ok=True)
    threading.Thread(target=vigia, daemon=True).start()
    http.server.ThreadingHTTPServer(("127.0.0.1", PORTA), H).serve_forever()
