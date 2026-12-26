"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import sonidos  # noqa: E402

ORG = {"ranuras": 0x9000, "traslado": 0xD000, "juego": 0x4000}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los tres trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in ORG:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(F.crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)

    def test_el_cargador(self):
        b = lee("src", "cargador.bas")
        self.assertIn("DEFUSR=&H9000", b)
        self.assertEqual(b.count('BLOAD"cas:"'), 4)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            hecho = bytearray(len(F.crudo(m)))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_comentarios(self):
        n = c = 0
        for m in ORG:
            for ln in lee("src", m + ".asm").splitlines():
                k = re.match(r"^\t.*;[0-9a-f]{4}(.*)$", ln)
                if k:
                    n, c = n + 1, c + (";" in k.group(1))
        self.assertGreater(n, 6200)
        self.assertGreater(c / n, 0.42)

    def test_rutinas_con_nombre(self):
        """Todo lo que se llama con call tiene nombre propio."""
        for m in ORG:
            self.assertEqual(re.findall(r"\tcall (L_[0-9A-Fa-f]{4})", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; MEGA PHOENIX - MSX \(Dinamic\) - ")


class Tablas(unittest.TestCase):
    def test_dificultad(self):
        """Once numeros cambian con el nivel, hasta el octavo."""
        d = F.dificultad()
        self.assertEqual(len(d), 11)
        self.assertEqual(d[0x82FA], [30, 26, 22, 18, 14, 10, 6, 4])       # las vueltas entre bomba y bomba
        self.assertEqual(d[0x79DA], [11, 10, 9, 8, 7, 6, 5, 4])           # las vueltas por cada punto que baja la nave nodriza
        self.assertEqual(d[0x8492], [2, 3, 4, 5, 6, 7, 8, 10])            # los pajaros que atacan a la vez

    def test_dibujos(self):
        self.assertEqual([len(F.lista(a)) for a in (0x8109, 0x8123, 0x8343, 0x83B3)], [6, 4, 8, 5])
        for a in range(0xA56E, 0xABCE, 0x22):
            self.assertEqual((F.b(a), F.b(a + 1)), (16, 2))

    def test_bandadas(self):
        for a in (0x7E87, 0x7E9F):
            self.assertEqual(len(set(F.sitios(a))), 12)

    def test_musica(self):
        """44 grupos de tres patrones de ocho filas."""
        self.assertEqual((0x8B1B - 0x8A97, F.w(0x8A91)), (132, 132))
        self.assertLess(max(F.D[0x8A97 - F.ORG:0x8B1B - F.ORG]), 110)

    def test_efectos(self):
        self.assertEqual(sonidos.pedidos(), set(sonidos.SONIDOS))

    def test_textos(self):
        self.assertEqual(F.texto(0x6407)[-1][2], "COPYRIGHT 1991 DINAMIC SOFTWARE")
        self.assertEqual([x[2][:6] for x in F.texto(0x65DD)],
                         ["MARCOS", "PABLO:", "VICTOR", "NACHO:", "POLOLO", "DANIEL", "JOSE::", "YOLAND", "DALE::", "COOPER"])


class Entrega(unittest.TestCase):
    def test_nombres_sin_repetir(self):
        n = [os.path.splitext(os.path.basename(f))[0] for f in glob.glob(os.path.join(RAIZ, "docs", "imagenes", "*")) + glob.glob(os.path.join(RAIZ, "docs", "audio", "*"))]
        self.assertGreater(len(n), 45)
        self.assertEqual(len(n), len(set(n)))

    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("west ?bank|buggy|manhattan|hardest|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
