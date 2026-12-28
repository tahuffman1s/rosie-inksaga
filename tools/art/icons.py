#!/usr/bin/env python3
"""Generates data/sprites/icons.spr: 16x16 icons, 32x32 battle effects, the title emblem."""
import math, os, random, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from faces_lib import L, T, comp, stack, emit

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "data", "sprites", "icons.spr")
ALL = []          # (name, layer)


def add(name, *layers, size=16):
    ALL.append((name, stack(size, [l if isinstance(l, tuple) else (l, 0) for l in layers])))


def I(name, pat, x=1, y=1, size=16, o=0):
    """an icon from a little pattern, ringed in black"""
    add(name, (L(size).rows(x, y, pat), o), size=size)


def N(w=16):
    return L(w)


def feather(l, c, hi, lo, flip=False):
    """a diagonal feather filling a 16x16 layer, nib bottom-left"""
    l.poly([(3, 12), (4, 7), (7, 3), (11, 1), (14, 1), (14, 4), (12, 8), (8, 11)], c)
    l.rows(3, 1, [".........hh.", "......hh....", "....hh......", "...h........", "..h.........", ".h..........",
                  ".h.........l", "..........l.", ".........l..", "........l...", "......ll...."],
           {"h": hi, "l": lo}, only=True)
    return l


def shaft(l, c=0):
    l.line([(1, 14), (11, 4)], c)
    return l


# ------------------------------------------------------------------ item kinds
def items():
    s = N().poly([(13, 1), (14, 2), (7, 10), (5, 8)], 0xe)
    s.line([(13, 2), (7, 8)], 0xf).line([(13, 3), (8, 9)], 9)
    s.line([(3, 7), (8, 12)], 7, 2).line([(4, 11), (2, 13)], 5, 2)
    s.px(0xc, (1, 14), (3, 7))
    add("icon.sword", s)

    s = N().poly([(12, 4), (13, 5), (8, 10), (6, 8)], 0xe)
    s.line([(12, 5), (8, 9)], 9).px(0xf, (11, 5), (10, 6), (9, 7))
    s.line([(5, 8), (8, 11)], 6).line([(5, 10), (3, 12)], 4, 2)
    add("icon.knife", s)

    s = N().line([(2, 14), (10, 6)], 7, 2)
    s.ell(9, 1, 14, 6, 0xf).px(9, (12, 4), (13, 4), (12, 5), (11, 5)).px(0xb, (3, 13), (5, 11), (7, 9))
    s.px(5, (8, 6), (10, 8))
    add("icon.staff", s)

    s = N()
    s.d.arc((-4, 1, 11, 14), -75, 75, fill=7, width=2)
    s.px(0xb, (10, 5), (10, 6), (10, 7))
    st = N().line([(6, 2), (6, 13)], 0xd)
    ar = N().line([(3, 8), (14, 8)], 0xe).poly([(14, 8), (12, 6), (12, 10)], 0xe).px(6, (3, 7), (3, 9), (4, 7), (4, 9))
    add("icon.bow", (st, None), s, (ar, 0))

    s = N().line([(3, 13), (9, 7)], 6, 2)
    hd = N().poly([(6, 5), (10, 1), (15, 6), (11, 10)], 9)
    hd.line([(7, 5), (10, 2)], 0xe).line([(11, 9), (14, 6)], 5).px(0xe, (10, 5), (11, 6))
    add("icon.maul", s, hd)

    s = N().poly([(3, 2), (6, 1), (8, 3), (10, 1), (13, 2), (15, 5), (12, 7), (12, 14), (4, 14), (4, 7), (1, 5)], 8)
    s.rows(1, 1, ["..cc.....88.....", ".cc.......555...", "cc..........55..", ".c.........5....", "...c.cc..5.5....",
                  "...c.c...5.5....", "...c.....5.5....", "...c.cc..5.5....", "...c.....5.5....", "...ccccc55.5....",
                  "...c.....5.5....", "...c.....5.5....", "...c5555555.5..."], only=True)
    s.rows(8, 4, ["3", "3", "3", "3", "3", "3"])
    add("icon.heavy", s)

    s = N().poly([(3, 2), (6, 1), (8, 3), (10, 1), (13, 2), (15, 6), (12, 8), (12, 14), (4, 14), (4, 8), (1, 6)], 0xc)
    s.rows(7, 3, ["4.4", ".4.", "4.4", ".4.", "4.4", ".4."])
    s.rows(4, 11, ["66666666", "99999999", "99999999"]).px(0xf, (4, 3), (3, 4), (5, 3), (2, 5))
    s.px(9, (11, 9), (11, 10), (13, 6), (12, 5))
    add("icon.light", s)

    s = N().poly([(5, 1), (11, 1), (12, 4), (15, 8), (13, 10), (12, 8), (14, 14), (2, 14), (4, 8), (3, 10), (1, 8), (4, 4)], 6)
    s.rows(7, 1, ["ff", ".f", ".."]).rows(4, 8, ["cccccccc"]).rows(8, 9, ["c", "c", "c"])
    s.px(9, (5, 4), (4, 6), (4, 11), (3, 13), (5, 12)).px(3, (11, 11), (12, 13), (11, 5), (10, 12))
    add("icon.robe", s)

    s = N()
    s.d.arc((3, 0, 12, 10), 0, 360, fill=0xc)
    p = N().poly([(8, 7), (11, 10), (8, 14), (5, 10)], 9).px(0xf, (7, 9), (8, 9), (7, 10)).px(5, (9, 11), (8, 12))
    add("icon.charm", s, p)

    s = N().ell(3, 6, 12, 14, 0xe).rect(6, 2, 9, 6, 0xe).rect(6, 1, 9, 2, 6)
    s.rows(3, 9, [".77777777.", "7777777777", "7777777777", ".77777777.", "..777777.."], only=True)
    s.px(0xf, (5, 8), (4, 9), (4, 10), (7, 4)).px(0xb, (6, 11), (9, 10)).px(4, (10, 12), (11, 11))
    add("icon.potion", s)

    s = N().line([(7, 14), (7, 9), (9, 4)], 5)                          # a sprig
    for pts in ([(7, 11), (3, 11), (1, 8), (4, 7), (7, 9)], [(8, 8), (12, 9), (14, 6), (12, 4), (9, 5)], [(8, 5), (5, 4), (5, 1), (8, 1), (10, 3)]):
        s.poly(pts, 0xb)
    s.px(0xf, (3, 8), (4, 8), (12, 5), (11, 5), (6, 2), (7, 2)).px(5, (4, 10), (5, 9), (11, 7), (10, 6), (8, 3), (7, 4), (7, 12), (7, 13))
    add("icon.herb", s)

    s = N().rect(3, 3, 12, 12, 0xf).rect(2, 1, 13, 3, 0xd).rect(2, 12, 13, 14, 0xd)
    s.rows(4, 5, ["666666.6", "........", "66.66666", "........", "6666.66."]).px(9, (13, 2), (13, 13), (12, 2), (12, 13))
    s.px(0xf, (2, 1), (3, 1), (2, 12), (3, 12))
    add("icon.scroll", s)

    s = N().poly([(2, 3), (11, 1), (13, 3), (13, 13), (4, 15), (2, 13)], 5)
    s.rows(2, 2, [".........8..", "8888888888..", "8.........3.", "8..cccc...3.", "8..c..c...3.", "8..cccc...3.", "8.........3.",
                  "8...cc....3.", "8.........3.", "8.........3.", "8333333333f.", ".ffffffffff."], only=True)
    add("icon.tome", s)

    s = N()
    s.d.ellipse((1, 4, 7, 10), outline=0xd, width=2)
    s.rect(7, 6, 14, 7, 0xd).rect(11, 8, 12, 10, 0xd).rect(14, 8, 14, 9, 0xd).px(0xf, (2, 5), (3, 4), (8, 6), (9, 6))
    add("icon.key", s)

    s = N().poly([(4, 2), (11, 2), (14, 6), (8, 14), (7, 14), (1, 6)], 0xc)
    s.line([(1, 6), (14, 6)], 6).line([(4, 2), (6, 6), (7, 13)], 6).line([(11, 2), (9, 6), (8, 13)], 6)
    s.px(0xf, (5, 3), (4, 4), (3, 5), (7, 4), (8, 3), (4, 8), (5, 9)).px(7, (11, 8), (10, 9), (12, 7), (10, 10), (9, 11))
    add("icon.gem", s)

    s = N().ell(2, 2, 13, 13, 0xd)
    s.d.ellipse((4, 4, 11, 11), outline=7)
    s.rows(7, 6, ["88", "8.", "88", ".8", "88"]).px(0xf, (4, 3), (5, 3), (3, 4), (3, 5)).px(8, (12, 10), (11, 12), (10, 13))
    add("icon.coin", s)

    s = N().ell(1, 5, 14, 13, 0xb)                                     # a loaf
    s.rows(2, 5, ["....ffffff..", "..ff.....5..", ".f..5..5..5.", ".....5..5..5", "............", "....777777..", "..77777777.."], only=True)
    s.rows(1, 11, ["..777777777777", "....7777777777", "......777777.."], only=True)
    add("icon.food", s)

    s = N().poly([(2, 3), (6, 2), (9, 5), (11, 9), (12, 14), (9, 12), (5, 9), (2, 6)], 0xf)     # a great fang
    s.px(0xb, (9, 8), (10, 10), (11, 12), (8, 7), (7, 6), (10, 11)).rows(2, 3, ["7777.", "77777", ".777."], only=True)
    c2 = N().poly([(10, 2), (13, 1), (14, 4), (13, 8), (12, 5)], 0xd)
    add("icon.loot", c2, s)

    s = N().poly([(6, 5), (9, 5), (14, 13), (12, 14), (3, 14), (1, 13)], 0xe).rect(6, 2, 9, 5, 0xe)
    s.rows(1, 10, ["..3333333333..", ".333333333333.", "33333333333333", "..3333333333.."], only=True)
    s.px(0xf, (7, 3), (6, 7), (5, 9)).px(8, (5, 11), (9, 12))
    f = N().line([(8, 1), (11, 0)], 9).px(0xf, (12, 0), (13, 1), (12, 1))
    add("icon.flask", s, (f, None))

    s = N().ell(3, 7, 11, 14, 7).px(0xb, (5, 9), (4, 10), (5, 10)).px(4, (9, 12), (10, 11), (8, 13))
    sp = N().line([(8, 7), (9, 3)], 0xd).poly([(9, 3), (13, 1), (13, 4), (10, 5)], 0xd).poly([(9, 4), (5, 2), (5, 5)], 0xd)
    add("icon.seed", s, sp)

    s = N().poly([(8, 2), (15, 13), (1, 13)], 0xc)
    s.poly([(8, 6), (11, 13), (5, 13)], 3).line([(8, 2), (3, 12)], 0xf).line([(9, 4), (13, 12)], 8)
    s.rect(7, 0, 8, 1, 6)
    add("icon.tent", s)


# ------------------------------------------------------------------ statuses
def statuses():
    I("icon.st.poison", ["....55....", "...5995...", "...5995...", "..599995..", ".59f99995.", ".5f999995.", "59f9999995",
                         "5999959995", "5995999595", ".59999995.", "..555555.."], 3, 2)
    add("icon.st.sleep", N().rows(2, 2, ["......fffff.", ".........f..", "........f...", ".......f....", "......fffff.",
                                        "............", "ffff........", "..f.........", ".f..........", "ffff........"]))
    s = N().poly([(2, 3), (13, 3), (13, 10), (8, 10), (5, 13), (5, 10), (2, 10)], 0xf)
    x = N().line([(4, 4), (11, 10)], 2, 2).line([(11, 4), (4, 10)], 2, 2)
    add("icon.st.silence", s, (x, None))
    s = N().poly([(1, 8), (4, 5), (8, 4), (11, 5), (14, 8), (11, 11), (8, 12), (4, 11)], 0xf).ell(6, 6, 9, 10, 3)
    x = N().line([(3, 13), (12, 2)], 0xf, 3)
    x2 = N().line([(3, 13), (12, 2)], 2, 1)
    add("icon.st.blind", s, (x, None), (x2, None))
    s = N()
    for cx, cy in ((4, 4), (11, 6), (6, 11)):
        s.rows(cx - 2, cy - 2, ["..f..", ".fff.", "fffff", ".fff.", "..f.."])
    add("icon.st.stun", s)
    I("icon.st.burn", ["....f.....", "....ff....", "...fff..f.", "..ffcff.ff", ".ffccfffff", ".fccccffcf", "ffc77ccccf",
                       "fcc7777ccf", "fcc7777ccf", ".fcc77ccf.", "..ffccff.."], 3, 2)
    I("icon.st.regen", ["...ffff...", "...ffcf...", "...ffcf...", "fffffcffff", "fffffffccf", "fccccfcccf", "ffffffcfff",
                        "...ffcf...", "...ffcf...", "...fccf..."], 3, 3)
    I("icon.st.haste", ["f....f.....", "ff...ff....", "fff..fff...", "ffff.ffff..", "fffffcffff.", "ffffcfcccf.", "fffc.fccc..",
                        "fcc..fcc...", "fc...fc....", "c....c....."], 2, 3)
    I("icon.st.slow", ["ffffffffff", ".f777777c.", ".f777777c.", "..f7777c..", "...f77c...", "....fc....", "...f.7c...",
                       "..f..7.c..", ".f.7777c..", ".f777777c.", "ffffffcccc"], 3, 2)
    I("icon.st.protect", ["fffffffffff", "ffcccc9999f", "fcccccc9999", "fccccc99999", "fccccc99999", "fccccc99999", ".fcccc9999.",
                          ".fcccc9999.", "..fccc999..", "...fcc99...", "....fc9...."], 2, 2)
    s = N()
    s.d.ellipse((2, 2, 13, 13), outline=0xf, width=2)
    s.ell(6, 6, 9, 9, 0xb).px(0xf, (6, 6), (7, 6))
    add("icon.st.shell", s)
    I("icon.st.doom", ["..ffffff..", ".ffffffcc.", ".ff3ff3fc.", "ffffffffcc", "f333f333fc", "fff3fff3fc", "ffffffffcc",
                       "ffffffffcc", "ffffffffcc", "ffffffcccc"], 3, 3)
    s = N().rows(2, 2, ["...ff..ff...", "...ff..ff...", "...ff..ff...", "ffffc..fffff", "ffccc..ccccc", "............",
                       "............", "fffff..fffff", "cccff..ffccc", "...ff..ff...", "...ff..fc...", "...cc..cc..."])
    add("icon.st.taunt", s)


