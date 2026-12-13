#!/usr/bin/env python3
"""Despachante web do ARA 361 (só 127.0.0.1): o gforth base não traz
sockets TCP; página, gráfico e API são calculados pelo núcleo Forth
(bin/ara361), aqui só validamos parâmetros e entregamos respostas."""
import os, subprocess, sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlparse, parse_qs

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def nucleo(*args):
    r = subprocess.run([os.path.join(RAIZ, "bin", "ara361"), *args],
                       capture_output=True, text=True, encoding="utf-8")
    return r.stdout


def numero(qs, nome, padrao):
    bruto = qs.get(nome, [None])[0]
    if bruto is None:
        return padrao
    try:
        return float(bruto)
    except ValueError:
        return None


class Folha(BaseHTTPRequestHandler):
    def responder(self, codigo, tipo, corpo):
        dados = corpo.encode("utf-8")
        self.send_response(codigo)
        self.send_header("Content-Type", tipo)
        self.send_header("Content-Length", str(len(dados)))
        self.end_headers()
        self.wfile.write(dados)

    def erro(self, codigo, mensagem):
        self.responder(codigo, "application/json; charset=utf-8",
                       '{"erro":"%s"}\n' % mensagem)

    def do_GET(self):
        url = urlparse(self.path)
        qs = parse_qs(url.query)
        json_tipo = "application/json; charset=utf-8"
        if url.path == "/":
            return self.responder(200, "text/html; charset=utf-8",
                                  nucleo("pagina"))
        if url.path == "/api/grafico.svg":
            return self.responder(200, "image/svg+xml; charset=utf-8",
                                  nucleo("grafico"))
        if url.path == "/api/braquistocrona":
            x = numero(qs, "x", 2.0)
            h = numero(qs, "h", 1.0)
            if x is None or h is None or not (0 < x <= 20 and 0 < h <= 20):
                return self.erro(400, "use ?x=2&h=1 com 0<x,h<=20")
            return self.responder(200, json_tipo, nucleo(
                "api-braquistocrona", repr(x), repr(h)))
        if url.path == "/api/catenaria":
            vao = numero(qs, "vao", 2.0)
            comp = numero(qs, "comprimento", 2.5)
            if vao is None or comp is None or not (0 < vao <= 50
                                                  and vao < comp <= 100):
                return self.erro(400, "use ?vao=2&comprimento=2.5 "
                                      "com comprimento>vao")
            return self.responder(200, json_tipo, nucleo(
                "api-catenaria", repr(vao), repr(comp)))
        if url.path == "/api/catenoide":
            r = numero(qs, "r", 1.0)
            h = numero(qs, "h", 0.5)
            if r is None or h is None or not (0 < r <= 10
                                              and 0 < h < 0.6627 * r):
                return self.erro(400, "use ?r=1&h=0.5 com h<0.6627*r")
            return self.responder(200, json_tipo, nucleo(
                "api-catenoide", repr(r), repr(h)))
        if url.path == "/api/isoperimetrico":
            bruto = qs.get("n", [None])[0]
            try:
                n = 6 if bruto is None else int(bruto)
            except ValueError:
                n = None
            comp = numero(qs, "l", 1.0)
            if n is None or comp is None or not (3 <= n <= 1000
                                                 and 0 < comp <= 100):
                return self.erro(400, "use ?n=6&l=1 com 3<=n<=1000")
            return self.responder(200, json_tipo, nucleo(
                "api-isoperimetrico", str(n), repr(comp)))
        return self.erro(404, "rota não encontrada: " + url.path)

    def nao_get(self):
        self.erro(405, "método não permitido")

    do_POST = do_PUT = do_DELETE = do_PATCH = nao_get

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    porta = int(sys.argv[1]) if len(sys.argv) > 1 else 3610
    print("ARA 361 ouvindo em http://127.0.0.1:%d/ (Ctrl+C para parar)"
          % porta)
    HTTPServer(("127.0.0.1", porta), Folha).serve_forever()
