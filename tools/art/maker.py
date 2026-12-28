#!/usr/bin/env python3
"""Generates data/sprites/maker.spr: the parts a hero of one's own is made of (src/game/look.rs).

Portraits (32x32) are layers laid over each other: mk.back.<hair> mk.body.<wear> mk.neck
mk.head.<face> mk.eyes.<eyes>(.blink) mk.x.<extra> mk.hair.<hair>, and mk.talk. The figures
on the map (16x16) are drawn whole: mk.map.<hair>.<wear>.<side>.

The greys of skin, hair and cloth are stand-ins that the game replaces:
  skin d (shade b)   hair 5 (light 9, dark 3)   cloth 7 (light a, dark 4)
In the figures, where all are in one picture: skin d b, hair 3 (light 4, dark 2),
cloth 6 (light 7, dark 5). Every other grey stays as it is.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from faces_lib import L, T, stack, emit
from faces import ears, head, neck, shoulders
import chars as CH

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "data", "sprites", "maker.spr")
SK, SH, HC, HL, HD = 0xd, 0xb, 5, 9, 3
P = {"k": SK, "s": SH}
HAIR = ["messy", "short", "part", "long", "bob", "braids", "bun", "curly", "tail", "bald"]
MAP_HAIR = ["tousled", "short", "short", "long", "bob", "braids", "bun", "spiky", "ponytail", "bald"]
WEAR = ["scarf", "tunic", "coat", "robe", "mail"]


def back(style):
    if style == "tail":
        return L().poly([(23, 8), (28, 10), (29, 18), (27, 27), (24, 24), (25, 16), (22, 12)], HC).px(HL, (27, 13), (27, 17), (26, 21))
    bot = {"long": 31, "bob": 22, "braids": 25}.get(style)
    if not bot:
        return None
    b = L().poly([(6, bot), (6, 9), (9, 4), (13, 2), (18, 2), (22, 4), (25, 9), (25, bot)], HC)
    for x in (8, 23):
        for y in range(11, bot):
            if y % 5:
                b.px(HL, (x, y))
    return b


def front(style):
    t = L()
    if style == "messy":
        t.poly([(7, 14), (6, 10), (7, 6), (6, 3), (9, 4), (11, 1), (14, 3), (17, 0), (19, 3), (22, 1), (23, 4), (26, 5), (25, 8), (26, 12),
                (24, 15), (24, 10), (22, 7), (20, 8), (18, 6), (15, 8), (13, 6), (11, 8), (9, 8), (8, 13)], HC)
    elif style == "short":
        t.poly([(7, 13), (7, 7), (10, 4), (14, 3), (18, 3), (22, 5), (24, 8), (24, 13), (22, 9), (17, 7), (11, 7), (9, 9)], HC)
    elif style in ("part", "tail"):
        t.poly([(7, 13), (7, 7), (10, 3), (17, 2), (22, 4), (24, 8), (24, 13), (22, 9), (19, 7), (12, 5), (9, 9)], HC)
    elif style in ("long", "bob"):
        t.poly([(6, 18), (6, 8), (9, 4), (13, 2), (18, 2), (22, 4), (25, 8), (25, 18), (23, 14), (22, 8), (17, 5), (12, 8), (8, 14)], HC)
    elif style == "braids":
        t.poly([(7, 14), (7, 7), (11, 3), (16, 2), (20, 3), (24, 7), (24, 14), (21, 8), (16, 5), (10, 8)], HC)
        for y in range(15, 27, 4):
            t.ell(4, y, 8, y + 4, HC).ell(23, y, 27, y + 4, HC)
            t.px(HD, (5, y + 4), (7, y + 4), (24, y + 4), (26, y + 4))
    elif style == "bun":
        t.ell(12, 0, 19, 5, HC)
        t.poly([(7, 14), (7, 8), (10, 4), (16, 3), (21, 4), (24, 8), (24, 14), (22, 9), (16, 7), (9, 9)], HC)
    elif style == "curly":
        for x, y in ((7, 8), (9, 4), (13, 2), (17, 2), (21, 4), (23, 8), (11, 5), (15, 4), (19, 5), (7, 12), (24, 12)):
            t.ell(x - 2, y - 2, x + 2, y + 2, HC)
    else:
        return None
    for x in range(9, 22, 3):
        if t.get(x, 5) != T:
            t.px(HL, (x, 5), (x + 1, 4))
    for x, y in ((23, 7), (24, 10), (21, 6), (24, 13)):
        if t.get(x, y) == HC:
            t.px(HD, (x, y))
    return t


def wear(kind):
    """-> layers of the body, and of what lies over the neck"""
    b = shoulders(7, y=26, w=12, hi=0xa, lo=4)
    over = None
    if kind == "scarf":
        over = L().poly([(8, 25), (12, 23), (19, 23), (23, 25), (24, 28), (16, 30), (8, 28)], 0xc).poly([(7, 28), (12, 28), (13, 31), (7, 31)], 0xc)
        over.rows(7, 24, [".....ffffffff.....", "..f44cccccccc44c..", ".fccc44cccc44ccc9.", ".fccccc4444cccc99.", "...cccccccccc99...", "f444", "fccc", "f444"], only=True)
    elif kind == "tunic":
        b.rows(8, 26, [".....2....2.....", "......2..2......", ".......22......."], only=True)
    elif kind == "coat":
        b.rows(8, 26, ["...4ff...ff4....", "...44ff.ff44....", "....44f2f44.....", ".....44f44......", "......4f4.......", "......4f4......."], only=True)
        b.px(0xf, (11, 30), (20, 30))
    elif kind == "robe":
        b.rect(14, 26, 17, 31, 0xf)
        for y in range(27, 32):
            b.px(2, (13, y), (18, y))
        b.px(8, (15, 28), (16, 28), (15, 30), (16, 30))
    elif kind == "mail":
        for y in range(25, 32):
            for x in range(3, 29):
                if b.get(x, y) != T and (x + y) % 2:
                    b.px(0xe, (x, y))
        b.rows(8, 26, ["....4ffffff4....", ".....4ffff4....."], only=True)
    return b, over


def face(k):
    if k == 0:    # round
        h = head(SK, SH, top=5, bot=23, hw=8, jawy=16, chinw=3)
    elif k == 1:  # narrow
        h = head(SK, SH, top=5, bot=24, hw=7, jawy=16, chinw=2)
    else:         # broad
        h = head(SK, SH, top=5, bot=23, hw=8, jawy=18, chinw=5, square=.5)
    h.rows(14, 16, [["..s.", ".ss."], ["..s.", "..s.", ".s.."], [".ss.", "s..s", ".ss."]][k], P)
    h.rows(12, 20, [["3......3", ".333333."], [".333333.", "..ssss.."], ["33333333", "..ssss.."]][k], P)
    return h


EYES = [
    ([".111", "1f0f", ".f0f"], [".555"]),       # open
    (["2222", "k0fk"], ["3333"]),               # calm
    (["1111", "f00f", "f00f", "k11k"], [".333", "3..."]),  # wide
    (["11..", "f011", ".f0k"], ["33..", "..33"]),  # sharp
    (["3333", "1111", "k00k"], [".444"]),        # sleepy
]


def eyes(k):
    pat, brow = EYES[k]
    e = L()
    e.rows(10, 12, pat, P, mirror=True)
    e.rows(10, 9, brow, mirror=True)
    return e


def shut(k):
    e = L()
    e.rows(10, 13, ["2..2", ".22."], mirror=True)
    e.rows(10, 9, EYES[k][1], mirror=True)
    return e


def extras():
    g = L()
    for x0 in (9, 17):
        g.d.rectangle((x0, 11, x0 + 5, 16), outline=1)
    g.line([(15, 13), (16, 13)], 1)
    yield "glasses", g, None
    yield "freckles", L().px(SH, (10, 17), (12, 16), (12, 18), (19, 16), (21, 17), (19, 18), (11, 19), (20, 19)), None
    yield "scar", L().line([(20, 8), (21, 19)], 4).px(4, (19, 10), (22, 12), (20, 15), (22, 17)), None
    yield "patch", L().poly([(17, 11), (22, 11), (22, 15), (20, 17), (17, 15)], 1).line([(8, 7), (17, 11)], 1).line([(22, 12), (24, 13)], 1), None
    yield "earrings", L().rect(6, 17, 7, 19, 0xf).rect(24, 17, 25, 19, 0xf), 1
    b = L().poly([(8, 16), (10, 18), (13, 18), (18, 18), (21, 18), (23, 16), (22, 22), (18, 25), (13, 25), (9, 22)], HC)
    b.rect(13, 20, 18, 20, 0xc)
    for x in range(10, 22, 3):
        b.px(HL, (x, 22), (x + 1, 24))
    yield "beard", b, 1
    yield "moustache", L().poly([(10, 20), (13, 17), (18, 17), (21, 20), (17, 19), (14, 19)], HC), 1


def figure(h, w, f):
    """The figure with each grey replaced by its part: found by drawing it in other greys."""
    def draw(hair, cloth, skin, dark="3"):
        CH.LAST["kw"] = None
        kind = {"scarf": "tunic", "coat": "tunic", "tunic": "tunic", "robe": "robe", "mail": "armour"}[w]
        c = CH.body(f, skin=skin, hair=(MAP_HAIR[h], hair), outfit=(kind, cloth, "f"), legs="4" if w != "coat" else cloth, shoes="1", belt="1" if w in ("tunic", "coat") else None)
        hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
        if w == "scarf":              # the lamplighter's cape
            if f == "d":
                c.h(bx0 - 1, bx1 + 1, by0, dark); c.v(bx0 - 1, by0, by0 + 2, dark); c.v(bx1 + 1, by0, by0 + 2, dark)
                c.p(7, by0, "f"); c.p(8, by0, "f")
            elif f == "u":
                c.r(bx0 - 1, by0, bx1 + 1, by0 + 2, dark); c.h(bx0, bx1, by0 + 3, dark)
            else:
                c.r(bx0 + 3, by0, bx1, by0 + 2, dark); c.p(bx0 + 1, by0, "f")
        # the lamp on its pole
        x = 13 if f == "u" else 1
        c.r(x, 1, x + 1, 3, "f"); c.p(x, 2, "c")
        c.outline("0")
        c.v(13 if f == "u" else 2, 5, 14, "1")
        if f != "u":
            c.p(3, 11 if f == "d" else 10, skin)
        c.p(x, 0, "0"); c.p(x + 1, 0, "0")
        return c.g
    H = lambda v: CH.HEX.index(v)
    base = draw("6", "8", "a")
    other = {"h": draw("9", "8", "a"), "c": draw("6", "b", "a"), "s": draw("6", "8", "d"), "d": draw("6", "8", "a", "7")}
    mains = {"h": 6, "c": 8, "s": 0xa}
    code = {"h": "234", "c": "567", "s": "bdd"}
    out = L(16)
    for y in range(16):
        for x in range(16):
            v = base[y][x]
            if v is None:
                continue
            px = H(v)
            if other["d"][y][x] != v:
                px = 5
            else:
                for k in "hcs":
                    if other[k][y][x] != v:
                        n = H(v) - mains[k]
                        px = H(code[k][0 if n < 0 else 1 if n == 0 else 2])
            # a stand-in's grey that is not one
            if px in (2, 3, 4) and other["h"][y][x] == v and v != "0":
                px = 1
            out.px(px, (x, y))
    return out


def main():
    n = 0
    with open(OUT, "w") as f:
        f.write("; The parts of a hero of one's own. Generated by tools/art/maker.py: edit that, not this.\n\n")
        def put(name, layer, line=1):
            nonlocal n
            if layer is not None:
                emit(f, name, stack(32, [(layer, line)])); n += 1
        for i, h in enumerate(HAIR):
            put(f"mk.back.{i}", back(h)); put(f"mk.hair.{i}", front(h))
        for i, w in enumerate(WEAR):
            b, over = wear(w)
            put(f"mk.body.{i}", b); put(f"mk.over.{i}", over)
        emit(f, "mk.neck", stack(32, [neck(SK, SH), ears(SK, SH, y=13, hw=8)])); n += 1
        for i in range(3):
            put(f"mk.head.{i}", face(i))
        for i in range(len(EYES)):
            put(f"mk.eyes.{i}", eyes(i), None); put(f"mk.eyes.{i}.blink", shut(i), None)
        t = L().rect(13, 19, 18, 21, 1).rect(14, 19, 17, 19, 0xf)
        put("mk.talk", t, None)
        for i, (_, l, line) in enumerate(extras(), 1):
            put(f"mk.x.{i}", l, line)
        for h in range(len(HAIR)):
            for w, wn in enumerate(WEAR):
                for side in "dul":
                    emit(f, f"mk.map.{h}.{w}.{side}", figure(h, wn, side)); n += 1
    print(n, "sprites")


if __name__ == "__main__":
    main()
