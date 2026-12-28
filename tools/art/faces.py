#!/usr/bin/env python3
"""Generates data/sprites/faces.spr: 32x32 portraits. Run from anywhere."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from faces_lib import L, T, comp, stack, emit

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "data", "sprites", "faces.spr")
FACES = {}


def face(fn):
    FACES[fn.__name__] = fn
    return fn


def head(skin, shade, depth=2, **kw):
    h = L().head(skin, **kw)
    h.shade_right(skin, shade, depth)
    return h


def neck(skin, shade, x0=13, x1=18, y0=21, y1=27):
    n = L().rect(x0, y0, x1, y1, skin)
    n.rect(x0, y0, x1, y0 + 2, shade)          # shadow under the chin
    n.rect(x1 - 1, y0, x1, y1, shade)
    return n


def shoulders(c, y=26, w=13, drop=3, hi=None, lo=None):
    s = L().poly([(16 - w, 31), (16 - w, y + drop), (16 - w + 3, y + 1), (12, y), (19, y),
                  (15 + w - 3, y + 1), (15 + w, y + drop), (15 + w, 31)], c)
    if hi is not None:
        s.lit_left(c, hi)
    if lo is not None:
        s.shade_right(c, lo, 2)
    return s


def ears(skin, shade, y=14, hw=7, h=3):
    e = L()
    e.rect(16 - hw - 1, y, 16 - hw, y + h - 1, skin)
    e.rect(15 + hw, y, 15 + hw + 1, y + h - 1, shade)
    return e


def eyes(h, y, pat, x=11, pal=None, mirror=True):
    h.rows(x, y, pat, pal, mirror=mirror)


# ---------------------------------------------------------------- the party

@face
def wren():
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    body = shoulders(6, y=27, w=12, hi=8, lo=4)
    h = head(sk, sh, top=5, bot=23, hw=8, jawy=16, chinw=3)
    eyes(h, 12, [".111", "1f0f", ".f0f", "...."], x=10, pal=P, mirror=False)   # big open eyes
    eyes(h, 12, ["111.", "f0f1", "f0f.", "...."], x=18, pal=P, mirror=False)
    h.rows(10, 10, [".555"], mirror=True)                             # light, open brows
    h.rows(15, 16, ["..", ".s", "ss"], P)
    h.rows(12, 19, ["3......3", ".333333.", "..ssss.."], P)           # easy smile
    h.px(0xf, (9, 16), (10, 17), (9, 17))
    h.px(sh, (11, 17), (20, 17), (12, 17))                           # freckles
    hair = L()
    hair.poly([(7, 14), (6, 10), (7, 6), (6, 3), (9, 4), (11, 1), (14, 3), (17, 0), (19, 3), (22, 1),
               (23, 4), (26, 5), (25, 8), (26, 12), (24, 15), (24, 10), (22, 7), (20, 8), (18, 6),
               (15, 8), (13, 6), (11, 8), (9, 8), (8, 13)], 5)
    hair.rows(7, 2, ["....9.....9.......",
                     "...99....99....9..",
                     "..99...99....99...",
                     ".99...9.....9.....",
                     ".9................"], only=True)
    hair.px(3, (16, 5), (21, 6), (24, 8), (24, 12), (10, 7))
    sc = L()                                                         # lamplighter's scarf
    sc.poly([(8, 25), (12, 23), (19, 23), (23, 25), (24, 28), (16, 30), (8, 28)], 0xc)
    sc.poly([(7, 28), (12, 28), (13, 31), (7, 31)], 0xc)
    sc.rows(7, 24, [".....ffffffff.....",
                    "..f44cccccccc44c..",
                    ".fccc44cccc44ccc9.",
                    ".fccccc4444cccc99.",
                    "...cccccccccc99...",
                    "f444.............",
                    "fccc.............",
                    "f444............."], only=True)
    return [body, neck(sk, sh), ears(sk, sh, y=13, hw=8), h, sc, hair]


@face
def corwin():
    sk, sh = 0xa, 7
    P = {"k": sk, "s": sh}
    body = shoulders(5, y=25, w=15, drop=2, hi=9, lo=3)
    h = head(sk, sh, top=4, bot=23, hw=8, jawy=18, chinw=6, square=0.6)
    eyes(h, 13, ["3333", "kf0k", "ssss"], x=10, pal=P)                # heavy lids, bags
    h.rows(9, 10, ["..333", "33..."], mirror=True)                    # brows sloping down outward
    h.rows(14, 12, [".6..", ".6..", "..6.", ".d6.", ".d66", "6dd6", ".66."], P)   # broken nose, kinked
    h.rows(11, 7, ["s.sss.ss.s", "..........", ".sss..sss."], P)       # worry lines
    h.px(sh, (9, 16), (22, 16))                                       # crow's feet
    hair = L()
    hair.poly([(7, 11), (7, 7), (9, 4), (13, 2), (19, 2), (22, 4), (24, 7), (24, 11), (22, 9),
               (21, 5), (17, 4), (16, 6), (13, 4), (10, 5), (9, 9)], 7)
    hair.rows(8, 3, ["....ccc.cc......", "..cc........4...", ".c.............4", "c..............4"], only=True)
    bd = L()
    bd.poly([(7, 15), (9, 18), (12, 19), (15, 18), (16, 18), (19, 19), (22, 18), (24, 15), (24, 21),
             (22, 25), (19, 27), (12, 27), (9, 25), (7, 21)], 0xd)
    bd.rows(7, 16, ["f................8",
                    "ff..............88",
                    "fff.............88",
                    "ff..ffffffff...88.",
                    "ff.ff222222ff8.88.",
                    ".ff.8.dddd.8.8888.",
                    ".ff..8..8..8.88...",
                    "..ff.8.8..8.888...",
                    "...ff..8.8.888....",
                    "....fff.8.888.....",
                    ".....ffd8888......"], only=True)
    g = L()                                                           # dented gorget
    g.poly([(6, 27), (10, 25), (21, 25), (25, 27), (26, 31), (5, 31)], 6)
    g.rows(5, 25, [".....bbbbbbbbbbbb.....",
                   "...bb666666666666b3...",
                   ".bb666666666666666633.",
                   ".b6666b3666666666663..",
                   "b6666b33366666666c6333",
                   "b66666b36666666666c333",
                   "b666666666666666666333"], only=True)
    return [body, neck(sk, sh), (bd, 1), ears(sk, sh, y=13, hw=8), h, g, (bd, None), hair]


@face
def saffi():
    sk, sh = 9, 6
    P = {"k": sk, "s": sh}
    back = L().poly([(6, 8), (10, 2), (21, 2), (25, 8), (26, 22), (21, 24), (10, 24), (5, 22)], 2)
    body = shoulders(0xc, y=27, w=11, hi=0xf, lo=9)
    body.rows(10, 27, ["4..........4", ".44......44.", "...4....4...", "....4..4....", ".....44....."], only=True)
    h = head(sk, sh, top=5, bot=23, hw=7, jawy=15, chinw=2)
    eyes(h, 13, ["1111", "kf0f", "...."], x=10, pal=P, mirror=False)
    eyes(h, 13, ["1111", "f0fk", "...."], x=18, pal=P, mirror=False)   # looking aside, unimpressed
    h.rows(9, 9, ["1....", ".11..", "...11"], mirror=True)             # sharp brows drawn together
    h.rows(15, 16, ["..", ".s", "5s"], P)
    h.rows(13, 19, ["..3333", ".3...."], P)                            # mouth pulled to one side
    h.px(0xc, (10, 16), (10, 17))
    hair = L()
    hair.poly([(5, 22), (5, 9), (7, 5), (10, 2), (21, 2), (24, 5), (26, 9), (26, 22), (23, 23), (23, 12),
               (21, 8), (17, 7), (12, 9), (8, 12), (8, 23)], 2)
    hair.rows(6, 3, ["....66666.......",
                     "..66.....666....",
                     ".6..........6...",
                     "6.............6.",
                     "6..............6",
                     "6..............."], only=True)
    hair.px(6, (6, 14), (6, 16), (6, 18), (25, 13), (25, 15), (7, 21), (24, 21))
    return [back, body, neck(sk, sh, y0=22), h, hair]


@face
def elowen():
    sk, sh = 0xb, 8
    P = {"k": sk, "s": sh}
    back = L().poly([(5, 31), (5, 13), (8, 5), (12, 2), (19, 2), (23, 5), (26, 13), (26, 31)], 0xf)
    for x, c in ((7, 0xb), (24, 9)):
        back.rows(x, 12, [format(c, "x")] * 20, only=True)
    body = shoulders(5, y=28, w=9, hi=8, lo=3)
    h = head(sk, sh, top=5, bot=23, hw=6, jawy=14, chinw=2)
    eyes(h, 14, ["2222", "k00k"], x=11, pal=P)                           # half-lidded, calm
    h.rows(11, 11, ["..66", "66.."], mirror=True)
    h.rows(15, 15, ["..", ".s", ".s", "ss"], P)
    h.rows(14, 20, ["5335", ".ss."], P)
    h.px(0xf, (11, 17), (12, 18), (11, 18))
    er = L()                                                             # long pointed ears
    er.poly([(10, 16), (9, 13), (5, 9), (7, 15)], sk)
    er.poly([(21, 16), (22, 13), (26, 9), (24, 15)], sh)
    n = neck(sk, sh, x0=13, x1=18, y0=22, y1=29)
    n.rows(13, 24, ["k5k5ks", "5k6k5s", "k7k8ks", "k9kkas", "kkakks"], P)   # skin-script, fading
    hair = L()
    hair.poly([(10, 14), (10, 8), (12, 4), (15, 3), (20, 4), (21, 8), (21, 14), (20, 9), (16, 6), (15, 6), (11, 9)], 0xf)
    hair.rows(10, 4, ["..b...........", ".b..........9.", "b....9......9.", ".....9.......9"], only=True)
    return [back, body, n, h, (hair, 6), er]


@face
def brakka():
    sk, sh = 0xb, 8
    P = {"k": sk, "s": sh}
    body = shoulders(4, y=25, w=16, drop=1, hi=7, lo=2)
    body.rows(1, 27, ["..9....................9..", ".999..................999.", "..9....................9.."], only=True)
    h = head(sk, sh, top=6, bot=24, hw=9, jawy=19, chinw=7, square=0.8)
    eyes(h, 13, [".22.", "2..2"], x=10, pal=P)                           # eyes squeezed by the grin
    h.rows(9, 10, ["33333", "....."], mirror=True)
    h.rows(14, 14, [".ss.", "s..s", "s66s"], P)                          # broad nose
    h.rows(10, 17, ["2..........2",
                    ".2ffffffff2.",
                    ".2f3f3f3f32.",
                    "..2ffffff2..",
                    "...222222...",
                    "....ssss...."], P)                                 # huge grin, all teeth
    h.px(0xe, (9, 15), (10, 15), (9, 16), (21, 15))
    h.px(sh, (9, 17), (22, 17))
    hair = L()
    hair.poly([(6, 15), (6, 8), (9, 4), (14, 3), (18, 3), (22, 4), (25, 8), (25, 15), (23, 10), (19, 7),
               (16, 8), (12, 7), (8, 10)], 5)
    hair.rows(7, 4, ["...888..88.....", ".88......8.....", "8.............3", "8.............3"], only=True)
    hair.px(3, (16, 5), (16, 6), (16, 7))
    br = L()                                                            # two thick braids with tags
    for x in (3, 25):
        br.rect(x, 13, x + 3, 29, 5)
        for y in range(13, 30, 3):
            br.rows(x, y, ["8553", "3883"][0:2])
            br.rows(x, y + 2, ["3333"])
    tags = L()
    for x, y in ((3, 20), (25, 17), (25, 25), (3, 27)):
        tags.rows(x, y, ["ffff", "fccf"])
    return [body, neck(sk, sh, x0=12, x1=19), ears(sk, sh, y=13, hw=9), h, hair, br, tags]


@face
def nib():
    sk, sh, be = 8, 5, 0xd
    body = shoulders(4, y=27, w=9, hi=6, lo=2)
    h = L()
    h.ell(4, 9, 27, 26, sk)
    h.ell(3, 3, 11, 12, sk).ell(20, 3, 28, 12, sk)                      # eye mounds
    h.shade_right(sk, sh, 2)
    h.ell(8, 19, 23, 27, be)                                            # pale throat
    h.rows(4, 5, [".1111.", "1ffff1", "1f000f", "1ffff1", ".1111."])     # left eye, open
    h.rows(22, 5, ["......", "111111", "1f000f", "1ffff1", ".1111."])   # right eye, lid dropped: sly
    h.rows(5, 16, ["2.....................",
                   ".2....................",
                   "..222...............22",
                   ".....22222222222222..2",
                   "......................"])                           # mouth across the whole face
    h.px(2, (14, 13), (17, 13))                                         # nostrils
    h.px(0xb, (7, 12), (8, 11), (6, 14), (10, 13))
    h.px(sh, (20, 14), (23, 15), (12, 14), (9, 15))                     # warts
    hat = L()                                                           # a small hat, tipped
    hat.poly([(14, 8), (14, 3), (17, 2), (18, 8)], 3)                   # (small: it sits between the
    hat.poly([(13, 9), (19, 8), (19, 9), (13, 10)], 3)                  #  eyes and touches neither)
    hat.rows(14, 6, ["ccccc"], only=True)
    hat.px(6, (15, 3), (15, 4))
    fe = L().poly([(17, 3), (18, 0), (19, 0), (19, 2)], 0xf)
    ker = L().poly([(9, 27), (22, 27), (16, 31)], 0xc)
    ker.rows(11, 28, ["4.4.4.4.4.", ".4.4.4.4.."], only=True)
    return [body, h, ker, hat, fe]


@face
def mari():
    sk, sh = 0xf, 0xc
    P = {"k": sk, "s": sh}
    back = L().poly([(6, 31), (6, 12), (9, 5), (13, 3), (18, 3), (22, 5), (25, 12), (25, 31)], 0xb)
    for x in (7, 9, 22, 24):
        back.rows(x, 13, ["8"] * 19, only=True)
    body = shoulders(0xc, y=27, w=9, hi=0xf, lo=9)
    h = head(sk, sh, top=5, bot=23, hw=7, jawy=15, chinw=2)
    eyes(h, 13, ["3333", "f00f", "f00f", ".33."], x=10, pal=P)             # wide, wondering
    h.px(0xf, (10, 14), (18, 14), (11, 14), (19, 14))
    h.rows(10, 10, [".666", "6..."], mirror=True)
    h.rows(15, 17, [".s", "ss"], P)
    h.rows(14, 20, [".33.", "3..3", ".33."], P)                            # a small "oh"
    hair = L()
    hair.poly([(8, 14), (8, 8), (11, 4), (15, 3), (20, 4), (23, 8), (23, 14), (22, 9), (16, 6), (15, 6), (9, 9)], 0xb)
    hair.rows(8, 4, ["...ee...e.......", "..e........8....", ".e...8.....8....", "e....8.......8.."], only=True)
    circ = L()                                                             # archaic circlet
    circ.rows(8, 8, [".......33.......",
                     "3333333ff3333333",
                     "fcfcfc3ff3cfcfcf",
                     ".......33......."])
    # she thins out toward the bottom: the page shows through
    fade = L()
    for y in range(26, 32):
        for x in range(32):
            if (x + y) % 2 == 0 and (y > 28 or (x * 7 + y * 3) % 3 == 0):
                fade.px(0xe, (x, y))
    return [(back, 5), (body, 5), (neck(sk, sh, y0=22), 5), (h, 3), (hair, 5), (circ, None), (fade, None)]


@face
def isolde():
    sk, sh = 0xb, 8
    P = {"k": sk, "s": sh}
    body = shoulders(3, y=25, w=15, drop=2, hi=7, lo=1)
    g = L().poly([(9, 27), (10, 22), (21, 22), (22, 27), (24, 31), (7, 31)], 3)   # high dark gorget
    g.rows(8, 23, ["..8888........", ".8...........1", ".8...........1", ".8....77.....1", "8....7..7.....1", "8.....77......1"], only=True)
    h = head(sk, sh, top=5, bot=23, hw=7, jawy=17, chinw=4, square=0.5)
    eyes(h, 13, ["1111", "kf0k"], x=10, pal=P)
    h.rows(9, 11, ["22...", "..222"], mirror=True)                           # hard level brows
    h.rows(15, 15, [".s", ".s", ".s", "ss"], P)
    h.rows(13, 20, ["333333", "s....."], P)                                 # thin mouth, down at one end
    h.px(3, (12, 21), (19, 21))
    h.rows(18, 8, ["..f5", "..f5", ".f5.", ".f5.", "....", "....", ".f5.", "f5..", "f5..", "f5.."], only=True)  # the scar
    h.px(sh, (10, 17), (10, 18), (11, 19))                                   # hollow cheek
    hair = L()
    hair.poly([(8, 12), (8, 7), (10, 4), (14, 3), (19, 3), (22, 5), (23, 8), (23, 12), (22, 8), (19, 6),
               (13, 6), (10, 8)], 3)
    hair.rows(9, 4, ["...666.6......", ".66...........", "6............."], only=True)
    return [body, neck(sk, sh), ears(sk, sh, y=13, hw=7), h, g, hair]


# ---------------------------------------------------------------- friends and rulers

@face
def osric():
    sk, sh = 0xb, 8
    P = {"k": sk, "s": sh}
    body = shoulders(6, y=26, w=13, hi=8, lo=4)
    h = head(sk, sh, top=6, bot=23, hw=8, jawy=17, chinw=4, square=0.3)
    eyes(h, 13, [".222", "2f0k"], x=10, pal=P)                              # crinkled, smiling eyes
    h.rows(8, 13, ["s.", ".s", "s."], P)                                      # crow's feet
    h.rows(22, 13, [".s", "s.", ".s"], P)
    h.rows(9, 10, ["ffff.", "...ff"], mirror=False)                          # bushy white brows,
    h.rows(18, 9, [".ffff", "ff..."], mirror=False)                          # one cocked
    h.rows(14, 14, ["..s.", "..s.", ".s.s", ".666"], P)
    h.rows(11, 18, ["..fff..fff", ".ffffffffff", "ff.333333ff", "f.......33f"], P)   # moustache, wry mouth
    h.px(0xe, (10, 16), (11, 16), (10, 17))
    side = L().rect(7, 11, 8, 17, 0xf).rect(23, 11, 24, 17, 0xd)            # white sideburns
    cap = L()                                                                # flat cap
    cap.poly([(6, 9), (7, 5), (11, 2), (20, 2), (24, 4), (25, 9), (16, 8)], 5)
    cap.poly([(4, 10), (6, 8), (17, 8), (18, 10), (10, 11)], 3)              # peak
    cap.rows(7, 3, ["....8888888....", "..88.......8...", ".8.............", "8.............."], only=True)
    cap.px(3, (22, 5), (23, 7), (20, 4))
    sc = L().poly([(8, 26), (12, 23), (19, 23), (23, 26), (16, 29)], 0xc)
    sc.rows(8, 24, ["....ffffffff....", "..44cccccccc44..", ".ccc44cccc44ccc.", "...ccc4444ccc...", ".....cccccc....."], only=True)
    return [body, neck(sk, sh), ears(sk, sh, y=13, hw=8), side, h, sc, cap]


@face
def hesper():
    # an old woman, round-faced and kind: a great silver bun, half-moon spectacles,
    # a pale scholar's robe (nothing like Vael's black, or Ferrun's hood)
    sk, sh = 0xd, 0xa
    P = {"k": sk, "s": sh}
    col = L().poly([(5, 31), (6, 16), (11, 21), (20, 21), (25, 16), (26, 31)], 8)   # tall collar
    col.rows(6, 17, ["b..................5", "b..................5", ".b................5.", ".b................5."], only=True)
    body = shoulders(8, y=27, w=14, hi=0xb, lo=5)
    body.rows(14, 27, ["f..f", "f..f", ".ff.", ".ff.", ".ff."])
    h = head(sk, sh, top=8, bot=24, hw=8, jawy=18, chinw=5, square=0.3)
    eyes(h, 15, ["3333", "kf0k"], x=10, pal=P)
    h.rows(9, 14, ["222222", "2....2", "2....2", ".2222."], mirror=True)          # half-moon spectacles
    h.px(2, (15, 15), (16, 15))
    h.rows(10, 12, ["..55", "55.."], mirror=True)                              # mild brows
    h.rows(15, 17, [".s", "ss"], P)
    h.rows(12, 21, ["4......4", ".444444."], P)                                # a tired, kind smile
    h.rows(11, 10, ["ss.ss.ss.s"], P)                                         # a lined forehead
    h.px(sh, (10, 19), (21, 19), (10, 20), (21, 20))                          # lines by the mouth
    hair = L()
    hair.poly([(6, 17), (6, 10), (9, 6), (14, 5), (18, 5), (22, 6), (25, 10), (25, 17), (23, 12), (19, 9), (12, 9), (8, 12)], 0xf)
    hair.ell(10, 0, 21, 7, 0xf)                                              # silver hair, pinned up in a bun
    hair.rows(9, 1, ["....ccc..b....", "...c......b...", "...c......b...", "....c....b....",
                     ".....bbbb.....", "..cc.....bb...", ".c..........b.", "c............b"], only=True)
    pin = L().line([(8, 1), (23, 5)], 3)
    return [col, body, neck(sk, sh, y0=22), ears(sk, sh, y=15, hw=8), h, pin, hair]


@face
def rosalind():
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    back = L().poly([(6, 27), (5, 12), (8, 5), (12, 2), (19, 2), (23, 5), (26, 12), (25, 27), (21, 29), (10, 29)], 5)
    for x, y in ((6, 12), (8, 16), (24, 14), (23, 20), (7, 22)):
        back.rows(x, y, ["8", "8", "8", ".8"], only=True)
    body = shoulders(8, y=27, w=12, hi=0xc, lo=5)
    body.rows(11, 27, ["f........f", ".f......f.", "..ffffff.."], only=True)
    h = head(sk, sh, top=5, bot=23, hw=7, jawy=16, chinw=3)
    eyes(h, 13, ["1111", "f00f", "k00k"], x=10, pal=P)
    h.px(0xf, (11, 14), (19, 14))
    h.rows(9, 10, ["...33", "333.."], mirror=True)                            # firm, level-angled brows
    h.rows(15, 16, ["..", ".s", "ss"], P)
    h.rows(13, 20, ["333333", ".ssss."], P)                                  # set mouth
    h.px(0xf, (10, 16), (10, 17))
    hair = L()
    hair.poly([(8, 15), (7, 9), (9, 5), (13, 3), (19, 3), (22, 5), (24, 9), (23, 15), (22, 9), (18, 6), (14, 7), (10, 10)], 5)
    hair.rows(8, 4, ["...888..88.....", ".88.........3..", "8............3.", "8.............3"], only=True)
    circ = L()
    circ.rows(9, 3, ["......f.......", ".....fff......", "ffffff3fffffff"])
    return [back, body, neck(sk, sh, y0=22), h, hair, circ]


@face
def aldric():
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    back = L().poly([(7, 27), (7, 10), (10, 6), (21, 6), (24, 10), (24, 27)], 0xf)
    back.rows(8, 12, ["b..............9"] * 14, only=True)
    body = shoulders(0xf, y=26, w=15, drop=2)
    body.rows(1, 27, ["..3.....3...........3....3..", ".....3.......3..3......3....", ".3........3..........3....3.", "....3..3........3..3.....3..", ".3.........3..3.......3....."], only=True)
    h = head(sk, sh, top=8, bot=24, hw=6, jawy=16, chinw=2)
    eyes(h, 15, ["4444", "k0fk", ".ss."], x=11, pal=P)                        # mild, a little lost
    h.rows(10, 12, ["...ff", "fff.."], mirror=True)                           # brows lifted inside: gentle
    h.rows(15, 17, [".s", ".s", "ss"], P)
    h.px(sh, (11, 19), (12, 20), (20, 19), (19, 20), (12, 10), (14, 10), (17, 10), (19, 10))
    bd = L().poly([(12, 20), (19, 20), (20, 24), (17, 30), (14, 30), (11, 24)], 0xf)   # thin white beard
    bd.rows(11, 21, ["..555555..", "..b....9..", ".b..b..9..", "..b...9...", "...b.9....", "...b..9...", "....b9....", "....b9...."], only=True)
    crown = L()                                                             # a crown grown too big
    crown.poly([(7, 10), (6, 1), (10, 5), (13, 0), (16, 5), (19, 0), (22, 5), (25, 1), (24, 10)], 0xa)
    crown.rows(7, 7, ["fffffffffffffff666", "aaa3aaaa33aaaa3a66", "ffffffffffffffff66"], only=True)
    crown.rows(7, 2, ["f.....f.....f.....", "f....ff....ff...6.", "ff...ff....ff..66.", "fff.fff6..fff6.66."], only=True)
    return [back, body, neck(sk, sh, x0=14, x1=17, y0=22), h, bd, crown]


@face
def pryce():
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    fur = L()
    fur.poly([(1, 31), (2, 25), (7, 21), (12, 23), (16, 28), (19, 23), (24, 21), (29, 25), (30, 31)], 0xf)
    fur.rows(2, 22, ["......3..............3....", "...3.....3.......3......3.", ".3....3.....b.b....3..3...",
                     "....3....3..b.b..3......3.", ".3.....3....b.b....3..3...", "...3.3....3.b.b.3....3..3.",
                     ".3......3...b.b...3.3.....", "....3.3...3.b.b.3.....3.3.", ".3.3....3...b.b...3.3....."], only=True)
    body = L().poly([(13, 24), (18, 24), (17, 31), (14, 31)], 3)
    body.rows(15, 25, ["ff", "ff", "8f", "ff"])
    h = head(sk, sh, top=5, bot=23, hw=7, jawy=17, chinw=4)
    eyes(h, 13, ["2222", "k0fk"], x=10, pal=P, mirror=False)                   # narrow, amused
    eyes(h, 13, ["2222", "k0fk"], x=18, pal=P, mirror=False)
    h.rows(9, 10, [".3333", "3...."], mirror=False)
    h.rows(18, 9, ["3333.", "....3"], mirror=False)                           # one brow up
    h.rows(15, 15, [".s", ".s", ".s", "ss"], P)
    h.rows(11, 19, ["3........3", ".33....33.", "...3333...", "...ssss..."], P)   # smooth closed smile
    h.px(0xf, (10, 16), (10, 17), (11, 17))
    hair = L()                                                               # oiled, combed flat
    hair.poly([(8, 12), (8, 7), (10, 4), (14, 3), (19, 3), (22, 4), (24, 7), (23, 12), (22, 8), (19, 6), (14, 6), (11, 8)], 2)
    hair.rows(9, 4, ["....aaaaa.....", "..aa.....aa...", ".a..........a.", "a............."], only=True)
    hair.px(0xa, (11, 6), (12, 7))
    return [body, neck(sk, sh), ears(sk, sh, y=13, hw=7), fur, h, hair]


@face
def vael():
    # a gaunt man in his fifties in a grey coat: a long narrow face, iron-grey hair combed
    # back from a widow's peak, grey only at the temples, heavy brows, a mouth like a ruled line
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    body = shoulders(4, y=25, w=15, drop=2, hi=7, lo=2)                       # the grey scholar's coat
    col = L().poly([(10, 28), (10, 21), (15, 25), (16, 25), (21, 21), (21, 28)], 2)   # plain high collar
    col.rows(10, 22, ["5..........1", "5..........1", ".5........1.", ".5........1."], only=True)
    col.px(0xf, (15, 26), (16, 26), (15, 27), (16, 27))
    h = head(sk, sh, top=3, bot=25, hw=6, jawy=14, chinw=2, square=0.1)
    eyes(h, 14, ["1111", "k0fk", "ssss"], x=11, pal=P, mirror=False)
    eyes(h, 14, ["1111", "kf0k", "ssss"], x=17, pal=P, mirror=False)
    h.rows(10, 11, ["...11", ".111.", "11..."], mirror=True)                    # heavy brows lifted inside: grief
    h.rows(15, 15, [".s", ".s", ".s", ".s", "ss"], P)
    h.rows(13, 21, ["222222"], P)                                             # a ruled line of a mouth
    h.rows(11, 17, ["s", ".s", ".s", ".s", ".s"], P)                           # hollow cheeks
    h.rows(20, 17, ["s", "s.", "s.", "s.", "s."], P)
    hair = L()                                                               # dark, short, exact
    hair.poly([(9, 13), (9, 5), (11, 2), (15, 1), (20, 2), (22, 5), (22, 13), (21, 8), (19, 6), (16, 9), (15, 9),
               (12, 6), (10, 8)], 5)
    hair.rows(10, 2, ["...888......", ".88.......3.", "8..........3", "8..........3"], only=True)
    hair.rows(9, 9, ["a............a", "a............a", "a............a"], only=True)   # grey at the temples
    return [body, neck(sk, sh, x0=14, x1=17, y0=22), ears(sk, sh, y=14, hw=6), h, col, hair]


# ---------------------------------------------------------------- the Errata

@face
def dele():
    cap = L()                                                                # two-horned jester's cap
    cap.poly([(8, 10), (5, 5), (1, 3), (0, 7), (3, 6), (6, 12)], 2)
    cap.poly([(23, 10), (26, 5), (30, 3), (31, 7), (28, 6), (25, 12)], 0xf)
    cap.poly([(7, 11), (9, 4), (15, 2), (15, 11)], 2)
    cap.poly([(16, 11), (16, 2), (22, 4), (24, 11)], 0xf)
    cap.px(6, (10, 5), (11, 4), (9, 7))
    bells = L().ell(0, 7, 3, 10, 0xc).ell(28, 7, 31, 10, 0xc)
    bells.px(3, (1, 9), (2, 9), (29, 9), (30, 9))
    m = L().head(0xf, top=7, bot=24, hw=7, jawy=16, chinw=3)                 # the mask: half and half
    for y in range(32):
        for x in range(16, 32):
            if m.get(x, y) == 0xf:
                m.px(1, (x, y))
    m.rows(10, 11, [".00.", "0000", "0..0"])                                # laughing eyes
    m.rows(18, 11, [".ff.", "ffff", "f..f"])
    m.rows(11, 14, ["0", "0"])                                              # harlequin's tear
    m.rows(9, 16, ["0............f",
                   "00..........ff",
                   ".00........ff.",
                   "..00000fffff..",
                   "...0000ffff..."])                                       # the grin, all the way round:
    m.px(0xf, (13, 19)); m.px(1, (18, 19))                                  # one bold crescent, one tooth gap a side
    body = L().poly([(4, 31), (6, 27), (13, 25), (18, 25), (25, 27), (27, 31)], 0xf)
    for i in range(-2, 8):                                                  # motley diamonds
        for y in range(25, 32):
            for x in range(4, 28):
                if (((x + y) // 3) + ((x - y + 30) // 3)) % 2 == 0:
                    body.rows(x, y, ["2"], only=True)
        break
    ruff = L().poly([(8, 26), (11, 23), (20, 23), (23, 26), (20, 28), (16, 26), (11, 28)], 0xd)
    ruff.rows(9, 24, ["..f.6.f.6.f.6.", ".f.6.f.6.f.6.6", "f.6.f....f.6.6"], only=True)
    return [body, ruff, cap, bells, m]


@face
def lacuna():
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    shelf = L()                                                              # the jars behind her
    shelf.rect(0, 12, 31, 13, 6)
    for x, top in ((0, 5), (5, 7), (23, 7), (28, 5), (0, 16), (28, 16)):
        if top == 16:
            shelf.rect(x - 1, 22, x + 4, 23, 6)
        b = (11 if top < 12 else 21)
        shelf.rect(x, top, x + 3, b, 7)
        shelf.rect(x, top - 1, x + 3, top - 1, 0xc)                           # lid
        shelf.rows(x, top, ["f777", "f7b7", "7bbb", "77b7"])                  # glint, and what is kept inside
    shawl = L().poly([(1, 31), (3, 25), (9, 22), (16, 27), (22, 22), (28, 25), (30, 31)], 6)
    shawl.rows(2, 24, ["......9..............9....", "...9.....9.......9.......9", ".9....9.....9.9....9..9...",
                       "....9....9.......9......9.", ".9.....9....9.9....9..9...", "...9.9....9.....9....9..9.",
                       ".9......9...9.9...9.3....."], only=True)
    h = L()
    h.head(sk, top=6, bot=24, hw=9, jawy=19, chinw=7, square=1.0)
    h.shade_right(sk, sh, 2)
    eyes(h, 14, [".22.", "2..2"], x=9, pal=P)                                   # eyes folded shut by the smile
    h.rows(9, 11, [".444", "4..."], mirror=True)
    h.rows(14, 15, [".ss.", "s..s", ".66."], P)
    h.rows(10, 19, ["3..........3", ".3........3.", "..33333333..", "....ssss...."], P)   # wide, kindly smile
    h.px(0xf, (8, 16), (9, 16), (8, 17), (9, 17), (21, 16))                   # apple cheeks
    h.px(sh, (10, 18), (21, 18), (12, 23), (19, 23))
    h.rows(13, 23, ["ssssss"], P)                                             # second chin
    hair = L()                                                               # grey bun and cap of curls
    hair.ell(12, 0, 19, 6, 0xf)
    hair.poly([(6, 15), (6, 9), (9, 5), (14, 4), (18, 4), (22, 5), (25, 9), (25, 15), (23, 10), (19, 8), (16, 9), (12, 8), (8, 10)], 0xf)
    hair.rows(7, 1, [".......bb.9.......", "......b....9......", "......b....9......", ".......b..9.......",
                     "...bb...99....9...", ".bb...b.....b..9..", "b...b....b......9.", "b..............9.."], only=True)
    return [(shelf, 3), shawl, h, hair]


@face
def sallow():
    sk, sh = 0xc, 9
    P = {"k": sk, "s": sh}
    hood = L()                                                               # bleached hood and cowl
    hood.poly([(2, 31), (4, 24), (6, 12), (9, 5), (14, 1), (18, 1), (22, 5), (25, 12), (27, 24), (29, 31)], 0xf)
    hood.rows(3, 3, ["..........cc.cc.........", "........cc.....9........", ".......c........9.......",
                     "......c..........9......", ".....c............9.....", ".....c............9.....",
                     "....c..............9....", "....c..............9....", "....c..............99...",
                     "...c................9...", "...c...............99...", "...c...............99..."] + ["...c...............99..."] * 9
              + ["..c.....c.....9.....99..", ".c.....c.......9.....99.", ".c....c.........9.....99",
                 "c....c...........9....99", "c....c...........9.....9", "c....c...........9.....9"], only=True)
    dark = L().poly([(9, 22), (9, 10), (12, 6), (19, 6), (22, 10), (22, 22), (16, 26)], 3)   # the hood's shadow
    h = head(sk, sh, top=8, bot=25, hw=5, jawy=15, chinw=2)
    eyes(h, 15, ["3333", "k00k", ".ss."], x=11, pal=P)                         # downcast, gentle
    h.rows(11, 12, ["...5", "555."], mirror=True)
    h.rows(15, 16, [".s", ".s", ".s", "ss"], P)
    h.rows(14, 22, ["5..5", ".55."], P)                                       # a soft small smile
    h.rows(11, 18, ["66", "s66", ".s6", "..s"], P)                             # hollow cheeks
    h.rows(19, 18, ["66", "66s", "6s.", "s.."], P)
    h.rows(11, 9, ["ssssssssss", "3ssssssss3"], P, only=True)                 # brow in shadow
    return [hood, (dark, None), h]


# ---------------------------------------------------------------- rulers of other lands

@face
def aelin():
    sk, sh = 0xb, 8
    P = {"k": sk, "s": sh}
    back = L().poly([(5, 31), (5, 13), (8, 6), (12, 3), (19, 3), (23, 6), (26, 13), (26, 31)], 0xf)
    for x, c in ((7, 0xb), (9, 0xb), (22, 9), (24, 9)):
        back.rows(x, 13, [format(c, "x")] * 19, only=True)
    body = shoulders(5, y=28, w=10, hi=8, lo=3)
    h = head(sk, sh, top=6, bot=24, hw=6, jawy=15, chinw=2)
    eyes(h, 14, ["4444", "fddf", ".ss."], x=11, pal=P)                         # pale, unfocused eyes
    h.rows(10, 12, ["...ff", "fff.."], mirror=True)
    h.rows(15, 16, [".s", ".s", ".s", "ss"], P)
    h.rows(14, 21, [".55.", "5..5"], P)
    h.px(sh, (11, 18), (12, 19), (20, 18), (19, 19), (12, 10), (14, 9), (17, 9), (19, 10), (12, 20), (19, 20))
    er = L()
    er.poly([(10, 16), (9, 13), (5, 9), (7, 15)], sk)
    er.poly([(21, 16), (22, 13), (26, 9), (24, 15)], sh)
    hair = L()
    hair.poly([(10, 14), (10, 9), (12, 5), (15, 4), (20, 5), (21, 9), (21, 14), (20, 10), (16, 7), (15, 7), (11, 10)], 0xf)
    hair.rows(10, 5, ["..b...........", ".b....9.....9.", "b.....9.....9."], only=True)
    crown = L()                                                              # a crown of leaves
    for pts in ([(9, 9), (4, 6), (5, 2), (9, 5)], [(11, 8), (8, 2), (11, 0), (13, 5)],
                [(14, 8), (14, 2), (16, 0), (17, 2), (17, 8)],
                [(20, 8), (23, 2), (20, 0), (18, 5)], [(22, 9), (27, 6), (26, 2), (22, 5)]):
        crown.poly(pts, 0xc)
    crown.line([(6, 4), (8, 7)], 5).line([(10, 2), (11, 6)], 5).line([(15, 2), (15, 7)], 5)
    crown.line([(21, 2), (20, 6)], 5).line([(25, 4), (23, 7)], 5)
    crown.rows(9, 8, ["55555555555555", "8c8c8c8c8c8c8c"])
    n = neck(sk, sh, x0=14, x1=17, y0=22, y1=29)
    return [back, body, n, h, (hair, 6), er, (crown, 2)]


@face
def dorrin():
    sk, sh = 0xa, 7
    P = {"k": sk, "s": sh}
    body = shoulders(4, y=24, w=16, drop=1, hi=7, lo=2)
    h = head(sk, sh, top=3, bot=20, hw=9, jawy=14, chinw=8, square=1.0)
    eyes(h, 11, ["1111", "k0fk"], x=9, pal=P, mirror=False)
    eyes(h, 11, ["1111", "kf0k"], x=19, pal=P, mirror=False)
    h.rows(8, 8, ["11....", "111111", "...111"], mirror=True)                    # brows crashed together
    h.rows(15, 9, ["11", "..", ".."])
    h.rows(13, 11, ["..ss..", ".s..s.", "s....s", "s.66.s", ".6666."], P)        # great nose
    h.px(sh, (10, 5), (13, 4), (17, 4), (20, 5), (12, 6), (19, 6))
    h.rows(11, 5, ["ssss..ssss"], P)
    band = L().rect(7, 2, 24, 3, 6)                                            # graven circlet
    band.rows(7, 2, ["c3c3c3c3c3c3c3c3c3", "666666666666666633"])
    bd = L()
    bd.poly([(6, 12), (9, 15), (13, 16), (18, 16), (22, 15), (25, 12), (28, 20), (27, 31), (4, 31), (3, 20)], 0xe)
    bd.rows(3, 13, ["...f..................8...",
                    "...ff................88...",
                    "..fff......3333......888..",
                    "..ff...fff333333fff...888.",
                    ".ff..ffff..2222..ffff..88.",
                    ".ff.8...f8......8f...8.88.",
                    "ff..8....8..88..8....8..88",
                    "ff..8....8..88..8....8..88",
                    "ff...8...8..88..8...8...88",
                    "ff...8...8..88..8...8...88",
                    ".ff..8....8.88.8....8..88.",
                    ".ff...8...8.88.8...8...88.",
                    ".ff...8...8.88.8...8...88.",
                    "..ff..8...8.88.8...8..88..",
                    "..ff...8..8.88.8..8...88..",
                    "..ff...8..8.88.8..8...88..",
                    "...f...8..8.88.8..8...8...",
                    "...f...8..8.88.8..8...8..."], only=True)
    tags = L()                                                               # stamped oath-tags
    for x, y in ((6, 22), (11, 26), (18, 25), (23, 21), (14, 21), (21, 28), (7, 28)):
        tags.rows(x, y, ["555", "5c5", "555"])
    return [body, (bd, 1), ears(sk, sh, y=10, hw=9), h, (bd, None), (tags, 2), band]


@face
def nasrin():
    sk, sh = 9, 6
    P = {"k": sk, "s": sh}
    veil = L().poly([(4, 31), (5, 14), (8, 9), (23, 9), (26, 14), (27, 31)], 0xf)
    veil.rows(5, 12, ["c...................9", ".c..................9."] * 10, only=True)
    body = shoulders(3, y=28, w=12, hi=6, lo=1)
    body.rows(9, 28, ["f.f.f.f.f.f.f.", ".f.f.f.f.f.f.f", "...f.f.f.f...."], only=True)
    h = head(sk, sh, top=10, bot=26, hw=6, jawy=18, chinw=3)
    eyes(h, 17, ["1111", "k00k", "...."], x=11, pal=P)                           # looking down at you
    h.rows(11, 17, ["f..f"], mirror=True, only=True)
    h.rows(10, 14, ["1....", ".1111"], mirror=True)                              # arched brows
    h.rows(15, 18, [".s", ".s", "5s"], P)
    h.rows(14, 23, ["2222", ".55."], P)
    h.px(0xc, (11, 20), (11, 21))
    hd = L()                                                                  # the tall headdress
    hd.poly([(8, 13), (9, 4), (12, 0), (19, 0), (22, 4), (23, 13), (16, 11)], 4)
    hd.rows(9, 1, ["...ffffff...", "..f......8..", ".f........8.", ".f..3ff3..8.", "f...ffff...8", "f...3ff3...8",
                   "f..........8", "f..........8"], only=True)
    hd.rows(8, 10, ["ffffffffffffffff", "f3f3f3f3f3f3f3f3", "..ffffffffffff.."], only=True)
    hd.rows(15, 12, ["ff", "ff"])
    drops = L().rect(7, 13, 8, 18, 0xf).rect(23, 13, 24, 18, 0xf)             # hanging jewels
    drops.px(4, (7, 15), (8, 15), (23, 15), (24, 15))
    return [veil, body, neck(sk, sh, x0=14, x1=17, y0=24, y1=29), h, hd, drops]


@face
def marisol():
    sk, sh = 9, 6
    P = {"k": sk, "s": sh}
    back = L()                                                                # a storm of curls
    for x, y in ((6, 14), (4, 18), (6, 22), (21, 14), (23, 18), (21, 22), (5, 25), (22, 25)):
        back.ell(x, y, x + 5, y + 5, 3)
        back.px(7, (x + 1, y + 1), (x + 2, y + 1))
    body = shoulders(4, y=27, w=13, hi=7, lo=2)
    body.rows(12, 27, ["f......f", ".f....f.", "..f..f.."], only=True)
    h = head(sk, sh, top=8, bot=24, hw=7, jawy=17, chinw=4)
    eyes(h, 14, ["1111", "kf0k"], x=10, pal=P, mirror=False)
    eyes(h, 14, [".11.", "1..1"], x=18, pal=P, mirror=False)                       # a wink
    h.rows(9, 12, ["2222.", "....."], mirror=False)
    h.rows(18, 11, [".2222"], mirror=False)
    h.rows(15, 16, [".s", ".s", "5s"], P)
    h.rows(11, 19, ["2........2", ".2ffffff2.", ".2f5fffc2.", "..222222..", "...ssss..."], P)   # grin
    h.px(0xf, (18, 20))                                                       # ... and the gold tooth
    h.px(4, (18, 21), (17, 21), (19, 21))
    h.px(0xc, (10, 17), (10, 18))
    ring = L().rows(6, 17, [".ff.", "f..f", "f..f", ".ff."])                     # hoop earring
    hat = L()                                                                 # the great hat
    hat.poly([(0, 10), (3, 6), (9, 8), (16, 9), (23, 8), (29, 6), (31, 10), (26, 12), (16, 11), (5, 12)], 2)
    hat.poly([(8, 9), (9, 3), (13, 1), (19, 1), (23, 3), (24, 9), (16, 10)], 2)
    hat.rows(1, 7, ["...6........................", "..6.........................", ".6..........................", "6..........................."], only=True)
    hat.rows(9, 2, ["....666666....", "..66..........", ".6............", ".6............", "6............."], only=True)
    hat.rows(8, 7, ["cccccccccccccccc", ".cccccccccccccc."], only=True)
    plume = L().poly([(21, 6), (22, 1), (26, 0), (30, 2), (31, 6), (28, 4), (25, 4), (24, 8)], 0xf)
    plume.rows(22, 1, ["...b.b...", "..b.b.b.b", ".b.b...b."], only=True)
    return [back, body, neck(sk, sh, y0=22), h, (ring, 1), hat, plume]


@face
def ferrun():
    # a very old blind monk: deep hood, closed eyes, and a long white beard down his chest
    sk, sh = 0xa, 7
    P = {"k": sk, "s": sh}
    hood = L()
    hood.poly([(1, 31), (3, 24), (6, 12), (9, 5), (14, 2), (18, 2), (22, 5), (25, 12), (28, 24), (30, 31)], 6)
    hood.rows(2, 3, ["...........999..........", ".........99....4........", ".......99.......4.......", "......9..........4......",
                     ".....9............4.....", ".....9............4....."] + ["....9..............44..."] * 14
              + ["...9....9.....4.....44..", "..9....9.......4.....44.", ".9....9.........4.....44",
                 "9....9...........4....44", "9....9...........4.....4", "9....9...........4.....4"], only=True)
    dark = L().poly([(8, 23), (8, 10), (11, 6), (20, 6), (23, 10), (23, 23), (16, 27)], 2)
    h = head(sk, sh, top=7, bot=24, hw=7, jawy=17, chinw=4)
    eyes(h, 14, ["2..2", ".22."], x=10, pal=P)                                   # closed, at peace
    h.rows(9, 11, ["..fff", "fff..", "f...."], mirror=True)                     # bushy white brows
    h.rows(15, 14, [".s", ".s", ".s", "ss"], P)
    h.rows(11, 8, ["ssssssssss", "3ssssssss3"], P, only=True)
    h.px(sh, (10, 16), (11, 17), (21, 16), (20, 17), (9, 15), (22, 15))
    beard = L().poly([(9, 19), (12, 18), (19, 18), (22, 19), (23, 25), (19, 31), (12, 31), (8, 25)], 0xf)
    beard.rows(9, 19, ["..............", "...cc....cc...", ".c..........c.", ".c...c..c...c.", ".c...c..c...c.",
                       "..c..c..c..c..", "..c..c..c..c..", "...c.c..c.c...", "...c.c..c.c...", "....c....c....",
                       "....c.cc.c....", ".....c..c....."], only=True)
    beard.rows(13, 20, ["444444"])                                             # the mouth, in the beard
    return [hood, (dark, None), h, beard]


@face
def glub():
    sk, sh, be = 9, 6, 0xe
    body = shoulders(3, y=27, w=15, drop=1, hi=6, lo=1)
    h = L()
    h.ell(2, 8, 29, 29, sk)
    h.ell(4, 2, 12, 11, sk).ell(19, 2, 27, 11, sk)
    h.shade_right(sk, sh, 2)
    h.ell(6, 19, 25, 31, be)                                                  # a great pale throat
    h.rows(8, 26, ["9..............9", ".99..........99.", "...9999999999..."])   # chins
    h.rows(5, 4, [".1111.", "111111", "1f00f1", "1ffff1", ".1111."])               # lids at half mast: pompous
    h.rows(21, 4, [".1111.", "111111", "1f00f1", "1ffff1", ".1111."])
    h.rows(4, 16, ["........................", "...222222222222222222...", ".22..................22.", "2......................2"])  # mouth, turned down
    h.px(2, (14, 13), (17, 13))
    mono = L().rows(19, 2, ["..ffff..", ".f....f.", "f......f", "f......f", "f......f", "f......f", ".f....f.", "..ffff.."])   # monocle
    mono.rows(26, 9, ["f", ".f", ".f", "..f", "..f", "..f", "..f"])
    chain = L()                                                               # chain of office
    for i, (x, y) in enumerate(((5, 24), (7, 26), (9, 28), (12, 29), (18, 29), (21, 28), (23, 26), (25, 24))):
        chain.rows(x, y, ["ff", "ff"])
    chain.rows(14, 28, ["ffff", "f33f", "f33f", "ffff"])
    return [body, h, (mono, 1), (chain, 1)]


# ---------------------------------------------------------------- what is under the page

@face
def oblivar():
    hood = L()
    hood.poly([(0, 31), (2, 22), (5, 10), (9, 4), (14, 1), (18, 1), (23, 4), (27, 10), (29, 22), (31, 31)], 2)
    hood.rows(1, 2, ["............555.........",
                     "..........55............",
                     "........55..............",
                     ".......5................",
                     "......5.................",
                     ".....5..................",
                     ".....5..................",
                     "....5...................",
                     "....5..................."] + ["...5...................."] * 8 +
              ["..5.....5...............", "..5....5................", ".5.....5...........0....", ".5....5.............0...",
               "5.....5.............0...", "5....5...............0..", "5....5...............0..", "5....5...............0.."], only=True)
    inner = L().ell(8, 5, 23, 24, 0)
    blank = L().ell(10, 8, 21, 20, 0xf)                                       # nothing. not even a face
    fray = L()
    fray.px(0xf, (9, 13), (22, 15), (15, 21), (12, 7), (20, 20), (18, 7))
    fray.px(0xd, (9, 16), (22, 11), (13, 21), (19, 21))
    return [hood, (inner, None), (blank, None), (fray, None)]


@face
def tom():
    sk, sh = 0xb, 8
    P = {"k": sk, "s": sh}
    body = shoulders(7, y=27, w=12, hi=9, lo=5)
    body.rows(11, 27, ["5....5.5..", ".5..5...5.", "..55......", "..5......."], only=True)
    h = head(sk, sh, top=6, bot=24, hw=7, jawy=17, chinw=4)
    eyes(h, 14, ["2222", "kf0k", "ssss"], x=10, pal=P, mirror=False)
    h.rows(9, 11, [".4444", "4...."], mirror=False)
    h.rows(15, 16, [".s", ".s", "ss"], P)
    h.rows(12, 21, ["4444", "...."], P)
    h.rows(9, 18, ["6.6.6.", ".6.6.6.", "6.6.6.6", ".6.6.6.", "..6.6.6", "...6.6."], P, only=True)   # stubble
    hair = L()
    hair.poly([(7, 12), (7, 8), (8, 5), (7, 3), (11, 4), (13, 2), (16, 4), (19, 3), (22, 5), (24, 9),
               (20, 9), (17, 10), (14, 8), (12, 10), (10, 8), (9, 10)], 4)
    hair.rows(7, 4, ["...77...7......", ".77....7.......", "7.....7........"], only=True)
    out = stack(32, [body, neck(sk, sh), ears(sk, sh, y=14, hw=7), h, hair], bg=0xe)
    # rub out the right half: smeared, then simply gone
    import random
    rnd = random.Random(7)
    for y in range(32):
        edge = 16 + [0, 1, 1, 0, -1, 0, 1, 2, 1, 0, -1, -1, 0, 1, 0, 1][y % 16]
        for x in range(edge, 32):
            d = x - edge
            v = out.get(x, y)
            if d < 2:
                c = 0xf if (x + y) % 2 else min(15, v + 4)
            elif d < 5 and rnd.random() < 0.3 and y % 3 == 0:
                c = 0xb                                                       # smear streaks
            else:
                c = 0xf
            out.px(c, (x, y))
        if y % 4 == 1:
            for x in range(edge - 3, edge):
                out.px(min(15, out.get(x, y) + 5), (x, y))
    out.px(0xd, (22, 9), (25, 14), (21, 20), (26, 26), (23, 29), (28, 6))
    return [(out, None)]


def build(only=None):
    with open(OUT, "w") as f:
        f.write("; Portraits, 32x32. Generated by tools/art/faces.py: edit that, not this.\n\n")
        for name, fn in FACES.items():
            if only and name not in only:
                continue
            emit(f, "face." + name, stack(32, fn(), bg=0xe))


if __name__ == "__main__":
    build(sys.argv[1:] or None)
