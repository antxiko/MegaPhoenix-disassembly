#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano).

  - "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion.
  - "0f1a texto" comenta la instruccion de esa direccion.
  - lo que queda sin comentar y llama a una rutina lleva lo que hace esa rutina; lo que lee o escribe una variable, su nombre (src/variables.txt); lo
    que va con IX, el campo de la ficha de esa parte del programa.
  - las etiquetas de dentro de una rutina se llaman como ella, con un numero.

Uso: anota.py [--repasa modulo]    con --repasa escribe cada comentario al lado de su instruccion
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"ranuras": 0x9000, "traslado": 0xD000, "juego": 0x4000}
MISMO = {}
PARTES = {"juego": ("juego", "juego2", "juego3")}      # el juego va en tres ficheros: datos y rutinas, y los comentarios
NAVE = {0: "su x", 1: "su altura", 2: "el dibujo del movimiento: 0 a 7", 3: "el estado: 0 nada, 1 viva, 2 estalla, 3 con escudo", 4: "que nave es: 0 a 3",
        5: "hacia donde se mueve"}
CANON = {0: "su x", 1: "su altura", 2: "el dibujo", 3: "1: esta disparando", 4: "los dibujos que tiene"}
TIRO = {0: "su x", 1: "su altura", 2: "lo que sube", 3: "1: ancho", 4: "1: esta"}
HUEVO = {0: "su x", 1: "su altura", 2: "lo que baja", 3: "1: esta"}
AVE = {0: "su x", 1: "su altura", 2: "el dibujo", 3: "el estado: 0 nada, 1 bandada, 2 ataca, 3 sube, 4 vuelve, 5 pasea", 4: "la x de su sitio", 5: "la altura de su sitio",
       6: "lo que avanza", 7: "lo que baja", 8: "sus dibujos", 9: "y byte alto", 0x0A: "por donde va su lista de pasos", 0x0B: "y byte alto", 0x0C: "las veces que quedan",
       0x0D: "la altura a la que se da la vuelta", 0x0E: "las vueltas hasta otro huevo"}
FUEGO = {0: "su x", 1: "su altura", 2: "el dibujo", 3: "1: esta", 4: "su lista de dibujos", 5: "y byte alto"}
AGUILA = {0: "su x", 1: "su altura", 2: "el dibujo", 3: "el estado: 1 huevo, 2 vuela, 3 en picado, 4 se abre, 5 se cierra, 7 huevo del principio", 4: "las alas: bit 0 y bit 1",
          5: "lo que avanza", 6: "lo que ocupa a la izquierda", 7: "lo que ocupa a la derecha", 8: "su lista de dibujos", 9: "y byte alto", 0x0A: "por donde va su lista de pasos",
          0x0B: "y byte alto", 0x0C: "las veces que quedan", 0x0D: "las vueltas hasta otro huevo", 0x0E: "las vueltas hasta abrirse", 0x0F: "la altura de la que salio",
          0x10: "lo que baja", 0x11: "por donde va el orden de sus listas", 0x12: "y byte alto"}
JEFE = {0: "su x", 1: "su altura", 2: "el dibujo", 3: "0 nada, 1 esta, 2 le acaban de dar", 4: "las vueltas que dura el golpe", 5: "los tiros que faltan para quitarle un punto",
        6: "bit 0, hacia la derecha; bit 1, de lado a lado", 7: "las vueltas hasta la bomba", 8: "su lista de dibujos", 9: "y byte alto", 0x0A: "por donde va su lista de alturas",
        0x0B: "y byte alto", 0x0C: "las veces que quedan", 0x0D: "lo que baja"}
