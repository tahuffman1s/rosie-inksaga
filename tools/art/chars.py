#!/usr/bin/env python3
"""Generates data/sprites/chars.spr: every person (and pet) seen on the map.

    python3 tools/art/chars.py
    python3 tools/sheet.py /tmp/chars.png --scale 8 data/sprites/chars.spr

A small parametric builder (`person`) draws flat fills on a 16x16 grid; the
black outline is then grown around the silhouette (`C.outline`). Each character
is a short recipe: builder parameters, then hand-placed pixels.
Shades: '0' black .. 'f' white. In stamps ' ' skips and '.' erases.
"""
import os

N = 16
HEX = "0123456789abcdef"


def dk(c, n=2):
    """Shade c darker by n steps (lighter if n is negative)."""
    return HEX[max(0, min(15, HEX.index(c) - n))]


class C:
    def __init__(s):
        s.g = [[None] * N for _ in range(N)]

    def p(s, x, y, c):
        if 0 <= x < N and 0 <= y < N:
            s.g[y][x] = c

    def r(s, x0, y0, x1, y1, c):
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1):
                s.p(x, y, c)

    def h(s, x0, x1, y, c):
        s.r(x0, y, x1, y, c)

    def v(s, x, y0, y1, c):
        s.r(x, y0, x, y1, c)

    def st(s, x, y, rows):
        for j, row in enumerate(rows):
            for i, ch in enumerate(row):
                if ch == " ":
                    continue
                s.p(x + i, y + j, None if ch == "." else ch)

    def get(s, x, y):
        return s.g[y][x] if 0 <= x < N and 0 <= y < N else None

    def outline(s, c="0"):
        add = []
        for y in range(N):
            for x in range(N):
                if s.g[y][x] is None and any(
                    s.get(x + dx, y + dy) is not None
                    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))
                ):
                    add.append((x, y))
        for x, y in add:
            s.g[y][x] = c
        return s

    def recolor(s, fn):
        for y in range(N):
            for x in range(N):
                if s.g[y][x] is not None:
                    s.g[y][x] = fn(s.g[y][x])

    def text(s):
        return "\n".join("".join(ch or "." for ch in row) for row in s.g)


GEO = {
    #          head x      head y     body x     torso y
    "human": ((4, 11), (2, 7), (4, 11), (8, 11)),
    "tall": ((4, 11), (1, 6), (5, 10), (7, 11)),
    "child": ((4, 11), (5, 10), (5, 10), (11, 12)),
    "dvarrin": ((3, 12), (4, 8), (3, 12), (9, 12)),
}


# What the last person drawn from the front was made of: their other sides are drawn from
# the same recipe (see `turned`).
LAST = {"kw": None, "hats": []}


def person(f="d", **kw):
    if f == "d":
        LAST["kw"], LAST["hats"] = kw, []
    return body(f, **kw)


