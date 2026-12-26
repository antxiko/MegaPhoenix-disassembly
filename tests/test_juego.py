"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados y con lo dibujado desde la cinta. Hace falta la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import secretos as S  # noqa: E402
import sonidos  # noqa: E402
from maquina import Maquina  # noqa: E402

G = Maquina()
G.carga()
CARGADO = bytes(G.mem[0x4000:0xC000])
G.hasta_menu()
M = G.guarda()


class Carga(unittest.TestCase):
    def test_la_cinta_entera(self):
        """RUN"CAS:" en el BASIC deja en 0x4000-0xBFFF el listado de juego.asm."""
        self.assertEqual(CARGADO, F.D)


class Dibujo(unittest.TestCase):
    def test_fondo(self):
        self.assertEqual(coteja.fondo(G, M), (0, 0))

    def test_dibujos(self):
        self.assertEqual(coteja.dibujos(G, M), (134, 0))


class Reglas(unittest.TestCase):
    def test_doce_niveles(self):
        """Una partida seguida, con las teclas y sin que nada toque la nave: no se atasca."""
        r = S.seguida(G, M, 12)
        self.assertEqual([x[0] for x in r], list(range(1, 13)))
        self.assertEqual([x[3] for x in r[:4]], [1, 2, 3, 3])             # una nave mejor por nivel, hasta la cuarta

    def test_vidas_regaladas(self):
        """Al pasar de 650.000 puntos el tope da la vuelta y cada suma da una vida."""
        r = S.vidas_por_puntos(G, M, 649700, 12)
        self.assertEqual([x[2] for x in r], [0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 9])

    def test_puntos_a_cero(self):
        self.assertEqual(S.vidas_por_puntos(G, M, 655200, 2)[1][0], 40)

    def test_nave_nodriza(self):
        r = S.alturas(G, M)
        self.assertEqual([x[1] for x in r], [792, 720, 648, 576, 504, 432, 360, 288])
        self.assertEqual({x[2] for x in r}, {128})

    def test_vram_con_prisas(self):
        r = S.prisas(G, M)
        self.assertEqual(min(r.values()), 22)
        self.assertEqual(sorted(r)[:3], [0x5291, 0x529A, 0x529E])
        self.assertFalse(set(r) & set(range(0x4F9E, 0x4FC6)))             # el volcado de cada vuelta va a buen paso


class Sonido(unittest.TestCase):
    def test_musica(self):
        x, e = sonidos.musica(G, M)
        self.assertEqual((len(x), e), (2528, [0, 2528]))

    def test_efectos(self):
        for n in sonidos.SONIDOS:
            r = sonidos.efecto(G, M, n)
            self.assertTrue(any(v & 15 for c in r for k, v in c if k in (9, 10)), n)


if __name__ == "__main__":
    unittest.main()