TROZO = {0: "su x", 1: "su altura", 2: "1: esta", 3: "las vueltas que le quedan", 4: "lo que avanza", 5: "su tinta", 6: "y byte alto", 7: "su mascara", 8: "y byte alto"}
SITIO = {0: "la x", 1: "la altura"}
RECT = {0: "alto", 1: "ancho", 2: "x", 3: "altura"}
MARCA = {0: "el dibujo", 1: "el estado: 0, destruido", 2: "la x de su sitio", 3: "la altura de su sitio", 0x0A: "sin repeticiones", 0x0C: "puede soltar huevo"}
VOZ = {0: "la nota; bit 7, callada", 1: "el instrumento", 2: "el arpegio", 3: "bit 7: el arpegio se suma", 4: "el instrumento guardado", 5: "la nota de base"}
IX = [(0x5DA8, 0x60A0, {}), (0x5A96, 0x5AC9, NAVE), (0x6A6D, 0x6C19, NAVE), (0x6C3A, 0x6C5C, NAVE), (0x6D95, 0x6DF5, CANON), (0x6C3A, 0x6D95, NAVE), (0x6DF5, 0x6E38, TIRO), (0x6E4F, 0x6E85, HUEVO),
      (0x6E85, 0x707C, AVE), (0x710F, 0x71FB, TIRO), (0x71FB, 0x7263, AGUILA), (0x7263, 0x7283, SITIO), (0x7283, 0x735E, FUEGO), (0x735E, 0x763D, AGUILA),
      (0x7663, 0x78D7, JEFE), (0x7972, 0x79C1, TROZO), (0x7AAD, 0x7AF0, JEFE), (0x83DC, 0x8452, MARCA), (0x8452, 0x8523, AVE), (0x8545, 0x8624, AGUILA), (0x8624, 0x866C, JEFE),
      (0x866C, 0x8695, JEFE), (0x8695, 0x86AE, NAVE), (0x86AE, 0x871F, TIRO), (0x871F, 0x883A, NAVE), (0x883A, 0x893D, TIRO), (0x893D, 0x89D7, NAVE), (0x89D7, 0x8A87, TIRO),
      (0x93A1, 0x93E9, {0: "el efecto; 0xFF, ninguno", 1: "el paso por el que va"}), (0x942E, 0x9654, VOZ)]
IY = [(0x5D49, 0x5DDB, {}), (0x60A0, 0x617E, RECT), (0x6032, 0x60A0, {}), (0x707C, 0x7263, AGUILA), (0x7263, 0x72CA, SITIO), (0x780A, 0x7835, NAVE), (0x784A, 0x78D7, SITIO), (0x7A74, 0x7AAD, RECT),
      (0x86AE, 0x873B, AVE), (0x873B, 0x876A, AVE), (0x876A, 0x879A, HUEVO), (0x879A, 0x87D1, AVE), (0x87D1, 0x883A, {0: "la x de la bomba", 1: "su altura", 2: "su estado"}),
      (0x883A, 0x8884, AGUILA), (0x8884, 0x88DE, {**JEFE, 2: "el estado de la bomba"}), (0x88DE, 0x893D, JEFE), (0x893D, 0x89D7, AGUILA), (0x89D7, 0x8A56, AVE), (0x8A56, 0x8A60, HUEVO)]
FALLOS = []


class Modulo:
    def __init__(self, m):
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        self.org = ORG[m]
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t = Tracer(self.raw, self.org)
        self.ins, self.dentro = [], {}
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                n = self.t.ilen(a)
                if not n:
                    break
                self.ins.append(a)
                for i in range(n):
                    self.dentro[a + i] = a
                a += n
        self.k = {a: i for i, a in enumerate(self.ins)}

    def b(self, a, i=0):
        return self.raw[a - self.org + i]

    def oper(self, a):
        """La direccion de 16 bits que lleva la instruccion, si lleva."""
        n, op = self.t.ilen(a), self.b(a)
        if n == 3 and op not in (0xDD, 0xFD):
            return self.t.word(a + 1)
        if n == 4 and (op == 0xED or (op in (0xDD, 0xFD) and self.b(a, 1) in (0x21, 0x22, 0x2A))):
            return self.t.word(a + 2)
        return None


