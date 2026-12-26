#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo), con las teclas pulsadas por el
guion. Para llegar a cada escena se escribe en la memoria el nivel, la oleada o la nave; en casi todas, ademas, la caja de la nave esta fuera de la
pantalla y nada la toca (P.intocable).

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA, Maquina  # noqa: E402

BASE = {}


class Camara:
    def __init__(self, g):
        self.g, self.im, self.t, self.k = g, [], [], 0

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def vueltas(self, n=1, *teclas):
        for _ in range(n):
            self.g.pulsa(*teclas)
            self.hasta(VUELTA)
        self.g.pulsa()

    def juega(self, n, fin=None, dispara=True):
        """n vueltas con las teclas que da P.apunta, o hasta que fin(g) sea cierto."""
        for _ in range(n):
            self.g.pulsa(*P.apunta(self.g, dispara))
            self.hasta(VUELTA)
            if fin and fin(self.g):
                break
        self.g.pulsa()

    def tecla(self, t, dura=8, espera=30):
        self.g.pulsa(t)
        self.cuadros(dura)
        self.g.pulsa()
        self.cuadros(espera)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def en_el_menu():
    g = BASE.get("g") or BASE.setdefault("g", Maquina().menu())
    BASE.setdefault("menu", g.guarda())
    g.vuelve(BASE["menu"])
    g.pulsa()
    return g


def en(oleada, nivel=0, nave=0, intocable=True, **k):
    g = P.empieza(en_el_menu(), oleada, nivel, nave, **k)
    if intocable:
        P.intocable(g)
    g.un_cuadro()
    return g, Camara(g)


# ------------------------------------------------------------------ el menu
def menu_opciones():
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(40)
    for t in "2333355":
        c.tecla(t)
    c.tecla("4", 4, 50)
    for t in ("HALT", "ABORT", "izquierda", "derecha", "escudo", "disparo"):
        c.tecla(t, 6, 40)
    c.cuadros(50)
    return c


def menu_solo():
    """Sin tocar nada: los autores y los records. La espera se adelanta escribiendo en 0x5562."""
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(50)
    P.pon16(g, 0x5562, 0xB3F0)
    c.hasta(0x5529)
    c.cuadros(50)
    return c


def empezar():
    g = en_el_menu()
    c = Camara(g)
    c.cuadros(30)
    g.pulsa("1")
    c.hasta(0x55A2)
    g.pulsa()
    c.juega(60)
    return c


# ------------------------------------------------------------------ las oleadas
def _oleada(o, nivel=0, nave=0, n=2000):
    g, c = en(o, nivel, nave)
    c.juega(n, lambda g: g.mem[0x5ACB] == 1)
    return c


def oleada1_entera():
    return _oleada(0)


def oleada2_entera():
    return _oleada(1, nave=1)


def oleada3_entera():
    return _oleada(2, nave=1)


def oleada4_entera():
    return _oleada(3, nave=1)


def pajaros_ataque():
    """Sin disparar: los pajaros bajan, pasean por abajo, suben tirando huevos y vuelven a su sitio."""
    g, c = en(0, 3)
    c.vueltas(60, "izquierda")
    c.vueltas(60, "derecha")
    c.vueltas(60)
    return c


def aguila_alas():
    """Una sola aguila: pierde las alas, se cierra en un huevo y vuelve a salir entera."""
    g, c = en(3, 0, 0)
    for k in range(1, 5):
        g.mem[P.AGUILAS + 19 * k + 3] = 0
    g.mem[P.QUEDAN_AGUILAS] = 1
    a = P.AGUILAS
    fases = 0
    antes = g.mem[a + 4]
    for n in range(500):
        t = []
        x, y = g.mem[P.NAVE], g.mem[a]
        if g.mem[a + 3] in (2, 3) and g.mem[a + 4]:              # a por el ala que le quede
            d = y - 2 if g.mem[a + 4] & 1 else y + 7
            t = ["derecha"] if d > x else ["izquierda"] if d < x else []
            if abs(d - x) < 2:
                t.append("disparo")
        c.vueltas(1, *t)
        if g.mem[a + 4] == 3 and antes != 3:
            fases += 1
        antes = g.mem[a + 4]
        if not g.mem[a + 3] or fases == 2:
            break
    c.vueltas(15)
    return c


def aguila_picado():
    """Las aguilas se lanzan contra la nave, que no dispara. Nivel 8."""
    g, c = en(3, 7)
    c.juega(170, dispara=False)
    return c


def megaphoenix_entero():
    return _oleada(4)


