#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. La ciudad se dibuja leyendo la ROM, con los caracteres ya cargados;
las cosas de cada ronda, de su lista. Las partidas van con las teclas y las juega partida.py. Los ruidos sueltos se tocan poniendo en marcha
la instruccion del juego que los pide.
Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))


def rgb(i):
    return tuple(vdp.PALETA[i])


def car(m, px, n, x0, y0):
    for r in range(8):
        p, c = m.vram[8 * n + r], m.vram[0x2000 + 8 * n + r]
        for b in range(8):
            px[x0 + b, y0 + r] = rgb((c >> 4 if p >> (7 - b) & 1 else c & 15) or 1)


def sprite(m, px, n, x0, y0, col, e=1):
    for y in range(16):
        for x in range(16):
            if m.vram[0x1800 + 32 * n + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                for q in range(e * e):
                    px[x0 + e * x + q % e, y0 + e * y + q // e] = rgb(col)


def ciudad():
    """La ciudad entera: vacia, y con lo que hay en cada uno de los cinco repartos."""
    p = J.Partida()
    p.empieza()
    m = p.m
    v = Image.new("RGB", (768, 576))
    px = v.load()
    for y in range(72):
        for x in range(96):
            car(m, px, ROM[0x24CA + 96 * y + x], 8 * x, 8 * y)
    v.save(os.path.join(CAR, "ciudad.png"), optimize=True)
    for r in range(5):
        w = v.copy()
        px = w.load()
        a = 0x23A3 + (ROM[0x3C6 + 2 * r] | ROM[0x3C7 + 2 * r] << 8)
        for k in range(12):
            si, x, y, c = ROM[a + 4 * k:a + 4 * k + 4]
            for q in range(4 if si else 0):                 # abajo, y luego a la derecha
                car(m, px, 0x46 + 4 * c + q, 8 * (x + q // 2), 8 * (y + q % 2))
        from PIL import ImageDraw
        d = ImageDraw.Draw(w)
        for k in range(5):
            x, y = ROM[a + 0x31 + 2 * k], ROM[a + 0x32 + 2 * k]
            for q in range(4):
                car(m, px, 0x52 + q, 8 * (x + q // 2), 8 * (y + q % 2))
            d.rectangle((8 * x - 3, 8 * y - 3, 8 * x + 18, 8 * y + 18), outline=(255, 0, 255), width=2)
            n, c = str(k + 1), (255, 0, 255)
            d.rectangle((8 * x + 20, 8 * y - 2, 8 * x + 30, 8 * y + 11), fill=(0, 0, 0))
            d.text((8 * x + 22, 8 * y - 1), n, fill=(255, 255, 255))
        sprite(m, px, 0, 8 * 0x2F, 8 * 0x3D, 6)
        for x, y in ((1, 3), (0x2F, 3), (0x5D, 3)):
            sprite(m, px, 6, 8 * x, 8 * y, 1)
        w.save(os.path.join(CAR, "ronda_%d.png" % (r + 1)), optimize=True)
        w.resize((384, 288), Image.LANCZOS).save(os.path.join(CAR, "ronda_%d_peq.png" % (r + 1)), optimize=True)


def figuras():
    p = J.Partida()
    p.empieza()
    w = Image.new("RGB", (8 * 40 + 8, 2 * 40 + 8), rgb(14))
    px = w.load()
    for n in range(16):
        sprite(p.m, px, n, 8 + 40 * (n % 8), 8 + 40 * (n // 8), 6 if n < 4 else 1, 2)
    w.save(os.path.join(CAR, "figuras.png"))


def titulo():
    m = Maquina()
    m.hasta(0x81EF, tope=3000)
    m.cuadros(4)
    png(m, "portada")


def partida():
    """La primera ronda entera, y por el camino, un tunel y la gasolinera."""
    p = J.Partida()
    p.empieza()
    m, c, hechos = p.m, Cinta(p.m, 4), {}
    p.ve = c
    gas = tunel = None
    for k in range(400):
        g = p.gasolina()
        p.juega()
        if "tunel" not in hechos and p.b(0xE015) == 0 and tunel is None:
            tunel = k
        if tunel is not None and k == tunel + 6 and "tunel" not in hechos:
            gif(c.t[-90:], "tunel", corte=(0, 0, 192, 192))
            hechos["tunel"] = 1
        if p.gasolina() > g + 30 and gas is None:
            gas = k
        if gas is not None and k == gas + 5 and "gas" not in hechos:
            gif(c.t[-110:], "gasolina")
            hechos["gas"] = 1
        if p.fin:
            break
    print(p.fin, p.puntos(), k)
    gif(c.t[:450], "partida")
    n = len(c.t)
    p.cuadros(200)
    gif(c.t[n - 30:], "ronda_hecha")


def choque():
    """Dejarse coger: sin tocar nada desde el principio."""
    p = J.Partida()
    p.empieza()
    c = p.ve = Cinta(p.m, 3)
    while not p.fin:
        p.pasos(1)
    p.cuadros(40)
    gif(c.t[-90:], "choque")


def musicas():
    m = Maquina()
    m.hasta(0x81A0, tope=900)
    graba(m, "presentacion", lambda: m.cuadros(60 * 26))
    m.hasta(0x81EF, tope=3000)
    m.pulsa("espacio")
    m.hasta(0x8203, tope=900)
    m.pulsa()
    m.hasta(0x8064, tope=6000)
    graba(m, "empezar", lambda: m.cuadros(60 * 8))
    e = m.guarda()
    for n, de, t in (("bolsa", 0x96DE, 1), ("choque", 0x96E9, 1), ("gasolina", 0x96FB, 1)):
        m.recupera(e)
        for r in (8, 9, 10):
            m.psg[r] = 0
        m.mem[0xE408] = 0
        m.mem[0xE320], m.mem[0xE321] = de & 255, de >> 8
        for k, x in enumerate((0x11, 0x20, 0xE3, 0x3E, 2, 0xCD, 0x71, 0x90, 0x76, 0x18, 0xFD)):
            m.mem[0xD000 + k] = x
        m.z.pc = 0xD000
        graba(m, n, lambda: m.cuadros(60 * t))


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    for q in sys.argv[3:] or ["titulo", "ciudad", "figuras", "partida", "choque", "musicas"]:
        globals()[q]()
