#!/usr/bin/env python3
"""La cinta, en las dos direcciones.

  prepara   de los bloques que saca tools/tsx_parse.py (work/cinta) a los binarios que se desensamblan y al cargador en BASIC (src/cargador.bas)
  monta     de lo ensamblado (work/monta/*.bin) y src/cargador.bas a la cinta entera, y mira que su sha256 es el de la original

Fichero de la cinta   carga          listado    donde se ejecuta o se usa
  screen              0x9000-0x9100  ranuras    donde carga
  reloc               0xD000-0xD03C  traslado   donde carga
  phoe0               0x8800-0xC800  juego      en 0x4000-0x7FFF; el ultimo byte (0x31) no se copia
  phoe1               0x8800-0xC800  juego      en 0x8000-0xBFFF; el ultimo byte (0x31) no se copia
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "325ac9e3070d63ffd4a48094df7969473fc7f6889e8302507486247e0318363f"
CARGA = 0x8800
MITAD = 0x4000
SOBRA = 0x31                       # el byte que los dos ficheros del juego llevan detras
FICHEROS = (("06_screen", 0x9000, 0x9100), ("08_reloc", 0xD000, 0xD000), ("10_phoe0", CARGA, 0xD000), ("12_phoe1", CARGA, 0xD012))
CABECERA = 0x4B                    # los bloques de la cinta con datos


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def bloques():
    """Los bloques de la cinta, tal como los lee la BIOS: cabeceras y ficheros."""
    return [lee(W, "cinta", "block%02d.raw" % n) for n in range(3, 13)]


def prepara():
    c = []
    for n, a, r in FICHEROS:
        d = lee(W, "cinta", n + ".bin")
        assert struct.unpack("<HHH", d[:6]) == (a, a + len(d) - 7, r), n
        c.append(d[6:])
    assert len(c[2]) == len(c[3]) == MITAD + 1 and c[2][-1] == c[3][-1] == SOBRA
    for m, b in {"ranuras": c[0], "traslado": c[1], "juego": c[2][:-1] + c[3][:-1]}.items():
        with open(os.path.join(W, m + ".raw"), "wb") as s:
            s.write(b)
    with open(os.path.join(RAIZ, "src", "cargador.bas"), "wb") as s:
        s.write(lee(W, "cinta", "04_fenix.ascii"))
    man = json.loads(lee(W, "cinta", "manifest.json").decode("utf-8"))
    for x in man["blocks"]:
        x.pop("data", None)
    with open(os.path.join(RAIZ, "src", "cinta.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(man, f, indent=1, ensure_ascii=False)
        f.write("\n")


def monta(d):
    def m(x):
        return lee(d, x + ".bin")

    j = m("juego")
    cuerpos = [m("ranuras"), m("traslado"), j[:MITAD] + bytes([SOBRA]), j[MITAD:] + bytes([SOBRA])]
    datos = [b"\xEA" * 10 + b"fenix ", lee(RAIZ, "src", "cargador.bas")]
    for (n, a, r), c in zip(FICHEROS, cuerpos):
        datos += [b"\xD0" * 10 + n[3:].ljust(6).encode(), struct.pack("<HHH", a, a + len(c) - 1, r) + c]
    man = json.loads(lee(RAIZ, "src", "cinta.json").decode("utf-8"))
    out, q = bytearray(b"ZXTape!\x1a" + bytes(man["version"])), iter(datos)
    for x in man["blocks"]:
        head = bytes.fromhex(x["head"])
        out.append(x["id"])
        if x["id"] == CABECERA:
            pay = next(q)
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
