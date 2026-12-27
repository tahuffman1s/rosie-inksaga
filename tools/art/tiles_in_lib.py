#!/usr/bin/env python3
"""Helpers for the indoor tile generator (tiles_in.py): a 16x16 grey canvas,
tileable textures (noise, flagstones, bricks, boards), and builders for the
things every indoor theme needs (wall faces, doors, windows, stairs, pillars...).

Colours are 0..15 (0 black, 15 white); None is see-through.
"""
import math
import random

N = 16
HEX = "0123456789abcdef"


def clamp(c):
    return max(0, min(15, int(c)))


class Tile:
    def __init__(self, fill=None, seed=""):
        self.p = [[fill] * N for _ in range(N)]
        self.r = random.Random(seed)

    def copy(self, seed=None):
        t = Tile(seed=seed if seed is not None else repr(self.p))
        t.p = [row[:] for row in self.p]
        return t

    def set(self, x, y, c):
        if 0 <= x < N and 0 <= y < N:
            self.p[y][x] = c

    def setw(self, x, y, c):
        self.p[y % N][x % N] = c

    def get(self, x, y):
        if 0 <= x < N and 0 <= y < N:
            return self.p[y][x]
        return None

    def rect(self, x, y, w, h, c):
        for j in range(y, y + h):
            for i in range(x, x + w):
                self.set(i, j, c)

    def hl(self, x0, x1, y, c):
        for x in range(x0, x1 + 1):
            self.set(x, y, c)

    def vl(self, x, y0, y1, c):
        for y in range(y0, y1 + 1):
            self.set(x, y, c)

    def hlw(self, x0, n, y, c):
        for x in range(x0, x0 + n):
            self.setw(x, y, c)

    def ellipse(self, cx, cy, rx, ry, c):
        for y in range(N):
            for x in range(N):
                if ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 <= 1.0:
                    self.p[y][x] = c

    def speck(self, c, n, only=None, box=(0, 0, 16, 16)):
        """n random pixels of colour c; `only`: replace just these colours."""
        x0, y0, x1, y1 = box
        done = tries = 0
        while done < n and tries < 400:
            tries += 1
            x, y = self.r.randrange(x0, x1), self.r.randrange(y0, y1)
            if only is not None and self.p[y][x] not in only:
                continue
            self.p[y][x] = c
            done += 1
        return self

    def stamp(self, x, y, rows, pal=None):
        """Rows of characters: hex digit = that grey, a key of pal = pal[key],
        space = leave, '_' = see-through."""
        pal = pal or {}
        for j, row in enumerate(rows):
            for i, ch in enumerate(row):
                if ch == " ":
                    continue
                if ch == "_":
                    self.set(x + i, y + j, None)
                elif ch in pal:
                    self.set(x + i, y + j, pal[ch])
                else:
                    self.set(x + i, y + j, int(ch, 16))
        return self

    def outline(self, c=1, diag=False):
        add = []
        for y in range(N):
            for x in range(N):
                if self.p[y][x] is not None:
                    continue
                nb = [(1, 0), (-1, 0), (0, 1), (0, -1)]
                if diag:
                    nb += [(1, 1), (-1, -1), (1, -1), (-1, 1)]
                for dx, dy in nb:
                    if self.get(x + dx, y + dy) is not None:
                        add.append((x, y))
                        break
        for x, y in add:
            self.p[y][x] = c
        return self

    def shift(self, d, only=None):
        for y in range(N):
            for x in range(N):
                v = self.p[y][x]
                if v is not None and (only is None or v in only):
                    self.p[y][x] = clamp(v + d)
        return self

    def over(self, other):
        """Draw other's opaque pixels over this."""
        for y in range(N):
            for x in range(N):
                if other.p[y][x] is not None:
                    self.p[y][x] = other.p[y][x]
        return self

    def transpose(self):
        self.p = [[self.p[x][y] for x in range(N)] for y in range(N)]
        return self

    def flip(self):
        self.p = [row[::-1] for row in self.p]
        return self

    def text(self):
        return "\n".join("".join("." if v is None else HEX[v] for v in row) for row in self.p)


# ---------------------------------------------------------------- textures