# ------------------------------------------------------------------ schools
def schools():
    I("icon.el.ember", ["......f.....", ".....ff.....", ".....fff....", "....ffff..f.", "...ffcff.ff.", "..ffccfffff.", ".ffccccffcff",
                        ".fcc7cccccff", "ffc777cc7ccf", "fcc7777777cf", "fcc7733777cf", ".fc773377cf.", "..fc7777cf..", "...ffccff..."], 2, 1)
    s = N()
    for a in range(6):
        t = math.radians(a * 60 + 30)
        x, y = 7.5 + 6.5 * math.cos(t), 7.5 + 6.5 * math.sin(t)
        s.line([(7.5, 7.5), (x, y)], 0xf)
    for a in range(6):
        t = math.radians(a * 60 + 30)
        x, y = 7.5 + 4 * math.cos(t), 7.5 + 4 * math.sin(t)
        for d in (-50, 50):
            u = t + math.radians(d)
            s.line([(x, y), (x + 2 * math.cos(u), y + 2 * math.sin(u))], 0xf)
    s.line([(7, 1), (7, 14)], 0xf).line([(8, 1), (8, 14)], 0xd)
    add("icon.el.rime", s)
    s = N().poly([(9, 1), (3, 9), (7, 9), (5, 15), (13, 6), (9, 6), (12, 1)], 0xf)
    s.px(0xb, (11, 7), (10, 8), (9, 10), (8, 11), (7, 13), (11, 2), (10, 4))
    add("icon.el.storm", s)
    s = N().poly([(2, 14), (1, 10), (4, 5), (8, 2), (12, 4), (14, 9), (13, 14)], 9)
    s.line([(4, 5), (7, 8), (6, 13)], 4).line([(7, 8), (12, 6)], 4).line([(8, 2), (7, 8)], 4)
    s.px(0xe, (5, 4), (6, 3), (7, 3), (3, 7), (2, 9), (4, 8), (5, 6)).px(5, (11, 10), (12, 12), (10, 12), (9, 10), (11, 8))
    add("icon.el.stone", s)
    s = N().poly([(13, 1), (14, 6), (11, 11), (6, 13), (3, 12), (3, 8), (6, 4)], 0xc)
    s.line([(1, 14), (12, 3)], 4).line([(6, 9), (6, 5)], 6).line([(8, 7), (12, 7)], 6).line([(5, 10), (9, 11)], 6).line([(9, 6), (9, 3)], 6)
    s.px(0xf, (7, 4), (5, 6), (4, 8))
    add("icon.el.leaf", s)
    s = N()
    for a in range(-180, 1, 30):
        t = math.radians(a)
        s.line([(7.5 + 5 * math.cos(t), 11 + 5 * math.sin(t)), (7.5 + 7.5 * math.cos(t), 11 + 7.5 * math.sin(t))], 0xf)
    s.d.pieslice((3, 6, 12, 15), 180, 360, fill=0xf)
    s.rect(1, 12, 14, 13, 0xb).px(0xc, (9, 9), (10, 10), (10, 11), (9, 11))
    add("icon.el.dawn", s)
    s = N().ell(2, 2, 13, 13, 4)
    c = N().ell(5, 1, 15, 11, 0)
    m = stack(16, [(s, None)])
    for y in range(16):
        for x in range(16):
            if c.get(x, y) != T and not (x - 10) ** 2 + (y - 6) ** 2 > 30:
                pass
    moon = N()
    for y in range(16):
        for x in range(16):
            if (x - 7.5) ** 2 + (y - 7.5) ** 2 <= 42 and (x - 10.5) ** 2 + (y - 5.5) ** 2 > 30:
                moon.px(5, (x, y))
    moon.px(9, (3, 5), (2, 7), (2, 8), (3, 10), (4, 4))
    star = N().rows(10, 3, ["..f..", ".fff.", "fffff", ".fff.", "..f.."])
    add("icon.el.dusk", moon, star)
    s = N()                                                           # the Blank: a torn white nothing
    s.poly([(3, 2), (6, 3), (9, 1), (12, 3), (14, 6), (12, 9), (14, 12), (10, 13), (7, 14), (4, 12), (1, 9), (3, 6)], 0xf)
    s.px(0xd, (4, 3), (12, 4), (13, 11), (3, 10), (8, 13), (2, 8))
    add("icon.el.blank", s, )
    ALL[-1] = ("icon.el.blank", stack(16, [(s, 7)]))
    s = N().rect(6, 1, 9, 14, 9).rect(1, 6, 14, 9, 9).ell(3, 3, 12, 12, 9)        # a cog with a spark in it
    for x, y in ((3, 3), (11, 3), (3, 11), (11, 11)):
        s.rect(x, y, x + 1, y + 1, 9)
    s.ell(5, 5, 10, 10, 2)
    s.px(0xe, (6, 1), (7, 1), (1, 6), (1, 7), (4, 4), (5, 3), (3, 5))
    s.rows(6, 5, ["..f.", ".ff.", "ffff", ".ff.", ".f..", "...."])
    add("icon.el.tech", s)


# ------------------------------------------------------------------ the moon
def moons():
    for k in range(8):
        s = N()
        p = k / 8.0
        for y in range(16):
            for x in range(16):
                dx, dy = x - 7.5, y - 7.5
                if dx * dx + dy * dy > 42:
                    continue
                hw = math.sqrt(max(0.01, 42 - dy * dy))
                u = dx / hw
                if p <= 0.5:
                    lit = u > math.cos(2 * math.pi * p) + 1e-6 or k == 4
                else:
                    lit = u < -math.cos(2 * math.pi * p) - 1e-6
                s.px(0xf if lit else 3, (x, y))
        for x, y in ((5, 5), (9, 4), (10, 9), (6, 10), (4, 8)):          # seas
            v = s.get(x, y)
            s.px(0xc if v == 0xf else 5, (x, y), (x + 1, y))
        add("icon.moon.%d" % k, s)


# ------------------------------------------------------------------ ui
def ui():
    # cursor: a quill lying flat, nib pointing right
    s = N().poly([(0, 4), (5, 3), (9, 5), (12, 8), (9, 11), (5, 12), (0, 11), (3, 8)], 0xf)
    s.line([(1, 8), (12, 8)], 6).px(0xb, (3, 10), (5, 10), (7, 10), (4, 5), (6, 5), (8, 6), (2, 10), (6, 11))
    n = N().poly([(11, 7), (15, 8), (11, 9)], 2)
    add("icon.cursor", s, (n, 0))
    s = N().poly([(2, 6), (8, 6), (8, 2), (14, 8), (8, 13), (8, 10), (2, 10)], 0xf).px(0xb, (9, 11), (10, 10), (11, 9), (3, 10), (5, 10), (7, 10), (8, 12))
    add("icon.arrow.r", s)
    s = N().poly([(13, 6), (7, 6), (7, 2), (1, 8), (7, 13), (7, 10), (13, 10)], 0xf).px(0xb, (6, 11), (5, 10), (4, 9), (12, 10), (10, 10), (8, 10), (7, 12))
    add("icon.arrow.l", s)
    I("icon.arrow.u", ["....ff.....", "...ffff....", "..ffffff...", ".ffffffff..", "ffffffffcc.", "...fffc....", "...fffc....", "...fffc....", "...fccc...."], 3, 3)
    I("icon.arrow.d", ["...fffc....", "...fffc....", "...fffc....", "...fffc....", "ffffffffff.", ".ffffffcc..", "..ffffcc...", "...ffcc....", "....cc....."], 3, 3)
    s = N().rect(5, 5, 10, 11, 0xf).poly([(4, 5), (7, 2), (8, 2), (11, 5)], 6).rect(4, 12, 11, 13, 6)
    s.rows(6, 6, [".cc.", "c77c", "c77c", ".cc."]).px(0xf, (5, 4), (6, 3))
    r = N()
    r.d.arc((6, 0, 9, 3), 180, 360, fill=9)
    add("icon.lamp", r, s)
    add("icon.quill", feather(N(), 0xf, 0xf, 0xb), (shaft(N(), 3), None))
    I("icon.heart", [".fff...ccc..", "fffcf.ccccc.", "ffccccccc9c.", "fcccccccc99.", "fccccccc999.", ".cccccc999..", "..cccc999...",
                     "...cc999....", "....c99.....", ".....9......"], 2, 3)
    I("icon.ink", ["....3.....", "....33....", "...333....", "...3333...", "..333333..", ".3f333333.", ".3f333333.", "33f3333333",
                   "33f3333333", "333f333333", ".33333333.", "..333333.."], 3, 2)
    s = N().poly([(3, 1), (10, 1), (13, 4), (13, 14), (3, 14)], 0xf)
    s.rows(5, 5, ["777777.", ".......", "7777777", ".......", "77777..", ".......", "7777777"]).poly([(10, 1), (10, 4), (13, 4)], 0xb)
    add("icon.page", s)
    s = N().rect(3, 1, 4, 14, 7).poly([(5, 2), (13, 3), (10, 6), (13, 9), (5, 8)], 0xf)
    s.px(0xb, (6, 7), (8, 7), (10, 7), (11, 8)).px(0xc, (3, 1), (3, 2))
    add("icon.flag", s)
    s = N()
    pts = []
    for i in range(10):
        r = 7.2 if i % 2 == 0 else 3.0
        t = math.radians(-90 + i * 36)
        pts.append((7.5 + r * math.cos(t), 8 + r * math.sin(t)))
    s.poly(pts, 0xf).px(0xb, (9, 10), (10, 12), (11, 13), (10, 9), (11, 8))
    add("icon.star", s)
    I("icon.skull", ["..ffffffff..", ".ffffffffcc.", "ffffffffffcc", "ff22ffff22fc", "f2222ff2222c", "f2222ff2222c", "ff22ffff22cc",
                     "fffff22ffffc", ".ffff22fffc.", "..ffffffcc..", "..f2f2f2fc..", "..ffffffcc.."], 2, 2)
    s = N()
    for a in range(8):
        t = math.radians(a * 45)
        s.line([(7.5 + 5 * math.cos(t), 7.5 + 5 * math.sin(t)), (7.5 + 6.6 * math.cos(t), 7.5 + 6.6 * math.sin(t))], 0xf)
    s.ell(4, 4, 11, 11, 0xf).px(0xb, (9, 9), (10, 8), (8, 10), (10, 7))
    add("icon.sun", s)
    s = N().rect(1, 5, 12, 11, 0xf).rect(13, 7, 14, 9, 0xf).rect(2, 6, 4, 10, 4).rect(6, 6, 8, 10, 4)
    add("icon.battery", s)
    d = lambda: N().poly([(7, 1), (8, 1), (14, 7), (14, 8), (8, 14), (7, 14), (1, 8), (1, 7)], 0xf)
    s = d().rect(7, 4, 8, 8, 1).rect(7, 10, 8, 11, 1).px(0xb, (11, 9), (10, 10), (9, 11), (12, 8))
    add("icon.quest", s)
    s = d()
    s.line([(4, 8), (6, 10), (11, 5)], 1, 2).px(0xb, (11, 9), (10, 11), (12, 8))
    ALL.append(("icon.quest.done", stack(16, [(s, 5)])))
    s = N().poly([(2, 2), (13, 2), (14, 3), (14, 9), (13, 10), (7, 10), (4, 13), (4, 10), (2, 10), (1, 9), (1, 3)], 0xf)
    s.rows(4, 5, ["22.22.22", "22.22.22"]).px(0xb, (13, 9), (12, 9), (13, 8))
    add("icon.talk", s)
    I("icon.hand", ["....ff......", "....ff.ff...", "....ff.ffff.", "....ff.ffff.", "....fffffffc", "ff..fffffffc", "fff.fffffffc",
                    ".fffffffffcc", "..ffffffffc.", "...fffffffc.", "....fffffc..", "....fffccc.."], 2, 2)
    s = N().poly([(1, 8), (4, 5), (7, 4), (9, 4), (12, 5), (14, 8), (12, 10), (9, 11), (7, 11), (4, 10)], 0xf)
    s.ell(5, 5, 10, 10, 6).ell(7, 7, 8, 8, 0).px(0xf, (6, 6))
    add("icon.eye", s)
    s = N().poly([(5, 1), (10, 1), (10, 8), (14, 10), (14, 13), (4, 13), (4, 8), (5, 6)], 7)
    s.rect(5, 1, 10, 3, 0xc).rect(4, 13, 14, 14, 3).px(0xb, (5, 5), (5, 6), (5, 8), (5, 10), (6, 4)).px(4, (9, 5), (9, 7), (12, 11), (13, 12), (10, 9))
    s.px(0xd, (8, 9), (9, 10), (7, 8))
    add("icon.boot", s)
    I("icon.shield", ["ffffffffffff", "ffcccc999999", "fccccc999996", "fccccc999996", "fcccff999996", "fcccff999996", "fccccc999996",
                      ".fcccc99996.", ".fcccc99996.", "..fccc9996..", "...fcc996...", "....fc96...."], 2, 2)
    s = N().ell(2, 5, 13, 14, 9).rect(5, 3, 10, 5, 9).rect(4, 4, 11, 4, 4)
    s.px(0xd, (4, 7), (3, 9), (4, 8), (6, 3)).px(5, (11, 11), (12, 10), (10, 13), (9, 13), (12, 8))
    s.rows(7, 8, ["dd", "dd"])
    add("icon.bag", s)
    s = N().poly([(1, 3), (5, 2), (10, 4), (14, 2), (14, 12), (10, 14), (5, 12), (1, 13)], 0xf)
    s.line([(5, 2), (5, 12)], 0xa).line([(10, 4), (10, 14)], 0xa)
    s.rows(2, 5, ["..5...........", "...5.5........", "......5.5.2.2.", ".........5.2..", "..........2.2."])
    add("icon.map", s)
    s = N().poly([(1, 3), (6, 2), (8, 4), (9, 4), (11, 2), (14, 3), (14, 12), (10, 12), (8, 13), (7, 13), (5, 12), (1, 12)], 0xf)
    s.line([(7, 4), (7, 13)], 6).line([(8, 4), (8, 13)], 0xb)
    s.rows(2, 5, ["8888...8888.", "............", "888....8888.", "............", "8888...888.."]).rect(1, 12, 14, 12, 0xb)
    add("icon.book", s)
    s = N()
    for a in range(8):
        t = math.radians(a * 45 + 22.5)
        s.line([(7.5, 7.5), (7.5 + 6.6 * math.cos(t), 7.5 + 6.6 * math.sin(t))], 0xc, 3)
    s.ell(3, 3, 12, 12, 0xc).ell(6, 6, 9, 9, T).px(0xf, (4, 5), (5, 4), (6, 3), (3, 7))
    add("icon.gear", s)
    s = N().line([(3, 3), (12, 12)], 0xf, 3).line([(12, 3), (3, 12)], 0xf, 3).px(0xb, (12, 12), (11, 12), (3, 12), (4, 12), (12, 11))
    add("icon.x", s)
    s = N().line([(2, 8), (6, 12), (13, 3)], 0xf, 3).px(0xb, (6, 13), (7, 12), (5, 12))
    add("icon.check", s)

    # the five plumes
    f = feather(N(), 0xf, 0xf, 0xc)
    f.px(0xa, (9, 4), (11, 3), (7, 6), (6, 9), (10, 7))
    sun = N().ell(10, 9, 14, 13, 0xf)
    add("icon.plume.dawn", f, (shaft(N(), 5), None), sun)
    f = feather(N(), 8, 0xc, 4)
    f.line([(6, 5), (9, 8)], 3).line([(9, 2), (13, 6)], 3).line([(5, 8), (7, 10)], 3)
    add("icon.plume.stone", f, (shaft(N(), 1), None))
    f = N().poly([(3, 12), (3, 7), (6, 6), (6, 3), (10, 3), (11, 1), (14, 1), (14, 5), (12, 6), (12, 9), (9, 9), (8, 12)], 0xb)
    f.line([(5, 10), (5, 7)], 5).line([(7, 8), (11, 8)], 5).line([(8, 7), (8, 4)], 5).line([(10, 5), (13, 5)], 5).px(0xf, (7, 4), (4, 8), (11, 2), (12, 2))
    add("icon.plume.leaf", f, (shaft(N(), 2), None))
    f = feather(N(), 0xd, 0xf, 9)
    f.rows(4, 3, ["......6..6.", ".....6..6..", "...6..6....", "..6..6..6..", ".6..6..6...", "...6..6....", "..6..6....."], only=True)
    add("icon.plume.tides", f, (shaft(N(), 3), None))
    f = feather(N(), 3, 6, 1)
    f.px(0xf, (9, 4), (12, 3), (7, 7), (10, 7), (6, 10))
    add("icon.plume.dusk", f, (shaft(N(), 0xc), None))
    s = N().poly([(2, 12), (2, 5), (5, 8), (7, 3), (8, 3), (10, 8), (13, 5), (13, 12)], 0xd)
    s.rect(2, 11, 13, 13, 0xb).px(0xf, (2, 4), (7, 2), (8, 2), (13, 4), (3, 7), (3, 9), (6, 6), (6, 8)).px(5, (5, 12), (10, 12)).px(0xf, (7, 12), (8, 12))
    s.px(8, (12, 8), (12, 9), (9, 7), (9, 9))
    add("icon.crown", s)


