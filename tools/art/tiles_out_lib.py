"""Helpers for the outdoor tile generator (tiles_out*.py).

A tile is a 16x16 grid (list of lists) of characters: 0-9a-f greys, '.' see-through.
"""
import random

HEX = "0123456789abcdef"
SPR = {}      # name -> rows
ORDER = []    # names in the order they were made
ERRORS = []


def put(name, g):
    rows = ["".join(r) for r in g]
    if len(rows) != 16 or any(len(r) != 16 for r in rows):
        ERRORS.append(f"{name}: bad size {[len(r) for r in rows]}")
    for r in rows:
        for c in r:
            if c not in HEX + ".":
                ERRORS.append(f"{name}: bad char {c!r}")
    if name in SPR:
        ERRORS.append(f"{name}: twice")
    else:
        ORDER.append(name)
    SPR[name] = rows
    return g


def art(text):
    """Rows of a hand-drawn tile from a block of text."""
    rows = [l.strip() for l in text.strip().split("\n")]
    return [list(r) for r in rows]


def A(name, text):
    g = art(text)
    return put(name, g)


def grid(c="."):
    return [[c] * 16 for _ in range(16)]


def copy(g):
    return [r[:] for r in g]


def sh(c, d):
    """A grey shifted by d steps."""
    if c == ".":
        return c
    return HEX[max(0, min(15, HEX.index(c) + d))]


def remap(g, m):
    """Change greys: m is a dict char->char, or a string of pairs 'a7 c9'."""
    if isinstance(m, str):
        m = {p[0]: p[1] for p in m.split()}
    return [[m.get(c, c) for c in r] for r in g]


def shift(g, d, keep="01"):
    return [[c if c in keep else sh(c, d) for c in r] for r in g]


def over(base, top):
    """top drawn over base."""
    g = copy(base)
    for y in range(16):
        for x in range(16):
            if top[y][x] != ".":
                g[y][x] = top[y][x]
    return g


def mirror(g):
    return [r[::-1] for r in g]


def P(g, x, y, c):
    g[y % 16][x % 16] = c


def R(g, x0, y0, x1, y1, c):
    for y in range(y0, y1 + 1):
        for x in range(x0, x1 + 1):
            P(g, x, y, c)


def H(g, x0, x1, y, c):
    for x in range(x0, x1 + 1):
        P(g, x, y, c)


def V(g, x, y0, y1, c):
    for y in range(y0, y1 + 1):
        P(g, x, y, c)


def rng(seed):
    return random.Random(seed)


def scatter(r, n, mind, tries=400):
    """n points on the 16x16 torus, at least mind apart."""
    pts = []
    for _ in range(tries):
        if len(pts) >= n:
            break
        x, y = r.randrange(16), r.randrange(16)
        ok = True
        for (a, b) in pts:
            dx = min(abs(a - x), 16 - abs(a - x))
            dy = min(abs(b - y), 16 - abs(b - y))
            if dx * dx + dy * dy < mind * mind:
                ok = False
                break
        if ok:
            pts.append((x, y))
    return pts


def speck(g, r, n, c, mind=2):
    for (x, y) in scatter(r, n, mind):
        P(g, x, y, c)


MARKS = {
    "v": [(0, 0), (1, 1), (2, 0)],
    "i": [(0, 0), (0, 1)],
    "/": [(0, 1), (1, 0)],
    "\\": [(0, 0), (1, 1)],
    "w": [(0, 0), (1, 1), (2, 0), (3, 1), (4, 0)],
    "-": [(0, 0), (1, 0)],
    "=": [(0, 0), (1, 0), (2, 0)],
    "o": [(0, 0), (1, 0), (0, 1), (1, 1)],
    "^": [(0, 1), (1, 0), (2, 1)],
    "u": [(0, 0), (0, 1), (1, 2), (2, 1), (2, 0)],
    ".": [(0, 0)],
    "y": [(0, 0), (2, 0), (1, 1), (1, 2)],
    "~": [(0, 1), (1, 0), (2, 0), (3, 1)],
    "c": [(0, 1), (1, 0), (2, 0), (3, 0), (4, 1)],
}


def mark(g, x, y, kind, c):
    for (dx, dy) in MARKS[kind]:
        P(g, x + dx, y + dy, c)


def marks(g, r, n, kinds, c, mind=4):
    for (x, y) in scatter(r, n, mind):
        mark(g, x, y, r.choice(kinds), c)