def lee(n):
    p = os.path.join(S, n + ".mano")
    if not os.path.exists(p):
        return []
    with open(p, encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                FALLOS.append("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, ln))
                continue
            for i, c in enumerate(t.split("|")):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        elif re.match(r"[0-9a-f]{4} ", ln):
            a, c = int(ln[:4], 16), ln[5:].strip()
            if a not in mod.k:
                FALLOS.append("%s: no es el principio de una instruccion: %s" % (nombre, ln))
                continue
            com[a] = c
        else:
            resto.append(ln)
    return resto + ["C 0x%04x %s" % (a, t) for a, t in sorted(com.items())]


def variables():
    v = {}
    with open(os.path.join(S, "variables.txt"), encoding="utf-8") as f:
        for ln in f:
            if ln.strip() and not ln.startswith("#"):
                a, t = ln.rstrip("\n").split(" ", 1)
                v[int(a, 16)] = t
    return v


def corta(t):
    """La primera frase de lo que hace una rutina, para decirla donde se llama."""
    t = re.split(r"[.:;(]", t)[0].strip()
    return (t[0].lower() + t[1:] if t[1:2].islower() else t) if t else ""


def automatico(m, mod, hechos, va, rutinas, propias):
    out = []
    n16 = lambda a: mod.b(a, 1) | mod.b(a, 2) << 8
    for i, a in enumerate(mod.ins):
        if a in hechos:
            continue
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        sig = mod.ins[i + 1] if i + 1 < len(mod.ins) else a
        v = mod.oper(a)
        salto = op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4)
        relativo = sig + mod.t._s8(op2) if op in (0x18, 0x20, 0x28, 0x30, 0x38) else None
        guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x73)) or (op in (0xDD, 0xFD) and op2 == 0x22)
        if op == 0xCD or op & 0xC7 == 0xC4:
            c = rutinas.get(v)
        elif op == 0xC3 and v in propias:
            c = rutinas.get(v)
        elif relativo is not None and relativo in propias and not (a - 0x60 < relativo <= a):
            c = rutinas.get(relativo)
        elif op == 0xD3 and op2 in (0, 0x98, 0x99, 0xA0, 0xA1, 0xAA):
            c = {0x98: "a la VRAM", 0x99: "la direccion de la VRAM", 0: "el puerto lo pone el arranque", 0xA0: "el registro del PSG", 0xA1: "su valor", 0xAA: "la fila del teclado"}[op2]
        elif op == 0xDB and op2 in (0x98, 0xA2, 0xA9):
            c = {0x98: "lee de la VRAM", 0xA2: "lo que tiene", 0xA9: "sus teclas: 0, pulsada"}[op2]
        elif op in (0xDD, 0xFD) and n >= 3 and op2 not in (0x21, 0x22, 0x2A):
            t = next((t for x, y, t in (IX if op == 0xDD else IY) if x <= a < y), None)
            c = t.get(mod.b(a, 2)) if t and m == "juego" else None
        elif v is not None and not salto and v in va:
            c = ("guarda " if guarda else "") + va[v]
        elif op == 0xED and op2 == 0xB0:
            bc = next((n16(k) for k in reversed(mod.ins[max(0, i - 4):i]) if mod.b(k) == 0x01), None)
            c = "copia %d bytes" % bc if bc else None
        if c:
            out.append("C 0x%04x %s" % (a, c))
    return out


def etiquetas(mod, lineas):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n, ent = set(con.values()), [], None, 0, set(mod.tr["entries"])
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def main():
    rep = sys.argv[2] if "--repasa" in sys.argv else None
    va = variables()
    for m in ORG:
        mod = Modulo(m)
        L = reparte([x for p in PARTES.get(m, (m,)) for x in lee(p)], mod, m)
        hechos = {int(x.split()[1], 16) for x in L if x[0] == "C"}
        rut = {int(x.split()[1], 16): corta(x.split(" ", 3)[3]) for x in L if x[0] == "L" and len(x.split(" ", 3)) > 3}
        L += automatico(m, mod, hechos, va if m == "juego" else {}, rut, rut)
        L += etiquetas(mod, L)
        if rep == m:
            com = {int(x.split()[1], 16): x.split(" ", 2)[2] for x in L if x[0] == "C"}
            no = {int(x.split()[1], 16): " ".join(x.split(" ", 3)[2:]) for x in L if x[0] == "L"}
            with open(os.path.join(S, m + ".asm"), encoding="utf-8") as f:
                for ln in f:
                    k = re.match(r"^\t(.*?)\t+;([0-9a-f]{4})", ln)
                    if k:
                        a = int(k.group(2), 16)
                        if a in no:
                            print("--", no[a])
                        print("%s %-26s %s" % (k.group(2), k.group(1).replace("\t", " "), com.get(a, "")))
        elif not rep:
            with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(L) + "\n")
    if FALLOS:
        raise SystemExit("\n".join(FALLOS))


if __name__ == "__main__":
    main()
