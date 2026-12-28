#!/usr/bin/env python3
"""Generates data/sprites/crowd.spr: portraits for everyone who is not one of the
principals (face.folk.<kind>.<n>), and the frames that make every portrait move:
<face>.blink (eyes shut) and <face>.talk (mouth open), also for the principals of
faces.py. Run after faces.py. `assign_faces.py` hands the portraits out."""
import os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from faces_lib import L, T, comp, stack, emit
from faces import FACES, ears, head, neck, shoulders

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "data", "sprites", "crowd.spr")

# ---------------------------------------------------------------- frames

# face: (skin, first and last row of the eyes, spans of columns), (mouth: columns, rows)
PRINCIPALS = {
    "wren": ((0xc, 12, 14, [(10, 13), (18, 21)]), (13, 18, 20, 21)),
    "corwin": ((0xa, 13, 14, [(10, 13), (18, 21)]), (12, 17, 20, 21)),
    "saffi": ((9, 13, 14, [(10, 13), (18, 21)]), (14, 17, 19, 20)),
    "elowen": ((0xb, 14, 15, [(11, 14), (17, 20)]), (14, 16, 20, 21)),
    "brakka": (None, (12, 18, 19, 21)),
    "nib": ("frog", (9, 22, 19, 21)),
    "mari": ((0xf, 13, 16, [(10, 13), (18, 21)]), (14, 17, 20, 22)),
    "isolde": ((0xb, 13, 14, [(10, 13), (18, 21)]), (13, 18, 19, 20)),
    "osric": ((0xb, 13, 14, [(10, 13), (18, 21)]), (13, 18, 20, 21)),
    "hesper": ((0xd, 16, 17, [(11, 13), (18, 20)]), (13, 18, 22, 23)),
    "rosalind": ((0xc, 13, 15, [(10, 13), (18, 21)]), (13, 18, 20, 21)),
    "aldric": ((0xc, 15, 16, [(11, 14), (17, 20)]), (13, 16, 21, 22)),
    "pryce": ((0xc, 13, 14, [(10, 13), (18, 21)]), (13, 18, 21, 22)),
    "vael": ((0xc, 14, 15, [(11, 14), (17, 20)]), (14, 17, 21, 22)),
    "dele": (None, (12, 17, 20, 21)),
    "lacuna": (None, (13, 18, 21, 22)),
    "sallow": ((0xc, 15, 16, [(11, 14), (17, 20)]), (14, 17, 22, 23)),
    "aelin": ((0xb, 14, 15, [(11, 14), (17, 20)]), (14, 16, 21, 22)),
    "dorrin": ((0xa, 11, 12, [(9, 12), (19, 22)]), (13, 18, 16, 17)),
    "nasrin": ((9, 17, 18, [(11, 14), (17, 20)]), (14, 17, 22, 23)),
    "marisol": ((9, 14, 15, [(10, 13)]), (13, 18, 20, 21)),
    "ferrun": (None, (13, 18, 20, 21)),
    "glub": ("frog", (10, 21, 17, 19)),
    "oblivar": (None, None),
    "tom": ((0xb, 14, 15, [(11, 14)]), None),
}


def copy(l):
    n = L(l.w, l.h)
    n.im.paste(l.im)
    return n


def blink(l, eyes):
    n = copy(l)
    if eyes == "frog":                       # the lids come down over the bulging eyes
        for y in range(0, 9):
            for x in range(32):
                if n.get(x, y) in (0xf, 0) and not (12 <= x <= 19):
                    n.px(6, (x, y))
        return n
    skin, y0, y1, spans = eyes
    for a, b in spans:
        n.rect(a, y0, b, y1 - 1, skin)
        n.rect(a, y1, b, y1, 2)
    return n


def talk(l, m):
    n = copy(l)
    x0, x1, y0, y1 = m
    n.rect(x0, y0, x1, y1, 1)
    if x1 - x0 > 3:
        n.rect(x0 + 1, y0, x1 - 1, y0, 0xf)  # teeth
        n.px(1, (x0, y0), (x1, y0))
        n.px(n.get(x0 - 1, y1), (x0, y1), (x1, y1))
    return n


# ---------------------------------------------------------------- people

SKINS = [(0xc, 9), (0xa, 7), (8, 5), (0xd, 0xa), (0xb, 8), (9, 6)]


