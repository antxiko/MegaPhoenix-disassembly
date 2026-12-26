#!/usr/bin/env python3
"""Los formatos del juego leidos de la cinta: dibujos, dibujos compuestos, textos, dificultad y fondo. Sin numpy ni PIL."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORG = 0x4000
W = os.path.join(RAIZ, "work")


def crudo(m):
    with open(os.path.join(W, m + ".raw"), "rb") as f:
        return f.read()


D = crudo("juego")


def b(a):
    return D[a - ORG]


def w(a):
    return b(a) | b(a + 1) << 8


def dibujo(a):
    """Alto en puntos y ancho en bytes, y las lineas de arriba abajo: filas de 0 y 1."""
    alto, ancho = b(a), b(a + 1)
    return [[b(a + 2 + y * ancho + x // 8) >> (7 - x % 8) & 1 for x in range(8 * ancho)] for y in range(alto)]


def compuesto(a):
    """[(x, altura, tinta, mascara)] de un dibujo hecho de piezas; la x, en puntos (la del juego va de cuatro en cuatro)."""
    r = []
    for k in range(b(a)):
        p = a + 1 + 6 * k
        s = [v - 256 if v > 127 else v for v in (b(p), b(p + 1))]
        r.append((4 * s[0], s[1], w(p + 2), w(p + 4)))
    return r


def lista(a):
    """Los dibujos de una lista: cuantos y donde esta cada uno."""
    return [w(a + 1 + 2 * k) for k in range(b(a))]


def texto(a):
    """[(columna en medias casillas, fila, texto)] hasta el cero. El ":" es un hueco."""
    r = []
    while b(a):
        if b(a) == 0x16:
            r.append([b(a + 1), b(a + 2), ""])
            a += 3
        else:
            r[-1][2] += chr(b(a))
            a += 1
    return [tuple(x) for x in r]


def dificultad():
    """{direccion de la instruccion: los ocho valores}"""
    r, a = {}, 0x667E
    while w(a):
        r[w(a)] = list(D[a + 2 - ORG:a + 10 - ORG])
        a += 10
    return r


def sitios(a, n=12):
    return [(b(a + 2 * k), b(a + 2 * k + 1)) for k in range(n)]


def periodos():
    return [w(0x96EC + 2 * k) for k in range(84)]


EFECTOS = 0x8B4C


def efecto(n):
    """(pasos, True si es de tono)"""
    a = w(EFECTOS + 2 * n)
    return b(a) & 0x7F, b(a) > 127
