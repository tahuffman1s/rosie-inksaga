#!/usr/bin/env python3
"""Generates data/sprites/scenes.spr: where battles are fought (`scene.<name>`), 136x100,
drawn six times as large. The land meets the sky at row 52; monsters stand from row 74 up,
the party in front of them. Keep the middle light and calm: what fights there is dark.
`Fight` picks one by the map's theme (src/game/fight.rs, `scene_of`)."""
import math, os, random, sys
from PIL import Image, ImageDraw

W, H, Z = 136, 100, 52
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "data", "sprites", "scenes.spr")
SCENES = {}


class S:
    def __init__(s, sky, ground, seed):
        s.im = Image.new("L", (W, H), sky)
        s.d = ImageDraw.Draw(s.im)
        s.r = random.Random(seed)
        s.d.rectangle((0, Z, W, H), fill=ground)

    def rect(s, x0, y0, x1, y1, c, o=None):
        s.d.rectangle((x0, y0, x1, y1), fill=c, outline=o)

    def poly(s, p, c, o=None):
        s.d.polygon(p, fill=c, outline=o)

    def ell(s, x0, y0, x1, y1, c, o=None):
        s.d.ellipse((x0, y0, x1, y1), fill=c, outline=o)

    def line(s, p, c, w=1):
        s.d.line(p, fill=c, width=w)

    def px(s, x, y, c):
        if 0 <= x < W and 0 <= y < H:
            s.im.putpixel((int(x), int(y)), c)

    def ridge(s, base, high, c, step=9, edge=None, jag=4):
        pts, x = [(0, Z)], 0
        while x < W + step:
            y = base - s.r.randint(0, high)
            pts.append((x, y))
            x += s.r.randint(step // 2, step)
        s.poly(pts + [(W, Z)], c)
        if edge is not None:
            s.line(pts[1:], edge)
        return pts[1:]

    def hills(s, base, amp, c, edge=None, k=.05, ph=0.):
        pts = [(x, base - amp * (.5 + .5 * math.sin(x * k + ph)) - amp * .3 * math.sin(x * k * 2.3 + ph)) for x in range(W + 1)]
        s.poly(pts + [(W, Z), (0, Z)], c)
        if edge is not None:
            s.line(pts, edge)

    def cloud(s, x, y, n=3, c=0xf, o=0xa):
        b = [(x + i * 7, y - s.r.randint(0, 3), s.r.randint(4, 6)) for i in range(n)]
        for a, e, q in b:
            s.ell(a - q - 1, e - q - 1, a + q + 1, e + 3, o)
        for a, e, q in b:
            s.ell(a - q, e - q, a + q, e + 2, c)
        s.rect(x - 5, y + 2, x + n * 7 - 3, y + 4, 0xe if c == 0xf else c)

    def tree(s, x, y, q, leaf=6, trunk=3, lit=9):
        s.rect(x - max(1, q // 6), y - q, x + max(1, q // 6), y, trunk)
        for dx, dy, k in ((-.55, -1.1, .6), (.5, -1.1, .6), (0, -1.6, .75), (0, -.95, .7)):
            a, b, k = x + dx * q, y + dy * q, k * q
            s.ell(a - k, b - k, a + k, b + k, leaf, 2)
        for dx, dy, k in ((-.4, -1.35, .35), (-.1, -1.8, .4)):
            a, b, k = x + dx * q, y + dy * q, k * q
            s.ell(a - k, b - k, a + k, b + k, lit)

    def fir(s, x, y, q, c=5, lit=0xf):
        s.rect(x, y - 2, x + 1, y, 2)
        for i in range(3):
            w = q * (.32 + .14 * i)
            t = y - q * (1 - .28 * i)
            s.poly([(x, t), (x - w, t + q * .42), (x + w, t + q * .42)], c, 2)
            if lit:
                s.line([(x, t + 1), (x - w * .6, t + q * .3)], lit)

    def grass(s, n, c, y0=Z + 4, y1=H - 1, mark="v"):
        for _ in range(n):
            y = s.r.randint(y0, y1)
            x = s.r.randint(0, W - 1)
            if mark == "v":
                for a, b in ((-1, -1), (0, 0), (1, -1)):
                    s.px(x + a, y + b, c)
            elif mark == "-":
                k = 1 + (y - Z) // 12
                s.line([(x, y), (x + k, y)], c)
            else:
                s.px(x, y, c)

    def floor(s, c, rows=7, boards=False):
        """Lines that run together at the horizon: slabs or boards."""
        y, k = Z, 2.
        ys = []
        while y < H:
            ys.append(int(y))
            y += k
            k *= 1.55
        for y in ys:
            s.line([(0, y), (W, y)], c)
        for i, y in enumerate(ys):
            y2 = ys[i + 1] if i + 1 < len(ys) else H
            for j in range(-14, 15):
                off = 0 if boards or i % 2 else .5
                f0, f1 = (y - 30) / 22, (y2 - 30) / 22
                s.line([(W / 2 + (j + off) * 11 * f0, y), (W / 2 + (j + off) * 11 * f1, y2)], c)

    def bricks(s, x0, y0, x1, y1, c, mortar, h=6, w=12):
        s.rect(x0, y0, x1, y1, c)
        for i, y in enumerate(range(y0, y1 + 1, h)):
            s.line([(x0, y), (x1, y)], mortar)
            for x in range(x0 + (w // 2 if i % 2 else 0), x1 + 1, w):
                s.line([(x, y), (x, min(y + h, y1))], mortar)

    def cave(s, c, dark, n=9):
        """Rock over the top and down both sides."""
        s.rect(0, 0, W, 7, c)
        for i in range(n + 1):
            x = i * W / n + s.r.randint(-3, 3)
            k = s.r.randint(8, 22)
            s.poly([(x - 7, 6), (x + 7, 6), (x + s.r.randint(-1, 1), 6 + k)], c, dark)
        s.rect(0, 0, W, 6, c)
        for sx in (0, 1):
            pts = [(0, 0), (22, 0), (17, 12), (20, 24), (12, 36), (15, 46), (7, 58), (0, 62)]
            s.poly([(W - x if sx else x, y) for x, y in pts], c, dark)
        for _ in range(60):
            x = s.r.choice([s.r.randint(0, 14), W - 1 - s.r.randint(0, 14)])
            s.px(x, s.r.randint(0, 40), dark)


def scene(fn):
    SCENES[fn.__name__] = fn
    return fn


@scene
def plains():
    s = S(0xe, 0xd, 1)
    s.cloud(18, 14, 4); s.cloud(92, 9, 3); s.cloud(62, 22, 3)
    s.hills(44, 12, 0xb, 8, .045, 1); s.hills(50, 9, 0xc, 7, .07, 3)
    for x, q in ((6, 9), (16, 7), (120, 9), (131, 7), (108, 6)):
        s.tree(x, 53, q)
    s.poly([(62, Z), (70, Z), (90, H), (34, H)], 0xf)
    s.line([(62, Z), (34, H)], 0xa); s.line([(70, Z), (90, H)], 0xa)
    s.grass(110, 8)
    return s


@scene
def forest():
    s = S(0xc, 0xc, 2)
    for x in range(-2, W, 7):
        s.rect(x + s.r.randint(0, 3), 0, x + s.r.randint(3, 5), Z, 9)
    s.rect(0, 0, W, 8, 7)
    for x in range(0, W + 8, 8):
        s.ell(x - 9, -8, x + 9, 13 + s.r.randint(0, 6), 7, 4)
    for x, q in ((4, 34), (22, 24), (112, 25), (131, 35)):
        w = q // 5
        s.poly([(x - w, 0), (x + w, 0), (x + w, 56), (x + w + 5, 61), (x - w - 5, 61), (x - w, 56)], 5, 1)
        for y in range(4, 54, 5):
            s.line([(x - w + 2, y), (x - w + 3, y + 3)], 8)
    for x in (40, 58, 84, 98):
        s.poly([(x - 5, 0), (x + 3, 0), (x - 12, Z), (x - 24, Z)], 0xe)
    s.grass(140, 7); s.grass(40, 4, mark=".")
    for x, y in ((14, 70), (120, 82), (8, 92)):
        s.rect(x, y, x + 1, y + 3, 0xf); s.ell(x - 3, y - 3, x + 4, y + 1, 9, 2)
    return s


@scene
def town():
    s = S(0xe, 0xd, 3)
    s.cloud(52, 10, 3)
    for x, w, h, k in ((0, 30, 25, 0), (32, 25, 19, 1), (82, 24, 20, 1), (107, 32, 27, 0)):
        y = 54 - h
        s.rect(x, y, x + w, 54, 0xf, 2)
        s.poly([(x - 3, y), (x + 5, y - 13), (x + w - 5, y - 13), (x + w + 3, y)], 7, 1)
        for i in range(1, 4):
            s.line([(x + 2, y - i * 3), (x + w - 2, y - i * 3)], 4)
        s.line([(x + w // 3, y), (x + w // 3, 54)], 6); s.line([(x, y + h // 2), (x + w, y + h // 2)], 6)
        s.rect(x + w - 9, 44, x + w - 4, 54, 4, 1)
        s.rect(x + 4, y + 4, x + 8, y + 9, 5, 1); s.line([(x + 6, y + 4), (x + 6, y + 9)], 0xf)
    s.rect(66, 24, 67, 54, 2); s.rect(63, 18, 70, 24, 0xf, 1); s.poly([(62, 18), (71, 18), (66, 14)], 3)
    s.floor(0xa)
    return s


@scene
def harbour():
    s = S(0xe, 0xc, 4)
    s.cloud(20, 12, 4); s.cloud(100, 17, 3)
    s.rect(0, 40, W, Z, 9)
    for y in (42, 45, 48):
        for x in range(s.r.randint(0, 9), W, 13):
            s.line([(x, y), (x + 4, y)], 0xf)
    for x, k in ((24, 1.), (104, 1.2)):
        s.poly([(x - 15 * k, 37), (x + 15 * k, 37), (x + 10 * k, 45), (x - 11 * k, 45)], 4, 1)
        s.line([(x, 37), (x, 37 - 27 * k)], 1)
        s.poly([(x + 1, 36 - 25 * k), (x + 13 * k, 33), (x + 1, 34)], 0xf, 3); s.poly([(x - 1, 36 - 20 * k), (x - 10 * k, 33), (x - 1, 34)], 0xd, 3)
    s.floor(8, boards=True)
    for x in (6, 128):
        s.rect(x, 48, x + 4, 66, 5, 1); s.rect(x - 1, 46, x + 5, 48, 0xc, 1)
    s.line([(11, 52), (30, 58), (50, 53)], 4)
    return s


@scene
def marsh():
    s = S(0xc, 0xb, 5)
    s.ell(92, 8, 108, 24, 0xf, 0xa)
    s.ridge(48, 6, 0xa, 8)
    for x, h in ((12, 38), (30, 26), (118, 40)):
        s.line([(x, 56), (x + 1, 56 - h)], 3, 3)
        for k in (.5, .7, .9):
            y = 56 - h * k
            s.line([(x, y), (x - 9 * k, y - 7)], 3); s.line([(x, y), (x + 10 * k, y - 5)], 3)
    for x, y, w in ((30, 60, 20), (100, 63, 24), (62, 84, 40), (10, 88, 18), (124, 90, 20)):
        s.ell(x - w, y - w // 6, x + w, y + w // 6, 8, 5); s.line([(x - w // 2, y), (x - w // 4, y)], 0xf); s.line([(x + 3, y + 1), (x + w // 3, y + 1)], 0xf)
    for x in list(range(2, 26, 4)) + list(range(110, 135, 4)):
        h = s.r.randint(9, 19)
        s.line([(x, 72), (x + s.r.randint(-2, 2), 72 - h)], 4); s.rect(x - 1, 72 - h - 3, x, 72 - h, 2)
    s.grass(50, 6)
    return s


@scene
def snow():
    s = S(0xc, 0xf, 6)
    p = s.ridge(34, 24, 0xd, 20, 7)
    for (x, y), (x2, y2) in zip(p, p[1:]):
        if y < 26:
            s.poly([(x, y), (x + 5, y + 8), (x + 1, y + 6), (x - 3, y + 9), (x - 5, y + 7)], 0xf)
    s.hills(52, 7, 0xf, 9, .06, 2)
    for x, q in ((6, 34), (22, 24), (36, 16), (102, 17), (116, 27), (131, 36)):
        s.fir(x, 58, q)
    s.grass(60, 0xb, mark="-")
    for _ in range(55):
        s.px(s.r.randint(0, W - 1), s.r.randint(0, 48), 0xf)
    return s


@scene
def pale():
    s = S(0xf, 0xf, 7)
    s.hills(50, 7, 0xf, 0xb, .05, 1)
    for x, h in ((14, 30), (118, 24)):
        s.line([(x, 56), (x, 56 - h)], 0xa, 2); s.line([(x, 56 - h * .6), (x + 8, 50 - h * .7)], 0xa); s.line([(x, 50 - h * .5), (x - 7, 44 - h * .5)], 0xa)
    s.rect(84, 40, 98, 52, 0xf, 0xb); s.poly([(82, 40), (91, 32), (100, 40)], 0xf, 0xb)
    for _ in range(26):
        x, y = s.r.randint(0, W), s.r.randint(4, 98)
        s.line([(x, y), (x + s.r.randint(2, 6), y + s.r.randint(-1, 1))], 0xc)
    for x in range(0, W, 3):
        s.px(x, Z + (x * 7) % 3, 0x9)
    return s


@scene
def desert():
    s = S(0xf, 0xd, 8)
    s.ell(100, 6, 116, 22, 0xf, 8)
    s.poly([(10, Z), (32, 24), (54, Z)], 0xb, 6); s.poly([(32, 24), (54, Z), (38, Z)], 8)
    s.hills(50, 10, 0xe, 9, .04, 2.5); s.hills(56, 8, 0xc, 8, .06, .5)
    for x, h in ((10, 24), (124, 28)):
        s.rect(x, 62 - h, x + 4, 62, 5, 1)
        s.rect(x - 6, 62 - h * .7, x - 4, 62 - h * .4, 5, 1); s.rect(x - 6, 62 - h * .45, x, 62 - h * .35, 5)
        s.rect(x + 8, 62 - h * .85, x + 10, 62 - h * .5, 5, 1); s.rect(x + 4, 62 - h * .58, x + 9, 62 - h * .48, 5)
    for k in range(9):
        y = Z + 9 + k * 5
        for x in range((k % 2) * 14, W, 28):
            s.d.arc((x, y, x + 20, y + 5), 190, 350, fill=0xa)
    return s


@scene
def sea():
    s = S(0xe, 0x9, 9)
    s.cloud(12, 14, 5); s.cloud(86, 20, 4)
    s.rect(0, 44, W, 70, 9)
    for k, y in enumerate(range(46, 72, 4)):
        for x in range((k * 7) % 15 - 8, W, 15 + k):
            s.d.arc((x, y, x + 7 + k, y + 4), 180, 360, fill=0xf)
    s.rect(0, 66, W, H, 0xd); s.floor_y = 0
    for y in (66, 71, 78, 88):
        s.line([(0, y), (W, y)], 7)
    s.rect(0, 58, W, 60, 5, 1)
    for x in range(3, W, 12):
        s.rect(x, 60, x + 2, 67, 6, 1)
    s.line([(16, 0), (16, 68)], 3, 3); s.line([(16, 6), (60, 58)], 6); s.line([(16, 6), (0, 40)], 6)
    return s


@scene
def cave():
    s = S(0xb, 0xc, 10)
    s.ridge(40, 14, 9, 10)
    s.ell(48, 14, 88, 60, 0xe); s.ridge(52, 6, 0xa, 7)
    s.cave(5, 2)
    for x, h in ((26, 12), (108, 15), (34, 7)):
        s.poly([(x - 5, 58), (x, 58 - h), (x + 5, 58)], 7, 2)
    s.grass(70, 8, mark="-"); s.grass(40, 6, mark=".")
    return s


@scene
def mine():
    s = S(0xb, 0xc, 11)
    s.cave(6, 3)
    for x in (22, 108):
        s.rect(x, 12, x + 5, 60, 8, 1)
    s.rect(16, 8, 120, 14, 8, 1)
    for x in range(20, 118, 9):
        s.line([(x, 9), (x + 3, 13)], 5)
    s.ell(48, 18, 88, 70, 3); s.rect(44, Z, 92, 72, 0xc)
    s.rect(34, 15, 35, 22, 1); s.rect(31, 22, 38, 28, 0xf, 1)
    for a, b in ((60, 30), (76, 106)):
        s.line([(a, Z), (b, H)], 3, 2)
    y, k = 56, 4.
    while y < H:
        w = 9 + (y - Z) * .62
        s.line([(W / 2 - w, y), (W / 2 + w, y)], 6, 2)
        y += k; k *= 1.35
    s.grass(40, 7, mark=".")
    return s


@scene
def crypt():
    s = S(0xc, 0xc, 12)
    s.bricks(0, 0, W, Z, 0xb, 8)
    for x in (22, 68, 114):
        s.rect(x - 11, 20, x + 11, Z, 3, 1); s.ell(x - 11, 9, x + 11, 31, 3, 1); s.rect(x - 10, 20, x + 10, Z - 1, 3)
        s.rect(x - 7, 40, x + 7, Z, 0xd, 1); s.poly([(x - 7, 40), (x - 4, 35), (x + 4, 35), (x + 7, 40)], 0xf, 1)
        s.line([(x, 42), (x, 49)], 6); s.line([(x - 3, 44), (x + 3, 44)], 6)
    for x in (45, 91):
        s.rect(x - 4, 0, x + 4, 58, 0xe, 2); s.rect(x - 6, 56, x + 6, 60, 0xd, 2); s.rect(x - 6, 4, x + 6, 8, 0xd, 2); s.line([(x + 2, 9), (x + 2, 55)], 9)
        s.rect(x - 1, 26, x + 1, 31, 4); s.poly([(x - 2, 26), (x, 20), (x + 2, 26)], 0xf, 1)
    s.floor(9)
    return s


@scene
def hall():
    s = S(0xd, 0xe, 13)
    s.bricks(0, 0, W, Z, 0xd, 0xb, 8, 16)
    for x in (34, 102):
        s.rect(x - 7, 14, x + 7, 40, 0xf, 2); s.ell(x - 7, 6, x + 7, 22, 0xf, 2); s.rect(x - 6, 14, x + 6, 39, 0xf)
        s.line([(x, 7), (x, 40)], 4); s.line([(x - 7, 24), (x + 7, 24)], 4); s.line([(x - 7, 15), (x + 7, 15)], 4)
    s.rect(57, 4, 79, 44, 5, 1); s.poly([(57, 44), (68, 38), (79, 44), (79, 48), (68, 42), (57, 48)], 5, 1)
    s.ell(62, 14, 74, 26, 0xf, 1); s.ell(66, 18, 70, 22, 3)
    for x in (12, 124):
        s.rect(x - 5, 0, x + 5, 60, 0xf, 2); s.rect(x - 8, 58, x + 8, 63, 0xd, 2); s.rect(x - 8, 0, x + 8, 5, 0xd, 2)
        for k in (-2, 1, 3):
            s.line([(x + k, 7), (x + k, 56)], 0xa)
    s.floor(0xb)
    s.poly([(58, Z), (78, Z), (102, H), (34, H)], 0xa, 4)
    return s


@scene
def library():
    s = S(0xc, 0xd, 14)
    for x in (0, 35, 70, 105):
        s.rect(x, 0, x + 32, 54, 6, 1)
        for y in range(4, 50, 12):
            s.rect(x + 2, y, x + 30, y + 9, 3)
            a = x + 3
            while a < x + 29:
                w, h = s.r.randint(1, 3), s.r.randint(6, 9)
                s.rect(a, y + 9 - h, min(a + w, x + 29), y + 9, s.r.choice([0xf, 0xc, 0xa, 7, 0xe]))
                a += w + 1 + (s.r.random() < .15) * 3
    s.line([(88, 0), (98, 56)], 1, 2); s.line([(96, 0), (106, 56)], 1, 2)
    for y in range(4, 56, 6):
        s.line([(88 + y * .18, y), (96 + y * .18, y)], 1)
    s.floor(9, boards=True)
    for x, y in ((12, 66), (118, 72), (26, 90)):
        s.rect(x, y, x + 9, y + 3, 0xf, 2); s.rect(x + 1, y - 3, x + 8, y, 0xa, 2)
    return s


@scene
def room():
    s = S(0xe, 0xd, 15)
    s.rect(0, 34, W, Z, 0xa)
    for x in range(0, W, 8):
        s.line([(x, 34), (x, Z)], 6)
    s.rect(0, 32, W, 34, 5); s.rect(0, 50, W, 52, 5)
    for x in (24, 100):
        s.rect(x - 9, 7, x + 9, 27, 0xf, 2); s.line([(x, 7), (x, 27)], 3); s.line([(x - 9, 17), (x + 9, 17)], 3)
        s.poly([(x - 13, 5), (x - 5, 5), (x - 10, 28), (x - 13, 28)], 8, 2); s.poly([(x + 13, 5), (x + 5, 5), (x + 10, 28), (x + 13, 28)], 8, 2)
    s.rect(48, 14, 76, 54, 7, 1); s.rect(53, 28, 71, 54, 1); s.rect(45, 12, 79, 16, 0xc, 1)
    s.poly([(55, 54), (58, 42), (61, 47), (63, 36), (66, 46), (68, 41), (70, 54)], 0xf); s.poly([(59, 54), (62, 46), (65, 54)], 8)
    s.floor(9, boards=True)
    return s


@scene
def forge():
    s = S(8, 0xb, 16)
    s.bricks(0, 0, W, Z, 7, 4, 9, 18)
    s.ell(42, 6, 94, 70, 1); s.ell(47, 12, 89, 70, 0xf); s.ell(53, 22, 83, 72, 0xc); s.ell(60, 32, 76, 70, 0xf)
    for x in (16, 120):
        s.rect(x - 8, 0, x + 8, 58, 5, 1); s.rect(x - 11, 54, x + 11, 61, 6, 1)
        s.poly([(x - 4, 16), (x + 4, 16), (x, 28)], 0xc); s.line([(x, 30), (x, 46)], 0xc, 2)
    s.rect(0, Z, W, H, 0xb); s.floor(7)
    s.poly([(56, Z), (80, Z), (90, 62), (46, 62)], 0xf)
    for _ in range(30):
        s.px(s.r.randint(40, 96), s.r.randint(2, 44), 0xf)
    return s


@scene
def ice():
    s = S(0xe, 0xf, 17)
    s.ridge(30, 20, 0xc, 13, 8); s.ridge(46, 16, 0xf, 10, 9)
    s.cave(0xc, 6)
    for x, h in ((24, 24), (34, 14), (102, 18), (114, 28)):
        s.poly([(x - 5, 60), (x - 3, 60 - h * .8), (x, 60 - h), (x + 4, 60 - h * .7), (x + 6, 60)], 0xf, 5); s.line([(x, 60 - h), (x + 1, 60)], 0xa)
    for x, y, k in ((40, 66, 18), (96, 74, 22), (20, 86, 16), (70, 92, 20)):
        s.line([(x - k, y), (x - k // 3, y + 3), (x + 2, y - 2), (x + k, y + 2)], 9)
    return s


@scene
def asterane():
    s = S(5, 0xc, 18)
    for _ in range(70):
        s.px(s.r.randint(0, W - 1), s.r.randint(0, 40), 0xf)
    s.ell(100, 5, 114, 19, 0xf)
    for x, w, h in ((4, 12, 30), (20, 9, 40), (33, 14, 24), (52, 8, 34), (76, 9, 38), (90, 13, 26), (108, 9, 36), (121, 13, 30)):
        s.rect(x, Z - h, x + w, Z, 0xb, 8); s.ell(x, Z - h - w // 2, x + w, Z - h + w // 2, 0xc, 8); s.line([(x + w // 2, Z - h - w // 2), (x + w // 2, Z - h - w // 2 - 6)], 0xb)
        for y in range(Z - h + 7, Z - 2, 6):
            s.rect(x + w // 2 - 1, y, x + w // 2 + 1, y + 2, 0xf)
    s.floor(8)
    return s


def main():
    with open(OUT, "w") as f:
        f.write("; Where battles are fought. Generated by tools/art/scenes.py: edit that, not this.\n")
        for name, fn in SCENES.items():
            im = fn().im
            f.write(f"\n@ scene.{name} {W} {H}\n")
            for y in range(H):
                f.write("".join("%x" % min(15, im.getpixel((x, y))) for x in range(W)) + "\n")
    print(len(SCENES), "scenes")
    if len(sys.argv) > 1:
        sheet = Image.new("L", (4 * (W * 3 + 6), 5 * (H * 3 + 6)), 128)
        for i, fn in enumerate(SCENES.values()):
            sheet.paste(fn().im.point(lambda v: v * 17).resize((W * 3, H * 3), 0), (i % 4 * (W * 3 + 6), i // 4 * (H * 3 + 6)))
        sheet.save(sys.argv[1])


if __name__ == "__main__":
    main()
