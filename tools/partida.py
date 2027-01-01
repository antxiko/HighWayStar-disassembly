#!/usr/bin/env python3
"""Un piloto con las reglas leidas en el codigo. Pregunta a la rutina del propio juego (870A) por donde se puede ir desde cada sitio de la
ciudad, saca lo lejos que esta lo que busca -la bandera, o la gasolinera si queda poca- y ensaya cada jugada en una copia de la maquina.
Solo usa teclas."""
import heapq
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

COCHE, MUERE, HECHA = 0x84EA, 0x8DD1, 0x8CDC
MANDOS = ("arriba", "derecha", "abajo", "izquierda")
PASO = ((0, -1), (1, 0), (0, 1), (-1, 0))
GASOLINERAS = ((8, 25), (86, 25))


class Partida:
    def __init__(self, m=None):
        self.m = m or Maquina()
        self.ve, self.fin = None, None
        self.calle = {}

    def b(self, a):
        return self.m.mem[a]

    def empieza(self, espera=10):
        m = self.m
        m.hasta(0x81EF, tope=3000)
        m.cuadros(espera)
        m.pulsa("espacio")
        m.hasta(0x8203, tope=900)
        m.pulsa()
        m.hasta(COCHE, tope=6000)
        self.estudia()

    def cuadros(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()

    def estudia(self):
        """Por donde se puede ir desde cada sitio: la ciudad no cambia nunca, asi que basta una vez."""
        m, e = self.m, self.m.guarda()
        for k, v in enumerate((0xCD, 0x0A, 0x87, 0x76, 0x18, 0xFD)):                # CALL 870A y HALT
            m.mem[0xE800 + k] = v
        q = [(self.b(0xE012), self.b(0xE013)), (8, 25), (86, 25)]
        while q:
            p = q.pop()
            if p in self.calle or not (0 < p[0] < 95 and 0 < p[1] < 71):
                continue
            m.z.b, m.z.c, m.z.a, m.z.pc = p[0], p[1], 0, 0xE800
            m.hasta(0xE803, tope=30)
            v = self.calle[p] = tuple(m.mem[a] for a in (0xE050, 0xE053, 0xE051, 0xE052))
            q += [n for n, _, _ in self.vecinos(p)]
        m.recupera(e)
        self.al = {}
        for p in self.calle:
            for n, c, _ in self.vecinos(p):
                self.al.setdefault(n, []).append((p, c))

    def vecinos(self, p):
        """Un paso, o seis si es un tunel."""
        v = self.calle[p]
        for k in range(4):
            if v[k] in (0, 1):
                n = 6 if v[k] else 1
                yield (p[0] + n * PASO[k][0], p[1] + n * PASO[k][1]), n, k

    def lejos(self, metas):
        malo = set(self.calaveras())
        d = {p: 0 for p in metas}
        q = [(0, p) for p in metas]
        while q:
            c, p = heapq.heappop(q)
            if c > d[p]:
                continue
            for n, k in self.al.get(p, ()):
                if n not in malo and c + k < d.get(n, 1 << 30):
                    d[n] = c + k
                    heapq.heappush(q, (c + k, n))
        return d

    def cosas(self):
        return [tuple(self.b(a + k) for k in (1, 2, 3)) for a in range(0xE090, 0xE0C0, 4) if self.b(a)]

    def calaveras(self):
        return [(x, y) for x, y, c in self.cosas() if c > 1]

    def bolsas(self):
        return [(x, y) for x, y, c in self.cosas() if c < 2]

    def bandera(self):
        k = self.b(0xE0C0)
        return self.b(0xE0C1 + 2 * k), self.b(0xE0C2 + 2 * k)

    def yo(self):
        return self.b(0xE012), self.b(0xE013)

    def gasolina(self):
        return self.m.w(0xE20D)

    def puntos(self):
        return self.m.w(0xE200) * 10

    def pasos(self, n, *teclas):
        """N veces que le toca moverse al coche."""
        m = self.m
        m.pulsa(*teclas)
        for _ in range(n):
            for _ in range(90):
                r = m.hasta(COCHE, MUERE, HECHA, tope=1)
                if self.ve:
                    self.ve()
                if r:
                    break
            if r in (MUERE, HECHA):
                self.fin = "muere" if r == MUERE else "hecha"
                return

    def nota(self, k0, d):
        if self.fin == "hecha":
            return 99999
        if self.fin == "muere":
            return -99999
        x, y = self.yo()
        if self.b(0xE057) and self.b(0xE015) == 0 and self.b(0xE014) < 4:              # dentro de un tunel: donde va a salir
            i = PASO[self.b(0xE014)]
            x, y = x + i[0] * self.b(0xE057), y + i[1] * self.b(0xE057)
        v = -d.get((x, y), 400) + (500 if self.b(0xE0C0) > k0 else 0)
        if getattr(self, "llena", False):
            v += self.gasolina() / 4
        for a in (0xE016, 0xE020, 0xE030):
            c = abs(self.b(a) - x) + abs(self.b(a + 1) - y)
            v -= max(0, 8 - c) * 3
        return v

    def juega(self, hondo=14, ancho=12, cuantas=5):
        m, ve = self.m, self.ve
        self.ve = None
        e0, k0 = m.guarda(), self.b(0xE0C0)
        gas = self.lejos(GASOLINERAS)
        poca = self.gasolina() < 2 * gas.get(self.yo(), 200) + 260 or getattr(self, "llena", False)
        self.llena = poca and self.gasolina() < 1100
        d = gas if self.llena else self.lejos([self.bandera()])
        haz = [(0, [], e0, None)]
        for _ in range(hondo):
            nuevo, vistos = [], set()
            for v, js, e, fin in haz:
                if fin:
                    nuevo.append((v, js, e, fin))
                    continue
                for o in (0, 1, 2, 3, None):
                    m.recupera(e)
                    self.fin = None
                    self.pasos(1, *((MANDOS[o],) if o is not None else ()))
                    c = self.yo(), self.b(0xE014), self.b(0xE057)
                    if c in vistos:
                        continue
                    vistos.add(c)
                    nuevo.append((self.nota(k0, d), js + [o], m.guarda(), self.fin))
            nuevo.sort(key=lambda z: -z[0])
            haz = nuevo[:ancho]
        m.recupera(e0)
        self.ve, self.fin = ve, None
        for o in haz[0][1][:cuantas]:
            self.pasos(1, *((MANDOS[o],) if o is not None else ()))
            if self.fin:
                return