def tnoise(seed, maxf=2, n=5):
    """Tileable noise, values are ranks in 0..1 (so thresholds are area shares)."""
    r = random.Random("n" + seed)
    comps = []
    while len(comps) < n:
        a, b = r.randint(-maxf, maxf), r.randint(-maxf, maxf)
        if a == 0 and b == 0:
            continue
        comps.append((a, b, r.random() * 6.283, 1.0 / (abs(a) + abs(b))))
    vals = []
    for y in range(N):
        for x in range(N):
            v = sum(am * math.cos(6.283185 * (a * x + b * y) / N + ph) for a, b, ph, am in comps)
            vals.append((v, x, y))
    vals.sort()
    g = [[0.0] * N for _ in range(N)]
    for i, (_, x, y) in enumerate(vals):
        g[y][x] = i / (N * N - 1)
    return g


def rock(seed, bands, maxf=2, n=5):
    """Blotchy natural texture. bands: [(share, colour), ...] dark to light or any order."""
    g = tnoise(seed, max(maxf, 3), max(n, 8))
    t = Tile(seed=seed)
    for y in range(N):
        for x in range(N):
            acc = 0.0
            col = bands[-1][1]
            for share, c in bands:
                acc += share
                if g[y][x] <= acc:
                    col = c
                    break
            t.p[y][x] = col
    return t


L_BIG = [(0, 0, 8, 8), (8, 0, 8, 8), (0, 8, 8, 8), (8, 8, 8, 8)]
L_BOND = [(0, 0, 8, 8), (8, 0, 8, 8), (4, 8, 8, 8), (12, 8, 8, 8)]
L_MIX = [(0, 0, 9, 7), (9, 0, 7, 5), (9, 5, 7, 6), (0, 7, 5, 9), (5, 7, 4, 4), (5, 11, 11, 5)]
L_MIX2 = [(0, 0, 6, 8), (6, 0, 10, 5), (6, 5, 5, 6), (11, 5, 5, 6), (0, 8, 6, 8), (6, 11, 10, 5)]
L_MIX3 = [(0, 0, 5, 5), (5, 0, 11, 6), (0, 5, 5, 11), (5, 6, 6, 5), (11, 6, 5, 10), (5, 11, 6, 5)]
L_SLAB = [(0, 0, 16, 8), (8, 8, 16, 8)]
L_ONE = [(0, 0, 16, 16)]
L_SMALL = [(x, y, 4, 4) for y in range(0, 16, 4) for x in range(0, 16, 4)]


def brick_layout(bw=8, bh=4, stagger=None):
    stagger = bw // 2 if stagger is None else stagger
    out = []
    for j, y in enumerate(range(0, 16, bh)):
        off = stagger if j % 2 else 0
        for x in range(0, 16, bw):
            out.append((x + off, y, bw, bh))
    return out


def flags(seed, layout, base, mortar, hi=None, sh=None, var=(0,)):
    """Stones from a layout of rectangles (wrapping). The mortar is the bottom
    row and right column of each; hi lights the top/left inner edge."""
    t = Tile(seed=seed)
    for (x, y, w, h) in layout:
        c = clamp(base + t.r.choice(var))
        for j in range(h):
            for i in range(w):
                t.setw(x + i, y + j, c)
        if hi is not None:
            for i in range(w - 1):
                t.setw(x + i, y, clamp(c + hi))
            for j in range(h - 1):
                t.setw(x, y + j, clamp(c + hi))
        if sh is not None:
            for i in range(1, w - 1):
                t.setw(x + i, y + h - 2, clamp(c + sh))
            for j in range(1, h - 1):
                t.setw(x + w - 2, y + j, clamp(c + sh))
        for i in range(w):
            t.setw(x + i, y + h - 1, mortar)
        for j in range(h):
            t.setw(x + w - 1, y + j, mortar)
    return t


