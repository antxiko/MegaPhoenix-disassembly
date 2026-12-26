#!/usr/bin/env python3
"""El juego puesto en la situacion que se quiera, con las direcciones del listado.

Desde el menu se pulsa 1 y, cuando el juego llega a la primera oleada (0x55A2), se escriben el nivel, la nave y las vidas y se sigue por la oleada
pedida: desde ahi es el quien la prepara.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import HZ, TECLA_LIBRE, VUELTA, Maquina  # noqa: E402

NIVEL, OLEADA, VIDAS, NAVE_GANADA, PUNTOS, TOPE, ENERGIA = 0x7B59, 0x7B5A, 0x7B5B, 0x7B5C, 0x7B5D, 0x7B5F, 0x7B73
NAVE, CAJAS, TIROS, PAJAROS, HUEVOS, AGUILAS = 0x7BAC, 0x7CC7, 0x7C6B, 0x7D5C, 0x7E34, 0x7FA0
NODRIZA, MEGA, BOMBA, PREMIO, CARGA, REGALO = 0x829E, 0x82E4, 0x82F7, 0x83A9, 0x83A2, 0x83A3
QUEDAN_PAJAROS, QUEDAN_AGUILAS, CASCO = 0x7D5B, 0x8038, 0x9AB8
ENTRADA = (0x55A2, 0x55BB, 0x55D5, 0x55F3, 0x560C, 0x562B)       # donde empieza cada oleada
PRIMERA = (0x583A, 0x583A, 0x5898, 0x5898, 0x58F1, 0x5956)       # donde empieza la vuelta de cada una


def pon16(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8


def tecla(g, t):
    """En el menu: la aprieta, y la suelta cuando la ha leido."""
    g.hasta_pc(TECLA_LIBRE)
    g.pulsa(t)
    g.hasta_pc(0x54BA)
    while g.z.a == 0:
        g.hasta_pc(0x54BA)
    g.pulsa()


def empieza(g, oleada=0, nivel=0, nave=0, vidas=2, rotulo=False):
    """Del menu a la oleada pedida. Con rotulo se queda en su letrero."""
    g.pulsa("1")
    g.hasta_pc(0x55A2)
    g.pulsa()
    g.mem[NIVEL], g.mem[NAVE_GANADA], g.mem[VIDAS] = nivel, nave, vidas
    g.llama(0x59FC)
    g.z.pc = ENTRADA[oleada]
    if not rotulo:
        g.hasta_pc(PRIMERA[oleada])
    return g


def vuelta(g, n=1):
    for _ in range(n):
        g.hasta_pc(VUELTA)


def intocable(g):
    """La caja de la nave, fuera de la pantalla: nada la toca."""
    for k in range(4):
        g.mem[CAJAS + 4 * k + 1] = 70


def fichas(g, a, tam, n):
    return [bytes(g.mem[a + tam * k:a + tam * (k + 1)]) for k in range(n)]


def blancos(g):
    """Las x (de la nave) desde las que se da a lo que haya, segun la oleada."""
    o = g.mem[OLEADA]
    if o in (0, 1):
        return [f[0] - 1 for f in fichas(g, PAJAROS, 15, 12) if f[3]]
    if o in (2, 3):
        return [f[0] for f in fichas(g, AGUILAS, 19, 5) if f[3]]
    if o == 4:
        return [g.mem[MEGA] + 5] if g.mem[MEGA + 3] else [g.mem[PREMIO]] if g.mem[PREMIO + 3] else []
    return [30]


def apunta(g, dispara=True):
    """Las teclas para ponerse debajo del blanco mas cercano y disparar."""
    x, b = g.mem[NAVE], blancos(g)
    t = ["disparo"] if dispara else []
    if b:
        d = min(b, key=lambda v: abs(v - x))
        if d > x:
            t.append("derecha")
        elif d < x:
            t.append("izquierda")
    return t


if __name__ == "__main__":
    import time
    g = Maquina().menu()
    m = g.guarda()
    for o in range(6):
        g.vuelve(m)
        empieza(g, o)
        intocable(g)
        t, n, t0 = g.ciclos, 0, time.time()
        while n < 4000 and g.hasta_pc(VUELTA, 0x5ACC) and not (g.z.pc == 0x5ACC and g.mem[0x5ACA] == 0):
            if g.z.pc == VUELTA:
                g.pulsa(*apunta(g))
                n += 1
        print("oleada %d: %d vueltas, %.1f vueltas por segundo, %d puntos, nave %d, vidas %d (%.1f s)" % (
            o, n, n * HZ / (g.ciclos - t), 10 * g.w(PUNTOS), g.mem[NAVE + 4], g.mem[VIDAS], time.time() - t0), flush=True)