def body(f="d", build="human", skin="d", hair=("short", "3"), outfit=("tunic", "7", "b"),
           legs="4", shoes="2", cloak=None, beard=None, ears=False, eyes="1", belt="2",
           hy=None, sleeves=None, hands=None):
    """Draws a person, not yet outlined. f: 'd' front, 'u' back, 'l' profile."""
    c = C()
    (hx0, hx1), (hy0, hy1), (bx0, bx1), (by0, by1) = GEO[build]
    if hy:
        hy0, hy1 = hy
    c.geo = (hx0, hx1, hy0, hy1, bx0, bx1, by0, by1)
    kind, main, trim = outfit
    sl = sleeves or main
    hand = hands or skin
    ey = hy0 + 3
    c.ey = ey
    eo = 3 if hx1 - hx0 >= 9 else 2

    # ---- cloak behind (front view: strips beside the arms)
    if cloak and f == "d":
        c.r(bx0 - 2, by0, bx1 + 2, by1 + 1, cloak)
        c.p(bx0 - 2, by0, None)
        c.p(bx1 + 2, by0, None)

    # ---- legs and feet
    if kind in ("tunic", "armour"):
        if f == "l":
            c.r(bx0 + 2, by1 + 1, bx1 - 2, 13, legs)
            c.h(bx0 + 1, bx1 - 2, 14, shoes)
        else:
            m = (bx0 + bx1) // 2
            c.r(bx0 + 1, by1 + 1, m - 1, 13, legs)
            c.r(m + 2, by1 + 1, bx1 - 1, 13, legs)
            c.h(bx0, m - 1, 14, shoes)
            c.h(m + 2, bx1, 14, shoes)
            c.p(m, by1 + 1, dk(legs, 2))
            c.p(m + 1, by1 + 1, dk(legs, 2))

    # ---- torso
    if f == "l":
        tx0, tx1 = bx0 + 1, bx1 - 1
    else:
        tx0, tx1 = bx0, bx1
    if kind in ("tunic", "armour"):
        c.r(tx0, by0, tx1, by1, main)
        c.v(tx1, by0, by1, dk(main, 2))
        if belt:
            c.h(tx0, tx1, by1, belt)
        if kind == "armour":
            c.h(tx0, tx1, by0, dk(main, -3))            # bright shoulders
            if f == "d":
                c.p(tx0 + 1, by0 + 1, dk(main, -3))
                c.v((tx0 + tx1) // 2 + 1, by0 + 1, by1 - 1, dk(main, 3))
        elif f == "d" and trim:
            m = (tx0 + tx1) // 2
            c.p(m, by0, trim)
            c.p(m + 1, by0, trim)
    elif kind == "robe":
        c.r(tx0, by0, tx1, 14, main)
        c.h(tx0 - 1, tx1 + 1, 13, main)
        c.h(tx0 - 1, tx1 + 1, 14, main)
        c.v(tx1, by0, 14, dk(main, 2))
        c.p(tx1 + 1, 13, dk(main, 2))
        c.p(tx1 + 1, 14, dk(main, 2))
        if f == "d" and trim:
            m = (tx0 + tx1) // 2
            c.v(m, by0, 14, trim)
            c.v(m + 1, by0, 14, trim)
        if f == "l" and trim:
            c.v(tx0, by0, 14, trim)
        if trim and f == "u":
            c.h(tx0 - 1, tx1 + 1, 14, trim)
    elif kind == "dress":
        c.r(tx0, by0, tx1, by0 + 2, main)
        c.p(tx0, by0 + 2, None)
        c.p(tx1, by0 + 2, None)
        sk = trim or main
        c.h(tx0, tx1, by0 + 3, sk)
        c.h(tx0 - 1, tx1 + 1, by0 + 4, sk)
        c.r(tx0 - 2, by0 + 5, tx1 + 2, 14, sk)
        for y in range(by0 + 3, 15):
            w = min(2, y - by0 - 3)
            c.p(tx1 + w, y, dk(sk, 2))
        if f == "d":
            c.v(tx0 + 1, by0 + 5, 14, dk(sk, -2))

    # ---- arms
    if f == "l":
        m = (tx0 + tx1) // 2
        c.r(m, by0 + 1, m + 1, by0 + 2, dk(sl, 2) if kind != "armour" else dk(sl, -2))
        c.h(m, m + 1, by0 + 3, hand)
    else:
        for ax in (bx0 - 1, bx1 + 1):
            c.v(ax, by0, by0 + 2, sl)
            c.p(ax, by0 + 3, hand)
        if kind == "armour":
            c.p(bx0 - 1, by0, dk(main, -3))
            c.p(bx1 + 1, by0, dk(main, -1))
        else:
            c.p(bx1 + 1, by0 + 1, dk(sl, 2))
            c.p(bx1 + 1, by0 + 2, dk(sl, 2))

    # ---- cloak over the back
    if cloak and f == "u":
        c.r(bx0 - 1, by0, bx1 + 1, by1 + 1, cloak)
        c.v(bx1 + 1, by0, by1 + 1, dk(cloak, 2))
        c.v((bx0 + bx1) // 2, by0 + 1, by1 + 1, dk(cloak, 2))
    if cloak and f == "l":
        c.r(bx1 - 2, by0, bx1, by1 + 1, cloak)
        c.v(bx1, by0, by1 + 1, dk(cloak, 2))
        c.p(bx1 + 1, by1 + 1, cloak)

    # ---- head
    c.r(hx0, hy0, hx1, hy1, skin)
    for x, y in ((hx0, hy0), (hx1, hy0), (hx0, hy1), (hx1, hy1)):
        c.p(x, y, None)
    if f == "d":
        c.p(hx0 + eo, ey, eyes)
        c.p(hx1 - eo, ey, eyes)
        if ears:
            c.p(hx0 - 1, ey, skin)
            c.p(hx1 + 1, ey, skin)
            c.p(hx0 - 2, ey - 1, skin)
            c.p(hx1 + 2, ey - 1, skin)
    elif f == "l":
        c.p(hx0 + 1, ey, eyes)
        c.p(hx0, ey + 1, skin)          # a little nose
        c.p(hx0 - 1, ey + 1, None)
        if ears:
            c.p(hx0 + 4, ey, dk(skin, 3))
            c.p(hx0 + 5, ey - 1, skin)
            c.p(hx0 + 6, ey - 2, skin)
    elif f == "u" and ears:
        c.p(hx0 - 1, ey, skin)
        c.p(hx1 + 1, ey, skin)
        c.p(hx0 - 2, ey - 1, skin)
        c.p(hx1 + 2, ey - 1, skin)

    # ---- hair
    style, hs = hair
    if style not in ("bald", "none"):
        if f == "d":
            if style == "balding":
                c.v(hx0, hy0 + 1, hy0 + 3, hs)
                c.v(hx1, hy0 + 1, hy0 + 3, hs)
            else:
                c.h(hx0 + 1, hx1 - 1, hy0, hs)
                c.h(hx0, hx1, hy0 + 1, hs)
                c.p(hx0, hy0 + 2, hs)
                c.p(hx1, hy0 + 2, hs)
                c.p(hx0 + 1, hy0, dk(hs, -3))            # shine, top left
                c.p(hx0 + 2, hy0, dk(hs, -3))
        elif f == "u":
            c.r(hx0, hy0, hx1, hy1 - 1, hs)
            c.p(hx0, hy0, None)
            c.p(hx1, hy0, None)
            c.p(hx0 + 1, hy0, dk(hs, -3))
            c.p(hx0 + 2, hy0, dk(hs, -3))
            if style == "balding":
                c.r(hx0 + 1, hy0, hx1 - 1, hy0 + 2, skin)
        else:
            if style == "balding":
                c.r(hx0 + 4, hy0 + 1, hx1, hy0 + 3, hs)
            else:
                c.h(hx0 + 1, hx1 - 1, hy0, hs)
                c.h(hx0, hx1, hy0 + 1, hs)
                c.r(hx0 + 3, hy0 + 2, hx1, hy0 + 3, hs)
                c.r(hx0 + 5, hy0 + 4, hx1, hy1 - 1, hs)
                c.p(hx0 + 1, hy0, dk(hs, -3))
                c.p(hx0 + 2, hy0, dk(hs, -3))
        if style == "tousled":
            if f == "d":
                c.p(hx0 + 1, hy0 - 1, hs)
                c.p(hx0 + 4, hy0 - 1, hs)
                c.p(hx1 - 1, hy0 - 1, hs)
                c.p(hx0 + 1, hy0 + 2, hs)
                c.p(hx0 + 4, hy0 + 2, hs)
                c.p(hx0 - 1, hy0 + 2, hs)
                c.p(hx1 + 1, hy0 + 1, hs)
            else:
                c.p(hx0 + 2, hy0 - 1, hs)
                c.p(hx0 + 5, hy0 - 1, hs)
                c.p(hx1 + 1, hy0 + 2, hs)
                if f == "u":
                    c.p(hx0 - 1, hy0 + 2, hs)
                    c.p(hx0 + 2, hy1, hs)
                    c.p(hx0 + 5, hy1, hs)
                else:
                    c.p(hx0 + 1, hy0 + 2, hs)
        if style == "bob":
            if f == "d":
                c.h(hx0, hx1, hy0 + 2, hs)
                c.v(hx0, hy0 + 2, hy1, hs)
                c.v(hx1, hy0 + 2, hy1, hs)
                c.p(hx0 - 1, hy1 - 1, hs)
                c.p(hx1 + 1, hy1 - 1, hs)
                c.p(hx0 - 1, hy1, hs)
                c.p(hx1 + 1, hy1, hs)
            elif f == "u":
                c.r(hx0, hy0 + 1, hx1, hy1, hs)
                c.v(hx0 - 1, hy1 - 1, hy1, hs)
                c.v(hx1 + 1, hy1 - 1, hy1, hs)
            else:
                c.h(hx0, hx0 + 2, hy0 + 2, hs)
                c.r(hx0 + 3, hy0 + 2, hx1, hy1, hs)
                c.v(hx1 + 1, hy1 - 1, hy1, hs)
        if style in ("long", "ponytail"):
            if f == "d" and style == "long":
                c.v(hx0, hy0 + 2, by0 + 2, hs)
                c.v(hx1, hy0 + 2, by0 + 2, hs)
                c.v(hx0 - 1, hy1 - 1, by0 + 1, hs)
                c.v(hx1 + 1, hy1 - 1, by0 + 1, hs)
            elif f == "u":
                if style == "long":
                    c.r(hx0, hy0 + 1, hx1, by0 + 2, hs)
                    c.v(hx0 + 2, hy0 + 3, by0 + 2, dk(hs, -2))
                    c.v(hx1 - 2, hy0 + 3, by0 + 2, dk(hs, 2))
                else:
                    c.r(hx0 + 3, hy1, hx1 - 3, by0 + 2, hs)
            elif f == "l":
                if style == "long":
                    c.r(hx0 + 3, hy0 + 2, hx1, hy1, hs)
                    c.r(hx1 - 2, hy1, hx1 + 1, by0 + 2, hs)
                else:
                    c.r(hx1, hy0 + 3, hx1 + 1, by0 + 1, hs)
        if style == "bun":
            c.r(hx0 + 3, hy0 - 1, hx1 - 3, hy0 - 1, hs)
            if f == "d":
                c.p(hx0, hy0 + 3, hs)
                c.p(hx1, hy0 + 3, hs)
        if style == "braids":
            if f == "d":
                for x in (hx0 - 1, hx1 + 1):
                    c.v(x, hy0 + 2, by0 + 1, hs)
                    c.p(x, by0 + 2, dk(hs, -6))
            elif f == "u":
                for x in (hx0 + 1, hx1 - 1):
                    c.v(x, hy1, by0 + 2, hs)
                    c.p(x, by0 + 3, dk(hs, -6))
            else:
                c.v(hx0 + 3, hy0 + 2, by0 + 1, hs)
                c.p(hx0 + 3, by0 + 2, dk(hs, -6))
                c.v(hx1, hy1, by0 + 2, hs)
        if style == "spiky":
            for x in range(hx0 + 1, hx1, 2):
                c.p(x, hy0 - 1, hs)

    # ---- beard
    if beard:
        bs, bc = beard
        if f == "d":
            c.h(hx0 + 1, hx1 - 1, hy1, bc)
            c.p(hx0, hy1 - 1, bc)
            c.p(hx1, hy1 - 1, bc)
            c.p(hx0 + 1, hy1 - 1, bc)
            c.p(hx1 - 1, hy1 - 1, bc)
            if bs in ("long", "huge"):
                c.h(hx0 + 1, hx1 - 1, hy1 + 1, bc)
                c.h(hx0 + 2, hx1 - 2, hy1 + 2, bc)
            if bs == "huge":
                c.h(hx0, hx1, hy1, bc)
                c.h(hx0, hx1, hy1 + 1, bc)
                c.h(hx0 + 1, hx1 - 1, hy1 + 2, bc)
                c.h(hx0 + 2, hx1 - 2, hy1 + 3, bc)
                c.h(hx0 + 3, hx1 - 3, hy1 + 4, bc)
        elif f == "l":
            c.r(hx0, hy1 - 1, hx0 + 3, hy1, bc)
            c.p(hx0, hy1 - 1, skin)
            if bs in ("long", "huge"):
                c.r(hx0, hy1 + 1, hx0 + 2, hy1 + 2, bc)
            if bs == "huge":
                c.r(hx0, hy1 + 1, hx0 + 3, hy1 + 3, bc)
    return c


# ------------------------------------------------------------------ hats

def hat(c, f, kind, a="5", b="c"):
    if f == "d":
        LAST["hats"].append((kind, a, b))
    hx0, hx1, hy0, hy1 = c.geo[:4]
    if kind == "cap":                       # soft cap with a small peak
        c.h(hx0 + 1, hx1 - 1, hy0 - 1, a)
        c.h(hx0, hx1, hy0, a)
        c.h(hx0, hx1, hy0 + 1, a)
        c.p(hx0 + 1, hy0 - 1, dk(a, -3))
        if f == "d":
            c.h(hx0 + 1, hx1 - 1, hy0 + 1, dk(a, 3))
        elif f == "l":
            c.h(hx0 - 1, hx0 + 2, hy0 + 1, dk(a, 3))
    elif kind == "hood":
        c.r(hx0, hy0 - 1, hx1, hy1, a)
        c.p(hx0, hy0 - 1, None)
        c.p(hx1, hy0 - 1, None)
        c.v(hx0 - 1, hy0 + 1, hy1, a)
        c.v(hx1 + 1, hy0 + 1, hy1, dk(a, 2))
        c.p(hx0 + 1, hy0 - 1, dk(a, -3))
        c.p(hx0 + 2, hy0 - 1, dk(a, -3))
        if f == "d":
            c.r(hx0 + 1, hy0 + 2, hx1 - 1, hy1, b)      # b: face
            c.h(hx0 + 1, hx1 - 1, hy0 + 1, dk(a, 3))
        elif f == "l":
            c.r(hx0, hy0 + 2, hx0 + 2, hy1, b)
            c.v(hx0 + 3, hy0 + 1, hy1, dk(a, 3))
    elif kind == "helm":                    # open-faced helm
        c.r(hx0, hy0 - 1, hx1, hy0 + 1, a)
        c.p(hx0, hy0 - 1, None)
        c.p(hx1, hy0 - 1, None)
        c.h(hx0 + 1, hx0 + 3, hy0 - 1, dk(a, -3))
        c.v(hx1, hy0, hy0 + 1, dk(a, 3))
        if f == "d":
            c.v(hx0, hy0 + 2, hy1 - 1, a)
            c.v(hx1, hy0 + 2, hy1 - 1, dk(a, 3))
            c.h(hx0, hx1, hy0 + 1, dk(a, 3))
            m = (hx0 + hx1) // 2
            c.p(m, hy0 + 2, a)
            c.p(m + 1, hy0 + 2, a)
        elif f == "u":
            c.r(hx0, hy0, hx1, hy1 - 1, a)
            c.v(hx1, hy0, hy1 - 1, dk(a, 3))
        else:
            c.r(hx0 + 3, hy0 + 2, hx1, hy1 - 1, a)
            c.h(hx0, hx1, hy0 + 1, dk(a, 3))
    elif kind == "fullhelm":                # closed helm with a slit
        c.r(hx0, hy0 - 1, hx1, hy1, a)
        for x, y in ((hx0, hy0 - 1), (hx1, hy0 - 1), (hx0, hy1), (hx1, hy1)):
            c.p(x, y, None)
        c.h(hx0 + 1, hx0 + 3, hy0 - 1, dk(a, -4))
        c.p(hx0, hy0, dk(a, -4))
        c.v(hx1, hy0, hy1 - 1, dk(a, 2))
        if f == "d":
            c.h(hx0 + 1, hx1 - 1, c.ey, "0")
            c.p(hx0 + 2, c.ey, b)
            c.p(hx1 - 2, c.ey, b)
            m = (hx0 + hx1) // 2
            c.v(m, c.ey + 1, hy1, dk(a, 3))
        elif f == "l":
            c.h(hx0, hx0 + 3, c.ey, "0")
            c.p(hx0 + 1, c.ey, b)
    elif kind == "crown":
        c.h(hx0 + 1, hx1 - 1, hy0, a)
        for x in range(hx0 + 1, hx1, 2):
            c.p(x, hy0 - 1, a)
        c.p(hx1 - 1, hy0 - 1, a)
    elif kind == "circlet":
        c.h(hx0, hx1, hy0 + 1, a)
        if f == "d":
            m = (hx0 + hx1) // 2
            c.p(m, hy0 + 1, b)
            c.p(m + 1, hy0 + 1, b)
    elif kind == "wide":                    # wide-brimmed hat
        c.r(hx0 + 1, hy0 - 2, hx1 - 1, hy0, a)
        c.p(hx0 + 1, hy0 - 2, None)
        c.p(hx1 - 1, hy0 - 2, None)
        c.h(hx0 - 2, hx1 + 2, hy0 + 1, a)
        c.h(hx0 + 1, hx1 - 1, hy0, b)       # band
        c.p(hx0 + 2, hy0 - 2, dk(a, -3))
    elif kind == "straw":
        c.h(hx0 + 2, hx1 - 2, hy0 - 1, a)
        c.h(hx0 + 1, hx1 - 1, hy0, a)
        c.h(hx0 - 2, hx1 + 2, hy0 + 1, a)
        c.h(hx0 + 1, hx1 - 1, hy0, b)
        c.h(hx0 + 2, hx1 - 2, hy0 - 1, a)
    elif kind == "point":                   # wizard's hat
        m = (hx0 + hx1) // 2
        c.h(m, m + 1, hy0 - 3, a)
        c.h(m - 1, m + 2, hy0 - 2, a)
        c.h(m - 2, m + 3, hy0 - 1, a)
        c.h(hx0, hx1, hy0, a)
        c.h(hx0 - 2, hx1 + 2, hy0 + 1, a)
        c.h(hx0 + 1, hx1 - 1, hy0, b)
    elif kind == "turban":
        c.r(hx0, hy0 - 1, hx1, hy0 + 1, a)
        c.p(hx0, hy0 - 1, None)
        c.p(hx1, hy0 - 1, None)
        c.p(hx0 - 1, hy0, a)
        c.p(hx1 + 1, hy0, a)
        c.p(hx0 - 1, hy0 + 1, a)
        c.p(hx1 + 1, hy0 + 1, dk(a, 3))
        c.h(hx0 + 2, hx1, hy0, dk(a, 3))
        c.h(hx0, hx1 - 3, hy0 + 1, dk(a, 3))
        if f == "d":
            m = (hx0 + hx1) // 2
            c.p(m, hy0 - 1, b)
            c.p(m + 1, hy0 - 1, b)
    elif kind == "bandana":
        c.h(hx0 + 1, hx1 - 1, hy0, a)
        c.h(hx0, hx1, hy0 + 1, a)
        c.p(hx0 + 2, hy0, b)
        c.p(hx1 - 2, hy0, b)
        c.p(hx0 + 4, hy0 + 1, b)
        c.p(hx1 + 1, hy0 + 2, a)
        c.p(hx1 + 1, hy0 + 3, a)
    elif kind == "veil":                    # headscarf
        c.r(hx0, hy0 - 1, hx1, hy0 + 1, a)
        c.p(hx0, hy0 - 1, None)
        c.p(hx1, hy0 - 1, None)
        c.v(hx0, hy0 + 2, hy1, a)
        c.v(hx1, hy0 + 2, hy1, dk(a, 2))
        c.v(hx0 - 1, hy0 + 2, hy1 + 2, a)
        c.v(hx1 + 1, hy0 + 2, hy1 + 2, dk(a, 2))
        c.p(hx0 + 1, hy0 - 1, dk(a, -2))
    elif kind == "leaves":
        for i, x in enumerate(range(hx0, hx1 + 1)):
            c.p(x, hy0 + 1, a if i % 2 == 0 else b)
            if i % 2 == 0:
                c.p(x, hy0, a)
        c.p(hx0 - 1, hy0, a)
        c.p(hx1 + 1, hy0, a)
        c.p(hx0 + 2, hy0 - 1, a)
        c.p(hx1 - 2, hy0 - 1, a)


def eyes(c, x0, x1, y, shade="1"):
    c.p(x0, y, shade)
    c.p(x1, y, shade)


# ------------------------------------------------------------------ non-humans

def murkin(f="d", skin="8", belly="d", vest=None, fat=False, spots=None):
    """Small round frog-folk: eyes on top, a mouth as wide as the head."""
    c = C()
    c.geo = (3, 12, 6, 11, 5, 10, 12, 13)
    w = 1 if fat else 0
    if f in ("d", "u"):
        c.r(3, 5, 5, 6, skin)               # eye bumps
        c.r(10, 5, 12, 6, skin)
        c.r(3, 7, 12, 10, skin)
        c.h(4, 11, 11, skin)
        c.p(3, 7, None)
        c.p(12, 7, None)
        c.r(5 - w, 11, 10 + w, 13, skin)    # body
        c.h(3, 5, 14, skin)                 # flipper feet
        c.h(10, 12, 14, skin)
        c.p(4 - w, 12, skin)                # arms
        c.p(11 + w, 12, skin)
        c.p(12, 9, dk(skin, 2))
        c.p(12, 10, dk(skin, 2))
        if f == "d":
            c.r(3, 5, 5, 6, "f")
            c.r(10, 5, 12, 6, "f")
            c.p(4, 6, "0")
            c.p(11, 6, "0")
            c.h(4, 11, 10, belly)           # pale lower jaw
            c.h(5, 10, 11, belly)
            c.h(4, 11, 9, "1")              # the grin
            c.p(3, 8, "1")
            c.p(12, 8, "1")
            c.p(6, 7, dk(skin, 3))          # nostrils
            c.p(9, 7, dk(skin, 3))
            c.r(6 - w, 12, 9 + w, 13, belly)
        else:
            c.p(5, 8, dk(skin, 3))
            c.p(9, 9, dk(skin, 3))
            c.p(7, 11, dk(skin, 3))
        if vest:
            c.r(5 - w, 12, 10 + w, 13, vest)
            if f == "d":
                c.r(7, 12, 8, 13, belly)
        if spots and f == "d":
            c.p(7, 8, spots)
    else:
        c.r(4, 5, 6, 6, skin)               # one eye bump
        c.r(2, 7, 10, 10, skin)
        c.h(3, 9, 11, skin)
        c.p(10, 7, None)
        c.r(5, 11, 10, 13, skin)
        c.p(11, 12, skin)
        c.p(11, 13, skin)
        c.h(3, 6, 14, skin)
        c.h(8, 11, 14, skin)
        c.r(4, 5, 5, 6, "f")
        c.p(4, 6, "0")
        c.h(2, 8, 10, belly)
        c.h(3, 8, 11, belly)
        c.h(2, 8, 9, "1")
        c.p(9, 8, "1")
        c.p(2, 7, dk(skin, 3))
        c.r(5, 12, 7, 13, belly)
        if vest:
            c.r(6, 12, 10, 13, vest)
            c.p(11, 12, vest)
        c.p(7, 12, skin)                    # arm
        c.p(6, 13, skin)
    return c


def serrak(skin="6", belly="c"):
    """Lean lizard-folk: long snout, head crest, tail."""
    c = person(build="tall", skin=skin, hair=("none", "0"), outfit=("robe", "e", None),
               sleeves="e", hands=skin)
    c.r(2, 0, 13, 6, None)
    head = [
        "   SS   ",
        "  SSSS  ",
        " SSSSSS ",
        "SfSSSSfS",
        "SSSSSSSS",
        " SBBBBS ",
        "  B22B  ",
    ]
    c.st(4, 0, [r.replace("S", skin).replace("B", belly) for r in head])
    c.p(7, 0, dk(skin, -4))                  # crest
    c.p(7, 1, dk(skin, -4))
    c.p(8, 2, dk(skin, -4))
    c.h(5, 10, 7, "4")                       # collar
    c.h(5, 10, 10, "4")                      # sash
    c.p(6, 11, "4"); c.p(6, 12, "4")
    c.v(10, 8, 14, "b")
    for x, y in ((12, 14), (13, 14), (14, 13), (14, 12), (13, 11)):   # tail
        c.p(x, y, skin)
    return c


def merrow(skin="b", fin="5"):
    c = person(build="human", skin=skin, hair=("none", "0"), outfit=("dress", "7", "7"),
               sleeves=skin, hands=skin)
    c.h(6, 9, 1, fin); c.h(7, 8, 0, fin)     # crest fin
    c.p(7, 1, "d")
    c.p(6, 2, "8"); c.p(9, 3, "8")           # scales on the brow
    for x, s in ((3, 1), (12, -1)):          # ear fins
        c.v(x, 3, 5, fin)
        c.v(x - s, 2, 4, fin)
        c.p(x - s, 3, "d")
        c.p(x - 2 * s, 2, fin)
    c.r(1, 11, 14, 14, None)                 # scaled tail ending in a fluke
    c.r(4, 11, 11, 12, "7")
    c.r(5, 13, 10, 13, "7")
    c.h(3, 12, 14, fin)
    c.p(7, 14, None); c.p(8, 14, None)
    c.p(3, 13, fin); c.p(12, 13, fin)
    for x, y in ((5, 11), (7, 12), (9, 11), (6, 13), (10, 12)):
        c.p(x, y, "d")
    c.h(5, 10, 8, "f")                       # shell necklace
    c.p(7, 7, "5"); c.p(8, 7, "5")           # small mouth
    return c


# ------------------------------------------------------------------ registry

OUT = []
# These have their other sides drawn by hand.
TURNED = {f"char.{n}" for n in ("wren", "corwin", "saffi", "elowen", "brakka", "nib", "mari", "isolde", "serrak", "merrow", "glub", "murkin_a", "murkin_b")}


def turned(name, c, post, line):
    """The side and the back of a person whose front `c` is about to be added: the recipe
    drawn that way round, and of what was placed by hand only what belongs there: things
    on the head, bands right round the body, and what is held (which changes sides)."""
    def bare(f):
        n = body(f, **LAST["kw"])
        for h in LAST["hats"]:
            hat(n, f if f != "d" else "D", *h)
        return n
    front = bare("d")
    hy0 = c.geo[2]
    by0 = c.geo[6]
    for f in "ul":
        n = bare(f)
        for y in range(N):
            diff = [x for x in range(N) if c.g[y][x] != front.g[y][x]]
            band = len([x for x in diff if 3 <= x <= 12]) >= 7 and y >= by0
            for x in diff:
                held = x <= 2 or x >= 13
                if y <= hy0 + 1 or band:
                    if f == "l" and band and not 5 <= x <= 10:
                        continue
                    if c.g[y][x] is not None or y < hy0:
                        n.p(x, y, c.g[y][x])
                elif held and c.g[y][x] is not None:
                    n.p(15 - x, y, c.g[y][x])
        n.outline(line)
        if post:
            t = C()
            post(t)
            for y in range(N):
                for x in range(N):
                    if t.g[y][x] is not None and (x <= 3 or x >= 12):
                        n.p(15 - x, y, t.g[y][x])
        if name in ("char.faded.d", "char.tom.d"):
            post(n)
        if name == "char.oblivar.d" and f == "u":
            n.recolor(lambda v: "1" if v == "f" else v)   # the blank is his face only
        OUT.append((name[:-1] + f, n))


def add(name, c, post=None, line="0"):
    if name.endswith(".d") and LAST["kw"] is not None and hasattr(c, "geo") and name[:-2] not in TURNED:
        turned(name, c, post, line)
    LAST["kw"] = None
    c.outline(line)
    if post:
        post(c)
    OUT.append((name, c))
    return c


def pole(c, x, y0, y1, shade="1"):
    c.v(x, y0, y1, shade)


# ================================================================== THE PARTY

def wren(f):
    c = person(f=f, skin="e", hair=("tousled", "5"), outfit=("tunic", "c", "f"),
               legs="6", shoes="2", belt="4")
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    # short cloak: a dark cape over the shoulders with a pale clasp
    if f == "d":
        c.h(bx0 - 1, bx1 + 1, by0, "3")
        c.v(bx0 - 1, by0, by0 + 2, "3")
        c.v(bx1 + 1, by0, by0 + 2, "3")
        c.p(bx0, by0 + 1, "3")
        c.p(bx1, by0 + 1, "3")
        c.p(7, by0, "f")
        c.p(8, by0, "f")
        # satchel strap and bag
        c.p(9, 9, "4"); c.p(10, 10, "4")
        c.r(10, 11, 11, 12, "8")
        # lamp on its pole, in the right hand (viewer's left)
        c.r(1, 1, 2, 3, "f")
        c.p(1, 2, "c")
    elif f == "u":
        c.r(bx0 - 1, by0, bx1 + 1, by0 + 2, "3")
        c.h(bx0, bx1, by0 + 3, "3")
        c.v(bx1 + 1, by0, by0 + 2, "2")
        c.v(7, by0 + 1, by0 + 3, "2")
        c.h(bx0, bx1, by0, "5")
        c.r(13, 1, 14, 3, "f")
        c.p(13, 2, "c")
    else:
        c.r(bx0 + 3, by0, bx1, by0 + 2, "3")
        c.r(bx0 + 5, by0 + 3, bx1, by0 + 3, "3")
        c.h(bx0 + 1, bx0 + 2, by0, "3")
        c.p(bx0 + 1, by0, "f")
        c.r(1, 1, 2, 3, "f")
        c.p(1, 2, "c")
        c.r(7, 9, 8, 10, "c")                # arm reaching forward
        c.h(5, 6, 10, "e")

    def post(c):
        if f == "d":
            c.v(2, 5, 14, "1")
            c.p(3, 11, "e")                  # hand on the pole
            c.p(1, 0, "0"); c.p(2, 0, "0")
        elif f == "u":
            c.v(13, 5, 14, "1")
        else:
            c.v(2, 5, 14, "1")
            c.p(3, 10, "e")
    return c, post


def corwin(f):
    c = person(f=f, skin="e", hair=("short", "7"), beard=("short", "7"),
               outfit=("armour", "a", "c"), legs="7", shoes="3", belt="4")
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    shield = ["ffff", "f55f", "f5ff", "f55f", " ff "]
    if f == "d":
        c.p(6, 10, "5")                      # a dent
        c.st(10, 8, shield)                  # shield on his left arm (viewer's right)
        c.p(14, 9, "f"); c.p(14, 10, "f")
        c.p(3, 12, "4")                      # sword hilt at the hip
    elif f == "u":
        c.st(1, 8, ["ff", "f5", "f5", "f5", " f"])   # shield edge
        c.v(12, 8, 12, "5")                  # scabbard across his back
        c.p(11, 7, "f")
        c.h(5, 8, 2, "e")                    # thinning on top
    else:
        # profile: the body stays in view; the shield hangs on his back, seen edge-on,
        # and the sword hilt juts forward at the hip
        c.st(9, 8, ["fff", "f5f", "f5f", "f5f", "ff "])
        c.p(8, 8, "3")                       # shield strap over the shoulder
        c.p(4, 11, "4"); c.p(3, 11, "f")     # hilt and pommel
    return c, None


def saffi(f):
    c = person(f=f, skin="d", hair=("bob", "1"), outfit=("robe", "6", "a"),
               sleeves="6", belt=None)
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    if f == "d":
        c.h(3, 12, 14, "d")                  # hem band
        c.h(6, 9, 4, "d")                    # parted fringe
        c.h(4, 11, 8, "3")                   # collar
        c.r(5, 10, 10, 12, "f")              # open book held in both hands
        c.v(7, 10, 12, "2"); c.v(8, 10, 12, "f")
        c.p(5, 11, "9"); c.p(6, 11, "9"); c.p(9, 11, "9"); c.p(10, 11, "9")
        c.p(4, 11, "d"); c.p(11, 11, "d")
        c.p(3, 11, "6"); c.p(12, 11, "4")
        c.p(5, 2, "6"); c.p(6, 2, "6")
    elif f == "u":
        c.h(4, 11, 10, "3")
        c.h(3, 12, 14, "d")
    else:
        c.h(5, 10, 11, "3")
        c.h(4, 11, 14, "d")
        c.r(7, 9, 8, 10, "4")
        c.st(3, 8, [
            "ffff",
            "f9ff",
            "ffff",
        ])
        c.p(7, 10, "d")
    return c, None


def elowen(f):
    c = person(f=f, build="tall", skin="e", hair=("long", "8"), ears=True,
               outfit=("tunic", "5", "9"), legs="9", shoes="3", belt="2")
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    if f == "d":
        for x in (3, 12):                    # hair falls only to the shoulders
            c.v(x, 5, 8, None)
        c.v(4, 8, 9, "f")                    # bandaged forearm (her right)
        c.v(11, 7, 9, "5")
        c.p(11, 8, "e") if False else None
        c.v(3, 5, 6, "8"); c.v(12, 5, 6, "8")
        c.p(6, 7, "c")                       # quiver strap
        c.p(7, 8, "c"); c.p(8, 9, "c"); c.p(9, 10, "c")
        c.p(5, 12, "5"); c.p(10, 12, "5")    # tunic skirt
    elif f == "u":
        c.r(8, 6, 9, 11, "3")                # quiver over the hair
        c.p(8, 5, "f"); c.p(9, 5, "f")
        c.v(4, 8, 9, "f")
    else:
        c.r(7, 8, 8, 10, "5")                # arm held forward to the bow
        c.h(6, 7, 9, "f")                    # bandaged forearm
        c.p(5, 9, "e")
        c.r(10, 8, 11, 11, "3")              # quiver on her back
        c.p(10, 7, "f"); c.p(11, 7, "f")

    def post(c):
        if f == "d":                         # bow in her left hand (viewer's right)
            for x, y in ((13, 3), (14, 4), (14, 5), (14, 6), (14, 7), (14, 8), (14, 9),
                         (14, 10), (14, 11), (14, 12), (13, 13)):
                c.p(x, y, "1")
            c.p(12, 10, "e"); c.p(13, 10, "0")
        elif f == "u":
            for x, y in ((2, 3), (1, 4), (1, 5), (1, 6), (1, 7), (1, 8), (1, 9), (1, 10),
                         (1, 11), (1, 12), (2, 13)):
                c.p(x, y, "1")
            c.p(3, 10, "e"); c.p(2, 10, "0")
        else:                                # bow held out in front: a clear D
            for x, y in ((3, 6), (2, 6), (1, 7), (0, 8), (0, 9), (0, 10), (0, 11),
                         (1, 12), (2, 13), (3, 13)):
                c.p(x, y, "1")
            for y in range(7, 13):           # the string
                c.p(3, y, "5")
            c.p(4, 9, "0"); c.p(3, 9, "e")
    return c, post


def brakka(f):
    c = person(f=f, build="dvarrin", skin="e", hair=("braids", "5"),
               outfit=("armour", "a", "c"), legs="6", shoes="2", belt="3")
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    # Counter-argument: a square iron head with bright striking faces, set
    # square on a pale wooden haft (so it reads as a hammer, not a flag)
    maul = ["  b  ", "c999c", "94443", "42222"]
    if f == "d":
        c.h(3, 12, 5, "5")                   # brow band with a stud
        c.p(7, 5, "f"); c.p(8, 5, "f")
        for x in (4, 11):                    # thick braids down the front, tagged
            c.v(x, 8, 11, "5")
            c.p(x, 9, "2")
            c.p(x, 11, "f")
        c.v(2, 6, 8, "5"); c.v(13, 6, 8, "5")
        c.p(2, 9, None); c.p(13, 9, None)
        c.p(2, 10, None); c.p(13, 10, None); c.p(2, 11, None); c.p(13, 11, None)
        c.v(2, 9, 11, "a"); c.p(2, 12, "e")  # arms
        c.v(13, 9, 11, "8"); c.p(13, 9, "e")
        c.h(6, 9, 8, "3")                    # the grin
        c.p(6, 8, "e"); c.p(9, 8, "e"); c.p(5, 7, "e")
        c.h(7, 8, 8, "f"); c.p(6, 8, "3"); c.p(9, 8, "3")
        c.st(10, 0, maul)                    # Counter-argument, held high
    elif f == "u":
        c.st(1, 0, maul)
        c.h(3, 12, 5, "3")
    else:
        c.h(3, 11, 5, "5")
        c.st(8, 0, maul)

    def post(c):
        hx = {"d": 12, "u": 3, "l": 10}[f]
        y1 = 10 if f == "l" else 9
        c.v(hx, 4, y1, "b")
        for y in range(4, y1 + 1):
            c.p(hx - 1, y, "0"); c.p(hx + 1, y, "0")
        c.p(hx, y1, "e")                     # her fist on the haft
        c.p(hx, y1 + 1, "0")
    return c, post


def nib(f):
    c = murkin(f=f, skin="8", belly="e", vest="3")
    if f == "d":
        c.st(6, 2, [                         # a little hat between his eyes
            " ff ",
            " 55 ",
            " 55 ",
            "5555",
            "5555",
        ][1:])
        c.h(6, 9, 6, "5")
        c.h(6, 9, 5, "c")                    # hat band
        c.p(10, 3, "f")                      # feather
        c.p(11, 2, "f")
        c.p(7, 12, "e"); c.p(8, 12, "e"); c.p(7, 13, "e"); c.p(8, 13, "e")
        c.p(5, 12, "f"); c.p(10, 12, "f")    # vest buttons
    elif f == "u":
        c.st(6, 3, ["5555", "5555", "5555"])
        c.h(6, 9, 6, "5")
        c.h(6, 9, 5, "c")
        c.p(10, 3, "f"); c.p(11, 2, "f")
        c.r(6, 12, 9, 13, "5")               # loot sack
        c.p(7, 12, "c")
    else:
        c.st(5, 2, ["555 ", "5555", "5555"])
        c.h(4, 9, 5, "5")
        c.h(5, 8, 4, "c")
        c.p(9, 2, "f"); c.p(10, 1, "f")
        c.r(3, 5, 4, 6, "f"); c.p(3, 6, "0")
        c.p(2, 6, "8"); c.p(2, 5, "8")
    return c, None


def mari(f):
    c = person(f=f, skin="f", hair=("long", "a"), outfit=("dress", "e", "d"),
               sleeves="e", eyes="3", hands="f")
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    hat(c, f, "circlet", "6", "f")
    if f == "d":
        c.p(3, 8, "c"); c.p(12, 8, "c")      # puffed archaic sleeves
        c.p(2, 9, "e"); c.p(13, 9, "e")
        c.h(5, 10, 10, "7")                  # girdle
        c.v(7, 11, 14, "f"); c.v(8, 11, 14, "f")   # front panel
        c.v(6, 11, 14, "9"); c.v(9, 11, 14, "9")
        c.p(7, 12, "7"); c.p(8, 13, "7")     # written characters on it
        c.h(6, 9, 8, "f")                    # square collar
        c.p(5, 8, "9"); c.p(10, 8, "9")
    elif f == "u":
        c.h(5, 10, 10, "7")
        c.v(7, 11, 14, "9")
    else:
        c.h(5, 10, 10, "7")
    # fading away at the hem
    for x in ((3, 6, 10, 13) if f != "l" else (4, 7, 11)):
        c.p(x, 14, None)
    for x in ((2, 5, 9, 12) if f != "l" else (3, 8, 12)):
        if c.get(x, 14):
            c.p(x, 14, "b")
    return c, None


def isolde(f):
    c = person(f=f, build="tall", skin="3", hair=("none", "0"), hy=(2, 7),
               outfit=("armour", "4", "8"), legs="3", shoes="1", belt="1", hands="2")
    hx0, hx1, hy0, hy1, bx0, bx1, by0, by1 = c.geo
    c.r(4, 0, 11, 7, None)
    c.geo = (5, 10, 3, 7, bx0, bx1, by0, by1)
    c.ey = 5
    # closed helm
    c.r(5, 2, 10, 7, "4")
    c.p(5, 2, None); c.p(10, 2, None)
    c.h(6, 7, 2, "9"); c.p(5, 3, "9")
    c.v(10, 3, 7, "2")
    # broad pauldrons and a dark cape
    c.h(3, 12, 8, "8")
    c.p(3, 8, "c"); c.p(4, 8, "c")
    c.p(3, 9, "4"); c.p(12, 9, "3")
    if f == "d":
        c.h(6, 9, 5, "0")
        c.p(6, 5, "f"); c.p(9, 5, "f")       # cold eyes in the slit
        c.v(7, 6, 7, "2"); c.v(8, 6, 7, "2")
        c.r(7, 0, 8, 1, "c")                 # crest
        c.v(2, 9, 13, "2"); c.v(13, 9, 13, "2")   # cape edges
        c.p(6, 9, "8")
        c.v(7, 9, 10, "2"); c.v(8, 9, 10, "2")
    elif f == "u":
        c.r(7, 0, 8, 1, "c")
        c.r(3, 9, 12, 13, "2")               # cape
        c.v(5, 10, 13, "4"); c.v(9, 10, 13, "1")
        c.h(3, 12, 8, "8"); c.p(3, 8, "c"); c.p(4, 8, "c")
    else:
        c.h(5, 8, 5, "0")
        c.p(6, 5, "f")
        c.r(7, 0, 9, 1, "c")
        c.r(9, 9, 11, 13, "2")
        c.p(12, 13, "2"); c.p(12, 12, "2")
        c.h(5, 10, 8, "8"); c.p(5, 8, "c"); c.p(6, 8, "c")

    def post(c):
        # the crest is struck through with a black bar
        if f == "l":
            c.h(5, 10, 0, "e"); c.p(5, 0, "f")   # a long comb, front to back
            c.p(4, 0, "0"); c.p(11, 0, "0")
            c.h(5, 11, 1, "0")
            c.p(11, 2, "e"); c.p(12, 2, "0"); c.p(11, 3, "0")
            c.v(3, 6, 14, "1")               # greatsword held point down
            c.p(3, 5, "9"); c.h(2, 4, 9, "9")
        else:
            c.h(6, 9, 0, "e"); c.p(6, 0, "f")    # a broad pale comb
            c.p(5, 0, "0"); c.p(10, 0, "0")
            c.h(5, 10, 1, "0")
            if f == "d":
                c.v(14, 3, 11, "b")          # greatsword, upright
                c.p(14, 2, "f")
                c.h(13, 15, 11, "0"); c.p(14, 12, "5"); c.p(14, 13, "0")
                c.v(13, 2, 10, "0"); c.v(15, 2, 10, "0"); c.p(14, 1, "0")
                c.p(13, 11, "9"); c.p(15, 11, "9")
            else:
                c.v(1, 3, 11, "b")
                c.v(0, 2, 10, "0"); c.v(2, 2, 10, "0"); c.p(1, 1, "0"); c.p(1, 2, "f")
                c.h(0, 2, 11, "9"); c.p(1, 12, "5"); c.p(1, 13, "0")
    return c, post


for ident, fn in (("wren", wren), ("corwin", corwin), ("saffi", saffi), ("elowen", elowen),
                  ("brakka", brakka), ("nib", nib), ("mari", mari), ("isolde", isolde)):
    for f in "dul":
        c, post = fn(f)
        add(f"char.{ident}.{f}", c, post, line="1" if ident == "mari" else "0")


# ================================================================== NAMED PEOPLE

def staff(c, x, y0, top=None, shade="1"):
    c.v(x, y0, 14, shade)
    if top:
        c.p(x, y0, top)


# osric: kind lamplighter, cap, moustache, lamp pole
c = person(skin="d", hair=("short", "8"), outfit=("tunic", "9", "e"), legs="5", belt="3")
hat(c, "d", "cap", "5")
c.h(6, 9, 6, "9")                            # moustache
c.p(5, 6, "9"); c.p(10, 6, "9")
c.r(4, 10, 11, 12, "c")                      # apron
c.p(4, 10, None) if False else None
c.r(13, 1, 14, 3, "f"); c.p(14, 2, "c")
add("char.osric.d", c, lambda c: (c.v(13, 5, 14, "1"), c.p(12, 11, "d")))

# hesper: elder archmagister, tall collar, staff
c = person(skin="e", hair=("bun", "e"), outfit=("robe", "4", "c"), sleeves="4")
c.v(3, 5, 8, "c"); c.v(12, 5, 8, "c")        # tall collar wings
c.p(3, 4, "c"); c.p(12, 4, "c")
c.p(4, 7, "c"); c.p(11, 7, "c")
c.p(7, 9, "f"); c.p(8, 9, "f")               # order's lamp badge
c.h(3, 12, 14, "c")
c.p(5, 6, "b"); c.p(10, 6, "b")              # tired lines
c.r(13, 0, 14, 1, "f")
add("char.hesper.d", c, lambda c: (c.v(14, 3, 14, "1"), c.p(13, 3, "0"), c.p(13, 11, "e")))

# rosalind: princess in a practical riding dress, circlet
c = person(skin="e", hair=("ponytail", "6"), outfit=("tunic", "5", "e"), legs="9", shoes="2",
           belt="2")
hat(c, "d", "circlet", "f", "a")
c.p(12, 5, "6"); c.p(13, 6, "6"); c.p(13, 7, "6"); c.p(12, 4, "6")   # ponytail over shoulder
c.r(4, 12, 6, 13, "5"); c.r(9, 12, 11, 13, "5")   # split riding skirt
c.p(7, 12, "9"); c.p(8, 12, "9")
c.v(7, 9, 10, "e"); c.p(8, 9, "e")           # jacket front
c.p(3, 11, "3"); c.p(12, 11, "3")            # gloves
add("char.rosalind.d", c)

# aldric: frail king, candle crown, wrapped in a blanket
c = person(skin="e", hair=("long", "e"), beard=("long", "f"), outfit=("robe", "a", None),
           sleeves="a")
c.h(4, 11, 2, "9")                           # crown band
for x in (4, 7, 9, 11):                      # candles
    c.p(x, 1, "f")
c.p(4, 0, None)
c.r(3, 9, 12, 14, "a")                       # blanket
c.r(2, 10, 13, 14, "a")
for y in (10, 12, 14):
    c.h(2, 13, y, "6")
c.v(13, 10, 14, "6")
c.p(5, 5, "7"); c.p(10, 5, "7")
c.p(6, 5, "e"); c.p(9, 5, "e"); c.p(6, 5, "3"); c.p(9, 5, "3")
add("char.aldric.d", c, lambda c: [c.p(x, 0, "f") for x in (4, 7, 9, 11)])

# pryce: smooth chancellor, fur collar, chain of office
c = person(skin="e", hair=("short", "2"), outfit=("robe", "3", None), sleeves="3")
c.p(5, 4, "2"); c.p(4, 4, "2")               # slick parting
c.h(3, 12, 8, "f"); c.h(4, 11, 9, "f")       # fur collar
c.p(5, 9, "9"); c.p(8, 8, "9"); c.p(10, 9, "9"); c.p(3, 8, "c")
c.h(6, 9, 10, "c"); c.p(7, 11, "f"); c.p(8, 11, "f")   # chain and seal
c.h(6, 9, 7, "e"); c.h(7, 8, 7, "8")         # thin smile
c.h(3, 12, 14, "8")
add("char.pryce.d", c)

# vael: tall spare man in a grey scholar's coat
c = person(build="tall", skin="e", hair=("short", "9"), outfit=("robe", "7", None),
           sleeves="7")
c.p(6, 3, "e"); c.p(7, 3, "e")               # high forehead
c.v(7, 8, 14, "3"); c.v(8, 8, 14, "a")       # coat opening
c.p(6, 7, "f"); c.p(9, 7, "f"); c.p(7, 7, "f"); c.p(8, 7, "f")   # white collar
c.p(4, 9, "3")                               # the name written on his forearm
c.h(6, 9, 6, "e")
c.p(6, 10, "c"); c.p(6, 12, "c")             # buttons
add("char.vael.d", c)

# dele: jester in black-and-white motley, half mask
c = person(skin="f", hair=("none", "0"), outfit=("tunic", "f", None), legs="1", shoes="f",
           belt=None, sleeves="1", eyes="0")
c.r(8, 8, 11, 11, "1")                       # motley: halves swap down the body
c.v(3, 8, 10, "1"); c.v(12, 8, 10, "f"); c.p(3, 11, "f"); c.p(12, 11, "1")
c.r(5, 12, 6, 13, "1"); c.r(9, 12, 10, 13, "f")
c.h(4, 6, 14, "f"); c.h(9, 11, 14, "1")
c.p(7, 12, None); c.p(8, 12, None)
c.p(5, 8, "9"); c.p(7, 8, "9"); c.p(9, 8, "9"); c.p(11, 8, "9")    # ruff
c.r(8, 4, 11, 7, "2"); c.p(11, 7, None)      # mask: half white, half black
c.p(9, 5, "f")
c.p(6, 7, "0"); c.p(7, 7, "0"); c.p(8, 7, "f"); c.p(9, 7, "f"); c.p(5, 6, "0"); c.p(10, 6, "f")
c.h(5, 7, 2, "1"); c.h(4, 7, 3, "1")         # two-horned cap
c.h(8, 10, 2, "f"); c.h(8, 11, 3, "f")
c.p(3, 2, "1"); c.p(2, 1, "1"); c.p(12, 2, "f"); c.p(13, 1, "f")
c.p(1, 1, "a"); c.p(14, 1, "a")              # bells
add("char.dele.d", c)

# lacuna: stout smiling witch in a shawl, with her jars
c = person(skin="e", hair=("bun", "b"), outfit=("dress", "5", "5"), sleeves="8")
c.r(3, 8, 12, 10, "8")                       # shawl
c.p(3, 8, None); c.p(12, 8, None)
c.v(2, 9, 10, "8"); c.v(13, 9, 10, "6")
for x in (4, 6, 9, 11):
    c.p(x, 11, "8")                          # fringe
c.p(5, 9, "c"); c.p(10, 9, "c"); c.p(4, 10, "c"); c.p(11, 10, "c")
c.p(7, 7, "4"); c.p(8, 7, "4"); c.p(6, 6, "4"); c.p(9, 6, "4")     # wide smile
c.p(5, 6, "b"); c.p(10, 6, "b")              # rosy cheeks
c.r(6, 10, 9, 13, "f")                       # a big jar hugged in front
c.h(6, 9, 10, "2"); c.p(7, 12, "9"); c.p(8, 11, "9"); c.p(8, 13, "c")
c.p(5, 11, "e"); c.p(10, 11, "e")            # hands
c.r(1, 12, 2, 13, "f"); c.h(1, 2, 12, "2")   # jars at her belt
c.r(13, 12, 14, 13, "f"); c.h(13, 14, 12, "2")
add("char.lacuna.d", c)

# sallow: thin priest in white robes, censer
c = person(build="tall", skin="d", hair=("bald", "0"), outfit=("robe", "f", None), sleeves="f")
c.p(4, 13, None); c.p(4, 14, None); c.p(11, 13, None); c.p(11, 14, None)   # straight, thin
c.v(10, 7, 14, "c")
c.v(6, 7, 12, "8"); c.v(9, 7, 12, "8")       # grey stole
c.p(6, 5, "a"); c.p(9, 5, "a")               # hollow eyes
c.p(7, 6, "8"); c.p(8, 6, "8")               # a small soft smile
c.h(5, 10, 14, "c")
c.r(12, 12, 13, 13, "7"); c.p(12, 12, "c")   # censer
add("char.sallow.d", c, lambda c: (c.p(12, 11, "0"), c.p(11, 10, "d"), c.p(13, 10, "c"),
                                   c.p(14, 9, "c"), c.p(13, 8, "c"), c.p(14, 7, "c")))

# aelin: ancient Sylvar reeve, leaf crown, long white hair
c = person(build="tall", skin="d", hair=("long", "f"), ears=True,
           outfit=("robe", "7", "c"), sleeves="7")
hat(c, "d", "leaves", "5", "9")
c.h(4, 11, 14, "5")
c.p(4, 10, "c"); c.p(11, 10, "c")
c.p(5, 5, "a"); c.p(10, 5, "a")              # age lines
c.p(4, 9, "5")
add("char.aelin.d", c, lambda c: staff(c, 13, 3, "9"))

# dorrin: old Dvarrin graver, huge beard hung with tags
c = person(build="dvarrin", skin="d", hair=("balding", "f"), beard=("huge", "f"),
           outfit=("tunic", "5", None), legs="4", belt="2")
c.h(5, 10, 6, "f"); c.p(5, 6, "d"); c.p(10, 6, "d")      # brows... kept light
c.h(4, 6, 6, "f"); c.h(9, 11, 6, "f")
c.p(7, 8, "d"); c.p(8, 8, "d")               # nose
for x, y in ((5, 10), (8, 11), (10, 10), (6, 12), (9, 12)):
    c.p(x, y, "6")                           # beard tags
c.p(7, 10, "c"); c.p(4, 9, "c"); c.p(11, 9, "c")
c.r(13, 9, 14, 10, "a")                      # graver's hammer
add("char.dorrin.d", c, lambda c: (c.v(13, 11, 13, "5"),))

# nasrin: imperious Calligarch, tall headdress
c = person(skin="9", hair=("long", "1"), outfit=("robe", "e", "5"), sleeves="e")
c.r(5, 0, 10, 2, "e"); c.h(4, 11, 3, "e")    # tall headdress
c.p(5, 0, None); c.p(10, 0, None)
c.h(4, 11, 3, "5"); c.p(7, 1, "5"); c.p(8, 1, "5"); c.p(7, 2, "5"); c.p(8, 2, "5")
c.v(10, 1, 2, "b")
c.h(4, 11, 8, "5"); c.p(3, 8, "e")           # broad collar
c.p(5, 9, "5"); c.p(10, 9, "5")
c.h(3, 12, 14, "5")
c.r(13, 1, 13, 2, "f")
add("char.nasrin.d", c, lambda c: (c.v(13, 4, 14, "1"), c.p(12, 11, "9")))

# marisol: pirate admiral, great hat, long coat, cutlass
c = person(skin="b", hair=("long", "3"), outfit=("robe", "4", None), sleeves="4")
hat(c, "d", "wide", "2", "c")
c.r(4, 1, 11, 2, "2"); c.h(5, 10, 0, "2")    # the great hat, taller
c.h(1, 14, 3, "2"); c.h(2, 13, 2, "2")
c.h(5, 10, 2, "c")
c.p(12, 0, "f"); c.p(13, 0, "f"); c.p(12, 1, "f")     # plume
c.v(7, 8, 14, "c"); c.v(8, 8, 14, "c")       # shirt under the open coat
c.h(6, 9, 11, "9")                           # sash
c.p(5, 9, "f"); c.p(10, 9, "f"); c.p(5, 12, "f"); c.p(10, 12, "f")   # gold buttons
c.h(6, 9, 7, "b"); c.p(7, 7, "5"); c.p(8, 7, "5"); c.p(9, 6, "5")    # cheerful grin
c.r(6, 14, 6, 14, "1"); c.p(9, 14, "1")
add("char.marisol.d", c, lambda c: (c.p(13, 12, "c"), c.p(14, 11, "c"), c.p(14, 10, "c"),
                                    c.p(13, 13, "1")))

# ferrun: blind old monk, hood, staff
c = person(skin="d", hair=("none", "0"), beard=("long", "f"), outfit=("robe", "6", None),
           sleeves="6", eyes="d")
hat(c, "d", "hood", "6", "d")
c.h(5, 10, 5, "9"); c.p(7, 5, "5"); c.p(8, 5, "5") if False else None    # cloth over the eyes
c.p(6, 5, "4"); c.p(9, 5, "4")
c.h(5, 10, 7, "f"); c.h(6, 9, 8, "f"); c.h(7, 8, 9, "f")
c.p(5, 6, "f"); c.p(10, 6, "f")
c.h(4, 11, 11, "3")                          # rope belt
c.p(6, 12, "3")
add("char.ferrun.d", c, lambda c: (staff(c, 13, 2, "1"), c.p(12, 11, "d")))

# glub: fat Murkin mayor with a chain of office
c = murkin(skin="7", belly="e", fat=True)
c.r(3, 11, 12, 13, "7"); c.r(5, 11, 10, 13, "e")         # a very round belly
c.p(2, 12, "7"); c.p(13, 12, "7")
c.h(4, 11, 11, "e")
for x, y in ((4, 11), (5, 12), (6, 13), (9, 13), (10, 12), (11, 11)):
    c.p(x, y, "3")                                       # chain
c.r(7, 13, 8, 14, "3"); c.p(7, 13, "c")                  # medal
c.r(6, 1, 9, 3, "2"); c.h(5, 10, 4, "2")                 # top hat
c.h(6, 9, 3, "c"); c.p(6, 1, "6")
add("char.glub.d", c)

# oblivar: robed shade whose face is a blank white circle
c = person(build="tall", skin="f", hair=("none", "0"), outfit=("robe", "1", None),
           sleeves="1", eyes="f", hands="1", hy=(2, 7))
c.r(3, 1, 12, 8, "1")
c.p(3, 1, None); c.p(12, 1, None); c.p(4, 1, None); c.p(11, 1, None)
c.p(3, 2, None); c.p(12, 2, None)
c.r(5, 3, 10, 7, "f"); c.r(6, 2, 9, 8, "f")              # the blank
c.r(3, 9, 12, 14, "1"); c.h(2, 13, 13, "1"); c.h(2, 13, 14, "1")
c.p(4, 14, None); c.p(7, 14, None); c.p(11, 14, None)    # ragged hem
c.v(5, 10, 13, "4"); c.v(9, 11, 13, "4")
add("char.oblivar.d", c)

# tom: ragged erased man, half his face blank
c = person(skin="d", hair=("tousled", "9"), beard=("short", "9"),
           outfit=("tunic", "a", None), legs="8", shoes="6", belt="6")
c.r(8, 3, 11, 7, "f"); c.p(11, 7, None)      # the blank half
c.p(11, 3, "f"); c.p(12, 3, None); c.p(9, 1, None); c.p(10, 1, None)
c.r(8, 8, 12, 11, "e"); c.p(12, 11, "f")     # fading on that side too
c.r(9, 12, 10, 13, "d"); c.h(9, 11, 14, "c")
c.p(5, 10, "6"); c.p(4, 9, "d")              # patches and tears
c.p(6, 12, None) if False else None
c.p(3, 10, "d")
add("char.tom.d", c, lambda c: [c.p(x, y, None) for x, y in
                                ((12, 2), (13, 5), (12, 7), (13, 9), (13, 11), (12, 13),
                                 (11, 15), (9, 15), (10, 1), (12, 4))])


# ================================================================== GENERIC PEOPLE

c = person(skin="d", hair=("short", "4"), outfit=("tunic", "9", "e"), legs="5")
add("char.villager_m.d", c)

c = person(skin="e", hair=("long", "6"), outfit=("dress", "a", "7"), sleeves="e")
c.r(5, 11, 10, 13, "f")                      # apron
add("char.villager_f.d", c)

c = person(build="child", skin="e", hair=("tousled", "4"), outfit=("tunic", "8", None),
           legs="5", belt=None)
add("char.child_m.d", c)

c = person(build="child", skin="e", hair=("short", "7"), outfit=("tunic", "c", None),
           legs="c", belt=None, shoes="3")
c.r(4, 12, 11, 13, "c"); c.p(11, 13, "9"); c.p(11, 12, "9")   # little dress
c.v(3, 6, 8, "7"); c.v(12, 6, 8, "7"); c.p(3, 9, "f"); c.p(12, 9, "f")   # pigtails
add("char.child_f.d", c)

c = person(skin="d", hair=("balding", "e"), beard=("long", "e"), outfit=("robe", "8", None),
           sleeves="8")
c.h(4, 11, 11, "4")
add("char.elder_m.d", c, lambda c: (staff(c, 13, 6, "1"), c.p(12, 6, "1")))

c = person(skin="d", hair=("bun", "e"), outfit=("dress", "5", "7"), sleeves="5")
c.r(3, 8, 12, 9, "c"); c.p(3, 8, None); c.p(12, 8, None)     # shawl
c.p(7, 10, "c"); c.p(8, 10, "c")
add("char.elder_f.d", c, lambda c: staff(c, 14, 8, "1"))

c = person(skin="c", hair=("short", "5"), outfit=("tunic", "b", None), legs="6", belt=None)
hat(c, "d", "straw", "e", "8")
c.r(5, 9, 10, 11, "7"); c.p(5, 8, "7"); c.p(10, 8, "7")      # overalls
add("char.farmer.d", c, lambda c: (c.v(14, 4, 14, "1"), c.p(13, 3, "1"), c.p(15, 3, "1"),
                                   c.p(13, 4, "1"), c.p(15, 4, "1"), c.p(14, 3, "1")))

c = person(skin="d", hair=("short", "3"), outfit=("robe", "6", "e"), sleeves="6")
hat(c, "d", "cap", "3")
c.h(5, 10, 6, "3"); c.p(5, 6, "d"); c.p(10, 6, "d"); c.h(7, 8, 6, "d")   # moustache
c.h(6, 6, 6, "3"); c.h(9, 9, 6, "3")
c.r(2, 10, 3, 12, "c"); c.p(2, 10, "8"); c.p(3, 10, "8")     # bulging purse
c.h(4, 11, 11, "2"); c.p(7, 11, "f"); c.p(8, 11, "f")
add("char.merchant.d", c)

c = person(skin="e", hair=("balding", "5"), outfit=("tunic", "8", None), legs="5",
           sleeves="e", belt=None)
c.r(4, 9, 11, 12, "f"); c.p(4, 8, "f"); c.p(11, 8, "f")      # big white apron
c.v(11, 9, 12, "c")
c.h(6, 9, 6, "5"); c.p(5, 6, "5"); c.p(10, 6, "5")           # moustache
c.r(13, 9, 14, 11, "c"); c.h(13, 14, 9, "f"); c.p(15, 10, None)   # tankard
add("char.innkeeper.d", c)

c = person(skin="c", hair=("short", "2"), beard=("short", "2"), outfit=("tunic", "d", None),
           legs="5", sleeves="c", belt=None)
c.r(4, 9, 11, 12, "4"); c.h(5, 10, 8, "4")                   # leather apron
c.p(4, 8, "c"); c.p(11, 8, "c"); c.v(11, 9, 12, "2")
c.r(12, 7, 14, 8, "8"); c.h(12, 14, 7, "c")                  # hammer head
add("char.smith.d", c, lambda c: c.v(13, 10, 10, "5"))

c = person(skin="d", hair=("short", "4"), outfit=("armour", "8", None), legs="5", shoes="2",
           belt="2")
hat(c, "d", "helm", "9")
c.r(5, 9, 10, 10, "5"); c.p(7, 9, "c"); c.p(8, 10, "c")      # tabard
add("char.guard.d", c, lambda c: (c.v(14, 3, 14, "1"), c.p(14, 1, "c"), c.p(14, 2, "c"),
                                  c.p(13, 2, "0"), c.p(15, 2, "0"), c.p(14, 0, "0"),
                                  c.p(13, 1, "0"), c.p(15, 1, "0")))

c = person(skin="5", hair=("none", "0"), outfit=("armour", "a", None), legs="8", shoes="4",
           belt="3", hands="8")
hat(c, "d", "fullhelm", "a", "f")
c.p(7, 0, "5"); c.p(8, 0, "5"); c.p(7, 1, "5")               # plume
add("char.knight.d", c, lambda c: (c.v(14, 5, 10, "c"), c.v(13, 5, 10, "0"),
                                   c.v(15, 5, 10, "0"), c.p(14, 4, "0"), c.p(13, 11, "5")))

c = person(skin="e", hair=("short", "5"), outfit=("tunic", "4", "f"), legs="c", shoes="2",
           belt="c", cloak="7")
hat(c, "d", "cap", "4", "c")
c.p(10, 0, "f"); c.p(11, 0, "f") if False else None
c.p(11, 1, "f"); c.p(12, 0, "f")                             # feather
c.h(5, 10, 8, "f"); c.p(7, 9, "c"); c.p(8, 9, "c")           # ruff and chain
add("char.noble_m.d", c)

c = person(skin="e", hair=("bun", "6"), outfit=("dress", "5", "8"), sleeves="5")
hat(c, "d", "circlet", "f", "f")
c.h(5, 10, 8, "f")                                           # lace collar
c.v(7, 11, 14, "e"); c.v(8, 11, 14, "e")
c.h(2, 13, 14, "e")
c.p(3, 8, "8"); c.p(12, 8, "8"); c.p(2, 9, "8"); c.p(13, 9, "8")   # puffed sleeves
add("char.noble_f.d", c)

c = person(skin="e", hair=("short", "6"), outfit=("robe", "9", "5"), sleeves="9")
c.h(5, 10, 5, "2"); c.p(6, 5, "f"); c.p(9, 5, "f")           # spectacles
c.r(2, 9, 4, 11, "f"); c.v(2, 9, 11, "5")                    # an armful of books
c.h(2, 4, 10, "5") if False else None
add("char.scholar.d", c)

c = person(skin="e", hair=("long", "c"), outfit=("robe", "5", "c"), sleeves="5")
hat(c, "d", "point", "5", "c")
c.p(8, 1, "f")                                               # star on the hat
c.r(13, 2, 14, 3, "f")
add("char.mage.d", c, lambda c: (c.v(13, 5, 14, "1"), c.p(12, 11, "e")))

c = person(skin="e", hair=("short", "8"), outfit=("robe", "f", "8"), sleeves="f")
c.h(4, 11, 8, "8"); c.h(3, 12, 14, "c")
c.v(11, 9, 14, "c")
c.r(7, 9, 8, 12, "8"); c.h(6, 9, 10, "8")                    # lamp-order cross on the stole
c.h(6, 9, 2, "f"); c.h(5, 10, 1, "f"); c.h(6, 9, 0, None)    # skullcap
c.h(5, 10, 2, "f"); c.h(6, 9, 1, "f"); c.h(5, 10, 1, None); c.h(6, 9, 1, "f")
add("char.priest.d", c)

c = person(skin="d", hair=("balding", "5"), outfit=("robe", "6", None), sleeves="6")
c.h(5, 10, 3, "5"); c.h(5, 10, 2, "d"); c.h(6, 9, 3, "d") if False else None   # tonsure ring
c.h(4, 11, 8, "4"); c.p(3, 8, "6")                           # cowl
c.h(4, 11, 11, "c"); c.v(6, 12, 13, "c")                     # rope belt
c.h(6, 9, 10, "d")                                           # folded hands
add("char.monk.d", c)

c = person(skin="c", hair=("short", "3"), outfit=("tunic", "f", None), legs="6", belt="3",
           sleeves="f")
c.h(4, 11, 9, "5"); c.h(4, 11, 10, "f") ; c.h(3, 3, 9, "5"); c.h(12, 12, 9, "5")   # striped shirt
c.h(5, 10, 1, "f"); c.h(4, 11, 2, "f"); c.h(4, 11, 3, "5")   # sailor's cap
c.p(5, 1, None) if False else None
add("char.sailor.d", c)

c = person(skin="d", hair=("long", "2"), outfit=("tunic", "d", None),
           legs="4", belt="f", sleeves="d")
hat(c, "d", "bandana", "5", "f")
c.p(9, 5, "0"); c.p(8, 4, "1"); c.p(10, 4, "1"); c.p(9, 4, "0"); c.p(10, 5, "0")   # eye patch
c.h(6, 9, 7, "8")                                            # stubble
c.v(4, 8, 10, "4"); c.v(11, 8, 10, "4")                      # open vest
add("char.pirate.d", c, lambda c: (c.p(13, 10, "c"), c.p(14, 9, "c"), c.p(14, 8, "c"),
                                   c.p(13, 7, "c"), c.p(13, 11, "1")))

c = person(skin="d", hair=("none", "0"), outfit=("tunic", "4", None), legs="3", shoes="1",
           belt="8", sleeves="4")
hat(c, "d", "hood", "3", "d")
c.r(5, 6, 10, 7, "3"); c.p(5, 7, None) if False else None    # mask over the mouth
c.p(6, 5, "1"); c.p(9, 5, "1")
c.r(12, 11, 13, 13, "c"); c.p(12, 11, "8"); c.p(13, 11, "8") # swag bag
add("char.thief.d", c)

c = person(skin="e", hair=("long", "8"), outfit=("tunic", "b", "f"), legs="5", belt="3",
           sleeves="6")
hat(c, "d", "cap", "6", "c")
c.p(11, 0, "f"); c.p(12, 0, "f"); c.p(12, 1, "f") if False else None      # feather
c.p(3, 11, None)
# a lute held across the body: pale pear-shaped bowl low on his right, a dark
# neck rising to the far shoulder, a bent peg head; everything ringed in black
LUTE = [(x, 10) for x in (5, 6, 7)] + [(x, y) for y in (11, 12) for x in (4, 5, 6, 7, 8)] \
    + [(x, 13) for x in (5, 6, 7)]
NECK = [(9, 10), (10, 9), (11, 8), (12, 7), (13, 6)]
for x, y in LUTE + NECK:
    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        if c.get(x + dx, y + dy) is not None:
            c.p(x + dx, y + dy, "1")
for x, y in LUTE:
    c.p(x, y, "f")
for x, y in NECK:
    c.p(x, y, "7")
c.p(6, 11, "1"); c.p(6, 12, "1")                             # sound hole
c.p(8, 12, "c"); c.p(7, 13, "c")
c.p(14, 5, "7"); c.p(14, 6, "7")                             # peg head
c.p(9, 11, "e"); c.p(11, 9, "e")                             # strumming and fretting hands
add("char.bard.d", c)

# ---- Sylvar
c = person(build="tall", skin="e", hair=("long", "8"), ears=True, outfit=("tunic", "7", "c"),
           legs="9", shoes="3")
c.p(4, 9, "9"); c.p(11, 9, "9")              # skin-script on the forearms
add("char.sylvar_m.d", c)

c = person(build="tall", skin="e", hair=("long", "c"), ears=True, outfit=("dress", "8", "a"),
           sleeves="8")
hat(c, "d", "leaves", "5", "c") if False else None
c.p(5, 3, "5"); c.p(4, 2, "5")               # a leaf in her hair
c.h(5, 10, 9, "5")
add("char.sylvar_f.d", c)

c = person(build="tall", skin="e", hair=("short", "6"), ears=True,
           outfit=("armour", "6", None), legs="7", shoes="2", belt="2", cloak="4")
hat(c, "d", "hood", "4", "e")
c.p(4, 3, "e"); c.p(11, 3, "e"); c.p(3, 2, "e"); c.p(12, 2, "e")   # ears through the hood
c.p(6, 4, "1"); c.p(9, 4, "1")
c.p(7, 7, "c"); c.p(8, 7, "c")               # leaf clasp
add("char.sylvar_warden.d", c, lambda c: (c.v(14, 1, 14, "1"), c.p(14, 0, "c"),
                                          c.p(13, 1, "c"), c.p(15, 1, "c"), c.p(14, 1, "c")))

# ---- Dvarrin
c = person(build="dvarrin", skin="d", hair=("short", "5"), beard=("huge", "5"),
           outfit=("tunic", "9", None), legs="6", belt="2")
c.p(6, 10, "f"); c.p(9, 11, "f"); c.p(7, 12, "f")            # tags
c.p(7, 8, "d"); c.p(8, 8, "d")
add("char.dvarrin_m.d", c)

c = person(build="dvarrin", skin="d", hair=("braids", "8"), outfit=("dress", "6", "8"),
           sleeves="6")
c.h(3, 12, 5, "8")
c.h(5, 10, 10, "c")
c.p(7, 8, "5"); c.p(8, 8, "5")
add("char.dvarrin_f.d", c)

c = person(build="dvarrin", skin="d", hair=("none", "0"), beard=("long", "4"),
           outfit=("armour", "8", None), legs="5", belt="2")
hat(c, "d", "helm", "a")
c.p(3, 3, "a"); c.p(12, 3, "a"); c.p(2, 2, "e"); c.p(13, 2, "e")     # helm horns... studs
c.p(6, 10, "f"); c.p(9, 10, "f")
c.r(13, 4, 14, 6, "a"); c.p(13, 4, "e")                      # axe head
add("char.dvarrin_guard.d", c, lambda c: (c.v(13, 8, 14, "5") if False else c.v(13, 8, 12, "5")))

# ---- Murkin
c = murkin(skin="8", belly="e")
c.h(5, 10, 12, "5")                          # scarf
c.p(10, 13, "5")
add("char.murkin_a.d", c)

c = murkin(skin="5", belly="c", spots="8")
c.p(4, 8, "8"); c.p(10, 8, "8")
c.h(5, 10, 12, "f"); c.p(7, 13, "f"); c.p(8, 13, "9")        # shell necklace
c.r(13, 9, 14, 10, "a")                                      # a fish on a pole
add("char.murkin_b.d", c, lambda c: (c.v(13, 12, 14, "1"), c.p(15, 9, "0")))

# ---- Serrak, Merrow
c = serrak()
add("char.serrak.d", c, lambda c: (c.v(2, 3, 14, "1"), c.p(2, 2, "c"), c.p(2, 1, "c"),
                                   c.p(1, 2, "0"), c.p(3, 2, "0"), c.p(1, 1, "0"),
                                   c.p(3, 1, "0"), c.p(2, 0, "0"), c.p(4, 10, "6")))

add("char.merrow.d", merrow())

# ---- Qasreth
c = person(skin="9", hair=("short", "1"), beard=("short", "1"), outfit=("robe", "e", "8"),
           sleeves="e")
hat(c, "d", "turban", "f", "5")
c.h(4, 11, 10, "5")
add("char.qasrethi_m.d", c)

c = person(skin="9", hair=("long", "1"), outfit=("dress", "d", "f"), sleeves="d")
hat(c, "d", "veil", "c", "f")
c.h(5, 10, 10, "5"); c.h(2, 13, 14, "8")
c.p(7, 3, "f"); c.p(8, 3, "f")
add("char.qasrethi_f.d", c)

c = person(skin="9", hair=("none", "0"), outfit=("armour", "c", None), legs="e", shoes="3",
           belt="5", sleeves="e")
hat(c, "d", "turban", "f", "5")
c.p(7, 0, "c"); c.p(8, 0, "c"); c.p(7, 1, "c"); c.p(8, 1, "c")       # helmet spike
c.v(3, 4, 7, "f"); c.v(12, 4, 7, "c")                        # neck cloth
c.r(4, 12, 6, 13, "e"); c.r(9, 12, 11, 13, "e")              # wide trousers
c.r(1, 8, 4, 11, "8"); c.p(1, 8, None); c.p(1, 11, None); c.p(4, 8, None)   # round shield
c.p(2, 9, "f"); c.p(3, 10, "c")
add("char.qasrethi_guard.d", c, lambda c: (c.p(13, 10, "c"), c.p(14, 9, "c"), c.p(14, 8, "c"),
                                           c.p(14, 7, "c"), c.p(13, 6, "c"), c.p(13, 11, "1"),
                                           c.p(15, 8, "0"), c.p(15, 7, "0"), c.p(15, 9, "0")))

# ---- the enemy's rank and file, the lost
c = person(skin="f", hair=("none", "0"), outfit=("robe", "3", None), sleeves="3", eyes="f",
           hands="2")
hat(c, "d", "hood", "3", "f")
c.r(5, 4, 10, 7, "f"); c.p(5, 7, "3"); c.p(10, 7, "3")       # the blank white mask
c.v(7, 8, 14, "f"); c.v(8, 8, 14, "c")                       # white stole
c.h(6, 9, 10, "1")                                           # a struck line
c.h(3, 12, 14, "1")
add("char.redactor.d", c)

c = person(skin="c", hair=("short", "9"), outfit=("tunic", "b", None), legs="9", shoes="7",
           belt="9", eyes="c", sleeves="b")
c.p(6, 5, "a"); c.p(7, 5, "b"); c.p(9, 5, "a"); c.p(10, 6, "b"); c.p(6, 6, "d")   # smudges
c.p(8, 6, "d"); c.p(9, 7, "b")
add("char.faded.d", c, lambda c: [c.p(x, y, "8" if (x + y) % 3 else None)
                                  for y in range(16) for x in range(16) if c.g[y][x] == "0"],
    line="0")

c = person(skin="f", hair=("long", "e"), outfit=("robe", "e", "c"), sleeves="e", eyes="6",
           hands="f")
c.h(5, 10, 1, "c"); c.p(5, 0, "c"); c.p(7, 0, "c"); c.p(10, 0, "c")     # antique diadem
c.h(4, 11, 8, "c"); c.h(4, 11, 10, "b")
c.h(3, 12, 14, None); c.p(4, 14, "e"); c.p(6, 14, "e"); c.p(9, 14, "e"); c.p(11, 14, "e")
c.p(3, 13, None); c.p(12, 13, None)
add("char.ghost.d", c, line="5")


# ================================================================== ANIMALS

def animal(name, rows, post=None):
    c = C()
    c.st(0, 0, [r.replace(".", " ") for r in rows])
    add(name, c, post)


animal("char.dog.d", [
    "................",
    "................",
    "................",
    "................",
    "....bbbbbbbb....",
    "...5bbbbbbbb5...",
    "..55b1bbbb1b55..",
    "..55bbbffbbb55..",
    "...5bbf11fbb5...",
    ".....bf77fb.....",
    "....bbbffbbb....",
    "....bbfffbbb.b..",
    "....bbfffbb9b...",
    "....bbfffbb9....",
    "....ff9bb9ff....",
    "................",
])

animal("char.cat.d", [
    "................",
    "................",
    "................",
    "................",
    "................",
    "....3......3....",
    "....33....33....",
    "....33333333....",
    "....3f3333f3....",
    "....333cc333.33.",
    ".....33cc33...3.",
    ".....333333...3.",
    ".....3f33f3..33.",
    ".....3f33f333...",
    ".....ff..ff.....",
    "................",
])

animal("char.chicken.d", [
    "................",
    "................",
    "................",
    "................",
    "................",
    "......5.5.......",
    "......555.......",
    ".....ffff.......",
    ".....f1f1f......",
    ".....f66ff..f...",
    "....fff5ffffff..",
    "....ffffffcff...",
    "....fffffccf....",
    ".....ffffff.....",
    "......6..6......",
    "................",
])

animal("char.horse.d", [
    "................",
    "...6.6..........",
    "..77773.........",
    ".7717773........",
    ".77777733.......",
    ".ff7.7773.......",
    "....77773.......",
    "....7777777777..",
    "....77777777773.",
    "....77777777773.",
    "....7777777777.3",
    "....7775..5777.3",
    ".....75....57...",
    ".....75....57...",
    ".....33....33...",
    "................",
])

animal("char.frog.d", [
    "................",
    "................",
    "................",
    "................",
    "................",
    "................",
    "................",
    "................",
    "....ff....ff....",
    "....f1....1f....",
    "....77777777....",
    "...7111111117...",
    "...77dddddd75...",
    "..77.7dddd7.55..",
    "..777......555..",
    "................",
])

animal("char.crow.d", [
    "................",
    "................",
    "................",
    "................",
    "................",
    "................",
    "......2222......",
    ".....222222.....",
    ".....2f22f2.....",
    ".....22aa22.....",
    "....2222a222....",
    "...2222222222...",
    "...2252222522...",
    "....22222222....",
    "......a..a......",
    "................",
])


# ---- the other sides of those who are not people

def back_of(name, skin, face):
    """From behind: mirrored, and the face (x0, y0, x1, y1) skin."""
    c = dict(OUT)[f"char.{name}.d"]
    n = C()
    for y in range(N):
        for x in range(N):
            n.g[y][x] = c.g[y][15 - x]
    x0, y0, x1, y1 = face
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            if n.g[y][x] not in (None, "0"):
                n.g[y][x] = skin
    OUT.append((f"char.{name}.u", n))


back_of("dog", "b", (4, 6, 11, 9))
back_of("cat", "3", (5, 8, 10, 9))
back_of("serrak", "6", (4, 2, 11, 6))
back_of("merrow", "b", (5, 3, 10, 7))

for who, kw, extra in (("glub", dict(skin="7", belly="e", fat=True), "hat"), ("murkin_a", dict(skin="8", belly="e"), "scarf"),
                       ("murkin_b", dict(skin="5", belly="c"), "fish")):
    for f in "ul":
        c = murkin(f, **kw)
        dx = 0 if f == "u" else -2
        if extra == "hat":
            c.r(6 + dx, 1, 9 + dx, 3, "2"); c.h(5 + dx, 10 + dx, 4, "2"); c.h(6 + dx, 9 + dx, 3, "c")
        elif extra == "scarf":
            c.h(5, 10, 12, "5")
        else:
            c.r(1, 9, 2, 10, "a")
        add(f"char.{who}.{f}", c, (lambda c: (c.v(2, 12, 14, "1"), c.p(0, 9, "0"))) if extra == "fish" else None)

c = C()                                      # serrak from the side: a long snout
c.r(6, 7, 10, 14, "e"); c.v(10, 8, 14, "b"); c.h(5, 11, 14, "e"); c.h(6, 10, 7, "4"); c.h(6, 10, 10, "4")
c.r(6, 2, 10, 6, "6"); c.r(1, 4, 6, 5, "6"); c.h(2, 7, 6, "c"); c.p(6, 3, "f"); c.p(5, 3, "6"); c.p(6, 3, "0")
c.p(1, 4, "3"); c.h(8, 9, 1, "a"); c.p(10, 2, "a"); c.p(11, 4, "a")
for x, y in ((11, 13), (12, 13), (13, 12), (14, 11)):
    c.p(x, y, "6")
c.r(7, 9, 8, 10, "c"); c.p(6, 11, "6")
add("char.serrak.l", c, lambda c: (c.v(3, 8, 14, "1"), c.p(3, 7, "c")))

c = body("l", skin="b", hair=("none", "0"), outfit=("dress", "7", "7"), sleeves="b", hands="b")
c.h(6, 9, 1, "5"); c.h(7, 9, 0, "5"); c.v(9, 3, 5, "5"); c.v(10, 2, 4, "5"); c.p(10, 3, "d")
c.r(1, 11, 14, 14, None); c.r(5, 11, 10, 12, "7"); c.r(6, 13, 10, 13, "7"); c.h(6, 13, 14, "5")
c.p(8, 14, None); c.p(13, 13, "5"); c.p(6, 11, "d"); c.p(8, 12, "d"); c.h(5, 9, 8, "f")
add("char.merrow.l", c)

animal("char.dog.l", [
    "................", "................", "................", "................",
    "...bbbb.........",
    "..bb1b55......b.",
    ".fbbbb55.....bb.",
    "1ffbbb5bbbbbbb..",
    "ffffbb5bbbbbbbb.",
    "..ffbbbbbbbbbb9.",
    "....bbbbbbbbbb9.",
    "....bffffbbbbb9.",
    "....bb.bb..bb.9.",
    "....bb.bb..bb.9.",
    "....ff.ff..ff.f.",
    "................"])
animal("char.cat.l", [
    "................", "................", "................", "................", "................",
    "...3..3......33.",
    "..33..33......3.",
    "..333333......3.",
    "..f33333.....33.",
    ".c333333333333..",
    "..cc33333333333.",
    "...333333333333.",
    "....33333333333.",
    "....33.33..3333.",
    "....ff.ff..ffff.",
    "................"])
animal("char.chicken.l", [
    "................", "................", "................", "................", "................",
    "....5.5.........",
    "....555.........",
    "....ffff........",
    "...6f1ff.....f..",
    "..66ffff....ff..",
    "....5fffffffff..",
    "....fffffccfff..",
    "....ffffcffff...",
    ".....ffffffff...",
    "......6..6......",
    "................"])
OUT.append(("char.horse.l", dict(OUT)["char.horse.d"]))


# ================================================================== WRITE

def main():
    root = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
    path = os.path.join(root, "data", "sprites", "chars.spr")
    seen = set()
    with open(path, "w", encoding="utf-8") as fh:
        fh.write("; People on the map. Generated by tools/art/chars.py: edit that, not this.\n")
        for name, c in OUT:
            assert name not in seen, name
            seen.add(name)
            fh.write(f"\n@ {name} 16 16\n{c.text()}\n")
    print(f"{len(OUT)} sprites -> {path}")


if __name__ == "__main__":
    main()