def person(seed, sex="m", old=False, young=False, skin=None, eyey=13, hair="any", hairc=None, beard=None,
           hat=None, wear="tunic", cloth=6, ear="round", extra=(), wide=0):
    r = random.Random(seed)
    sk, sh = skin or SKINS[r.randrange(len(SKINS))]
    fem = sex == "f"
    hw = (7 if fem or r.random() < .5 else 8) + wide
    hc = hairc if hairc is not None else (r.choice([0xf, 0xd]) if old else r.choice([2, 3, 5, 6, 8] if sk > 8 else [2, 2, 3, 4]))
    layers = []
    style = hair if hair != "any" else r.choice(["long", "bun", "bob", "braids", "wavy"] if fem else ["short", "messy", "part", "bald" if old else "short", "curly"])
    under = hat is not None
    # hair that falls behind
    if style in ("long", "wavy", "braids", "bob"):
        bot = {"long": 31, "wavy": 29, "braids": 26, "bob": 22}[style]
        b = L().poly([(6, bot), (6, 9), (9, 4), (13, 2), (18, 2), (22, 4), (25, 9), (25, bot)], hc)
        if style == "wavy":
            for y in range(12, bot, 4):
                b.px(hc, (5, y), (5, y + 1), (26, y + 2), (26, y + 3))
        for x in (8, 23):
            for y in range(11, bot, 1):
                if y % 5 != 0:
                    b.px(min(15, hc + 3) if hc < 11 else hc - 4, (x, y))
        layers.append(b)
    body = shoulders(cloth, y=26, w=11 if fem or young else 13, hi=min(15, cloth + 3), lo=max(0, cloth - 3))
    dress(body, wear, cloth, r)
    layers += [body, neck(sk, sh)]
    if ear == "round" and style not in ("long", "bob", "wavy") and hat not in ("hood", "helm", "veil", "coif"):
        layers.append(ears(sk, sh, y=13, hw=hw))
    if ear == "point":
        e = L()
        e.poly([(16 - hw, 17), (16 - hw - 6, 9), (16 - hw + 1, 12)], sk)
        e.poly([(15 + hw, 17), (15 + hw + 6, 9), (15 + hw - 1, 12)], sh)
        layers.append(e)
    if ear == "fin":
        e = L()
        for i in range(3):
            e.poly([(16 - hw, 17), (16 - hw - 6, 7 + i * 4), (16 - hw, 11 + i)], 6 if i % 2 else 0xb)
            e.poly([(15 + hw, 17), (15 + hw + 6, 7 + i * 4), (15 + hw, 11 + i)], 6 if i % 2 else 0xb)
        layers.append(e)
    h = head(sk, sh, top=6 if young else 5, bot=22 if young else 23, hw=hw,
             jawy=(15 if fem else 17), chinw=(2 if fem else r.choice([3, 4, 5])) + wide, square=0 if fem else r.choice([0, .3, .6]))
    ey = eyey + (1 if young else 0)
    # eyes
    lid = 1 if fem else 2
    kind = r.choice(["open", "calm", "wide"] if fem or young else ["calm", "calm", "open", "heavy"])
    pal = {"k": sk, "s": sh}
    if young:
        kind = "wide"
    pats = {"open": ["1111", "f00f"], "calm": ["2222", "k0fk"], "wide": ["1111", "f00f", "k00k"], "heavy": ["3333", "k00k", "ssss"]}[kind]
    h.rows(10, ey, pats, pal, mirror=True)
    y1 = ey + (2 if kind == "wide" else 1)
    if fem and not young:
        h.px(1, (9, ey), (22, ey))
    # brows
    by = ey - 3
    bc = hc if hc < 9 else 8
    h.rows(10, by, r.choice([["3333"], [".333", "3..."], ["33..", "..33"], [".333"]]), mirror=True) if not fem else h.rows(10, by, [".333"], mirror=True)
    # nose
    ny = ey + 3
    h.rows(14, ny, r.choice([["..s.", "..s.", ".ss."], [".s..", ".ss."], ["....", ".sss"], [".fs.", ".fs.", "ssss"]]) if not fem else ["....", "..s."], pal)
    my = ny + 4
    h.rows(12, my, r.choice([["..3333..", "...ss..."], [".333333."], [".3....3.", "..3333.."], ["..33333.", ".3......"]]), pal)
    if fem:
        h.px(4, (15, my), (16, my))
    if old:
        h.px(sh, (9, ey + 3), (10, ey + 4), (21, ey + 3), (22, ey + 3), (11, my - 2), (20, my - 2), (12, by - 2), (14, by - 2), (17, by - 2), (19, by - 2))
    if young:
        h.px(sh, (10, ny), (12, ny), (19, ny), (21, ny))
    if not fem and beard is None and not young and not old and r.random() < .35:
        beard = r.choice(["short", "tash", "stubble"])
    if old and not fem and beard is None:
        beard = r.choice(["long", "short", "tash"])
    layers.append(h)
    mouth = (13, 18, my, my + 1)
    if beard and beard != "none":
        bd = L()
        if beard == "long":
            bd.poly([(8, 16), (10, 18), (13, my - 1), (18, my - 1), (21, 18), (23, 16), (23, 23), (20, 29), (16, 31), (15, 31), (11, 29), (8, 23)], hc)
        elif beard == "short":
            bd.poly([(8, 16), (10, 18), (13, my - 1), (18, my - 1), (21, 18), (23, 16), (22, 22), (18, 25), (13, 25), (9, 22)], hc)
        elif beard == "tash":
            bd.poly([(10, my + 1), (13, my - 2), (18, my - 2), (21, my + 1), (17, my), (14, my)], hc)
        elif beard == "braid":
            bd.poly([(7, 14), (10, 17), (13, my - 1), (18, my - 1), (21, 17), (24, 14), (25, 24), (22, 30), (9, 30), (6, 24)], hc)
            for x in (10, 15, 20):
                bd.rows(x, 24, ["f1f", "1f1", "f1f"])
        if beard == "stubble":
            for y in range(18, 23):
                for x in range(10, 22):
                    if (x + y) % 2 == 0 and h.get(x, y) == sk:
                        h.px(sh, (x, y))
        else:
            for y in range(my + 2, 31, 2):
                for x in range(9, 23, 3):
                    if bd.get(x + y % 3, y) != T:
                        bd.px(hc - 4 if hc > 7 else hc + 3, (x + y % 3, y))
            if beard != "tash":
                bd.rect(13, my, 18, my, 3 if hc > 7 else 0xc)
            layers.append(bd)
    top = L()
    if not (hat in ("hood", "coif", "veil", "helm")):
        light = min(15, hc + 4) if hc < 11 else hc - 4
        if style == "bald":
            top.poly([(7, 15), (7, 9), (9, 11), (9, 14)], hc)
            top.poly([(24, 15), (24, 9), (22, 11), (22, 14)], hc)
        elif style == "messy":
            top.poly([(7, 13), (6, 8), (8, 5), (7, 3), (11, 4), (13, 1), (16, 4), (19, 1), (21, 4), (25, 4), (24, 8), (25, 13), (23, 10), (21, 7), (18, 9), (15, 7), (12, 9), (9, 8)], hc)
        elif style == "part":
            top.poly([(7, 13), (7, 7), (10, 3), (17, 2), (22, 4), (24, 8), (24, 13), (22, 9), (19, 7), (12, 5), (9, 9)], hc)
        elif style == "curly":
            for x, y in ((7, 8), (9, 4), (13, 2), (17, 2), (21, 4), (23, 8), (11, 5), (15, 4), (19, 5)):
                top.ell(x - 2, y - 2, x + 2, y + 3, hc)
        elif style in ("long", "wavy", "bob"):
            top.poly([(6, 18), (6, 8), (9, 4), (13, 2), (18, 2), (22, 4), (25, 8), (25, 18), (23, 14), (22, 8), (17, 5), (12, 8), (8, 14)], hc)
        elif style == "braids":
            top.poly([(7, 14), (7, 7), (11, 3), (16, 2), (20, 3), (24, 7), (24, 14), (21, 8), (16, 5), (10, 8)], hc)
            for y in range(15, 27, 4):
                top.ell(4, y, 8, y + 4, hc)
                top.ell(23, y, 27, y + 4, hc)
        elif style == "bun":
            top.ell(12, 0, 19, 5, hc)
            top.poly([(7, 14), (7, 8), (10, 4), (16, 3), (21, 4), (24, 8), (24, 14), (22, 9), (16, 7), (9, 9)], hc)
        else:
            top.poly([(7, 13), (7, 7), (10, 4), (14, 3), (18, 3), (22, 5), (24, 8), (24, 13), (22, 9), (17, 7), (11, 7), (9, 9)], hc)
        for x in range(10, 21, 3):
            if top.get(x, 5) != T:
                top.px(light, (x, 5), (x + 1, 4))
        layers.append(top)
    if hat:
        layers += HATS[hat](r, cloth, sk, sh)
    for e in extra:
        layers += EXTRA[e](r, ey, my, sk, sh)
    return layers, (sk, ey, y1, [(10, 13)] if "patch" in extra else [(10, 13), (18, 21)]), mouth