def megaphoenix_bomba():
    """La bomba se puede destruir de un tiro. Nivel 5."""
    g, c = en(4, 4, 1)
    g.mem[P.ENERGIA] = 255
    for _ in range(90):
        x, b = g.mem[P.NAVE], g.mem[P.BOMBA] - 1
        t = ["disparo"] if g.mem[P.BOMBA + 2] == 1 else []
        c.vueltas(1, *(t + (["derecha"] if b > x else ["izquierda"] if b < x else [])))
    return c


def nave_nodriza_entera():
    g, c = en(5, 0, 1)
    c.juega(900, lambda g: g.mem[0x5ACA] == 0)
    c.hasta(0x55AC)
    return c


def nave_nodriza_abajo():
    """Cuando llega a la altura 128, la nave del jugador estalla. Su altura se ha puesto en 118."""
    g, c = en(5, 5)
    g.mem[P.NODRIZA + 1] = 118
    for _ in range(200):
        c.vueltas(1)
        if not g.mem[P.NAVE + 3]:
            break
    c.vueltas(10)
    return c


# ------------------------------------------------------------------ la nave
def cuatro_naves():
    g = en_el_menu()
    c = Camara(g)
    for n in range(4):
        en(0, 0, n)
        for k in range(12):                                      # sin pajaros
            g.mem[P.PAJAROS + 15 * k + 3] = 0
        g.mem[0x7D59] = 255
        c.vueltas(3)
        c.vueltas(14, "izquierda", "disparo")
        c.vueltas(20, "derecha", "disparo")
        c.vueltas(6)
    return c


def escudo():
    """Con el escudo puesto la nave no se mueve, destruye lo que la toca y luego se recarga."""
    g, c = en(0, 5, intocable=False)
    g.mem[P.REGALO] = 1
    for n in range(260):
        x, y = g.mem[P.NAVE], 170
        cerca = any(f[3] > 1 and f[1] > 125 and abs(f[0] - x) < 9 for f in P.fichas(g, P.PAJAROS, 15, 12))
        c.vueltas(1, *(["escudo"] if cerca else []))
        if g.mem[P.NAVE + 3] == 2:
            break
    c.vueltas(25)
    return c


def vida_perdida():
    """Un choque, y otra vez la misma oleada con los pajaros que quedaban."""
    g, c = en(0, 5, intocable=False)
    while g.mem[P.NAVE + 3] != 2:
        c.juega(1)
    c.hasta(P.PRIMERA[0])
    c.vueltas(30)
    return c


def partida_acabada():
    """Sin vidas de reserva y con 45.000 puntos: BAD LUCK, el nombre y la tabla."""
    g, c = en(0, 5, vidas=0, intocable=False)
    P.pon16(g, P.PUNTOS, 4500)
    while g.mem[P.NAVE + 3] != 2:
        c.vueltas(1)
    c.hasta(0x57C6)
    c.cuadros(40)
    for t in "MSX":
        c.tecla(t, 5, 15)
    c.tecla("RETURN", 5, 5)
    P.pon16(g, 0x5562, 0xB3F0)
    c.hasta(0x5529)
    return c


def dos_jugadores():
    """Con dos jugadores, el turno pasa al otro al perder una vida."""
    g = en_el_menu()
    c = Camara(g)
    c.tecla("2")
    g.pulsa("1")
    c.hasta(0x55A2)
    g.pulsa()
    c.hasta(P.PRIMERA[0])
    c.vueltas(15)
    g.mem[P.NAVE + 3], g.mem[0x7C8D] = 2, 0
    c.hasta(P.PRIMERA[0] + 0, 0x5712)
    c.hasta(P.PRIMERA[0])
    c.vueltas(30)
    return c


def lluvia_de_vidas():
    """Con 649.700 puntos y una vida: al pasar de 650.000, una vida por cada pajaro."""
    g, c = en(0, 0, 3, vidas=1)
    P.pon16(g, P.PUNTOS, 64970)
    P.pon16(g, P.TOPE, 65000)
    c.juega(260, lambda g: g.mem[P.VIDAS] == 9)
    c.vueltas(15)
    return c


ESCENAS = [menu_opciones, menu_solo, empezar, oleada1_entera, oleada2_entera, oleada3_entera, oleada4_entera, pajaros_ataque, aguila_alas, aguila_picado,
           megaphoenix_entero, megaphoenix_bomba, nave_nodriza_entera, nave_nodriza_abajo, cuatro_naves, escudo, vida_perdida, partida_acabada, dos_jugadores,
           lluvia_de_vidas]


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for f in ESCENAS:
        if not cuales or f.__name__ in cuales:
            try:
                f().guarda(os.path.join(d, f.__name__ + ".gif"))
            except RuntimeError as e:
                print("FALLA", f.__name__, e)


if __name__ == "__main__":
    main(*(sys.argv[1:] or ["work/web/gif"]))