def boards(seed, base, seam, grain, bh=4, var=(0,), joints=True, nails=None, ngrain=2):
    """Horizontal boards bh high; transpose() for vertical ones."""
    t = Tile(seed=seed)
    for b, y in enumerate(range(0, 16, bh)):
        c = clamp(base + t.r.choice(var))
        for j in range(bh - 1):
            for x in range(N):
                t.setw(x, y + j, c)
        for x in range(N):
            t.setw(x, y + bh - 1, seam)
        jx = t.r.randrange(N)
        if joints is True or (joints and t.r.random() < joints):
            for j in range(bh - 1):
                t.setw(jx, y + j, seam)
            if nails is not None:
                t.setw(jx - 1, y + (bh - 1) // 2, nails)
                t.setw(jx + 1, y + (bh - 1) // 2, nails)
        for _ in range(ngrain):
            gx = t.r.randrange(N)
            gy = y + t.r.randrange(max(1, bh - 1))
            for i in range(t.r.randint(2, 4)):
                if t.p[gy % N][(gx + i) % N] == c:
                    t.setw(gx + i, gy, grain)
    return t


def crack(t, x, y, n, c, seed=""):
    """A wandering crack of n pixels going mostly down-right."""
    r = random.Random("c" + seed + str(x) + str(y))
    for _ in range(n):
        t.set(x, y, c)
        d = r.choice([(1, 0), (0, 1), (1, 1), (0, 1), (-1, 1), (1, 0)])
        x, y = x + d[0], y + d[1]
    return t


def script_row(t, y, x0, x1, c, seed="", h=3):
    """A row of tiny made-up glyphs (the look of writing)."""
    r = random.Random("s" + seed + str(y))
    x = x0
    while x < x1:
        w = r.choice([1, 2, 2, 3])
        if x + w > x1 + 1:
            break
        for dy in range(h):
            for dx in range(w):
                if r.random() < 0.62:
                    t.set(x + dx, y + dy, c)
        x += w + 1
    return t


RUNES = [
    ["x..", "xx.", "x.x", "xx.", "x.."],
    ["x.x", "x.x", ".x.", "x.x", "x.x"],
    ["xxx", "..x", ".x.", "x..", "xxx"],
    [".x.", "xxx", ".x.", ".x.", ".x."],
    ["x.x", "xxx", "x.x", "x.x", "x.x"],
    ["xx.", "x.x", "xx.", "x.x", "xx."],
]


def rune(t, x, y, k, c):
    for j, row in enumerate(RUNES[k % len(RUNES)]):
        for i, ch in enumerate(row):
            if ch == "x":
                t.set(x + i, y + j, c)


# ---------------------------------------------------------------- walls

def face(tex, lip, under, foot, line=1):
    """A wall front: a lit cap row, a line under it, a shadowed foot."""
    t = tex.copy()
    t.hl(0, 15, 0, lip)
    if under is not None:
        t.hl(0, 15, 1, under)
    if foot is not None:
        t.hl(0, 15, 14, foot)
    t.hl(0, 15, 15, line)
    return t


def top_block(seed, base, hi, lo, speck=None):
    """The roof of a wall, as one bevelled cap block."""
    t = Tile(base, seed)
    if speck is not None:
        t.speck(speck, 7)
    t.hl(0, 15, 0, hi)
    t.vl(0, 0, 15, hi)
    t.hl(0, 15, 15, lo)
    t.vl(15, 0, 15, lo)
    return t


def opening(shape):
    """Masks of doorways: a set of (x,y)."""
    m = set()
    if shape == "arch":
        rows = {2: (6, 9), 3: (5, 10)}
        for y in range(2, 16):
            a, b = rows.get(y, (4, 11))
            m |= {(x, y) for x in range(a, b + 1)}
    elif shape == "rect":
        m = {(x, y) for y in range(3, 16) for x in range(4, 12)}
    elif shape == "trap":
        for y in range(2, 16):
            a, b = (5, 10) if y < 8 else (4, 11)
            m |= {(x, y) for x in range(a, b + 1)}
    elif shape == "wide":
        rows = {2: (6, 9), 3: (4, 11)}
        for y in range(2, 16):
            a, b = rows.get(y, (3, 12))
            m |= {(x, y) for x in range(a, b + 1)}
    elif shape == "point":
        rows = {1: (7, 8), 2: (6, 9), 3: (5, 10)}
        for y in range(1, 16):
            a, b = rows.get(y, (4, 11))
            m |= {(x, y) for x in range(a, b + 1)}
    elif shape == "rough":
        rows = {2: (6, 9), 3: (5, 11), 4: (4, 11), 5: (3, 12), 6: (3, 12), 7: (2, 12), 8: (3, 13),
                9: (2, 13), 10: (2, 13), 11: (3, 13), 12: (2, 13), 13: (2, 14), 14: (1, 14), 15: (1, 14)}
        for y, (a, b) in rows.items():
            m |= {(x, y) for x in range(a, b + 1)}
    elif shape == "round":
        m = {(x, y) for y in range(N) for x in range(N) if (x - 7.5) ** 2 + (y - 9.5) ** 2 <= 30}
        m |= {(x, y) for y in range(10, 16) for x in range(3, 13)}
    elif shape == "tri":
        for y in range(2, 16):
            hw = (y - 1) // 2
            m |= {(x, y) for x in range(8 - min(hw, 6), 8 + min(hw, 6))}
    return m


def ring(mask):
    out = set()
    for (x, y) in mask:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                q = (x + dx, y + dy)
                if q not in mask and 0 <= q[0] < N and 0 <= q[1] < N:
                    out.add(q)
    return out


def door(facetile, shape="arch", frame=12, inner=1, edge=2, sill=None, glimpse=(5, 3)):
    """A doorway cut in a wall face: dark opening, a frame, the floor seen inside."""
    t = facetile.copy()
    m = opening(shape)
    r1 = ring(m)
    if frame is not None:
        r2 = ring(m | r1)
        for (x, y) in r2:
            t.set(x, y, edge)
        for (x, y) in r1:
            t.set(x, y, frame)
    else:
        for (x, y) in r1:
            t.set(x, y, edge)
    for (x, y) in m:
        t.set(x, y, inner)
    if glimpse:
        for i, c in enumerate(glimpse):
            for (x, y) in m:
                if y == 15 - i:
                    t.set(x, y, c)
    if sill is not None:
        for (x, y) in m:
            if y == 15:
                t.set(x, y, sill)
    return t


def window(facetile, style="pane", glass=14, frame=2, trim=None, glint=15, dim=11):
    t = facetile.copy()
    if style == "pane":
        m = {(x, y) for y in range(3, 11) for x in range(4, 12)}
    elif style == "arch":
        m = {(x, y) for y in range(3, 13) for x in range(5, 12)}
        m |= {(x, 2) for x in range(6, 11)}
    elif style == "lancet":
        m = {(x, y) for y in range(3, 13) for x in range(6, 10)}
        m |= {(7, 2), (8, 2)}
    elif style == "slit":
        m = {(x, y) for y in range(3, 12) for x in (7, 8)}
    elif style == "port":
        m = {(x, y) for y in range(N) for x in range(N) if (x - 7.5) ** 2 + (y - 6.5) ** 2 <= 10}
    elif style == "wide":
        m = {(x, y) for y in range(4, 10) for x in range(2, 14)}
    r1 = ring(m)
    if trim is not None:
        for (x, y) in ring(m | r1):
            t.set(x, y, trim)
    for (x, y) in r1:
        t.set(x, y, frame)
    for (x, y) in m:
        t.set(x, y, glass)
    xs = [x for x, _ in m]
    ys = [y for _, y in m]
    x0, x1, y0, y1 = min(xs), max(xs), min(ys), max(ys)
    if style == "slit":
        for (x, y) in m:
            t.set(x, y, 1)
        for (x, y) in r1:
            t.set(x, y, trim if trim is not None else frame)
        t.set(6, 7, 1), t.set(9, 7, 1)
        return t
    # lower part of the glass a little dimmer, a diagonal glint
    for (x, y) in m:
        if y > (y0 + y1) // 2:
            t.set(x, y, dim)
    for i in range(3):
        if (x0 + 1 + i, y0 + 2 - i) in m:
            t.set(x0 + 1 + i, y0 + 2 - i, glint)
    if style in ("pane", "arch", "wide"):
        mx = (x0 + x1 + 1) // 2
        for y in range(y0, y1 + 1):
            if (mx, y) in m:
                t.set(mx, y, frame)
        my = (y0 + y1) // 2 + (1 if style == "arch" else 0)
        for x in range(x0, x1 + 1):
            if (x, my) in m:
                t.set(x, my, frame)
    if style == "port":
        for x in range(x0, x1 + 1):
            if (x, 7) in m and x % 2 == 0:
                pass
    return t


def stairs_up(tread, riser, side, hi=None, edge=1):
    """Steps climbing away from the viewer into the light."""
    t = Tile(side)
    hi = clamp(tread + 2) if hi is None else hi
    t.rect(1, 1, 14, 15, edge)
    t.rect(2, 2, 12, 2, 15)
    t.hl(2, 13, 2, hi)
    steps = [(13, 2, 13), (10, 3, 12), (7, 4, 11), (4, 5, 10)]
    for k, (y, x0, x1) in enumerate(steps):
        t.rect(2, y, 12, 3, clamp(side - 2))
        t.hl(x0, x1, y, hi)
        t.hl(x0, x1, y + 1, tread if k < 2 else hi)
        t.hl(x0, x1, y + 2, riser)
        t.set(x0 - 1, y + 2, edge) if x0 > 2 else None
        t.set(x1 + 1, y + 2, edge) if x1 < 13 else None
    t.hl(0, 15, 0, clamp(side + 2))
    return t


def stairs_down(tread, riser, side, edge=1):
    t = Tile(side)
    t.rect(1, 1, 14, 15, edge)
    t.rect(2, 2, 12, 14, 0)
    steps = [(13, 2, 13, 0), (10, 3, 12, -2), (7, 4, 11, -4), (5, 5, 10, -7)]
    for (y, x0, x1, d) in steps:
        c = clamp(tread + d)
        hgt = 3 if y > 5 else 2
        for j in range(hgt):
            t.hl(x0, x1, y + j, c)
        t.hl(x0, x1, y, clamp(c + 2))
        t.hl(x0, x1, y + hgt - 1, clamp(riser + d))
    t.hl(0, 15, 0, clamp(side + 2))
    return t


# ---------------------------------------------------------------- objects

def pillar(style, hi, mid, sh, ol=1, band=None):
    t = Tile()
    if style == "round":
        t.rect(3, 1, 10, 2, mid), t.hl(3, 12, 1, hi), t.rect(4, 3, 8, 1, sh)
        t.rect(5, 4, 6, 8, mid), t.vl(5, 4, 11, hi), t.vl(6, 4, 11, hi), t.vl(9, 4, 11, sh), t.vl(10, 4, 11, sh)
        t.rect(4, 12, 8, 1, mid), t.rect(3, 13, 10, 2, mid), t.hl(3, 12, 13, hi), t.hl(4, 12, 14, sh)
        t.vl(12, 13, 14, sh)
    elif style == "square":
        t.rect(3, 1, 10, 3, mid), t.hl(3, 12, 1, hi), t.hl(3, 12, 3, sh)
        t.rect(4, 4, 8, 8, mid), t.vl(4, 4, 11, hi), t.vl(10, 4, 11, sh), t.vl(11, 4, 11, sh)
        t.rect(3, 12, 10, 3, mid), t.hl(3, 12, 12, hi), t.hl(3, 12, 14, sh)
    elif style == "thin":
        t.hl(3, 12, 1, hi), t.hl(4, 11, 2, mid), t.hl(6, 9, 3, sh)
        t.vl(7, 4, 11, hi), t.vl(8, 4, 11, sh)
        t.hl(6, 9, 12, mid), t.hl(5, 10, 13, hi), t.hl(4, 11, 14, sh)
    elif style == "post":
        t.rect(6, 0, 4, 15, mid), t.vl(6, 0, 14, hi), t.vl(9, 0, 14, sh)
        t.rect(3, 2, 10, 2, mid), t.hl(3, 12, 2, hi), t.hl(4, 12, 3, sh)
        t.set(7, 6, sh), t.set(7, 7, sh), t.set(8, 10, sh), t.set(7, 12, sh)
        t.rect(5, 14, 6, 1, sh)
    elif style == "stalag":
        prof = [0, 0, 1, 1, 1, 2, 2, 2, 3, 3, 3, 4, 4, 5, 5]
        for i, y in enumerate(range(1, 15)):
            hw = prof[i]
            a, b = 7 - hw, 8 + hw
            t.hl(a, b, y, mid)
            t.set(a, y, hi)
            if hw > 0:
                t.set(b, y, sh)
            if hw > 2:
                t.set(a + 1, y, hi), t.set(b - 1, y, sh)
        t.set(6, 9, sh), t.set(9, 12, hi)
    elif style == "mast":
        t.rect(5, 0, 6, 16, mid), t.vl(5, 0, 15, hi), t.vl(6, 0, 15, hi), t.vl(9, 0, 15, sh), t.vl(10, 0, 15, sh)
        t.rect(4, 5, 8, 2, sh), t.hl(4, 11, 5, hi), t.rect(4, 11, 8, 2, sh), t.hl(4, 11, 11, hi)
    elif style == "broken":
        tops = [7, 6, 6, 4, 3, 4]
        for i, x in enumerate(range(5, 11)):
            t.vl(x, tops[i], 11, hi if i < 2 else (sh if i > 3 else mid))
            t.set(x, tops[i], clamp(hi + 1))
        t.rect(4, 12, 8, 1, mid), t.rect(3, 13, 10, 2, mid), t.hl(3, 12, 13, hi), t.hl(4, 12, 14, sh)
        t.vl(12, 13, 14, sh)
    if band is not None:
        for y in band[1:]:
            for x in range(N):
                if t.p[y][x] is not None:
                    t.p[y][x] = band[0]
    t.outline(ol)
    return t


def blob(t, x, y, w, h, hi, mid, sh):
    """A small rounded stone with a lit corner."""
    for j in range(h):
        for i in range(w):
            corner = (i in (0, w - 1)) and (j in (0, h - 1)) and w > 2 and h > 2
            if not corner:
                t.set(x + i, y + j, mid)
    for i in range(1 if w > 2 else 0, max(1, w - 2)):
        t.set(x + i, y, hi)
    t.set(x, y + (1 if h > 2 else 0), hi)
    if h > 2:
        for i in range(1, w - 1):
            t.set(x + i, y + h - 1, sh)
    if w > 3:
        t.set(x + w - 1, y + h - 2, sh)


def rubble(seed, hi, mid, sh, ol=1, n=5):
    t = Tile(seed=seed)
    spots = [(1, 9, 5, 4), (8, 10, 6, 4), (4, 4, 5, 4), (11, 5, 3, 3), (1, 5, 2, 2), (13, 9, 2, 2), (6, 12, 2, 2)]
    keep = spots[:3] + t.r.sample(spots[3:], max(0, n - 3))
    for (x, y, w, h) in sorted(keep, key=lambda s: s[1]):
        one = Tile()
        blob(one, x, y, w, h, hi, mid, sh)
        one.outline(ol)
        t.over(one)
    return t


def boulder(seed, hi, mid, sh, ol=1):
    t = Tile(seed=seed)
    t.ellipse(7.5, 8.5, 6.4, 5.6, mid)
    for y in range(N):
        for x in range(N):
            if t.p[y][x] is None:
                continue
            d = (x - 5) + (y - 6) * 1.2
            if d < -1.5:
                t.p[y][x] = hi
            elif d > 6:
                t.p[y][x] = sh
    t.set(8, 7, sh), t.set(9, 8, sh), t.set(9, 9, sh), t.set(5, 10, sh), t.set(6, 11, sh)
    t.set(4, 5, clamp(hi + 2)), t.set(5, 4, clamp(hi + 2))
    t.outline(ol)
    return t


def flame(t, x, y, big=False):
    """A white flame whose base centre is at (x,y) (two pixels wide at x,x+1)."""
    if big:
        t.stamp(x - 1, y - 4, [" f  ", " ff ", "fff ", "ffff", "ffff"])
    else:
        t.stamp(x, y - 2, ["f ", "ff", "ff"])


def lamp(style, hi, mid, sh, ol=1, glow=15):
    t = Tile()
    if style == "brazier":
        t.vl(4, 10, 14, mid), t.vl(11, 10, 14, mid), t.vl(7, 10, 13, sh), t.vl(8, 10, 13, sh)
        t.set(3, 14, mid), t.set(12, 14, mid)
        t.rect(3, 7, 10, 2, mid), t.hl(3, 12, 7, hi), t.rect(4, 9, 8, 1, sh)
        flame(t, 7, 6, big=True)
        t.set(5, 6, glow), t.set(10, 6, glow), t.set(9, 4, glow)
    elif style == "candle":
        t.vl(7, 7, 13, mid), t.vl(8, 7, 13, sh)
        t.hl(5, 10, 14, mid), t.hl(6, 9, 13, hi)
        t.hl(3, 12, 7, mid), t.hl(3, 12, 6, hi)
        for cx in (3, 7, 11):
            t.rect(cx, 4, 2, 2, 13)
            t.set(cx, 3, glow), t.set(cx, 2, glow), t.set(cx + 1, 3, glow)
    elif style == "lantern":
        t.vl(7, 8, 13, mid), t.vl(8, 8, 13, sh)
        t.hl(5, 10, 14, mid), t.hl(6, 9, 13, hi)
        t.rect(5, 2, 6, 6, mid), t.hl(5, 10, 2, hi), t.hl(5, 10, 7, sh)
        t.rect(6, 3, 4, 4, glow), t.set(9, 6, 12), t.set(9, 5, 12)
        t.hl(6, 9, 1, mid), t.set(7, 0, sh), t.set(8, 0, sh)
    elif style == "orb":
        t.vl(7, 8, 13, hi), t.vl(8, 8, 13, sh)
        t.hl(5, 10, 14, mid), t.hl(6, 9, 13, hi)
        t.hl(6, 9, 7, mid)
        t.ellipse(7.5, 3.5, 3.2, 3.2, glow)
        t.set(9, 5, 12), t.set(10, 4, 12), t.set(8, 6, 12), t.set(9, 6, 12)
    elif style == "torch":
        t.vl(7, 6, 14, mid), t.vl(8, 6, 14, sh)
        t.hl(5, 10, 14, sh), t.hl(6, 9, 13, mid)
        t.rect(6, 5, 4, 2, mid), t.hl(6, 9, 5, hi)
        flame(t, 7, 4, big=True)
    elif style == "crystal":
        t.rect(5, 11, 6, 4, mid), t.hl(5, 10, 11, hi), t.hl(5, 10, 14, sh), t.vl(10, 11, 14, sh)
        t.stamp(4, 1, ["   ff   ", "  fffc  ", " ffffcc ", " fffccc ", " ffcccc ", "  fccc  ", "  fccc  ", "   cc   ", "   cc   ", "   cc   "],
                {"f": glow, "c": 11})
    elif style == "bowl":
        t.rect(6, 12, 4, 3, mid), t.vl(6, 12, 14, hi), t.vl(9, 12, 14, sh), t.hl(5, 10, 14, sh)
        t.rect(3, 8, 10, 2, mid), t.hl(3, 12, 8, hi), t.rect(4, 10, 8, 1, sh), t.rect(5, 11, 6, 1, sh)
        flame(t, 7, 7, big=True)
    elif style == "hang":
        t.vl(3, 1, 14, mid), t.set(2, 14, sh), t.set(4, 14, sh), t.hl(3, 10, 1, mid), t.set(4, 2, sh)
        t.vl(10, 2, 3, sh)
        t.rect(8, 4, 5, 6, mid), t.hl(8, 12, 4, hi), t.hl(8, 12, 9, sh)
        t.rect(9, 5, 3, 4, glow), t.set(11, 8, 12)
    t.outline(ol)
    return t


def water(seed, base, hi=15, lo=None, n=4, dots=None):
    t = Tile(base, seed)
    lo = clamp(base - 2) if lo is None else lo
    rows = [1, 5, 9, 13]
    xs = [1, 9, 4, 12]
    t.r.shuffle(xs)
    for k in range(n):
        y, x = rows[k % 4], xs[k % 4] + t.r.randint(-1, 1)
        w = t.r.randint(3, 5)
        t.hlw(x, w, y, hi)
        t.setw(x - 1, y + 1, hi)
        t.hlw(x + 1, w - 1, y + 1, lo)
        t.hlw(x + 8, 2, y + 2, lo)
    if dots is not None:
        t.speck(dots, 5, only={base})
    return t


def shallows(seed, base, floorc, hi=15, lo=None):
    t = Tile(base, seed)
    lo = clamp(base - 2) if lo is None else lo
    for (x, y, w) in [(2, 2, 3), (10, 6, 4), (4, 11, 3), (12, 14, 2)]:
        t.hlw(x + t.r.randint(-1, 1), w, y, hi)
    for (x, y) in [(7, 3), (1, 7), (13, 10), (8, 13), (4, 15), (14, 1)]:
        x += t.r.randint(-1, 1)
        t.setw(x, y, floorc), t.setw(x + 1, y, floorc), t.setw(x, y + 1, lo)
    return t


def scatter(ground, motifs, spots, pal=None, seed=""):
    """A ground tile with little motifs stamped on it."""
    t = ground.copy(seed)
    for k, (x, y) in enumerate(spots):
        t.stamp(x, y, motifs[k % len(motifs)], pal)
    return t


PAGE = ["9999 ", "9ff9 ", "9fc98", "9999 "]
PAGE2 = [" 999 ", "9ffc9", "9fff9", " 999 "]
