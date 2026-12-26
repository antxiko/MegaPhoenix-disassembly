#!/usr/bin/env python3
"""Lo que se dibuja leyendo la cinta (tools/formatos.py, tools/imagenes.py), comparado punto a punto con lo que pinta el juego."""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import partida as P  # noqa: E402
from maquina import Maquina  # noqa: E402


def lienzo(g):
    return np.unpackbits(np.frombuffer(bytes(g.mem[0xC000:0xD800]), np.uint8)).reshape(192, 256)


def fondo_de_la_cinta():
    o = np.zeros((192, 256), np.uint8)
    for k in range(768):
        a = 0x4600 + 8 * F.b(0x4000 + k)
        y, x = 8 * (k // 32), 8 * (k % 32)
        o[y:y + 8, x:x + 8] = np.unpackbits(np.frombuffer(F.D[a - 0x4000:a - 0x4000 + 8], np.uint8)).reshape(8, 8)
    return o


def fondo(g, m):
    """Puntos distintos del fondo, en el lienzo y en la pantalla (sin las dos filas del marcador)."""
    g.vuelve(m)
    P.empieza(g)
    g.llama(0x59FC)
    mio, v = fondo_de_la_cinta(), np.frombuffer(bytes(g.vram[:0x1800]), np.uint8).reshape(768, 8)
    suyo = np.unpackbits(v[:, :, None], axis=2).reshape(24, 32, 8, 8).transpose(0, 2, 1, 3).reshape(192, 256)
    return int((mio != lienzo(g)).sum()), int((mio[16:] != suyo[16:]).sum())


def sueltos():
    """(tinta, mascara) de los dibujos que se pintan de una vez."""
    r = [(a, a + 0x22) for a in range(0xA56E, 0xABCE, 0x44)] + [(F.w(0x7E51 + 6 * k + 2), F.w(0x7E51 + 6 * k + 4)) for k in range(9)]
    return r + [(F.w(0x7BDF + 4 * k), F.w(0x7BE1 + 4 * k)) for k in range(9)]


def compuestos():
    return sorted({a for x in (0x8109, 0x8123, 0x812C, 0x8135, 0x8141, 0x8343, 0x83B3) for a in F.lista(x)})


def dibujos(g, m):
    """(dibujos comparados, puntos distintos), encima del fondo y en las dos posiciones de la x."""
    g.vuelve(m)
    P.empieza(g)
    base, crudo = fondo_de_la_cinta(), bytes(g.mem[0xC000:0xD800])
    g.llama(0x6214)
    crudo = bytes(g.mem[0xC000:0xD800])
    n = mal = 0
    for x in (20, 21):
        for t, k in sueltos():
            g.mem[0xC000:0xD800] = crudo
            g.llama(0x5B79)
            g.llama(0x5B98, bc=100 << 8 | x, de=t, hl=k)
            o = base.copy()
            I.pega(o, t, 4 * x, 100, k)
            n, mal = n + 1, mal + int((o != lienzo(g)).sum())
        for a in compuestos():
            g.mem[0xC000:0xD800] = crudo
            g.llama(0x5B79)
            g.mem[0xE000], g.mem[0xE001], g.mem[0xE002] = 1, a & 255, a >> 8       # una lista de un solo dibujo
            f = 0xE010
            for i, v in enumerate((x, 100, 0, 1, 0, 0, 0, 0, 0x00, 0xE0)):
                g.mem[f + i] = v
            g.llama(0x7394, a=0, ix=f)
            o = base.copy()
            for px, y, t, k in F.compuesto(a):
                I.pega(o, t, 4 * x + px, 100 + y, k)
            n, mal = n + 1, mal + int((o != lienzo(g)).sum())
    return n, mal


if __name__ == "__main__":
    g = Maquina().menu()
    m = g.guarda()
    print("fondo:", fondo(g, m), " dibujos:", dibujos(g, m))