def crown(l, n):
    k = n / 16.0
    P = lambda pts: [(x * k, y * k) for x, y in pts]
    l.poly(P([(1, 13), (1, 4), (4.5, 8), (7.5, 2), (10.5, 8), (14, 4), (14, 13)]), 0xd)
    l.rect(int(1 * k), int(11 * k), int(14 * k + k - 1), int(13 * k + k - 1), 0xb)
    for x, y in ((1, 3), (7.5, 1.2), (14, 3)):
        r = max(1, k)
        l.ell(x * k - r + k / 2, y * k - r + k / 2, x * k + r + k / 2 - 1, y * k + r + k / 2 - 1, 0xf)
    return l


# ------------------------------------------------------------------ battle effects
def fx():
    rnd = random.Random(3)
    s = L(32)
    s.poly([(29, 1), (22, 14), (12, 24), (2, 30), (14, 20), (22, 11)], 0xf)
    s.line([(27, 5), (14, 22)], 0xc)
    s2 = L(32).poly([(30, 12), (24, 22), (14, 29), (22, 21)], 0xf)
    add("fx.slash", s, s2, size=32)

    s = L(32)
    pts = []
    for i in range(16):
        r = (15 if i % 2 == 0 else 6) - (3 if i % 4 == 2 else 0)
        t = math.radians(i * 22.5 + 10)
        pts.append((15.5 + r * math.cos(t), 15.5 + r * math.sin(t)))
    s.poly(pts, 0xf)
    pts = [(15.5 + (0.45 * (x - 15.5)), 15.5 + 0.45 * (y - 15.5)) for x, y in pts]
    s.poly(pts, 0xb)
    add("fx.hit", s, size=32)

    s = L(32)
    s.poly([(15, 1), (20, 8), (19, 12), (24, 8), (27, 16), (26, 24), (21, 30), (10, 30), (5, 24), (4, 17), (8, 10), (10, 15), (12, 8)], 0xf)
    s.poly([(15, 9), (19, 16), (21, 14), (23, 20), (21, 27), (11, 27), (8, 21), (10, 16), (12, 19)], 0xb)
    s.poly([(15, 17), (18, 21), (18, 26), (13, 26), (12, 22)], 6)
    add("fx.ember", s, size=32)

    s = L(32)
    for pts in ([(15, 1), (19, 12), (15, 30), (11, 12)], [(4, 8), (13, 13), (11, 17)], [(27, 8), (18, 13), (20, 17)],
                [(3, 24), (11, 17), (13, 21)], [(28, 24), (20, 17), (18, 21)]):
        s.poly(pts, 0xf)
    s.line([(15, 3), (15, 28)], 0xb).line([(16, 12), (17, 14), (16, 26)], 9)
    s.px(9, (8, 11), (10, 13), (23, 11), (21, 13), (7, 21), (9, 19), (24, 21), (22, 19))
    sp = L(32)
    for x, y in ((5, 15), (26, 15), (8, 3), (23, 3)):
        sp.rows(x - 1, y - 1, [".f.", "fff", ".f."])
    add("fx.rime", s, sp, size=32)

    s = L(32)
    s.poly([(17, 0), (8, 14), (14, 14), (9, 31), (24, 11), (17, 11), (22, 0)], 0xf)
    s.line([(20, 2), (16, 12)], 0xc).line([(20, 12), (12, 26)], 0xc)
    b2 = L(32).poly([(6, 2), (2, 10), (5, 10), (2, 18), (9, 8), (6, 8), (8, 2)], 0xf)
    b3 = L(32).poly([(28, 14), (24, 21), (27, 21), (24, 29), (30, 20), (28, 20), (30, 14)], 0xf)
    add("fx.storm", s, b2, b3, size=32)

    s = L(32)
    for pts, c in (([(3, 30), (8, 12), (13, 30)], 9), ([(10, 30), (16, 2), (23, 30)], 0xb), ([(20, 30), (25, 14), (29, 30)], 8)):
        s.poly(pts, c)
    s.line([(16, 4), (12, 28)], 0xf).line([(8, 14), (5, 28)], 0xe).line([(25, 16), (22, 28)], 0xd)
    s.line([(17, 6), (21, 29)], 5).line([(9, 16), (12, 29)], 5).line([(26, 18), (28, 29)], 4)
    ch = L(32)
    for x, y in ((4, 6), (26, 5), (9, 3), (22, 9)):
        ch.rows(x, y, ["99.", "959", ".55"])
    add("fx.stone", s, ch, size=32)

    s = L(32)
    for (cx, cy, a) in ((8, 8, 30), (23, 7, 140), (25, 22, 220), (9, 24, 320), (16, 15, 80)):
        t = math.radians(a)
        dx, dy = math.cos(t), math.sin(t)
        nx, ny = -dy, dx
        pts = [(cx - 6 * dx, cy - 6 * dy), (cx + 3 * nx, cy + 3 * ny), (cx + 6 * dx, cy + 6 * dy), (cx - 3 * nx, cy - 3 * ny)]
        s.poly(pts, 0xc)
        s.line([pts[0], pts[2]], 5)
    s.px(0xf, (6, 7), (22, 5), (27, 21), (8, 22), (14, 13))
    add("fx.leaf", s, size=32)

    s = L(32)
    for a in range(0, 360, 30):
        t = math.radians(a)
        r = 15 if a % 60 == 0 else 11
        w = math.radians(7)
        s.poly([(15.5 + 5 * math.cos(t - w * 2), 15.5 + 5 * math.sin(t - w * 2)), (15.5 + r * math.cos(t), 15.5 + r * math.sin(t)),
                (15.5 + 5 * math.cos(t + w * 2), 15.5 + 5 * math.sin(t + w * 2))], 0xf)
    s.ell(9, 9, 22, 22, 0xf)
    s.d.ellipse((11, 11, 20, 20), outline=0xb)
    add("fx.dawn", s, size=32)

    s = L(32)
    for a in range(15, 360, 30):
        t = math.radians(a)
        r = 15 if a % 60 == 15 else 11
        w = math.radians(12)
        s.poly([(15.5 + 6 * math.cos(t - w), 15.5 + 6 * math.sin(t - w)), (15.5 + r * math.cos(t), 15.5 + r * math.sin(t)),
                (15.5 + 6 * math.cos(t + w), 15.5 + 6 * math.sin(t + w))], 3)
    s.ell(8, 8, 23, 23, 2)
    for y in range(32):
        for x in range(32):
            if (x - 15.5) ** 2 + (y - 15.5) ** 2 <= 36 and (x - 18.5) ** 2 + (y - 13.5) ** 2 > 26:
                s.px(0xf, (x, y))
    s.px(0xf, (20, 11), (9, 20), (22, 20))
    ALL.append(("fx.dusk", stack(32, [(s, 0xe)])))

    s = L(32)                                                        # erasure: a torn hole of nothing
    pts = []
    for i in range(28):
        t = math.radians(i * 360 / 28)
        r = 11 + rnd.choice((-2, 0, 0, 1, 3))
        pts.append((15.5 + r * math.cos(t), 15.5 + r * math.sin(t)))
    s.poly(pts, 0xf)
    for i in range(26):
        t = rnd.random() * 6.283
        r = 11 + rnd.random() * 4
        s.px(rnd.choice((0xf, 0xd)), (int(15.5 + r * math.cos(t)), int(15.5 + r * math.sin(t))))
    out = stack(32, [(s, 8)])
    for i in range(18):                                              # scraps of outline: half-erased
        t = rnd.random() * 6.283
        out.px(2, (int(15.5 + 13 * math.cos(t)), int(15.5 + 13 * math.sin(t))))
    for x in range(3, 29, 2):
        out.px(4, (x, 29 + (x // 2) % 2))
    ALL.append(("fx.blank", out))

    s = L(32)
    big = ["...ffff...", "...ffff...", "...ffff...", "ffffffffff", "ffffffffbb", "ffffffbbbb", "bbbfffbbbb", "...fffb...", "...ffbb...", "...bbbb..."]
    sm = ["..ff..", "..ff..", "ffffff", "ffffbb", "..fb..", "..bb.."]
    s.rows(6, 9, big, {"b": 0xb}).rows(20, 3, sm, {"b": 0xb}).rows(21, 20, sm, {"b": 0xb})
    for x, y in ((4, 24), (16, 27), (28, 14), (15, 3)):
        s.rows(x - 1, y - 1, [".f.", "fcf", ".f."])
    add("fx.heal", s, size=32)

    def arrows(up):
        s = L(32)
        for x, y, c in ((8, 10, 0xf), (20, 4, 0xf), (17, 18, 0xc)):
            pts = [(x, y + 6), (x + 3, y), (x + 7, y + 6), (x + 5, y + 6), (x + 5, y + 12), (x + 2, y + 12), (x + 2, y + 6)]
            if not up:
                pts = [(px_, 31 - py_) for px_, py_ in pts]
            s.poly(pts, c if up else {0xf: 5, 0xc: 3}[c])
        return s
    add("fx.buff", arrows(True), size=32)
    ALL.append(("fx.debuff", stack(32, [(arrows(False), 0xf)])))

    s = L(32)
    s.rows(2, 12, ["ff...ff.ffff..ffff..ffff",
                   "fff.fff..ff..ff....ff...",
                   "fffffff..ff..ff....ff...",
                   "ff.f.ff..ff...fff...fff.",
                   "ff...ff..ff.....ff....ff",
                   "ff...ff..ff.....ff....ff",
                   "ff...ff.ffff.ffff..ffff."])
    sw = L(32)
    sw.d.arc((2, 3, 29, 14), 190, 350, fill=0xf)
    sw.d.arc((2, 20, 29, 29), 10, 170, fill=0xf)
    add("fx.miss", s, sw, size=32)


# ------------------------------------------------------------------ emblem
def emblem():
    n = 64
    bk = L(n)                                                         # the open book
    bk.poly([(4, 34), (16, 30), (28, 31), (32, 34), (36, 31), (48, 30), (60, 34), (60, 56), (48, 53), (36, 54), (32, 57),
             (28, 54), (16, 53), (4, 56)], 0xf)
    cover = L(n).poly([(2, 37), (4, 36), (4, 58), (30, 57), (32, 60), (34, 57), (60, 58), (60, 36), (62, 37), (62, 61), (34, 61),
                       (32, 63), (30, 61), (2, 61)], 5)
    bk.line([(32, 34), (32, 57)], 6, 2)
    for i, y in enumerate(range(37, 52, 3)):
        bk.line([(8, y + 1), (15 + (i * 5) % 7, y - 1), (27, y)], 8)
        if i != 2:
            bk.line([(37, y), (48, y - 1), (56 - (i * 3) % 6, y + 1)], 8)
    bk.poly([(34, 34), (36, 32), (37, 53), (34, 56)], 0xc)
    bk.poly([(4, 52), (16, 49), (28, 50), (30, 52), (30, 54), (28, 54), (16, 53), (4, 56)], 0xc)
    bk.poly([(34, 53), (36, 51), (48, 50), (60, 53), (60, 56), (48, 53), (36, 54), (34, 56)], 0xc)
    class Q(L):                                                       # the quill, laid across (squashed to stay under the crown)
        def _t(s, pts):
            return [(x, 58 - (58 - y) * 0.62) for x, y in pts]
        def poly(s, pts, c, o=None):
            return L.poly(s, s._t(pts), c, o)
        def line(s, pts, c, w=1):
            return L.line(s, s._t(pts), c, w)
    q = Q(n)
    q.poly([(22, 48), (27, 36), (36, 24), (46, 15), (56, 11), (59, 13), (57, 22), (49, 33), (38, 42), (27, 48)], 0xf)
    q.line([(30, 38), (36, 40)], 9).line([(36, 30), (43, 33)], 9).line([(43, 22), (50, 25)], 9).line([(34, 30), (30, 33)], 9)
    q.line([(42, 21), (38, 24)], 9).line([(50, 15), (55, 18)], 9)
    q.poly([(49, 33), (38, 42), (27, 48), (30, 44), (40, 37), (50, 28), (57, 18), (57, 22)], 0xc)
    sh = Q(n).line([(17, 55), (56, 13)], 3, 1)
    nib = L(n).poly([(13, 60), (17, 54), (20, 57)], 2)
    cr = L(n)                                                         # the crown: a clear row above it for its outline
    cr.poly([(18, 23), (16, 10), (24, 16), (32, 6), (40, 16), (48, 10), (46, 23)], 0xd)
    cr.line([(19, 13), (20, 19)], 0xf).line([(25, 17), (31, 9)], 0xf).line([(45, 13), (44, 19)], 8).line([(39, 17), (33, 9)], 8)
    cr.rect(18, 21, 46, 26, 0xb)
    cr.line([(18, 21), (46, 21)], 5).rect(20, 23, 44, 24, 0xf)
    for x, y in ((16, 8), (32, 4), (48, 8)):                          # a ball on every point
        cr.ell(x - 3, y - 3, x + 3, y + 3, 1)
        cr.ell(x - 2, y - 2, x + 2, y + 2, 0xf)
        cr.px(0xb, (x + 1, y + 2), (x + 2, y + 1), (x + 1, y + 1))
    cr.poly([(32, 11), (35, 15), (32, 19), (29, 15)], 4)
    cr.px(0xf, (31, 14), (32, 13))
    for x in (25, 32, 39):
        cr.poly([(x, 22), (x + 2, 23), (x + 2, 24), (x, 25), (x - 2, 24), (x - 2, 23)], 4)
    add("ui.emblem", cover, bk, (cr, 0), q, (sh, None), nib, size=n)

    n = 48
    cr = L(n)
    cr.poly([(5, 38), (3, 12), (13, 24), (24, 5), (34, 24), (44, 12), (42, 38)], 0xd)
    cr.rect(5, 33, 42, 42, 0xb)
    cr.line([(5, 33), (42, 33)], 5).line([(5, 34), (42, 34)], 0xf).line([(6, 41), (41, 41)], 7)
    for x, y, r in ((3, 11, 2), (24, 4, 3), (44, 11, 2)):
        cr.ell(x - r, y - r, x + r, y + r, 0xf)
    cr.poly([(24, 14), (28, 21), (24, 28), (20, 21)], 5).px(0xf, (23, 19), (24, 18), (23, 20), (22, 21))
    for x in (10, 17, 31, 38):
        cr.ell(x - 2, 36, x + 2, 39, 5).px(0xf, (x - 1, 37))
    cr.rect(22, 36, 26, 39, 3).px(0xf, (23, 37))
    cr.line([(5, 16), (7, 32)], 0xf).line([(6, 17), (8, 32)], 0xf).line([(15, 24), (23, 9)], 0xf).line([(16, 24), (23, 11)], 0xf)
    cr.line([(42, 17), (40, 32)], 8).line([(33, 24), (26, 11)], 8).line([(32, 25), (25, 12)], 8)
    add("ui.crown", cr, size=n)


def world():
    """what falls from the sky, chimneys, fish and the suits of Blot"""
    brick = ["777777", "a9a9a6", "777775", "9a9a96", "777775", "a9a9a6", "777775", "9a9a96", "777775", "a9a9a6"]
    for name, cap in (("obj.chimney", False), ("snow.chimney", True)):
        c = N().rows(5, 5, brick).rect(4, 3, 11, 4, 0xb).line([(4, 5), (11, 5)], 5).rect(6, 3, 9, 3, 2)
        if cap:
            c.rows(3, 1, [".ffffffff.", "ffffffffff", "f_ffff_fdf".replace("_", "f"), "d.ff..fd.d"])
        ALL.append((f"tile.{name}", stack(16, [(c, 1)])))
    s = N().ell(3, 8, 8, 12, 0xd).ell(6, 4, 12, 9, 0xe).ell(9, 1, 14, 5, 0xf)
    s.px(0xb, (7, 9), (11, 8), (5, 11), (13, 4))
    b = L(16).rect(1, 6, 14, 14, 9).rect(1, 6, 14, 8, 0xb).line([(1, 9), (14, 9)], 3).rect(6, 8, 9, 12, 0xd).px(1, (7, 10), (8, 10), (7, 11), (8, 11))
    b.line([(3, 6), (3, 14)], 5).line([(12, 6), (12, 14)], 5)
    ALL.append(("tile.coffer", stack(16, [b])))
    b = L(16).rect(1, 2, 14, 10, 9).rect(3, 11, 4, 15, 5).rect(11, 11, 12, 15, 5).line([(0, 1), (15, 1)], 5)
    b.rect(3, 4, 6, 8, 0xf).rect(8, 3, 12, 6, 0xf).rect(8, 8, 11, 9, 0xf).px(4, (4, 5), (5, 5), (4, 7), (9, 4), (10, 4), (11, 4), (9, 8))
    ALL.append(("tile.board", stack(16, [b])))
    m = L(16).ell(3, 9, 12, 14, 0xb).px(8, (5, 13), (8, 13), (10, 12)).px(0xf, (5, 10), (6, 10)).line([(9, 5), (9, 9)], 0xf).line([(7, 7), (11, 7)], 0xf).px(0xf, (9, 7))
    ALL.append(("tile.secret", stack(16, [m])))
    ALL.append(("fx.smoke", stack(16, [(s, 9)])))
    r = L(6, 12).line([(4, 0), (1, 11)], 0).line([(5, 0), (2, 11)], 0xf)
    ALL.append(("fx.rain", r))
    r = L(10, 4).rows(0, 0, ["0..0..0..0", ".f.0ff0.f.", "0f......f0", ".00ffff00."])
    ALL.append(("fx.splash", r))
    ALL.append(("fx.snow", L(5, 5).rows(0, 0, [".000.", "0fff0", "0fff0", "0fff0", ".000."])))
    f = N().poly([(1, 8), (4, 5), (8, 4), (11, 6), (14, 3), (14, 12), (11, 9), (8, 11), (4, 10)], 0xb)
    f.line([(4, 9), (8, 10), (11, 8)], 7).line([(4, 6), (8, 5)], 0xf).px(0, (4, 7)).line([(7, 5), (6, 8), (7, 10)], 8).px(5, (13, 6), (13, 9), (12, 7))
    add("icon.fish", f)
    f = N().line([(1, 14), (13, 2)], 6, 2).line([(14, 2), (14, 9)], 3).ell(12, 9, 15, 12, 0xf)
    f.ell(4, 9, 7, 12, 0xc)
    add("icon.rod", f)
    fl = N().ell(4, 5, 11, 12, 0xf).rect(4, 9, 11, 12, 4).line([(7, 1), (7, 5)], 5).line([(8, 1), (8, 5)], 5)
    add("fx.float", fl)
    # the suits
    t = N().poly([(1, 11), (3, 6), (7, 3), (11, 3), (13, 6), (12, 8), (10, 6), (8, 7), (9, 10), (14, 11), (14, 13), (1, 13)], 5)
    t.line([(3, 9), (6, 5), (10, 4)], 0xf).line([(2, 13), (14, 13)], 0xc)
    add("suit.tide", t)
    t = N().poly([(5, 5), (10, 5), (12, 12), (3, 12)], 0xf).rect(5, 2, 10, 4, 4).rect(3, 12, 12, 13, 4)
    t.poly([(8, 7), (10, 10), (8, 11), (6, 10)], 6)
    add("suit.lamp", t)
    t = N().ell(6, 1, 9, 4, 0xe).rect(7, 4, 8, 13, 5).line([(5, 6), (10, 6)], 5, 2)
    t.line([(2, 9), (3, 12), (7, 14)], 5, 2).line([(13, 9), (12, 12), (8, 14)], 5, 2)
    add("suit.anchor", t)
    t = N().poly([(1, 4), (4, 4), (7, 8), (8, 8), (11, 4), (14, 4), (10, 10), (8, 12), (5, 10)], 0xf)
    t.line([(1, 4), (4, 5)], 7).line([(14, 4), (11, 5)], 7).px(4, (8, 11), (9, 10))
    add("suit.gull", t)
    k = L(32)
    k.poly([(6, 12), (4, 3), (10, 8), (16, 1), (22, 8), (28, 3), (26, 12)], 0xd).rect(6, 11, 26, 13, 7)
    k.ell(7, 11, 25, 27, 0xb).rect(7, 14, 25, 18, 0xb).ell(10, 16, 14, 20, 1).ell(18, 16, 22, 20, 1).px(0xf, (11, 17), (19, 17))
    k.poly([(7, 21), (25, 21), (22, 31), (19, 27), (16, 31), (13, 27), (10, 31)], 6)
    k.line([(12, 24), (20, 24)], 1).line([(9, 23), (11, 29)], 9).line([(23, 23), (21, 29)], 4).line([(16, 25), (16, 30)], 9)
    add("suit.king", k, size=32)



def burning():
    """a fire on the ground, as high as a man"""
    s = N().poly([(1, 15), (2, 9), (4, 11), (5, 4), (8, 8), (9, 0), (12, 7), (13, 4), (14, 11), (14, 15)], 0xc)
    s.poly([(4, 15), (5, 10), (7, 12), (9, 5), (11, 11), (12, 15)], 0xf).line([(3, 15), (3, 12)], 8).line([(13, 14), (13, 11)], 8)
    ALL.append(("tile.fire", stack(16, [(s, 0)])))


def tapping():
    """a finger that touches the page"""
    h = N().rect(6, 4, 8, 11, 0xe).rect(4, 9, 12, 14, 0xe).rect(9, 7, 12, 10, 0xe).line([(9, 8), (9, 10)], 9).line([(11, 8), (11, 10)], 9).poly([(2, 9), (4, 9), (5, 12)], 0xe)
    r = L(16).line([(3, 1), (4, 2)], 3).line([(7, 0), (7, 1)], 3).line([(11, 1), (10, 2)], 3)
    add("icon.tap", h, (r, None))


def thieving():
    """the strongbox with its lid up, a pick, and a hand that goes in"""
    b = L(16).rect(2, 1, 13, 6, 9).rect(3, 2, 12, 5, 4).line([(2, 1), (13, 1)], 0xc).line([(4, 2), (4, 5)], 7).line([(11, 2), (11, 5)], 7)
    b.rect(1, 7, 14, 14, 9).rect(2, 7, 13, 9, 1).line([(1, 10), (14, 10)], 0xb).rect(6, 10, 9, 12, 0xd).px(1, (7, 11), (8, 11))
    b.line([(3, 10), (3, 14)], 5).line([(12, 10), (12, 14)], 5)
    ALL.append(("tile.coffer.open", stack(16, [b])))
    p = N().line([(2, 13), (11, 4)], 6, 2).line([(11, 4), (13, 5)], 6, 2).line([(1, 14), (4, 11)], 3, 3).px(0xf, (6, 9), (8, 7), (2, 12))
    add("icon.pick", p)
    # a hammer
    f = N().line([(3, 14), (9, 6)], 9, 2).poly([(5, 3), (8, 0), (14, 5), (11, 9)], 4).line([(6, 3), (8, 1)], 0xc).line([(9, 2), (13, 5)], 8)
    add("icon.force", f)
    h = N().rect(4, 0, 11, 4, 5).line([(4, 3), (11, 3)], 9).rect(5, 5, 10, 10, 0xe)
    h.line([(5, 10), (5, 13)], 0xe).line([(7, 10), (7, 14)], 0xe).line([(9, 10), (9, 14)], 0xe).line([(11, 7), (12, 10)], 0xe)
    h.px(9, (6, 11), (8, 11), (10, 8))
    add("icon.reach", h)


def feelings():
    """what shows in the small bubble over someone's head (Game::emote), and what the law keeps"""
    def E(name, pat, x, y):
        ALL.append(("icon.em." + name, stack(16, [(L(16).rows(x, y, pat), None)])))
    E("alert", ["0000", "0000", "0000", "0000", "0000", ".00.", ".00.", ".00.", "....", ".00.", "0000", ".00."], 6, 2)
    E("question", ["..0000..", ".000000.", "000..000", "00....00", ".....000", "....000.", "...000..", "...00...", "........", "...00...", "..0000..", "...00..."], 4, 2)
    E("heart", [".000...000.", "00000.00000", "0..00000000", "0.000000000", "00000000000", ".000000000.", "..0000000..", "...00000...", "....000....", ".....0....."], 2, 3)
    E("note", ["....00000000", "....00000000", "....00....00", "....00....00", "....00....00", "....00....00", ".00000.00000", "000000000000", "000000000000", ".0000..0000."], 2, 3)
    E("dots", ["00..00..00", "00..00..00"], 3, 8)
    E("anger", ["...00..00...", "...00..00...", ".000....000.", "000......000", "............", "............", "000......000", ".000....000.", "...00..00...", "...00..00..."], 2, 3)
    E("sleep", [".....0000000", ".....0000000", ".........00.", "........00..", ".......00...", "......00....", ".....0000000", "00000.000000", "...0........", "..0.........", ".0..........", "00000......."], 2, 2)
    E("coin", ["...00000...", ".000...000.", ".0..000..0.", "00.0000..00", "0..00.....0", "0..000....0", "0....000..0", "0.....00..0", "00..0000.00", ".0..000..0.", ".000...000.", "...00000..."], 2, 2)
    # the bars of a cell
    b = L(16)
    for x in (0, 3, 6, 9, 12, 15):
        b.line([(x, 0), (x, 15)], 1)
        b.line([(x + 1, 1), (x + 1, 14)], 0xa) if x < 15 else None
    b.rect(0, 2, 15, 3, 2).rect(0, 13, 15, 14, 2)
    ALL.append(("tile.in.cells.bars", stack(16, [b])))
    # a chest with a label on it
    b = L(16).rect(1, 5, 14, 14, 9).rect(1, 5, 14, 7, 0xb).line([(1, 8), (14, 8)], 3).line([(3, 5), (3, 14)], 5).line([(12, 5), (12, 14)], 5)
    b.rect(6, 9, 10, 13, 0xf).line([(7, 10), (9, 10)], 4).line([(7, 12), (8, 12)], 4)
    ALL.append(("tile.evidence", stack(16, [b])))



def crafts():
    """the larder, the metals, and the large pictures of the three crafts"""
    s = N().poly([(4, 4), (11, 4), (13, 9), (13, 14), (2, 14), (2, 9)], 0xe).rect(5, 1, 10, 4, 0xe).line([(4, 4), (11, 4)], 5)
    s.line([(12, 9), (12, 13)], 9).px(9, (6, 2), (9, 2), (4, 8), (10, 6)).rows(5, 8, ["6....6", "66..66", "6.66.6", "6....6"])
    add("icon.flour", s)
    n = N().poly([(1, 9), (14, 9), (12, 14), (3, 14)], 6).line([(2, 10), (13, 10)], 0xb).line([(4, 12), (11, 13)], 9).px(0xb, (3, 12), (12, 12), (6, 14))
    e = N().ell(2, 4, 6, 10, 0xf).ell(9, 4, 13, 10, 0xd).ell(5, 2, 10, 9, 0xf).px(0xb, (9, 7), (8, 8), (12, 8))
    add("icon.eggs", e, n)
    s = N().poly([(1, 7), (9, 4), (14, 6), (14, 11), (6, 14), (1, 12)], 0xe).poly([(1, 7), (9, 4), (14, 6), (6, 9)], 0xf).line([(6, 9), (6, 14)], 9).poly([(7, 9), (14, 6), (14, 11), (7, 14)], 0xb)
    s.line([(9, 8), (9, 12)], 0xf).line([(11, 7), (11, 11)], 0xf)
    add("icon.butter", s)
    lf = N().poly([(7, 5), (3, 1), (6, 1), (8, 4)], 6).poly([(8, 5), (12, 0), (14, 2), (9, 5)], 8).line([(8, 5), (8, 0)], 6, 2)
    s = N().ell(2, 5, 13, 13, 0xf).rows(2, 5, ["...666666...", "..77777777..", ".7777777777.", "............"], only=True).poly([(7, 13), (8, 13), (9, 15), (8, 15)], 0xd).line([(11, 9), (9, 12)], 0xb)
    add("icon.turnip", lf, s)
    s = N().ell(2, 5, 13, 14, 0xc).poly([(6, 6), (9, 6), (9, 1), (7, 0)], 0xc)
    s.line([(5, 6), (4, 10), (6, 13)], 6).line([(8, 4), (8, 13)], 6).line([(10, 6), (11, 10), (10, 13)], 6).px(0xf, (4, 7), (3, 9), (3, 10), (6, 9))
    add("icon.onion", s)
    s = N().rect(6, 8, 9, 14, 0xf).line([(9, 9), (9, 14)], 0xb).poly([(2, 9), (3, 5), (7, 1), (9, 1), (13, 5), (14, 9)], 5).px(0xb, (6, 3), (5, 4), (4, 6), (8, 4)).px(2, (3, 10), (3, 11), (12, 10), (12, 11), (12, 12), (5, 10))
    add("icon.mushroom", s)
    s = N().rect(3, 5, 12, 14, 9).rect(4, 1, 11, 4, 0xf).line([(3, 4), (12, 4)], 5).rect(4, 7, 5, 12, 0xd).rect(7, 8, 11, 12, 0xf).px(6, (8, 9), (10, 9), (9, 10), (8, 11), (10, 11)).px(0xb, (6, 2), (9, 3))
    add("icon.honey", s)
    s = N().poly([(3, 5), (12, 5), (10, 14), (5, 14)], 0xe).poly([(2, 5), (6, 1), (10, 1), (13, 5)], 0xf).line([(3, 5), (12, 5)], 8).line([(9, 6), (8, 13)], 0xb).px(8, (6, 3), (8, 2), (9, 4), (5, 4))
    add("icon.salt", s)
    s = N().poly([(5, 5), (10, 5), (13, 8), (13, 14), (2, 14), (2, 8)], 0xb).rect(5, 2, 10, 4, 0xe).line([(4, 8), (4, 13)], 0xf).line([(11, 8), (11, 13)], 7).line([(2, 11), (13, 11)], 7).line([(5, 4), (10, 4)], 6)
    add("icon.milk", s)
    s = N().ell(2, 4, 8, 13, 9).ell(7, 4, 13, 13, 9).rect(5, 5, 10, 13, 9).px(0xf, (4, 6), (3, 7), (3, 8), (4, 7)).px(5, (12, 10), (11, 12), (10, 13), (12, 9))
    st = N().line([(8, 4), (9, 1)], 4).poly([(9, 3), (13, 1), (12, 4)], 0xc)
    add("icon.apple", s, st)
    s = N().poly([(4, 4), (8, 3), (11, 5), (10, 9), (5, 13), (2, 14), (5, 10)], 6).line([(6, 5), (6, 9)], 0xd).line([(8, 3), (10, 1)], 0xb, 2).line([(4, 4), (9, 4)], 0xb)
    add("icon.pepper", s)
    b = N().ell(1, 6, 7, 10, 0xf).ell(8, 4, 14, 8, 0xd).ell(4, 10, 10, 14, 0xe).ell(10, 10, 14, 13, 0xc).ell(4, 2, 9, 5, 0xe).px(6, (4, 8), (11, 6), (7, 12), (12, 12), (6, 4))
    add("icon.beans", b)
    s = N().rect(1, 7, 14, 14, 0xb).line([(1, 10), (14, 10)], 7).ell(2, 4, 6, 9, 4).ell(6, 3, 10, 8, 5).ell(10, 4, 13, 9, 4).px(0xb, (3, 6), (7, 5), (11, 6)).px(7, (3, 12), (7, 13), (11, 12))
    add("icon.dates", s)
    for name, c, hi, lo in (("ingot", 9, 0xd, 5), ("ingot.dark", 4, 9, 2), ("ingot.pale", 0xe, 0xf, 0xa), ("ingot.star", 7, 0xf, 3)):
        s = N().poly([(1, 10), (4, 6), (14, 6), (11, 10)], hi).rect(1, 10, 11, 13, c).poly([(12, 9), (14, 7), (14, 10), (12, 13)], lo)
        if name == "ingot.dark":
            s.line([(2, 11), (6, 12), (10, 11)], 8)
        if name == "ingot.star":
            s.px(0xf, (5, 11), (4, 12), (6, 12), (5, 13), (9, 11)).line([(8, 1), (8, 5)], 0xf).line([(6, 3), (10, 3)], 0xf)
        add("icon." + name, s)
    s = N().poly([(1, 7), (14, 7), (12, 12), (9, 14), (6, 14), (3, 12)], 8).ell(1, 5, 14, 9, 0xd).px(6, (5, 7), (9, 6), (11, 7)).px(0xf, (7, 7), (4, 6)).line([(4, 11), (6, 13)], 0xc)
    st = N().line([(6, 1), (5, 3)], 0xf).line([(10, 0), (9, 3)], 0xf)
    add("icon.bowl", s, (st, 5))
    s = N().ell(0, 7, 15, 14, 0xf).ell(2, 8, 13, 13, 0xd).ell(4, 5, 11, 11, 7).px(0xc, (6, 6), (7, 6), (6, 7)).px(4, (9, 9), (8, 8), (6, 10))
    st = N().line([(6, 0), (5, 3)], 0xf).line([(10, 0), (9, 3)], 0xf)
    add("icon.plate", s, (st, 5))
    s = N().ell(0, 7, 15, 14, 0xf).ell(2, 8, 13, 13, 0xd).ell(4, 5, 11, 11, 1).px(6, (6, 6), (8, 8), (9, 7))
    add("icon.burnt", s)
    s = N().line([(3, 13), (10, 5)], 6, 2).ell(8, 1, 14, 7, 9).ell(10, 2, 13, 5, 5)
    add("icon.spoon", s)
    s = N().poly([(2, 5), (14, 5), (12, 8), (9, 9), (9, 11), (12, 13), (12, 14), (3, 14), (3, 13), (6, 11), (6, 9), (4, 8)], 6).line([(3, 5), (14, 5)], 0xd).line([(0, 6), (3, 7)], 9).line([(7, 9), (7, 12)], 9)
    add("icon.anvil", s)
    s = N().poly([(3, 6), (12, 6), (11, 14), (4, 14)], 8).ell(3, 4, 12, 7, 0xe).line([(4, 9), (11, 9)], 4).line([(4, 12), (11, 12)], 4).px(0xf, (5, 5), (8, 5))
    s.d.arc((3, 0, 12, 10), 180, 360, fill=0xb)
    add("icon.bucket", s)
    s = N().ell(1, 1, 14, 14, 0xe).ell(3, 3, 12, 12, 0xf).line([(8, 3), (5, 8), (10, 8), (7, 12)], 3).px(5, (3, 7), (12, 7), (8, 2), (8, 13))
    add("icon.rune", s)

    # The pot: 72 x 56, its mouth seen from a little above.
    s = L(72, 56).ell(6, 10, 65, 53, 2).rect(6, 14, 65, 30, 2)
    s.rows(0, 0, [''.join('4' if x < 58 - max(0, y - 26) ** 2 / 26 else '3' for x in range(72)) for y in range(54)], only=True)
    s.rows(0, 0, [''.join('.' if x < 63 - max(0, y - 30) ** 2 / 24 else '2' for x in range(72)) for y in range(54)], only=True)
    s.line([(12, 20), (13, 32), (17, 40)], 7, 3).line([(13, 21), (14, 30)], 0xb)
    s.poly([(2, 18), (6, 14), (6, 24)], 6).poly([(69, 18), (65, 14), (65, 24)], 3)
    s.ell(4, 4, 67, 22, 8).ell(8, 6, 63, 20, 1)
    s.line([(8, 16), (20, 20), (36, 21), (52, 20), (62, 16)], 0xb)
    s.poly([(14, 50), (18, 50), (15, 55), (12, 55)], 5).poly([(53, 50), (57, 50), (59, 55), (56, 55)], 3)
    ALL.append(("craft.pot", stack((72, 56), [(s, 0)])))
    # What is in it.
    for k, (water, food) in enumerate(((0xd, 0xf), (0xc, 0xe), (0xb, 9), (9, 5))):
        s = L(52, 13).ell(0, 0, 51, 12, water)
        for i, (x, y) in enumerate(((8, 4), (17, 7), (25, 3), (31, 8), (40, 5), (13, 8), (36, 2))):
            s.ell(x, y, x + 6 - i % 3, y + 3, food).px(max(food - 4, 0), (x + 4 - i % 3, y + 3), (x + 2, y + 3))
        s.line([(6, 3), (14, 1)], 0xf)
        ALL.append(("craft.brew.%d" % k, stack((52, 13), [(s, None)])))
    # The pan: 88 x 34.
    s = L(88, 34).ell(2, 4, 61, 32, 3).rect(2, 14, 61, 18, 3).ell(2, 1, 61, 25, 7).ell(5, 3, 58, 23, 2)
    s.poly([(58, 11), (84, 5), (87, 8), (60, 17)], 6).line([(62, 12), (83, 6)], 0xb).ell(82, 6, 85, 8, 0)
    s.line([(5, 21), (18, 27), (31, 28), (45, 27)], 9)
    ALL.append(("craft.pan", stack((88, 34), [(s, 0)])))
    for k, (fat, food, edge) in enumerate(((0xc, 0xf, 0xe), (0xb, 0xf, 0xb), (0xa, 0xc, 7), (6, 4, 1))):
        s = L(50, 18).ell(0, 0, 49, 17, fat)
        for x, y in ((5, 5), (17, 2), (30, 3), (12, 9), (26, 9)):
            s.ell(x, y, x + 13, y + 6, edge).ell(x + 1, y, x + 12, y + 4, food)
        ALL.append(("craft.fry.%d" % k, stack((50, 18), [(s, None)])))
    s = L(8, 8).ell(0, 0, 7, 7, 0xf, 3).px(0xf, (1, 1)).px(9, (5, 5), (5, 4), (4, 5))
    ALL.append(("craft.bubble", s))
    s = L(9, 9).line([(4, 1), (4, 7)], 0xf).line([(1, 4), (7, 4)], 0xf).rect(3, 3, 5, 5, 0xf)
    ALL.append(("craft.spit", stack((9, 9), [(s, 0)])))
    # A tongue of fire, and the logs.
    s = L(16, 24).poly([(8, 1), (11, 7), (13, 6), (15, 14), (13, 21), (8, 23), (3, 21), (1, 15), (4, 9), (5, 12)], 0xb)
    s.poly([(8, 7), (10, 12), (12, 12), (12, 19), (8, 22), (4, 19), (4, 14), (6, 15)], 0xf).px(6, (3, 19), (13, 18), (2, 16))
    ALL.append(("craft.flame", stack((16, 24), [(s, 2)])))
    s = L(88, 14)
    for x0, y0, x1, y1, c in ((2, 9, 60, 4, 6), (24, 3, 84, 10, 5), (10, 11, 76, 11, 7)):
        s.line([(x0, y0), (x1, y1)], c, 5).line([(x0 + 4, y0 - 1), (x1 - 4, y1 - 1)], c + 4)
    s.ell(82, 7, 86, 12, 0xc).ell(0, 7, 4, 11, 0xc).ell(74, 9, 78, 13, 0xc).px(5, (84, 9), (2, 9), (76, 11))
    ALL.append(("craft.logs", stack((88, 14), [(s, 0)])))
    # The anvil: 100 x 44.
    s = L(100, 44).poly([(14, 4), (96, 4), (96, 14), (72, 20), (66, 26), (66, 32), (78, 38), (78, 43), (24, 43), (24, 38), (36, 32), (36, 26), (30, 20), (14, 14), (1, 7)], 5)
    s.poly([(14, 2), (96, 2), (96, 5), (14, 5), (4, 5)], 0xd).line([(16, 8), (94, 8)], 7).line([(38, 24), (38, 33), (27, 39)], 9).line([(26, 39), (76, 39)], 8)
    s.poly([(58, 20), (72, 20), (66, 26), (66, 32), (60, 32)], 2).rect(86, 2, 89, 4, 2)
    ALL.append(("craft.anvil", stack((100, 44), [(s, 0)])))



def work():
    """notes, pins, and the lair of a wanted beast"""
    e = N().rect(1, 4, 14, 12, 0xf).line([(1, 4), (7, 9)], 6).line([(14, 4), (8, 9)], 6).line([(1, 12), (5, 8)], 0xb).line([(14, 12), (10, 8)], 0xb).rect(7, 8, 8, 9, 4)
    add("icon.letter", e)
    p = N().ell(4, 2, 11, 9, 6).ell(5, 3, 8, 6, 0xd).line([(8, 10), (9, 14)], 9)
    add("icon.pin", p)
    l = L(16).ell(2, 9, 13, 14, 5).ell(4, 10, 11, 13, 1)
    l.line([(1, 14), (6, 12)], 0xf).line([(10, 12), (14, 14)], 0xf).px(0xf, (0, 13), (1, 15), (15, 13), (14, 15))
    l.ell(6, 5, 10, 9, 0xf).px(1, (7, 7), (9, 7)).px(0xc, (7, 9), (9, 9)).line([(3, 8), (2, 5)], 9).line([(12, 8), (14, 4)], 9).line([(5, 8), (4, 3)], 0xb)
    ALL.append(("tile.lair", stack(16, [l])))


def home():
    """furniture, wallpaper and floors for a house of one's own (src/game/home.rs)"""
    def T1(name, *layers):                                        # something that stands: ringed in black
        ALL.append(("tile.home." + name, stack(16, [l if isinstance(l, tuple) else (l, 1) for l in layers])))

    def box(name, l):                                             # the front of a box: all of the tile it fills
        ALL.append(("tile.home." + name, stack(16, [(l, None)])))

    def bed(name, cloth, pillow=0xf, frame=1):
        b = L(16).rect(1, 0, 14, 15, frame).rect(2, 2, 13, 14, cloth).rect(2, 1, 13, 5, 0xe).rect(4, 2, 11, 4, pillow)
        b.d.rectangle((4, 2, 11, 4), outline=3)
        b.line([(2, 6), (13, 6)], 1)
        box(name, b)
        return b
    b = bed("bed_quilt", 0xe)
    for y in range(7, 14):
        for x in range(2, 14):
            if ((x - 2) // 3 + (y - 7) // 3) % 2 == 0:
                b.px(6 if ((x - 2) // 3) % 2 else 9, (x, y))
    ALL[-1] = ("tile.home.bed_quilt", b)
    b = bed("bed_four", 5)
    b.rect(0, 0, 2, 3, 3).rect(13, 0, 15, 3, 3).rect(0, 12, 2, 15, 3).rect(13, 12, 15, 15, 3).px(0xc, (1, 1), (14, 1), (1, 13), (14, 13))
    b.line([(3, 8), (12, 8)], 0xb).line([(3, 12), (12, 12)], 0xb).px(0xe, (5, 10), (8, 10), (11, 10))
    ALL[-1] = ("tile.home.bed_four", b)
    b = bed("bed_berth", 0xb)
    b.line([(3, 8), (12, 8)], 0xf).line([(3, 10), (12, 10)], 6).line([(3, 12), (12, 12)], 0xf).rect(0, 0, 1, 15, 4).rect(14, 0, 15, 15, 4)
    ALL[-1] = ("tile.home.bed_berth", b)
    b = bed("bed_low", 7)
    b.rows(2, 7, [".f....f....f", "f.f..f.f..f.", ".f....f....f", "............", "cccccccccccc", "4c4c4c4c4c4c", "cccccccccccc"]).rect(4, 2, 7, 4, 0xb).rect(8, 2, 11, 4, 0xf)
    ALL[-1] = ("tile.home.bed_low", b)
    b = bed("bed_fur", 6)
    for x, y in ((3, 8), (6, 7), (9, 9), (12, 8), (4, 11), (8, 12), (11, 11), (5, 13), (13, 13)):
        b.px(0xc, (x, y)).px(3, (x, y + 1))
    ALL[-1] = ("tile.home.bed_fur", b)

    # tables
    s = L(16).ell(1, 3, 14, 9, 0xe).line([(3, 8), (12, 8)], 0xa).rect(7, 10, 8, 13, 6).rect(5, 14, 10, 14, 6).px(0xf, (4, 5), (5, 4), (6, 4))
    T1("table_round", s)
    s = L(16).ell(1, 5, 14, 10, 0xb).ell(3, 6, 12, 8, 0xf).line([(4, 11), (3, 14)], 6).line([(11, 11), (12, 14)], 6).line([(5, 7), (10, 7)], 9)
    pot = L(16).ell(6, 1, 9, 5, 0xe).px(7, (9, 4)).line([(10, 3), (11, 2)], 9)
    T1("table_tea", s, pot)
    s = L(16).rect(1, 5, 14, 8, 0xc).line([(1, 5), (14, 5)], 0xf).rect(1, 9, 4, 14, 8).rect(11, 9, 14, 14, 8).px(0xf, (2, 11), (13, 11)).line([(5, 9), (10, 9)], 6)
    bk = L(16).rect(5, 2, 10, 5, 0xf).line([(7, 2), (7, 5)], 6).px(6, (6, 3), (9, 3), (9, 4)).line([(12, 5), (13, 1)], 0xd)
    T1("desk", s, bk)

    # seats, and from their sides
    s = L(16).rect(4, 1, 11, 7, 9).rect(6, 3, 9, 5, 0xe).rect(4, 8, 11, 10, 0xd).rect(4, 11, 5, 14, 6).rect(10, 11, 11, 14, 6)
    T1("chair", s)
    s = L(16).rect(4, 6, 11, 8, 0xd).rect(4, 9, 11, 11, 9).rect(4, 1, 11, 9, 9).line([(4, 1), (11, 1)], 0xc).rect(4, 10, 5, 14, 6).rect(10, 10, 11, 14, 6).line([(6, 3), (6, 8)], 7).line([(9, 3), (9, 8)], 7)
    T1("chair.u", s)
    s = L(16).rect(10, 1, 11, 14, 8).rect(4, 8, 11, 9, 0xd).rect(4, 10, 5, 14, 6)
    T1("chair.l", s)
    s = L(16).rect(3, 1, 12, 8, 7).rect(1, 6, 3, 13, 9).rect(12, 6, 14, 13, 9).rect(4, 8, 11, 11, 0xd).rect(4, 12, 11, 13, 7).px(0xf, (5, 3), (8, 4), (10, 3), (6, 6), (9, 6)).px(0xc, (1, 6), (2, 6), (12, 6), (13, 6)).rect(2, 14, 3, 14, 4).rect(12, 14, 13, 14, 4)
    T1("armchair", s)
    s = L(16).rect(2, 1, 13, 13, 7).line([(2, 1), (13, 1)], 0xc).line([(5, 3), (5, 11)], 5).line([(10, 3), (10, 11)], 5).rect(3, 14, 4, 14, 4).rect(11, 14, 12, 14, 4)
    T1("armchair.u", s)
    s = L(16).poly([(10, 1), (13, 1), (13, 13), (10, 13)], 7).rect(3, 9, 12, 13, 7).rect(2, 6, 11, 8, 0xb).rect(4, 14, 5, 14, 4).rect(11, 14, 12, 14, 4).px(0xf, (3, 6), (4, 6), (5, 6))
    T1("armchair.l", s)
    s = L(16).ell(2, 8, 13, 14, 0xa).ell(3, 8, 12, 12, 0xd).px(5, (7, 10), (8, 10)).line([(4, 10), (6, 10)], 9).line([(9, 10), (11, 10)], 9).px(5, (1, 11), (14, 11), (0, 12), (15, 12))
    T1("cushion", s)
    s = L(16).ell(1, 8, 14, 14, 8).ell(3, 8, 12, 11, 4).ell(4, 9, 11, 12, 0xe)
    for x in range(2, 14, 2):
        s.px(0xc, (x, 12), (x + 1, 13))
    T1("basket", s)

    # what stands against a wall: 16 wide and high, the front of a box
    def case(c=9):
        return L(16).rect(0, 0, 15, 15, 1).rect(1, 1, 14, 14, c)
    s = case(8).rect(2, 2, 13, 5, 3).rect(2, 7, 13, 9, 3)
    for x in (3, 6, 9, 12):
        s.ell(x - 1, 2, x + 1, 5, 0xf).px(9, (x, 4))
    s.px(0xd, (3, 8), (4, 8), (7, 8), (10, 8), (11, 8)).rect(2, 11, 7, 13, 0xb).rect(8, 11, 13, 13, 0xb).line([(7, 11), (7, 13)], 3).px(1, (5, 12), (10, 12))
    box("dresser", s)
    s = case(6)
    for y0, row in ((2, "f3c9f5cf93fc"), (7, "9cf3fc5f9c3f"), (12, "f5cf3cf9fc95")):
        for y in range(y0, y0 + (4 if y0 < 12 else 3)):
            s.rows(2, y, [row])
        s.line([(1, y0 + 4), (14, y0 + 4)], 1)
    s.px(1, (4, 2), (9, 2), (12, 7), (6, 7)).line([(1, 15), (14, 15)], 1)
    box("bookcase", s)
    s = case(0xb).line([(7, 1), (7, 13)], 1).line([(8, 1), (8, 13)], 1).px(1, (5, 8), (10, 8)).rect(2, 3, 5, 6, 9).rect(10, 3, 13, 6, 9).rect(2, 9, 5, 12, 9).rect(10, 9, 13, 12, 9).line([(1, 1), (14, 1)], 0xf)
    box("wardrobe", s)
    s = case(7)
    for y in (1, 6, 11):
        for x in (1, 6, 11):
            s.rect(x, y, x + 3, y + 3, 0xd).px(1, (x + 1, y + 2), (x + 2, y + 2)).line([(x, y), (x + 3, y)], 0xf)
    box("drawers", s)
    s = case(5).rect(2, 2, 13, 13, 9)
    for x in (4, 8, 11):
        s.line([(x, 2), (x, 10)], 0xf).line([(x + 1, 3), (x + 1, 10)], 6)
    s.line([(3, 10), (13, 10)], 1).line([(4, 11), (4, 13)], 3).line([(8, 11), (8, 13)], 3).line([(11, 11), (11, 13)], 3).line([(2, 5), (13, 5)], 2)
    box("rack", s)
    s = L(16).rect(0, 0, 15, 15, 1).rect(1, 1, 14, 14, 4).rect(1, 1, 14, 2, 8).rect(3, 5, 12, 11, 1).rect(4, 6, 11, 10, 6)
    s.poly([(5, 10), (6, 7), (7, 9), (8, 6), (9, 9), (10, 7), (11, 10)], 0xf).line([(3, 13), (12, 13)], 9).px(0xf, (2, 1), (3, 1), (2, 4), (13, 4)).px(9, (13, 8))
    box("stove", s)

    # lamps
    s = L(16).rect(7, 5, 8, 12, 0xf).px(0xf, (7, 2), (8, 3)).px(6, (7, 4)).ell(4, 12, 11, 14, 0xb).px(0xb, (12, 12), (13, 11))
    T1("candle", s)
    s = L(16).line([(7, 0), (7, 3)], 6).poly([(5, 4), (10, 4), (12, 8), (10, 12), (5, 12), (3, 8)], 0xb).ell(6, 6, 9, 10, 0xf).px(5, (5, 6), (10, 6), (5, 10), (10, 10)).rect(5, 13, 10, 14, 6)
    T1("lamp_brass", s)
    s = L(16).rect(5, 5, 10, 12, 0xf).line([(7, 5), (7, 12)], 7).rect(4, 13, 11, 14, 6).rect(4, 3, 11, 4, 6).line([(6, 2), (6, 1)], 9).line([(9, 2), (9, 1)], 9).line([(6, 0), (9, 0)], 9).px(0xb, (5, 11), (10, 11))
    T1("lamp_ship", s)
    s = L(16).ell(4, 3, 11, 12, 0xd).rect(5, 1, 10, 2, 8).px(0xf, (6, 5), (9, 7), (6, 9), (8, 11), (5, 7)).px(1, (7, 5), (10, 8), (7, 9), (8, 10)).rect(5, 13, 10, 14, 6)
    T1("lamp_fly", s)

    # plants, and other round things
    def pot(c=9):
        return L(16).poly([(4, 9), (11, 9), (10, 14), (5, 14)], c).line([(4, 9), (11, 9)], 0xd)
    f = L(16)
    for pts in ([(7, 9), (4, 5), (1, 6)], [(8, 9), (11, 5), (14, 6)], [(7, 9), (5, 3), (3, 1)], [(8, 9), (10, 3), (12, 1)], [(7, 8), (7, 1)]):
        f.line(pts, 7, 2)
    f.px(0xc, (4, 5), (11, 5), (5, 3), (10, 3), (7, 3), (2, 6), (13, 6))
    T1("fern", f, pot())
    f = L(16).ell(3, 5, 12, 9, 6).ell(3, 1, 7, 4, 0xf).ell(8, 1, 12, 5, 0xf).ell(6, 3, 9, 6, 0xe).px(8, (5, 3), (10, 3), (8, 5)).px(0xb, (4, 7), (8, 8), (11, 7))
    T1("geranium", f, pot(0xb))
    f = L(16).ell(2, 0, 13, 9, 6).line([(7, 9), (7, 11)], 5, 2).px(0xf, (4, 3), (5, 3), (4, 4), (5, 4), (9, 2), (10, 2), (9, 3), (10, 3), (7, 6), (8, 6), (7, 7), (8, 7), (11, 6), (11, 7)).px(9, (6, 1), (3, 6), (7, 4), (12, 4))
    T1("orange", f, L(16).rect(4, 11, 11, 14, 0xc).line([(4, 12), (11, 12)], 6))
    f = L(16).line([(7, 9), (7, 4)], 7, 2).poly([(3, 2), (6, 3), (7, 6), (9, 3), (12, 2), (10, 6), (7, 8), (5, 6)], 0xf).poly([(3, 9), (1, 6), (5, 8)], 6).poly([(12, 9), (14, 6), (10, 8)], 6).px(8, (7, 5), (8, 4))
    T1("lily", f, L(16).rect(4, 9, 11, 14, 7).line([(4, 11), (11, 11)], 4).line([(4, 9), (11, 9)], 0xc))
    s = L(16).ell(1, 6, 14, 14, 0xc).ell(2, 5, 13, 10, 0xe).ell(3, 6, 12, 9, 9).px(0xf, (5, 7), (6, 7), (9, 8), (10, 8)).px(5, (3, 14), (12, 14)).px(0xf, (3, 11), (4, 12))
    st = L(16).line([(5, 4), (6, 2)], 0xf).line([(9, 3), (10, 1)], 0xf)
    T1("bath", s, (st, 5))
    s = L(16).ell(3, 1, 12, 10, 0xd).line([(7, 11), (7, 12)], 6, 2).rect(4, 13, 11, 14, 6).rows(4, 3, ["..77..", ".777..6", "..77.66", "...7..", "66...77"], only=True)
    s.d.arc((1, 0, 14, 12), 20, 170, fill=6)
    T1("globe", s)
    s = L(16).ell(1, 4, 9, 12, 0xe).ell(3, 6, 7, 10, T).line([(5, 4), (5, 12)], 8).line([(1, 8), (9, 8)], 8).line([(9, 9), (14, 9)], 9, 2).line([(12, 9), (12, 3)], 7).ell(11, 1, 14, 4, 0xf).line([(3, 12), (2, 14)], 6).line([(8, 11), (13, 14)], 6)
    T1("wheel", s)
    s = L(16).rect(5, 0, 10, 14, 8).rect(4, 0, 11, 5, 8).ell(5, 1, 10, 5, 0xf).px(1, (7, 2), (7, 3), (8, 3)).rect(6, 7, 9, 12, 3).line([(7, 7), (7, 10)], 0xc).ell(6, 9, 8, 11, 0xf).rect(4, 13, 11, 14, 6)
    T1("clock", s)
    s = L(16).poly([(3, 13), (4, 3), (7, 1), (10, 3), (13, 2), (13, 5), (6, 14)], 8).poly([(5, 11), (6, 4), (8, 3), (11, 5)], 0xf).line([(6, 5), (6, 10)], 5).line([(8, 4), (8, 8)], 5).line([(10, 5), (10, 6)], 5).line([(4, 4), (4, 12)], 0xc).rect(3, 14, 8, 14, 5)
    T1("harp", s)
    s = L(16).ell(6, 0, 9, 4, 0xd).rect(6, 2, 9, 2, 2).poly([(3, 5), (12, 5), (13, 8), (11, 8), (11, 12), (4, 12), (4, 8), (2, 8)], 0xc).line([(7, 5), (7, 11)], 7).line([(4, 9), (11, 9)], 6).px(0xf, (4, 6), (5, 6), (5, 7)).rect(7, 13, 8, 13, 6).rect(5, 14, 10, 14, 6)
    T1("armour", s)
    s = L(16).poly([(3, 6), (11, 6), (12, 3), (13, 1), (15, 3), (14, 6), (12, 9), (4, 9), (2, 8)], 0xd).line([(4, 9), (3, 12)], 8).line([(11, 9), (12, 12)], 8).px(1, (13, 3)).line([(5, 5), (8, 5)], 5, 2).line([(1, 6), (2, 9)], 6)
    s.d.arc((0, 5, 15, 14), 25, 155, fill=6)
    T1("horse", s)

    # chests
    s = L(16).rect(0, 2, 15, 15, 1).rect(1, 3, 14, 6, 0xd).rect(1, 8, 14, 14, 0xb).line([(1, 7), (14, 7)], 1).rect(6, 6, 9, 10, 0xf).px(1, (7, 8), (8, 8), (7, 9)).line([(1, 11), (5, 11)], 9).line([(10, 11), (14, 11)], 9)
    s.d.rectangle((6, 6, 9, 10), outline=2)
    box("chest", s)
    s = L(16).rect(0, 2, 15, 15, 1).rect(1, 3, 14, 6, 8).rect(1, 8, 14, 14, 7).line([(1, 7), (14, 7)], 1)
    for x in (2, 12):
        s.rect(x, 3, x + 1, 14, 0xd).px(1, (x, 5), (x, 10), (x + 1, 13))
    s.rect(6, 6, 9, 10, 0xf).px(1, (7, 8), (8, 8), (7, 9))
    s.d.rectangle((6, 6, 9, 10), outline=2)
    box("chest_oak", s)
    s = L(16).rect(0, 2, 15, 15, 1).rect(1, 3, 14, 6, 4).rect(1, 8, 14, 14, 4).line([(1, 7), (14, 7)], 1).line([(2, 4), (13, 4)], 0xa).ell(5, 8, 10, 13, 0xe).ell(6, 9, 9, 12, 4).line([(7, 7), (7, 13)], 0xe).line([(5, 10), (10, 10)], 0xe).px(0xc, (2, 9), (13, 9), (2, 13), (13, 13))
    box("chest_sea", s)

    # rugs: they lie on the floor
    def rug(name, l):
        ALL.append(("tile.home." + name, l))
    s = L(16).rect(0, 2, 15, 13, 5)
    for y, c in enumerate((0xd, 8, 0xf, 6, 0xb, 0xe, 7, 0xd, 9, 0xf)):
        s.line([(1, 3 + y), (14, 3 + y)], c)
        s.px(5 if y % 2 else 0xb, ((y * 5) % 13 + 1, 3 + y), ((y * 5 + 6) % 13 + 1, 3 + y))
    rug("rug_rag", s)
    s = L(16).rect(0, 1, 15, 14, 3)
    for x in range(1, 15):
        s.line([(x, 2), (x, 13)], (0xf, 0xf, 7, 0xd, 0xd, 4)[x % 6])
    rug("rug_stripe", s)
    s = L(16).rect(0, 0, 15, 15, 2).rect(1, 1, 14, 14, 0xd).rect(2, 2, 13, 13, 5).rect(4, 4, 11, 11, 0xd).poly([(7, 4), (8, 4), (11, 7), (11, 8), (8, 11), (7, 11), (4, 8), (4, 7)], 3).poly([(7, 6), (8, 6), (9, 7), (9, 8), (8, 9), (7, 9), (6, 8), (6, 7)], 0xf)
    s.px(0xf, (3, 3), (12, 3), (3, 12), (12, 12), (7, 3), (8, 3), (7, 12), (8, 12), (3, 7), (3, 8), (12, 7), (12, 8))
    for k in range(1, 15, 2):
        s.px(5, (k, 1), (k + 1, 14), (1, k + 1), (14, k))
    rug("rug_tamar", s)
    s = L(16).poly([(5, 2), (10, 2), (12, 4), (15, 2), (15, 5), (13, 7), (13, 10), (15, 13), (13, 14), (10, 12), (9, 15), (6, 15), (5, 12), (2, 14), (0, 13), (2, 10), (2, 7), (0, 5), (0, 2), (3, 4)], 7)
    s = comp(L(16), s, 2).px(4, (6, 6), (9, 8), (5, 10), (8, 11), (10, 5)).px(0xc, (7, 4), (4, 7), (11, 9), (7, 13), (8, 7)).px(1, (6, 3), (9, 3))
    rug("rug_fur", s)

    # what hangs on a wall
    def hung(name, l, x0, y0, x1, y1):
        f = L(16).rect(x0, y0, x1, y1, 1)
        ALL.append(("tile.home." + name, stack(16, [(f, None), (l, None)])))
    s = L(16).rect(3, 4, 12, 10, 0xe).poly([(3, 10), (3, 8), (6, 6), (9, 8), (12, 7), (12, 10)], 7).ell(9, 4, 11, 6, 0xf).px(3, (6, 6), (6, 5))
    hung("picture_hill", s, 2, 3, 13, 11)
    s = L(16).rect(3, 3, 12, 11, 0xe).rect(3, 9, 12, 11, 7).poly([(4, 8), (11, 8), (10, 10), (5, 10)], 3).poly([(7, 4), (7, 7), (4, 7)], 0xf).poly([(8, 3), (8, 7), (11, 7)], 0xb).line([(7, 3), (7, 8)], 2).px(0xf, (4, 11), (8, 11), (11, 10))
    hung("picture_ship", s, 2, 2, 13, 12)
    s = L(16).rect(5, 3, 10, 11, 0xd).ell(6, 4, 9, 7, 0xf).poly([(5, 11), (6, 8), (9, 8), (10, 11)], 5).px(3, (6, 3), (7, 4), (8, 3), (9, 3), (7, 6)).px(0xb, (6, 3), (8, 4))
    hung("picture_king", s, 4, 2, 11, 12)
    s = L(16).ell(4, 2, 11, 12, 1).ell(5, 3, 10, 11, 0xf).line([(6, 9), (9, 4)], 0xb).line([(7, 10), (10, 6)], 0xd).px(9, (7, 1), (8, 1), (7, 13), (8, 13))
    ALL.append(("tile.home.mirror", s))
    s = L(16).rect(2, 3, 13, 11, 0xf).rows(3, 4, ["..9999....", ".999999..9", ".99999..99", "..999....9", "......99..", "..9...999."]).line([(4, 9), (7, 6)], 2).px(2, (9, 6), (10, 8)).rect(2, 2, 13, 2, 4).rect(2, 12, 13, 12, 4)
    hung("map", s, 1, 1, 14, 13)
    s = L(16).ell(1, 3, 14, 11, 1).ell(2, 4, 13, 10, 8).poly([(3, 7), (6, 5), (9, 5), (11, 7), (13, 5), (13, 9), (11, 8), (9, 9), (6, 9)], 0xf).px(1, (5, 7)).line([(8, 6), (8, 8)], 9)
    ALL.append(("tile.home.fish_board", s))
    s = L(16).poly([(2, 1), (13, 1), (13, 8), (8, 14), (7, 14), (2, 8)], 1).poly([(3, 2), (12, 2), (12, 8), (8, 12), (7, 12), (3, 8)], 9).px(1, (5, 5), (10, 5)).line([(4, 3), (11, 3)], 0xc)
    ALL.append(("tile.home.trophy_board", s))
    s = L(16).line([(2, 2), (12, 12)], 1, 3).line([(13, 2), (3, 12)], 1, 3).line([(2, 2), (12, 12)], 0xf).line([(13, 2), (3, 12)], 0xd).line([(9, 11), (12, 8)], 5, 2).line([(3, 8), (6, 11)], 5, 2)
    ALL.append(("tile.home.swords", s))
    s = L(16).rect(0, 9, 15, 11, 1).rect(1, 10, 14, 10, 0xc).rect(2, 12, 3, 13, 3).rect(12, 12, 13, 13, 3)
    for x, c in ((1, 0xf), (6, 0xa), (11, 0xf)):
        s.rect(x, 4, x + 3, 8, 1).rect(x + 1, 5, x + 2, 8, c).px(1, (x + 4, 5), (x + 4, 7)) if x < 11 else s.rect(x, 4, x + 3, 8, 1).rect(x + 1, 5, x + 2, 8, c)
    ALL.append(("tile.home.cups", s))
    s = L(16).rect(3, 2, 12, 11, 0xf).rows(4, 3, ["...22...", "..2..2..", "..2..2..", "...22...", ".222222.", "...22...", "..2..2.."]).px(6, (3, 11), (5, 11), (8, 11), (11, 11), (7, 10)).px(1, (7, 1))
    s.d.rectangle((2, 1, 13, 12), outline=3)
    ALL.append(("tile.home.drawing", s))
    s = L(16)
    for x0, x1 in ((0, 4), (11, 15)):
        s.rect(x0, 1, x1, 13, 1).rect(x0 + (x0 > 0), 2, x1 - (x0 == 0), 12, 0xd)
    s.line([(0, 0), (15, 0)], 1).line([(0, 1), (15, 1)], 9).line([(1, 2), (1, 12)], 9).line([(13, 2), (13, 12)], 9).px(0xb, (2, 6), (2, 10), (3, 4), (12, 5), (12, 9), (14, 7)).line([(0, 9), (4, 8)], 5).line([(11, 8), (15, 9)], 5)
    ALL.append(("tile.home.curtain", s))

    # paper for the walls: the front of a wall, a beam above and a board below
    def paper(name, l):
        l.rect(0, 0, 15, 1, 2).rect(0, 13, 15, 15, 5).line([(0, 13), (15, 13)], 0xa).line([(0, 15), (15, 15)], 1)
        ALL.append(("tile.home." + name, l))
    paper("paper_lime", L(16).rect(0, 0, 15, 15, 0xf).px(0xd, (3, 5), (11, 9), (6, 11), (13, 4)))
    s = L(16).rect(0, 0, 15, 15, 0xe)
    for x in range(0, 16, 4):
        s.line([(x, 0), (x, 15)], 8).line([(x + 1, 0), (x + 1, 15)], 0xb)
    paper("paper_stripe", s)
    s = L(16).rect(0, 0, 15, 15, 0xd)
    for x, y in ((3, 4), (11, 4), (7, 9), (15, 9), (-1, 9)):
        s.ell(x - 1, y - 1, x + 1, y + 1, 7).px(0xf, (x, y)).px(9, (x + 2, y + 2), (x - 2, y + 2), (x, y + 3))
    paper("paper_rose", s)
    s = L(16).rect(0, 0, 15, 15, 5)
    for x, y in ((2, 3), (10, 3), (6, 8), (14, 8), (-2, 8)):
        s.poly([(x, y), (x + 3, y - 1), (x + 4, y + 2), (x + 1, y + 3)], 0xa).line([(x, y + 3), (x + 3, y)], 0xd)
    paper("paper_leaf", s)
    s = L(16).rect(0, 0, 15, 15, 8).rect(1, 3, 6, 11, 0xa).rect(9, 3, 14, 11, 0xa)
    for x in (1, 9):
        s.d.rectangle((x, 3, x + 5, 11), outline=5)
        s.line([(x + 1, 11), (x + 5, 11)], 0xd).line([(x + 5, 4), (x + 5, 11)], 0xd)
    paper("paper_oak", s)
    s = L(16).rect(0, 0, 15, 15, 0xf)
    for y in range(2, 13, 4):
        s.line([(0, y + 3), (15, y + 3)], 9)
        for x in range(0, 16, 4):
            s.line([(x + 3, y), (x + 3, y + 3)], 9)
            s.px(5, (x + 1, y + 1), (x, y), (x + 2, y + 2)) if (x + y) // 4 % 2 else s.px(5, (x + 1, y), (x, y + 1), (x + 2, y + 1), (x + 1, y + 2))
    paper("paper_tile", s)

    # floors
    s = L(16).rect(0, 0, 15, 15, 0xc)
    for y in (0, 8):
        s.line([(0, y), (15, y)], 7).line([(1, y + 3), (6, y + 3)], 0xb).line([(9, y + 5), (14, y + 5)], 0xe)
    s.line([(5, 0), (5, 7)], 8).line([(12, 8), (12, 15)], 8)
    ALL.append(("tile.home.floor_oak", s))
    s = L(16).rect(0, 0, 15, 15, 0xf).rect(0, 0, 7, 7, 8).rect(8, 8, 15, 15, 8).line([(0, 0), (7, 0)], 0xa).line([(8, 8), (15, 8)], 0xa)
    ALL.append(("tile.home.floor_check", s))
    s = L(16).rect(0, 0, 15, 15, 0xd)
    for x, y, dx, dy in ((1, 2, 6, 1), (9, 1, 5, 3), (3, 7, 7, -2), (11, 8, 4, 2), (1, 12, 5, -1), (8, 13, 6, 1), (6, 10, 4, 1), (12, 5, 3, -1)):
        s.line([(x, y), (x + dx, y + dy)], 9).px(0xf, (x + 1, y - 1), (x + dx, y + dy + 1))
    ALL.append(("tile.home.floor_rush", s))
    s = L(16).rect(0, 0, 15, 15, 0xa)
    for pts in ([(0, 0), (15, 0)], [(0, 7), (15, 7)], [(5, 0), (5, 7)], [(11, 7), (11, 15)], [(2, 7), (2, 15)]):
        s.line(pts, 5)
    s.px(0xd, (2, 2), (8, 3), (13, 4), (5, 10), (7, 12), (13, 10)).px(8, (3, 5), (10, 2), (8, 13), (14, 13))
    ALL.append(("tile.home.floor_slate", s))
    s = L(16).rect(0, 0, 15, 15, 0xe).poly([(7, 1), (8, 1), (14, 7), (14, 8), (8, 14), (7, 14), (1, 8), (1, 7)], 0xb).poly([(7, 4), (8, 4), (11, 7), (11, 8), (8, 11), (7, 11), (4, 8), (4, 7)], 0xf).rect(7, 7, 8, 8, 6)
    s.px(6, (0, 0), (15, 0), (0, 15), (15, 15), (1, 0), (0, 1), (14, 0), (15, 1), (0, 14), (1, 15), (14, 15), (15, 14))
    ALL.append(("tile.home.floor_mosaic", s))

    # post on the mat, a chest for lodgers
    s = L(16).ell(1, 9, 14, 15, 9).rect(4, 9, 12, 14, 0xf).line([(4, 9), (8, 12)], 5).line([(12, 9), (8, 12)], 5).px(3, (8, 12))
    s.d.rectangle((4, 9, 12, 14), outline=1)
    ALL.append(("tile.home_post", s))
    s = L(16).rect(1, 4, 14, 14, 9).rect(1, 4, 14, 7, 0xc).line([(1, 8), (14, 8)], 3).line([(3, 4), (3, 14)], 5).line([(12, 4), (12, 14)], 5).rect(6, 7, 9, 11, 0xe).px(1, (7, 9), (8, 9), (7, 10))
    ALL.append(("tile.home_box", stack(16, [b2 for b2 in [s]])))

    # icons
    s = N().poly([(1, 7), (7, 2), (8, 2), (14, 7)], 6).rect(3, 7, 12, 13, 0xe).rect(6, 9, 9, 13, 5).px(0xf, (4, 8), (11, 8)).px(0xc, (6, 3), (5, 4), (4, 5))
    add("icon.home.key", s)
    s = N().rect(4, 2, 5, 13, 9).rect(4, 8, 11, 9, 0xd).rect(10, 9, 11, 13, 7).rect(4, 2, 5, 3, 0xd)
    add("icon.home.chair", s)
    s = N().line([(2, 13), (8, 7)], 7, 2).poly([(7, 5), (10, 8), (14, 4), (14, 2), (11, 1)], 0xc).px(0xf, (12, 2), (11, 3)).px(5, (13, 4), (12, 5))
    add("icon.home.brush", s)
    s = N().rect(1, 2, 14, 13, 0xd).line([(1, 6), (14, 6)], 6).line([(1, 10), (14, 10)], 6).line([(5, 2), (5, 6)], 6).line([(10, 6), (10, 10)], 6).line([(4, 10), (4, 13)], 6)
    add("icon.home.boards", s)
    s = N()
    s.d.arc((2, 2, 13, 13), 300, 210, fill=0xf, width=2)
    s.poly([(9, 0), (14, 3), (9, 6)], 0xf)
    add("icon.home.turn", s)
    s = N().rect(6, 2, 9, 13, 0xf).rect(2, 6, 13, 9, 0xf).line([(10, 9), (13, 9)], 0xb).line([(6, 13), (9, 13)], 0xb)
    add("icon.home.plus", s)
    s = N().line([(2, 3), (13, 3)], 0xf, 2).line([(2, 7), (10, 7)], 0xd, 2).line([(2, 11), (6, 11)], 0xb, 2)
    add("icon.home.sort", s)



def hearts():
    """a paper lampshade: what people marry with"""
    s = N().poly([(5, 2), (10, 2), (14, 11), (1, 11)], 0xf).line([(4, 5), (11, 5)], 0xb).line([(1, 11), (14, 11)], 7)
    s.line([(4, 8), (6, 8)], 3).line([(9, 8), (11, 8)], 0xc).line([(7, 12), (7, 14)], 6).line([(8, 12), (8, 14)], 6).px(3, (7, 1), (8, 1))
    add("icon.shade", s)


def the_fall():
    """what the scenes of the fall and of the Verso put down (`scene put`)"""
    def thing(name, w, h, *layers):
        square(name, stack((w, h), [(l, 0) for l in layers]))

    def square(name, s):
        """on a square, at its foot, as all that stands is drawn"""
        n = max(s.w, s.h)
        b = L(n, n)
        b.im.paste(s.im, ((n - s.w) // 2, n - s.h))
        ALL.append((name, b))
    # the Stet: a ring on a stroke, and the dots under it that say "let it stand"
    s = L(32, 32)
    s.d.ellipse((7, 1, 24, 18), outline=0xf, width=2)
    s.line([(15, 5), (15, 24)], 0xf, 2).line([(5, 10), (26, 10)], 0xf, 2)
    for x in (3, 9, 15, 21, 27):
        s.rect(x, 28, x + 1, 29, 0xf)
    thing("tile.stet", 32, 32, s)
    # a tear in the air, with a snowy hill of the north in it
    edge = [(11, 0), (14, 4), (13, 8), (18, 12), (16, 16), (20, 20), (16, 24), (15, 31), (11, 27), (8, 24), (9, 20), (4, 16), (8, 12), (6, 7), (10, 5)]
    s = L(24, 32).poly(edge, 7)
    hill = L(24, 32).poly([(3, 23), (11, 17), (21, 22), (21, 32), (3, 32)], 0xf)
    for y in range(32):
        for x in range(24):
            if s.get(x, y) == 7 and (hill.get(x, y) == 0xf or (x * 5 + y * 3) % 11 == 0):
                s.px(0xf, (x, y))
    r = L(24, 32).poly(edge, 0)
    square("tile.tear", stack((24, 32), [(r, 0), (s, None)]))
    # two masks on the ground: a blank one, and one that grins
    f = L(16).ell(3, 5, 12, 14, 0xf).line([(5, 9), (6, 9)], 2).line([(9, 9), (10, 9)], 2).line([(11, 7), (11, 11)], 0xb)
    thing("tile.mask", 16, 16, f)
    g = L(16).ell(3, 5, 12, 14, 0xf).px(0, (5, 8), (6, 8), (9, 8), (10, 8), (4, 10), (5, 11), (6, 12), (7, 12), (8, 12), (9, 12), (10, 11), (11, 10)).rect(8, 5, 9, 6, 0)
    thing("tile.grin", 16, 16, g)
    # the ring of keys, broken: quills on the ground
    s = L(32, 16)
    s.d.arc((9, 3, 22, 14), 200, 80, fill=0xa, width=2)
    for x, y, dx, dy in ((1, 13, 6, -3), (3, 6, 6, 3), (12, 9, 7, -1), (22, 5, 7, 3), (20, 13, 8, -2), (10, 13, 6, 1), (25, 14, 5, -3)):
        s.line([(x, y), (x + dx, y + dy)], 0xf, 2).px(6, (x, y))
    thing("tile.keys", 32, 16, s)
    # the ward bell in its frame, with the rope
    s = L(24, 32).rect(2, 2, 3, 31, 7).rect(20, 2, 21, 31, 7).rect(1, 1, 22, 3, 9)
    b = L(24, 32).poly([(9, 6), (14, 6), (16, 10), (17, 16), (19, 19), (4, 19), (6, 16), (7, 10)], 0xb).line([(9, 8), (8, 15)], 0xf).line([(14, 9), (15, 16)], 6).line([(5, 18), (18, 18)], 6).rect(11, 4, 12, 6, 5).rect(11, 20, 12, 22, 4)
    r = L(24, 32).line([(17, 4), (17, 27)], 0xc)
    thing("tile.bell", 24, 32, s, b, r)
    s = L(16, 32).rect(3, 1, 4, 31, 9).rect(11, 1, 12, 31, 9)
    for y in range(4, 31, 5):
        s.rect(4, y, 11, y + 1, 0xc)
    thing("tile.ladder", 16, 32, s)
    s = L(16, 24).rect(5, 8, 10, 21, 0xf).line([(9, 9), (9, 20)], 0xb).rect(3, 21, 12, 23, 8)
    f = L(16, 24).poly([(7, 0), (10, 4), (8, 7), (7, 7), (5, 4)], 0xf)
    thing("tile.tall_candle", 16, 24, s, f)
    # the three pages of the Hall of Drafts
    def page():
        return L(24, 32).rect(1, 0, 22, 31, 0xf).line([(22, 1), (22, 31)], 0xb).line([(1, 31), (22, 31)], 0xb)
    p = page().poly([(3, 20), (8, 8), (11, 14), (15, 5), (20, 20)], 9).line([(8, 8), (10, 13)], 5).line([(15, 5), (18, 14)], 5)
    p.ell(5, 14, 9, 18, 6).rect(5, 18, 9, 24, 6).rect(13, 15, 16, 24, 6).ell(13, 12, 16, 15, 6).line([(2, 4), (21, 27)], 0, 2)
    p.line([(4, 28), (12, 28)], 7)
    thing("tile.draft1", 24, 32, p)
    p = page()
    for x, y in ((3, 10), (7, 5), (12, 3), (16, 8)):
        p.rect(x, y, x + 3, 24, 9).poly([(x, y), (x + 1, y - 3), (x + 2, y - 3), (x + 3, y)], 5).px(0xf, (x + 1, y + 3), (x + 1, y + 8), (x + 1, y + 13))
    for a, b in (((2, 6), (21, 11)), ((2, 13), (21, 7)), ((2, 17), (21, 14)), ((2, 15), (21, 21)), ((2, 23), (21, 17))):
        p.line([a, b], 0)
    p.line([(4, 28), (12, 28)], 7)
    thing("tile.draft2", 24, 32, p)
    p = page()
    for k, y in enumerate(range(3, 29, 3)):
        p.line([(4, y), (4 + (15, 13, 16, 11, 15, 14, 16, 12, 9)[k], y)], 0xd if k < 2 else 0xa if k == 2 else 3)
    thing("tile.draft3", 24, 32, p)
    # a circle of chalk on the floor
    s = L(24, 16)
    s.d.ellipse((1, 6, 22, 14), outline=0, width=1)
    s.d.ellipse((2, 7, 21, 13), outline=0xf, width=1)
    square("tile.circle", s)
    # Candle Week: a ribbon on every lamp-post, paper feathers in fives over the walls
    s = L(16).poly([(7, 10), (4, 8), (4, 12)], 0xf).poly([(8, 10), (11, 8), (11, 12)], 0xf).line([(7, 11), (5, 14)], 0xf).line([(8, 11), (10, 14)], 0xf)
    ALL.append(("tile.ribbon", stack(16, [(s, 0)])))
    s = L(32, 16)
    for x, c in ((2, 6), (8, 0xa), (14, 0xf), (20, 0xc), (26, 4)):
        s.poly([(x, 3), (x + 3, 3), (x + 4, 7), (x + 1, 12), (x, 7)], c)
    square("tile.pennants", stack((32, 30), [(L(32, 16).line([(0, 1), (8, 3), (23, 3), (31, 1)], 0), None), (s, 0)]))


def props():
    """what is shot, thrown, dropped and stood about in a scene"""
    # an arrow in the ground, and one in the air
    s = N().line([(8, 14), (11, 5)], 0xf, 3).line([(8, 14), (11, 5)], 3).px(6, (9, 13), (8, 14))
    s.poly([(10, 6), (9, 2), (12, 0), (14, 3), (12, 6)], 0xb).line([(11, 5), (12, 1)], 4)
    add("prop.arrow", s)
    s = N().line([(2, 8), (12, 8)], 0xd).poly([(11, 6), (14, 8), (11, 10)], 4).px(9, (1, 6), (2, 7), (3, 6), (4, 7), (1, 10), (2, 9), (3, 10), (4, 9))
    add("prop.arrow.fly", s)
    s = N().poly([(3, 12), (4, 7), (9, 4), (12, 4), (12, 7), (9, 12)], 0xd).line([(4, 12), (11, 5)], 4).line([(7, 9), (7, 6)], 7).line([(7, 9), (10, 9)], 7).px(0xf, (5, 8), (6, 7))
    add("prop.brooch", s)
    s = N().poly([(2, 6), (11, 3), (14, 8), (5, 12)], 0xc).poly([(2, 6), (5, 12), (5, 14), (2, 8)], 6).poly([(5, 12), (14, 8), (14, 10), (5, 14)], 8)
    s.line([(5, 7), (10, 5)], 4).line([(6, 9), (11, 7)], 4)
    add("prop.slab", s)
    s = N().rect(6, 5, 9, 10, 0xf).rect(5, 6, 10, 9, 0xf).px(0xb, (7, 2), (8, 2), (7, 13), (8, 13), (2, 7), (2, 8), (13, 7), (13, 8), (4, 4), (11, 4), (4, 11), (11, 11))
    add("prop.light", s)
    s = N().rect(5, 6, 10, 13, 0xe).rect(6, 4, 9, 5, 9).rect(5, 3, 10, 3, 5).rect(7, 8, 8, 10, 0xf).px(0xa, (5, 6), (10, 6), (5, 13), (10, 13)).line([(5, 12), (10, 12)], 0xa)
    add("prop.jar", s)
    # a great stone with a lump of lead on it
    s = N().poly([(1, 15), (1, 5), (4, 1), (11, 1), (14, 5), (14, 15)], 0xb).line([(1, 14), (14, 14)], 7).line([(13, 5), (13, 14)], 8).line([(3, 5), (5, 3)], 0xe)
    s.d.ellipse((4, 5, 11, 12), fill=5)
    s.line([(7, 6), (7, 11)], 0xd).line([(5, 8), (10, 8)], 0xd)
    add("prop.seal", s)
    # a cart, with crates on it and nothing before it
    s = N().rect(2, 2, 7, 7, 0xb).line([(2, 4), (7, 4)], 6).rect(7, 4, 11, 7, 0xd).line([(9, 4), (9, 7)], 7).rect(1, 8, 12, 9, 7).line([(12, 9), (15, 12)], 5)
    s.d.ellipse((3, 9, 9, 15), fill=0xc, outline=2)
    s.line([(6, 10), (6, 14)], 4).line([(4, 12), (8, 12)], 4)
    add("prop.cart", s)
    # a catapult: the frame, the arm drawn back, the spoon of it
    s = N().rect(1, 11, 14, 12, 8).line([(10, 11), (10, 4)], 7, 2).line([(10, 4), (14, 11)], 9)
    s.line([(12, 3), (3, 8)], 0xd, 2).rect(1, 6, 4, 8, 0xb).px(4, (10, 4), (11, 4))
    for x in (3, 12):
        s.d.ellipse((x - 2, 11, x + 2, 15), fill=0xd, outline=3)
        s.px(3, (x, 13))
    add("prop.catapult", s)


def beasts():
    """portraits of those who are no people, cut from their pictures as foes, and two who sleep"""
    here = os.path.dirname(OUT)
    all_ = {}
    for f in ("mon_a.spr", "mon_b.spr", "mon_c.spr"):
        name = None
        for line in open(os.path.join(here, f)):
            line = line.rstrip("\n")
            if line.startswith("@"):
                name = line.split()[1]
                all_[name] = []
            elif name and line and not line.startswith(";"):
                all_[name].append(line)

    def cut(rows, x0, y0, w, h, bg=None):
        l = N(w)
        for y in range(h):
            for x in range(w):
                c = rows[y0 + y][x0 + x] if y0 + y < len(rows) else "."
                if c != ".":
                    l.px(int(c, 16), (x, y))
                elif bg is not None:
                    l.px(bg, (x, y))
        return l

    for face, mon, x, y in (("troll", "deep_troll", 7, 0), ("golem", "anvil_golem", 6, 0), ("bear", "bear", 8, 0), ("briar", "briar_mother", 7, 0), ("king", "hollow_king", 16, 8),
                            ("wyrm", "forgewyrm", 16, 6), ("stag", "briar_stag", 8, 6), ("dryad", "dryad", 0, 0), ("gardener", "thorn_knight", 0, 0)):
        rows = all_["mon." + mon]
        add("face.beast." + face, cut(rows, x, y, 32, 32, 0xe), size=32)
        # A nod.
        add("face.beast." + face + ".blink", cut(["." * len(rows[0])] + rows, x, y, 32, 32, 0xe), size=32)
    for mon, x0, x1, y0, y1 in (("forgewyrm", 18, 45, 13, 22), ("hollow_king", 20, 44, 19, 30)):
        rows = [list(r) for r in all_["mon." + mon]]
        for y in range(y0, y1):
            for x in range(x0, x1):
                if rows[y][x] in "def" and (mon == "forgewyrm" or any(rows[y][k] in "01" for k in (x - 1, x + 1, x - 2, x + 2))):
                    rows[y][x] = "3" if mon == "forgewyrm" else "1"
        add("mon." + mon + ".asleep", cut(["".join(r) for r in rows], 0, 0, 64, 64), size=64)


def broken():
    """a crown in two halves"""
    s = N().poly([(0, 13), (1, 6), (3, 9), (5, 5), (6, 8), (6, 11), (5, 13)], 0xd)
    s.poly([(9, 13), (10, 10), (9, 7), (12, 9), (15, 6), (15, 13)], 0xd)
    s.line([(0, 13), (5, 13)], 0xb, 2).line([(9, 13), (15, 13)], 0xb, 2).px(0xf, (1, 6), (5, 5), (15, 6), (2, 10), (11, 10)).px(5, (3, 12), (12, 12))
    add("icon.crown.broken", s)


def build():
    broken(); the_fall(); beasts(); props(); burning(); hearts(); home(); work(); tapping(); feelings(); thieving(); crafts(); world(); items(); statuses(); schools(); moons(); ui(); fx(); emblem()
    with open(OUT, "w") as f:
        f.write("; Icons, battle effects and the title emblem. Generated by tools/art/icons.py: edit that, not this.\n\n")
        for name, l in ALL:
            emit(f, name, l)
    print(len(ALL), "sprites")


if __name__ == "__main__":
    build()
