#!/usr/bin/env python3
"""Las imagenes. Los dibujos salen de los datos de la cinta (tools/formatos.py), en blanco sobre negro: en el juego el color lo pone el sitio de la
pantalla (0x66EE). Las pantallas, del juego ejecutado (tools/maquina.py). Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from maquina import TECLA_LIBRE, Maquina  # noqa: E402

TINTA, PAPEL, HUECO = (255, 255, 255), (0, 0, 0), (52, 56, 72)


def lienzo(alto, ancho):
    return np.zeros((alto, ancho), np.uint8)


def pega(o, a, x, y, mascara=None):
    d = np.array(F.dibujo(a), np.uint8)
    t = o[y:y + d.shape[0], x:x + d.shape[1]]
    if mascara:
        t &= np.array(F.dibujo(mascara), np.uint8)[:t.shape[0], :t.shape[1]]
    t |= d[:t.shape[0], :t.shape[1]]


def suelto(a):
    return np.array(F.dibujo(a), np.uint8)


def junta(a, alto, ancho, x0=0, y0=0, copia=False):
    o = lienzo(alto, ancho)
    for x, y, t, m in F.compuesto(a):
        pega(o, t, x + x0, y + y0, None if copia else m)
    return o


def hoja(filas, escala, hueco=4):
    """Filas de dibujos, separados por un hueco gris."""
    ancho = max(sum(d.shape[1] + hueco for d in f) for f in filas) + hueco
    alto = sum(max(d.shape[0] for d in f) + hueco for f in filas) + hueco
    o = np.zeros((alto, ancho, 3), np.uint8)
    o[:] = HUECO
    y = hueco
    for f in filas:
        x, h = hueco, max(d.shape[0] for d in f)
        for d in f:
            o[y:y + d.shape[0], x:x + d.shape[1]] = np.where(d[:, :, None] > 0, TINTA, PAPEL)
            x += d.shape[1] + hueco
        y += h + hueco
    im = Image.fromarray(o)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST)


def pajaros():
    """Las nueve direcciones de 0x7CE3, con sus tres dibujos."""
    r = []
    for k in range(9):
        a = 0x7CE3 + 10 * k
        r.append([suelto(F.w(a + 2 + 2 * j)) for j in range(3)])
    return [sum(r[0:3], []), sum(r[3:6], []), sum(r[6:9], [])]


def aguilas():
    def f(a, x0=0):
        return [junta(d, 32, 56, 4 + x0, 4) for d in F.lista(a)]
    return [f(0x8109, 0), f(0x8123)[:3] + f(0x812C)[:3], f(0x8135)[:3] + f(0x8141)[:3]]


def naves(g, m):
    """Las cuatro naves con sus canones, pintadas por el juego (0x6A6D) en el lienzo vacio, y las cinco inclinaciones distintas de la primera."""
    r = []
    g.vuelve(m)
    P.empieza(g)
    for n, inc in [(0, 0), (1, 0), (2, 0), (3, 0)] + [(0, i) for i in range(5)]:
        g.mem[0xC000:0xD800] = bytes(0x1800)
        for k, v in enumerate((0x1A, 100, inc, 1, n, 0)):
            g.mem[P.NAVE + k] = v
        for k in range(4):
            g.mem[0x7BB3 + 7 * k + 2] = g.mem[0x7BB3 + 7 * k + 3] = 0
        g.mem[0x83A8] = 0
        g.llama(0x6A6D)
        z = np.unpackbits(np.frombuffer(bytes(g.mem[0xC000:0xD800]), np.uint8)).reshape(192, 256)
        r.append(z[90:126, 76:156].copy())
    return [r[:4], [x[:, 24:56] for x in r[4:]]]


def pantallas(g, m, d):
    def pon(n):
        g.un_cuadro()
        g.imagen(2).save(os.path.join(d, n + ".png"))
    g.vuelve(m)
    pon("menu")
    P.pon16(g, 0x5562, 0xB3FE)
    g.hasta_pc(0x54FA)
    pon("autores")
    g.hasta_pc(0x5513)
    pon("records")
    for o in range(6):
        g.vuelve(m)
        P.empieza(g, o, nave=min(o, 3) if o < 5 else 1)
        P.intocable(g)
        P.vuelta(g, (24, 24, 40, 70, 14, 30)[o])
        pon("oleada_%d" % (o + 1))
    g.vuelve(m)
    P.empieza(g)
    g.llama(0x59FC)
    pon("fondo")


def main(d):
    os.makedirs(d, exist_ok=True)
    g = Maquina().menu()
    m = g.guarda()
    pantallas(g, m, d)
    nod = [junta(0x82B6, 48, 184, 0, 6, True)]
    for n, f, e in (("naves", naves(g, m), 4), ("pajaros", pajaros(), 4), ("aguilas", aguilas(), 3), ("nave_nodriza", [nod], 4),
                    ("megaphoenix", [[junta(a, 40, 100, 12, 0) for a in (0x8354, 0x8367, 0x837A)]], 3),
                    ("premio", [[suelto(F.compuesto(a)[0][2]) for a in F.lista(0x83B3)[:4]]], 6),
                    ("explosion", [[suelto(F.w(0x7E51 + 6 * k + 2)) for k in range(9)]], 4),
                    ("letra", [[np.unpackbits(np.frombuffer(F.D[0x73C8 + 8 * (13 * j + i):0x73C8 + 8 * (13 * j + i) + 8], np.uint8)).reshape(8, 8) for i in range(13 if j < 2 else 11)]
                               for j in range(3)], 4)):
        hoja(f, e).save(os.path.join(d, n + ".png"))
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