def dress(b, wear, c, r):
    f = lambda pat, x=8, y=26: b.rows(x, y, pat, only=True)
    if wear == "tunic":
        f([".....2....2.....", "......2..2......", ".......22......."])
    elif wear == "apron":
        b.rect(11, 28, 20, 31, 0xf); b.px(3, (11, 27), (20, 27), (11, 26), (20, 26))
    elif wear == "ruff":
        for x in range(6, 26, 4):
            b.ell(x, 24, x + 4, 28, 0xf, 3)
    elif wear == "coat":
        f([".....ff..ff.....", ".....2ff.f2.....", "......2ff2......", ".......22.......", ".......2f......."])
    elif wear == "robe":
        b.rect(14, 26, 17, 31, 0xf); b.px(2, (13, 27), (13, 28), (13, 29), (13, 30), (13, 31), (18, 27), (18, 28), (18, 29), (18, 30), (18, 31))
    elif wear == "mail":
        for y in range(25, 32):
            for x in range(3, 29):
                if b.get(x, y) != T:
                    b.px(0xc if (x + y) % 2 else 5, (x, y))
    elif wear == "plate":
        f(["....ffffffff....", "...f99999999f...", "..f9999999999f..", ".f999ff999999f.."])
        b.poly([(3, 29), (7, 26), (10, 28), (8, 31), (3, 31)], 0xc, 1); b.poly([(28, 29), (24, 26), (21, 28), (23, 31), (28, 31)], 8, 1)
    elif wear == "stripes":
        for y in range(27, 32, 2):
            for x in range(3, 29):
                if b.get(x, y) != T:
                    b.px(0xf, (x, y))
    elif wear == "fur":
        for x in range(5, 27, 3):
            b.ell(x, 24 + abs(16 - x) // 5, x + 4, 28 + abs(16 - x) // 5, 0xd, 6)


def h_straw(r, c, sk, sh):
    b = L().ell(1, 6, 30, 13, 0xd, None); t = L().poly([(8, 9), (9, 2), (13, 0), (18, 0), (22, 2), (23, 9)], 0xd)
    for x in range(3, 29, 3):
        b.px(8, (x, 9), (x + 1, 10))
    t.rect(8, 7, 23, 8, 4)
    b.rect(9, 11, 22, 14, T)
    return [b, t]


def h_cap(r, c, sk, sh):
    t = L().poly([(6, 10), (6, 5), (10, 1), (20, 1), (25, 5), (25, 10)], r.choice([4, 6, 0xc])); t.rect(6, 8, 25, 10, 0xf)
    return [t]


def h_cloth(r, c, sk, sh):
    t = L().poly([(6, 11), (7, 4), (12, 1), (19, 1), (24, 4), (25, 11), (22, 8), (9, 8)], 0xf); t.rows(9, 3, ["8..8..8..8..8", ".8..8..8..8.."], only=True)
    return [t]


def h_band(r, c, sk, sh):
    t = L().rect(8, 8, 23, 10, 0xf); t.px(3, (12, 9), (16, 9), (20, 9)); return [t]


def h_kettle(r, c, sk, sh):
    t = L().poly([(8, 8), (9, 3), (13, 0), (18, 0), (22, 3), (23, 8)], 9); b = L().poly([(4, 11), (8, 8), (23, 8), (27, 11), (23, 10), (8, 10)], 6)
    t.rows(11, 2, ["ff", "ff", "f.", "f."]); return [t, b]


def h_helm(r, c, sk, sh):
    t = L().poly([(6, 24), (6, 7), (9, 2), (15, 0), (16, 0), (22, 2), (25, 7), (25, 24), (22, 22), (22, 11), (9, 11), (9, 22)], 9)
    t.rect(15, 0, 16, 15, 0xe); t.rect(7, 8, 8, 20, 0xe); t.rect(6, 10, 25, 11, 5); return [t]


def h_coif(r, c, sk, sh):
    t = L().poly([(5, 27), (6, 7), (10, 2), (21, 2), (25, 7), (26, 27), (22, 24), (23, 12), (20, 8), (11, 8), (8, 12), (9, 24)], 8)
    for y in range(2, 28):
        for x in range(5, 27):
            if t.get(x, y) != T and (x + y) % 2:
                t.px(0xd, (x, y))
    return [t]


def h_hood(r, c, sk, sh):
    t = L().poly([(3, 29), (5, 10), (9, 3), (14, 0), (18, 0), (23, 3), (27, 10), (28, 29), (22, 26), (24, 14), (21, 8), (16, 6), (10, 8), (7, 14), (9, 26)], c)
    t.lit_left(c, min(15, c + 3)); t.shade_right(c, max(0, c - 3), 2); return [t]


def h_tonsure(r, c, sk, sh):
    t = L().poly([(7, 14), (7, 8), (10, 7), (13, 9), (18, 9), (21, 7), (24, 8), (24, 14), (22, 11), (9, 11)], 4); return [t]


def h_mitre(r, c, sk, sh):
    t = L().poly([(8, 10), (7, 4), (15, 0), (16, 0), (24, 4), (23, 10)], 0xf); t.rect(15, 1, 16, 9, 6); t.rect(8, 8, 23, 9, 6); return [t]


def h_scholar(r, c, sk, sh):
    t = L().poly([(3, 6), (15, 1), (16, 1), (28, 6), (16, 10), (15, 10)], 3); b = L().rect(9, 7, 22, 10, 5)
    s = L().line([(26, 6), (26, 14)], 0xf); s.rect(25, 14, 27, 17, 0xf); return [b, t, (s, 1)]


def h_wizard(r, c, sk, sh):
    b = L().poly([(1, 11), (7, 8), (24, 8), (30, 11), (24, 12), (7, 12)], 4); t = L().poly([(8, 9), (12, 3), (19, 0), (17, 3), (23, 9)], 4)
    t.rect(8, 7, 23, 8, 0xd); t.px(0xf, (13, 5), (17, 5), (15, 3)); return [b, t]


def h_sailor(r, c, sk, sh):
    t = L().rect(8, 4, 23, 9, 0xf); t.rect(8, 7, 23, 8, 4); u = L().poly([(6, 5), (9, 1), (22, 1), (25, 5)], 0xf); return [u, t]


def h_bandana(r, c, sk, sh):
    t = L().poly([(6, 11), (7, 4), (12, 1), (19, 1), (24, 4), (25, 11), (16, 8)], 4); t.rows(9, 3, ["f...f...f...f", "..f...f...f.."], only=True)
    k = L().poly([(24, 9), (29, 8), (28, 12), (25, 11)], 4); return [k, t]


def h_mask(r, c, sk, sh):
    m = L().poly([(7, 16), (16, 18), (24, 16), (24, 21), (20, 25), (11, 25), (7, 21)], 3); m.rows(9, 19, ["5...5...5...5", "..5...5...5.."], only=True)
    return h_hood(r, 3, sk, sh) + [m]


def h_feather(r, c, sk, sh):
    t = L().poly([(5, 10), (7, 4), (13, 1), (22, 3), (25, 8), (25, 10)], 5); t.rect(6, 8, 25, 10, 3)
    f = L().poly([(20, 8), (23, 1), (28, 0), (30, 3), (26, 5), (22, 9)], 0xf); f.line([(21, 8), (28, 2)], 8); return [t, (f, 1)]


def h_turban(r, c, sk, sh):
    t = L().ell(5, 0, 26, 11, 0xf); t.line([(6, 7), (15, 2), (25, 6)], 9); t.line([(7, 9), (17, 5), (25, 8)], 9); t.line([(8, 3), (18, 1)], 0xb)
    j = L().ell(14, 5, 17, 9, 3); j.px(0xf, (15, 6)); t.rect(9, 11, 22, 12, T); return [t, (j, None)]


def h_veil(r, c, sk, sh):
    t = L().poly([(4, 31), (5, 9), (10, 2), (21, 2), (26, 9), (27, 31), (22, 27), (24, 13), (21, 8), (10, 8), (7, 13), (9, 27)], r.choice([0xf, 0xc, 5]))
    b = L().rect(9, 7, 22, 8, 0xd); b.px(2, (12, 8), (15, 8), (16, 8), (19, 8)); return [t, b]


def h_circlet(r, c, sk, sh):
    t = L().rect(8, 8, 23, 9, 0xf); t.poly([(14, 8), (15, 5), (16, 5), (17, 8)], 0xf); t.px(2, (15, 8), (16, 8)); return [t]


def h_leaves(r, c, sk, sh):
    out = []
    for x, y in ((7, 7), (11, 4), (15, 3), (19, 4), (22, 7)):
        out.append(L().poly([(x, y + 3), (x + 1, y), (x + 3, y - 2), (x + 3, y + 1), (x + 1, y + 3)], 0xb))
    return out


HATS = {k[2:]: v for k, v in list(globals().items()) if k.startswith("h_")}


def e_glasses(r, ey, my, sk, sh):
    g = L()
    for x in (9, 17):
        for a in range(6):
            g.px(1, (x + a, ey - 1), (x + a, ey + 3))
        for a in range(4):
            g.px(1, (x, ey + a), (x + 5, ey + a))
    g.px(1, (15, ey), (16, ey)); return [(g, None)]


def e_patch(r, ey, my, sk, sh):
    g = L().rect(17, ey - 1, 22, ey + 3, 1); g.line([(7, ey - 5), (18, ey - 1)], 1); return [(g, None)]


def e_scar(r, ey, my, sk, sh):
    g = L().line([(20, ey - 4), (21, ey + 6)], 0xf); return [(g, None)]


def e_soot(r, ey, my, sk, sh):
    g = L().px(3, (9, ey + 3), (10, ey + 4), (11, ey + 3), (20, ey + 5), (21, ey + 4), (12, ey - 5), (13, ey - 5)); return [(g, None)]


def e_ring(r, ey, my, sk, sh):
    g = L().ell(6, 17, 9, 20, T, 0xf); return [(g, 1)]


def e_gem(r, ey, my, sk, sh):
    g = L().poly([(15, 28), (16, 28), (18, 30), (16, 31), (15, 31), (13, 30)], 0xf); return [(g, 1)]


def e_scales(r, ey, my, sk, sh):
    g = L()
    for x, y in ((9, 17), (11, 18), (10, 19), (21, 17), (20, 19), (22, 18), (14, 8), (17, 8), (12, 9), (19, 9)):
        g.px(6, (x, y))
    return [(g, None)]


EXTRA = {k[2:]: v for k, v in list(globals().items()) if k.startswith("e_")}

# ---------------------------------------------------------------- those who are not human


def frog(seed, wear):
    r = random.Random(seed)
    c = r.choice([8, 9, 6, 0xb]); lo = c - 3; hi = min(15, c + 3)
    b = shoulders(5, y=27, w=12, hi=8, lo=3)
    h = L().ell(4, 7, 27, 26, c); h.shade_right(c, lo, 2)
    h.ell(8, 18, 23, 27, 0xe)
    for x in (4, 19):
        h.ell(x, 2, x + 8, 10, c)
        h.ell(x + 1, 3, x + 7, 9, 0xf, 1); h.rect(x + 3, 5, x + 5, 7, 0)
        h.px(0xf, (x + 3, 5))
    for _ in range(7):
        x, y = r.randrange(7, 24), r.randrange(11, 16); h.rect(x, y, x + r.randrange(2), y, lo)
    h.px(2, (14, 14), (17, 14))
    h.line([(6, 17), (9, 19), (22, 19), (25, 17)], 1)
    out = [b, h]
    if wear == "hat":
        k = L().poly([(12, 5), (13, 0), (18, 0), (19, 5)], 3); k.rect(11, 5, 20, 6, 3); k.rect(13, 4, 18, 4, 0xd); out.append(k)
    elif wear == "bow":
        out.append(L().poly([(9, 25), (15, 28), (22, 25), (22, 31), (15, 29), (9, 31)], 3))
    elif wear == "scarf":
        s = L().poly([(7, 26), (24, 26), (25, 30), (6, 30)], 0xf); s.rows(7, 27, ["4.4.4.4.4.4.4.4.4"] * 3); out.append(s)
    elif wear == "leaf":
        out.append(L().poly([(9, 5), (15, 0), (22, 3), (24, 6), (16, 6)], 0xc))
    return out, "frog", (10, 21, 19, 21)


def lizard(seed):
    r = random.Random(seed)
    c = r.choice([7, 9, 6, 0xb]); lo = c - 3
    b = shoulders(4, y=27, w=13, hi=7, lo=2); b.rows(8, 27, ["f..f..f..f..f..f", ".ff.ff.ff.ff.ff."], only=True)
    cr = L()
    for i in range(5):
        cr.poly([(9 + i * 3, 7), (10 + i * 3, 0 + abs(2 - i)), (13 + i * 3, 7)], 4)
    h = L().poly([(7, 8), (11, 4), (20, 4), (24, 8), (25, 14), (22, 20), (20, 25), (11, 25), (9, 20), (6, 14)], c)
    h.shade_right(c, lo, 2)
    for y in range(6, 24, 3):
        for x in range(8 + y % 2, 24, 4):
            if h.get(x, y) == c:
                h.px(lo, (x, y))
    h.rows(9, 11, ["1111", "f1f1", "ff1f"], mirror=True)
    h.px(1, (14, 19), (17, 19)); h.line([(10, 21), (13, 22), (18, 22), (21, 21)], 1)
    if r.random() < .5:
        h.rows(12, 6, ["f.f..f.f", ".f....f."])
    return [b, cr, h], (c, 11, 13, [(9, 12), (19, 22)]), (13, 18, 22, 23)


def redactor(seed):
    r = random.Random(seed)
    h = L().poly([(2, 31), (4, 10), (10, 2), (16, 0), (21, 2), (27, 10), (29, 31)], 3); h.lit_left(3, 6)
    f = L().ell(9, 7, 22, 25, 0xf)
    bar = r.choice([11, 12, 13]); f.rect(9, bar, 22, bar + 3, 0)
    if r.random() < .5:
        f.rect(12, 20, 19, 21, 0)
    return [h, f], None, (13, 18, 20, 22)


def dog(seed):
    r = random.Random(seed); c, e = r.choice([(0xd, 5), (8, 3), (0xf, 0xa), (5, 2)])
    h = L().ell(7, 5, 24, 25, c); b = L().ell(6, 21, 25, 36, c)
    er = L().poly([(8, 6), (3, 9), (2, 19), (6, 20), (9, 11)], e); er2 = L().poly([(23, 6), (28, 9), (29, 19), (25, 20), (22, 11)], e)
    m = L().ell(11, 15, 20, 24, 0xf); m.rect(14, 15, 17, 17, 1); m.line([(15, 18), (15, 20)], 1); m.line([(12, 21), (15, 20), (19, 21)], 1)
    h.rect(10, 11, 12, 13, 0); h.rect(19, 11, 21, 13, 0); h.px(0xf, (10, 11), (19, 11))
    if r.random() < .5:
        h.ell(17, 7, 23, 15, e); h.rect(19, 11, 21, 13, 0); h.px(0xf, (19, 11))
    return [b, h, er, er2, (m, None)], (c, 11, 13, [(10, 12), (19, 21)]), (14, 17, 21, 23)


def cat(seed):
    r = random.Random(seed); c = r.choice([3, 9, 0xe, 6]); lo = max(1, c - 4)
    b = L().ell(7, 21, 24, 38, c); h = L().ell(6, 7, 25, 25, c)
    h.poly([(7, 13), (6, 2), (14, 8)], c); h.poly([(24, 13), (25, 2), (17, 8)], c); h.poly([(8, 8), (8, 5), (11, 8)], 0xc); h.poly([(23, 8), (23, 5), (20, 8)], 0xc)
    if c != 3:
        h.rows(12, 8, ["s.ss.s.s", "s.ss.s.s"], {"s": lo})
    h.rows(9, 14, [".ff.", "f1ff", "f1ff", ".ff."], mirror=True)
    h.px(0, (15, 19), (16, 19)); h.rows(12, 20, ["0..00..0", ".00..00."] if c > 4 else ["f..ff..f", ".ff..ff."])
    w = 1 if c > 4 else 0xd
    h.line([(3, 19), (8, 20)], w); h.line([(3, 22), (8, 21)], w); h.line([(28, 19), (23, 20)], w); h.line([(28, 22), (23, 21)], w)
    return [b, h], (c, 14, 16, [(9, 12), (19, 22)]), (14, 17, 21, 22)


def chicken(seed):
    b = L().ell(5, 19, 26, 38, 0xf); h = L().ell(9, 5, 22, 22, 0xf); h.shade_right(0xf, 0xb, 2)
    c = L().poly([(11, 7), (11, 1), (14, 4), (16, 0), (18, 4), (21, 1), (20, 7)], 5)
    k = L().poly([(12, 14), (19, 14), (15, 20)], 0xb); w = L().ell(13, 19, 18, 25, 5)
    h.rect(11, 10, 12, 12, 0); h.rect(19, 10, 20, 12, 0)
    return [b, h, c, w, k], (0xf, 10, 12, [(11, 12), (19, 20)]), (14, 17, 17, 18)


def horse(seed):
    c = random.Random(seed).choice([6, 8, 0xc]); b = L().poly([(4, 31), (8, 18), (23, 18), (28, 31)], c)
    h = L().poly([(9, 6), (22, 6), (22, 14), (20, 28), (11, 28), (9, 14)], c); h.poly([(9, 8), (8, 0), (13, 6)], c); h.poly([(22, 8), (23, 0), (18, 6)], c)
    h.shade_right(c, c - 3, 2); h.ell(11, 22, 20, 30, 0xd); h.px(1, (13, 25), (18, 25)); h.line([(13, 28), (18, 28)], 1)
    h.rect(10, 11, 11, 13, 0); h.rect(20, 11, 21, 13, 0); h.poly([(15, 9), (16, 9), (17, 14), (15, 19), (14, 14)], 0xf)
    m = L().poly([(13, 6), (15, 0), (18, 6), (16, 11), (14, 10)], 2)
    return [b, h, m], (c, 11, 13, [(10, 11), (20, 21)]), (13, 18, 28, 29)


def pig(seed):
    b = L().ell(1, 16, 30, 42, 7); h = L().ell(5, 8, 26, 29, 8)
    for x, up in ((6, 5), (10, 1), (14, 0), (18, 0), (22, 2), (26, 6)):
        h.poly([(x - 1, 12), (x + 1, 12), (x, up)], 0xf)
        h.px(1, (x, up), (x, up + 1))
    h.poly([(4, 9), (3, 15), (9, 11)], 6); h.poly([(27, 9), (28, 15), (22, 11)], 6)
    k = L().ell(10, 18, 21, 28, 0xb); k.rect(13, 22, 14, 24, 1); k.rect(17, 22, 18, 24, 1)
    h.rect(10, 14, 11, 15, 0); h.rect(20, 14, 21, 15, 0)
    return [b, h, k], (8, 14, 15, [(10, 11), (20, 21)]), (12, 19, 26, 27)


def cow(seed):
    b = L().ell(1, 18, 30, 44, 6); h = L().poly([(9, 6), (22, 6), (22, 16), (20, 28), (11, 28), (9, 16)], 6)
    h.poly([(9, 9), (1, 10), (9, 14)], 6); h.poly([(22, 9), (30, 10), (22, 14)], 6)
    k = L().poly([(13, 6), (18, 6), (18, 18), (13, 18)], 0xf); h.poly([(9, 7), (5, 2), (12, 6)], 0xd); h.poly([(22, 7), (26, 2), (19, 6)], 0xd)
    m = L().ell(10, 20, 21, 30, 0xd); m.px(1, (13, 24), (18, 24)); m.line([(13, 28), (18, 28)], 1)
    h.rect(10, 13, 11, 14, 0); h.rect(20, 13, 21, 14, 0)
    return [b, h, k, m], (6, 13, 14, [(10, 11), (20, 21)]), (13, 18, 28, 29)


def inky(seed):
    b = L().ell(2, 16, 29, 44, 1); h = L().ell(6, 6, 25, 28, 1); h.poly([(12, 9), (17, 0), (20, 9)], 1)
    h.ell(9, 13, 14, 19, 0xf); h.ell(17, 13, 22, 19, 0xf); h.rect(12, 15, 13, 17, 0); h.rect(18, 15, 19, 17, 0)
    return [b, h], (1, 13, 19, [(9, 14), (17, 22)]), (13, 18, 23, 24)


def crow(seed):
    b = L().ell(4, 18, 27, 40, 2); h = L().ell(8, 4, 25, 22, 2); h.rows(12, 6, ["..55", ".5..", "5..."])
    k = L().poly([(12, 12), (1, 17), (12, 18)], 7); k.line([(3, 16), (12, 15)], 1); h.ell(13, 9, 17, 13, 0xf, None); h.rect(14, 10, 15, 11, 0)
    return [b, h, k], (2, 9, 13, [(13, 17)]), (4, 11, 16, 17)


def ghostly(res, soft):
    lay, e, m = res
    out = stack(32, lay, bg=0xe)
    for y in range(32):
        for x in range(32):
            v = out.get(x, y)
            n = 8 + v // 2
            if soft and y > 22 and (x * 3 + y * 5) % 7 < (y - 22) // 2:
                n = 0xf
            out.px(n, (x, y))
    if e:
        e = (8 + e[0] // 2,) + e[1:]
    return [(out, None)], e, m


# kind: (how many, builder of the k-th). Kinds that may be either have the men first
# and the women in the second half: assign_faces.py relies on it.
def either(f):
    return lambda k, s: f("m" if k < 4 else "f", k, s)


def simple(**kw):
    return either(lambda sex, k, s: person(s, sex=sex, old=(k % 4 == 3), **kw))


KINDS = {
    "villager_m": (6, lambda k, s: person(s, wear=["tunic", "coat"][k % 2], cloth=[6, 9, 4][k % 3])),
    "villager_f": (6, lambda k, s: person(s, sex="f", wear=["tunic", "apron"][k % 2], cloth=[8, 0xb, 5][k % 3], hat="cloth" if k == 4 else None)),
    "elder_m": (6, lambda k, s: person(s, old=True, wear="coat", cloth=[5, 8][k % 2], hat="cap" if k == 2 else None)),
    "elder_f": (6, lambda k, s: person(s, sex="f", old=True, hair=["bun", "bob", "braids"][k % 3], cloth=[7, 4][k % 2], hat="cloth" if k == 3 else None, extra=("glasses",) if k in (1, 4) else ())),
    "child_m": (5, lambda k, s: person(s, young=True, hair=["messy", "short", "curly"][k % 3], beard="none", cloth=[0xa, 6][k % 2], hat="cap" if k == 3 else None)),
    "child_f": (5, lambda k, s: person(s, sex="f", young=True, hair=["braids", "bob", "bun"][k % 3], cloth=[0xc, 7][k % 2])),
    "merchant": (8, simple(wear="fur", cloth=5)),
    "scholar": (8, either(lambda x, k, s: person(s, sex=x, old=k % 4 == 3, wear="robe", cloth=4, hat="scholar" if k % 2 else None, extra=("glasses",) if k % 4 < 2 else ()))),
    "monk": (8, either(lambda x, k, s: person(s, sex=x, old=k % 4 == 3, wear="tunic", cloth=[7, 5][k % 2], beard="none" if k == 0 else None, hair="bald", hat="tonsure" if k in (0, 2) else "hood"))),
    "innkeeper": (8, simple(wear="apron", cloth=9, wide=1)),
    "farmer": (8, simple(wear="tunic", cloth=8, hat="straw")),
    "bard": (8, simple(wear="ruff", cloth=6, hat="feather")),
    "smith": (8, simple(wear="apron", cloth=3, hat="band", extra=("soot",))),
    "guard": (8, simple(wear="mail", cloth=7, hat="kettle")),
    "knight": (8, either(lambda x, k, s: person(s, sex=x, old=k % 4 == 3, wear="plate", cloth=9, hat=["helm", "coif", None, "coif"][k % 4], extra=("scar",) if k % 4 == 2 else ()))),
    "noble_m": (5, lambda k, s: person(s, old=k == 4, wear="ruff", cloth=3, hat=["feather", None, "circlet"][k % 3])),
    "noble_f": (5, lambda k, s: person(s, sex="f", old=k == 4, wear="ruff", cloth=0xb, hair=["bun", "long", "wavy"][k % 3], hat="circlet" if k % 2 else None, extra=("ring", "gem"))),
    "mage": (8, simple(wear="robe", cloth=3, hat="wizard")),
    "priest": (8, either(lambda x, k, s: person(s, sex=x, old=k % 4 == 3, wear="robe", cloth=0xd, hat="mitre" if k % 2 else ("veil" if x == "f" else None)))),
    "sailor": (8, simple(wear="stripes", cloth=4, hat="sailor")),
    "pirate": (8, either(lambda x, k, s: person(s, sex=x, old=k % 4 == 3, wear="coat", cloth=3, hat="bandana", extra=[("patch",), ("ring",), ("scar", "ring"), ("ring",)][k % 4]))),
    "thief": (8, either(lambda x, k, s: person(s, sex=x, wear="tunic", cloth=3, beard="none", hat="mask" if k % 2 else "hood"))),
    "sylvar_m": (5, lambda k, s: person(s, skin=(0xb, 8), ear="point", beard="none", hair=["part", "long", "messy"][k % 3], hairc=[0xf, 5, 9][k % 3], wear="tunic", cloth=7, hat="leaves" if k % 2 else None)),
    "sylvar_f": (5, lambda k, s: person(s, sex="f", skin=(0xc, 9), ear="point", hair=["long", "braids", "wavy"][k % 3], hairc=[0xf, 6, 0xa][k % 3], cloth=9, hat="leaves" if k % 2 == 0 else "circlet")),
    "sylvar_warden": (8, either(lambda x, k, s: person(s, sex=x, skin=(0xb, 8), ear="point", beard="none", hairc=[5, 0xf][k % 2], cloth=4, wear="coat", hat="hood" if k % 2 else "band", extra=("scar",) if k % 4 == 2 else ()))),
    "dvarrin_m": (6, lambda k, s: person(s, wide=1, old=k > 3, beard="braid", hairc=[3, 5, 8, 2, 0xf, 0xd][k], hair=["bald", "short"][k % 2], cloth=6, wear="coat")),
    "dvarrin_f": (5, lambda k, s: person(s, sex="f", wide=1, old=k == 4, hair="braids", cloth=5, wear="coat", hat="band" if k % 2 else None)),
    "dvarrin_guard": (8, either(lambda x, k, s: person(s, sex=x, wide=1, beard="braid" if x == "m" else None, hairc=[3, 6, 8, 0xd][k % 4], wear="plate", cloth=8, hat="helm" if x == "f" else "kettle"))),
    "qasrethi_m": (6, lambda k, s: person(s, skin=[(8, 5), (9, 6)][k % 2], old=k > 4, beard=["short", "tash", "none"][k % 3] if k < 5 else "long", wear="robe", cloth=0xc, hat="turban")),
    "qasrethi_f": (6, lambda k, s: person(s, sex="f", skin=[(9, 6), (8, 5)][k % 2], old=k > 4, wear="tunic", cloth=0xb, hat="veil", extra=("gem",))),
    "qasrethi_guard": (8, either(lambda x, k, s: person(s, sex=x, skin=(8, 5), wear="mail", cloth=8, hat="turban", extra=("scar",) if k % 2 else ()))),
    "merrow": (8, either(lambda x, k, s: person(s, sex=x, skin=[(0xa, 7), (0xc, 9)][k % 2], ear="fin", beard="none", hairc=[3, 5, 0xf][k % 3], hair=["wavy", "long"][k % 2], cloth=0xc, extra=("scales",)))),
    "murkin_a": (6, lambda k, s: frog(s, ["none", "bow", "leaf", "scarf", "none", "bow"][k])),
    "murkin_b": (6, lambda k, s: frog(s, ["hat", "scarf", "hat", "leaf", "scarf", "hat"][k])),
    "serrak": (6, lambda k, s: lizard(s)),
    "redactor": (4, lambda k, s: redactor(s)),
    "faded": (8, either(lambda x, k, s: ghostly(person(s, sex=x, old=k % 4 == 3), True))),
    "ghost": (8, either(lambda x, k, s: ghostly(person(s, sex=x, old=k % 2 == 1, cloth=0xb, hat=["hood", None, "coif", None][k % 4]), True))),
    "dog": (4, lambda k, s: dog(s)),
    "cat": (4, lambda k, s: cat(s)),
    "chicken": (1, lambda k, s: chicken(s)),
    "horse": (2, lambda k, s: horse(s)),
    "crow": (1, lambda k, s: crow(s)),
    "frog": (3, lambda k, s: frog(s, "none")),
    "pig": (1, lambda k, s: pig(s)),
    "cow": (1, lambda k, s: cow(s)),
    "ink": (1, lambda k, s: inky(s)),
}


def frames(f, name, l, eyes, mouth):
    if eyes:
        emit(f, name + ".blink", blink(l, eyes))
    if mouth:
        emit(f, name + ".talk", talk(l, mouth))


def build():
    with open(OUT, "w") as f:
        f.write("; Portraits of the people, and the moving frames of every portrait. Generated by\n; tools/art/crowd.py: edit that, not this.\n\n")
        for name, (e, m) in PRINCIPALS.items():
            frames(f, "face." + name, stack(32, FACES[name](), bg=0xe), e, m)
        for kind, (n, fn) in KINDS.items():
            for k in range(n):
                lay, e, m = fn(k, f"{kind}{k}")
                l = stack(32, lay, bg=0xe)
                name = f"face.folk.{kind}.{k}"
                emit(f, name, l)
                frames(f, name, l, e, m)


if __name__ == "__main__":
    build()