def ground(seed, base, kinds="v/i", c="a", n=7, hi=None, nhi=4, lo=None, nlo=0, mind=4):
    """A light ground with sparse marks."""
    r = rng(seed)
    g = grid(base)
    if lo:
        speck(g, r, nlo, lo, 3)
    if hi:
        speck(g, r, nhi, hi, 3)
    if n:
        marks(g, r, n, list(kinds), c, mind)
    return g


def bricks(seed, base, joint, hi=None, lo=None, bh=4, bw=8, vary=0, stagger=None, top_hi=True):
    """Courses of blocks. Tiles when 16 % bh == 0 and 16 % bw == 0."""
    r = rng(seed)
    g = grid(base)
    if stagger is None:
        stagger = bw // 2
    for row in range(16 // bh):
        y0 = row * bh
        off = (row % 2) * stagger
        for b in range(16 // bw):
            x0 = off + b * bw
            col = sh(base, r.choice([-vary, 0, 0, vary])) if vary else base
            for y in range(y0, y0 + bh - 1):
                for x in range(x0 + 1, x0 + bw):
                    P(g, x, y, col)
            if hi and top_hi:
                H(g, x0 + 1, x0 + bw - 1, y0, hi if not vary else sh(col, HEX.index(hi) - HEX.index(base)))
            if lo:
                H(g, x0 + 1, x0 + bw - 1, y0 + bh - 2, lo)
            V(g, x0, y0, y0 + bh - 2, joint)
        H(g, 0, 15, y0 + bh - 1, joint)
    return g


def cobbles(seed, tones, joint, hi=None, bh=4, bw=4):
    """Rounded small stones, staggered."""
    r = rng(seed)
    g = grid(joint)
    for row in range(16 // bh):
        y0 = row * bh
        off = (row % 2) * (bw // 2)
        for b in range(16 // bw):
            x0 = off + b * bw
            col = r.choice(tones)
            for y in range(y0, y0 + bh - 1):
                for x in range(x0, x0 + bw - 1):
                    P(g, x, y, col)
            if hi:
                P(g, x0, y0, hi)
                if bw > 3:
                    P(g, x0 + 1, y0, hi)
    return g


def planks(seed, base, joint, grain=None, hi=None, bh=4, vertical=False, ends=True, nails=None):
    r = rng(seed)
    g = grid(base)
    for row in range(16 // bh):
        y0 = row * bh
        H(g, 0, 15, y0 + bh - 1, joint)
        if hi:
            H(g, 0, 15, y0, hi)
        if grain:
            for _ in range(2):
                x = r.randrange(16)
                ln = r.randrange(2, 5)
                H(g, x, x + ln, y0 + 1 + r.randrange(max(1, bh - 2)), grain)
        if ends:
            x = (row * 5 + 3 + r.randrange(3)) % 16
            V(g, x, y0, y0 + bh - 2, joint)
            if nails:
                P(g, x + 1, y0 + 1, nails)
                P(g, x - 1, y0 + 1, nails)
    if vertical:
        g = [[g[x][y] for x in range(16)] for y in range(16)]
    return g


def water(seed, base, wave, deep=None, n=4, kinds="c~", nd=3):
    r = rng(seed)
    g = grid(base)
    pts = scatter(r, n + nd, 5)
    for i, (x, y) in enumerate(pts):
        if i < n:
            k = r.choice(list(kinds))
            mark(g, x, y, k, wave)
            if deep:
                for (dx, dy) in MARKS[k]:
                    if g[(y + dy + 1) % 16][(x + dx) % 16] == base:
                        P(g, x + dx, y + dy + 1, deep)
        elif deep:
            mark(g, x, y, "=", deep)
    return g


def outline(g, c="1"):
    """Darkens see-through pixels that touch the shape? No: marks the shape's own edge."""
    o = copy(g)
    for y in range(16):
        for x in range(16):
            if g[y][x] == ".":
                continue
            for (dx, dy) in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                nx, ny = x + dx, y + dy
                if nx < 0 or ny < 0 or nx > 15 or ny > 15 or g[ny][nx] == ".":
                    o[y][x] = c
                    break
    return o


def roll(g, dx, dy):
    return [[g[(y - dy) % 16][(x - dx) % 16] for x in range(16)] for y in range(16)]


def write_spr(path, header):
    with open(path, "w") as f:
        f.write(header)
        for n in ORDER:
            f.write(f"\n@ {n} 16 16\n")
            f.write("\n".join(SPR[n]) + "\n")
