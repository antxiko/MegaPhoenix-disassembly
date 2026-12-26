#!/usr/bin/env python3
"""Lo que se cuenta de secretos y fallos, medido ejecutando el juego. Uso: secretos.py"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA, Maquina  # noqa: E402

SUBE_NIVEL = 0x56C0


def seguida(g, m, niveles, dibuja=None):
    """Una partida entera con las teclas y la nave intocable: [(nivel que acaba, puntos, vidas, nave, vueltas)]."""
    g.vuelve(m)
    P.empieza(g)
    P.intocable(g)
    r, n = [], 0
    while len(r) < niveles:
        if g.hasta_pc(VUELTA, SUBE_NIVEL) == SUBE_NIVEL:
            r.append((g.mem[P.NIVEL], 10 * g.w(P.PUNTOS), g.mem[P.VIDAS], g.mem[P.NAVE_GANADA], n))
        else:
            g.pulsa(*P.apunta(g))
            n += 1
            assert n < 40000 * niveles
    return r


def vidas_por_puntos(g, m, desde, veces):
    """[(puntos, tope, vidas)] al sumar 100 puntos cada vez desde unos puntos; el tope, el que corresponde por el camino."""
    g.vuelve(m)
    P.empieza(g)
    tope = 5000
    while tope <= desde // 10:
        tope += 5000
    P.pon16(g, P.PUNTOS, desde // 10)
    P.pon16(g, P.TOPE, tope & 0xFFFF)
    g.mem[P.VIDAS] = 0
    r = []
    for _ in range(veces):
        g.llama(0x5B37, a=10)
        r.append((10 * g.w(P.PUNTOS), 10 * g.w(P.TOPE), g.mem[P.VIDAS]))
    return r


def prisas(g, m, oleada=0, n=20000):
    """{direccion del out: los ciclos desde el acceso anterior a la VRAM}, con la imagen encendida y el haz dentro de la imagen; solo los de menos de 29."""
    g.vuelve(m)
    P.empieza(g, oleada, rotulo=True)
    pcs = [F.w(0x4DF3 + 2 * k) - 1 for k in range(27)] + [0x4FA1 + 5 * k for k in range(8)]
    r, antes = {}, None
    for _ in range(n):
        p = g.hasta_pc(*pcs)
        if antes and g.ciclos - antes < 29 and g._lin.value < 192 and g.vr[1] & 0x40:
            r[p] = min(r.get(p, 99), g.ciclos - antes)
        antes = g.ciclos
    return r


def huecos_de_huevo(g, m):
    """La nave nodriza tira aunque no quede sitio: que bytes cambia el sexto huevo."""
    g.vuelve(m)
    P.empieza(g, 5)
    for k in range(5):
        g.mem[P.HUEVOS + 4 * k + 3] = 1
    antes = bytes(g.mem[0x4000:0xBE00])
    g.llama(0x7A06, bc=0x0020)
    return [(0x4000 + i, a, b) for i, (a, b) in enumerate(zip(antes, bytes(g.mem[0x4000:0xBE00]))) if a != b]


def alturas(g, m):
    """Cuantas vueltas tarda la nave nodriza en llegar abajo en cada nivel, y que le pasa al jugador."""
    r = []
    for niv in range(8):
        g.vuelve(m)
        P.empieza(g, 5, niv)
        P.intocable(g)
        n = 0
        while g.mem[P.NAVE + 3] != 2:
            g.hasta_pc(VUELTA)
            n += 1
        r.append((niv + 1, n, g.mem[P.NODRIZA + 1]))
    return r


if __name__ == "__main__":
    g = Maquina().menu()
    m = g.guarda()
    for x in seguida(g, m, 12):
        print("nivel %3d acabado: %7d puntos, %d vidas, nave %d, %6d vueltas" % (x[0], x[1], x[2], x[3] + 1, x[4]))
    print("vidas a partir de 649800:", vidas_por_puntos(g, m, 649700, 60)[::6])
    print("vidas a partir de 655300:", vidas_por_puntos(g, m, 655200, 4))
    print("sexto huevo:", [("%04X" % a, b, c) for a, b, c in huecos_de_huevo(g, m)])
    print("accesos a la VRAM demasiado seguidos:", {"%04X" % a: c for a, c in sorted(prisas(g, m).items())})
    print("la nave nodriza llega abajo:", alturas(g, m))
