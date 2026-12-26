#!/usr/bin/env python3
"""La musica y los once efectos que pide el juego, ejecutando su rutina de sonido (0x933D, una vez por interrupcion). Uso: sonidos.py carpeta

De los 32 numeros de la lista de 0x8B4C, del 1 al 14 son la percusion de la musica; el 0 no lleva a ningun efecto (0x6D68 es codigo); los demas no los pide nadie.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

CORTO = 0.7                                                      # los mas cortos llevan silencio detras
SONIDOS = {0x09: ("son_escudo", "cada paso del escudo"), 0x12: ("son_premio", "coger el premio, y la vida extra"), 0x13: ("son_tiro_ancho", "el tiro ancho"),
           0x14: ("son_tiro_estrecho", "el tiro estrecho"), 0x15: ("son_megaphoenix_tocado", "un tiro da al MegaPhoenix"),
           0x16: ("son_ataque", "un pajaro se lanza por un lado"), 0x18: ("son_explosion", "algo estalla"), 0x19: ("son_huevo", "tirar un huevo o la bomba, y cada cien puntos del premio"),
           0x1A: ("son_huevo_abre", "un huevo se abre, la bomba se rompe y cada tecla redefinida"), 0x1B: ("son_ala", "un aguila pierde un ala"),
           0x1C: ("son_oleada", "empieza la oleada")}


def pedidos():
    """Los numeros que piden las instrucciones: ld a,n delante de call 0x96C7, y los que cada canon deja en 0x6D94."""
    r = set()
    for a in range(0x4D38, 0x97B6):
        if F.b(a) == 0x3E and (F.b(a + 2), F.w(a + 3)) in ((0xCD, 0x96C7), (0x32, 0x6D94)) and F.b(a + 1) < 0x80:
            r.add(F.b(a + 1))
    return r


def percusion():
    """Los efectos que piden las notas de la musica (0x960E)."""
    return set(range(1, 15))


def _calla(g, m):
    g.vuelve(m)
    g.z.iff = 0
    g.llama(0x9387)
    g.mem[0x97A4:0x97B6] = bytes([0xFF]) * 18
    g.llama(0x933D)
    g.al_psg()


def _paso(g):
    g.llama(0x933D)
    return [(k, v) for _t, k, v in g.al_psg() if k < 14]


def efecto(g, m, n):
    _calla(g, m)
    g.llama(0x96C7, a=n)
    return [_paso(g) for _ in range(F.efecto(n)[0] + 2)]


def musica(g, m, vueltas=1):
    """Los registros de cada interrupcion, y en cuales empieza la lista."""
    _calla(g, m)
    g.llama(0x936F, bc=0)
    r, empieza, antes = [], [], None
    while len(empieza) <= vueltas:
        r.append(_paso(g))
        f = g.w(0x8A8A)
        if f == 0 and antes != 0:
            empieza.append(len(r) - 1)
        antes = f
        assert len(r) < 60000
    return r[:-1], empieza


def main(d):
    import numpy as np
    from maquina import HZ, Maquina  # noqa: F401
    from psg_sintesis import MUESTREO, a_mp3, sintetiza
    os.makedirs(d, exist_ok=True)
    g = Maquina().menu()
    m = g.guarda()
    assert pedidos() == set(SONIDOS), sorted("%02X" % x for x in pedidos())
    for n, (f, que) in SONIDOS.items():
        w = sintetiza(efecto(g, m, n), 50).astype(float)
        w = np.concatenate([w, np.zeros(max(int(CORTO * MUESTREO) - len(w), MUESTREO // 10))]).astype(np.int16)
        r = os.path.join(d, f + ".mp3")
        a_mp3(w, r)
        print("%-24s 0x%02X en 0x%04X %3d interrupciones, %5d bytes: %s" % (f, n, F.w(F.EFECTOS + 2 * n), F.efecto(n)[0], os.path.getsize(r), que))
    x, e = musica(g, m)
    r = os.path.join(d, "musica.mp3")
    a_mp3(sintetiza(x + x[:200], 50), r, 200, 50)
    print("musica: %d interrupciones, %.1f s a 50 Hz, %d bytes; empieza en %s" % (len(x), len(x) / 50, os.path.getsize(r), e))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
