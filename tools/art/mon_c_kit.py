"""Toolkit for the monsters-C sprites: masks are sets of (x, y); shapes are put
on a sprite with a black outline and a rim light (top left) / rim shadow (bottom right)."""
import math, random
from PIL import Image, ImageDraw

SPRITES = []


def E(cx, cy, rx, ry):
    m = set()
    for y in range(int(cy - ry) - 1, int(cy + ry) + 2):
        for x in range(int(cx - rx) - 1, int(cx + rx) + 2):
            if ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 <= 1.0:
                m.add((x, y))
    return m


def P(pts):
    xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
    x0, y0 = int(min(xs)) - 1, int(min(ys)) - 1
    w, h = int(max(xs)) - x0 + 3, int(max(ys)) - y0 + 3
    im = Image.new("1", (w, h), 0)
    ImageDraw.Draw(im).polygon([(x - x0, y - y0) for x, y in pts], fill=1, outline=1)
    px = im.load()
    return {(x + x0, y + y0) for y in range(h) for x in range(w) if px[x, y]}


def R(x0, y0, x1, y1):
    return {(x, y) for y in range(int(y0), int(y1) + 1) for x in range(int(x0), int(x1) + 1)}


def smooth(pts, n=2):
    for _ in range(n):
        q = [pts[0]]
        for a, b in zip(pts, pts[1:]):
            q.append((a[0] * .75 + b[0] * .25, a[1] * .75 + b[1] * .25))
            q.append((a[0] * .25 + b[0] * .75, a[1] * .25 + b[1] * .75))
        q.append(pts[-1])
        pts = q
    return pts


def L(pts, w=1, w1=None, sm=0):
    """Thick polyline; width tapers from w to w1. sm>0 rounds the corners."""
    if sm:
        pts = smooth(list(pts), sm)
    if w1 is None:
        w1 = w
    segs = list(zip(pts, pts[1:]))
    tot = sum(math.hypot(b[0] - a[0], b[1] - a[1]) for a, b in segs) or 1
    m, done = set(), 0
    for a, b in segs:
        d = math.hypot(b[0] - a[0], b[1] - a[1])
        n = max(1, int(d * 2))
        for i in range(n + 1):
            t = i / n
            x, y = a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t
            ww = w + (w1 - w) * ((done + d * t) / tot)
            if ww <= 1.2:
                m.add((int(round(x)), int(round(y))))
            else:
                r = ww / 2
                for yy in range(int(y - r) - 1, int(y + r) + 2):
                    for xx in range(int(x - r) - 1, int(x + r) + 2):
                        if (xx - x) ** 2 + (yy - y) ** 2 <= r * r:
                            m.add((xx, yy))
        done += d
    return m


def grow(m, n=1):
    for _ in range(n):
        m = m | {(x + dx, y + dy) for x, y in m for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))}
    return m


def edge(m):
    return {(x, y) for x, y in m if not {(x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)} <= m}


def col(c):
    return c if isinstance(c, int) else int(c, 16)


class S:
    def __init__(s, w, h):
        s.w, s.h = w, h
        s.g = [[-1] * w for _ in range(h)]

    def mir(s, m):
        return {(s.w - 1 - x, y) for x, y in m}

    def set(s, x, y, c):
        if 0 <= x < s.w and 0 <= y < s.h:
            s.g[y][x] = c

    def get(s, x, y):
        return s.g[y][x] if 0 <= x < s.w and 0 <= y < s.h else -1

    def put(s, m, base, hi=None, lo=None, o="0", k=1, m2=False, klo=None):
        """Fill mask m. o: outline colour or None. hi/lo: rim colours, k wide. m2: also mirrored."""
        if m2:
            m = m | s.mir(m)
        if o is not None:
            oc = col(o)
            for x, y in m:
                for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                    if (x + dx, y + dy) not in m:
                        s.set(x + dx, y + dy, oc)
        klo = klo or k
        for x, y in m:
            c = base
            h = hi is not None and not all((x - i, y - i) in m for i in range(1, k + 1))
            l = lo is not None and not all((x + i, y + i) in m for i in range(1, klo + 1))
            if h and not l:
                c = hi
            elif l and not h:
                c = lo
            s.set(x, y, col(c))
        return m

    def px(s, x, y, c, m2=False):
        s.set(x, y, col(c))
        if m2:
            s.set(s.w - 1 - x, y, col(c))

    def pxs(s, pts, c, m2=False):
        for x, y in pts:
            s.px(x, y, c, m2)

    def ln(s, pts, c, w=1, m2=False, sm=0):
        m = L(pts, w, sm=sm)
        if m2:
            m |= s.mir(m)
        for x, y in m:
            s.set(x, y, col(c))

    def cut(s, m):
        for x, y in m:
            s.set(x, y, -1)

    def dith(s, m, c=None, par=0):
        """Checker over mask: sets every other pixel to c (None: see-through)."""
        for x, y in m:
            if (x + y) % 2 == par:
                s.set(x, y, -1 if c is None else col(c))

    def scr(s, x0, x1, y, c, seed=0):
        """A line of 'handwriting': broken dashes."""
        r = random.Random(seed * 131 + y * 7 + x0)
        x = x0
        while x <= x1:
            n = r.choice((1, 2, 2, 3))
            for i in range(n):
                if x + i <= x1:
                    s.set(x + i, y, col(c))
            x += n + 1

    def ol(s, c="0", only=None):
        """Outline whatever is not outlined yet."""
        add = []
        for y in range(s.h):
            for x in range(s.w):
                if s.g[y][x] == -1 and any(s.get(x + dx, y + dy) > (0 if only is None else -1) and
                                           (only is None or s.get(x + dx, y + dy) in only)
                                           for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1))):
                    add.append((x, y))
        for x, y in add:
            s.g[y][x] = col(c)

    def blit(s, x0, y0, rows):
        """Hand-typed pixels: rows of sprite characters, '.' leaves what is there."""
        for j, row in enumerate(rows):
            for i, ch in enumerate(row):
                if ch != ".":
                    s.set(x0 + i, y0 + j, int(ch, 16))

    def rows(s):
        return ["".join("." if v < 0 else "0123456789abcdef"[v] for v in r) for r in s.g]


def sprite(name, w, h=None):
    def deco(fn):
        SPRITES.append((name, w, h or w, fn))
        return fn
    return deco


def write(path):
    out = ["; Monsters C (rows 85-125 of the bestiary). Generated by tools/art/mon_c.py: edit that, not this.", ""]
    for name, w, h, fn in SPRITES:
        s = S(w, h)
        fn(s)
        out.append(f"@ {name} {w} {h}")
        out += s.rows()
        out.append("")
    open(path, "w").write("\n".join(out))


def robed(s, robe=("5", "8", "3"), face=("e", "f", "b"), hood=None, cx=15.5, hy=8, hr=5.5, sh=6.5, hem=10,
          top=13, bot=30, o="0", feet=True):
    """A front-facing robed figure: robe trapezoid, optional hood, round head. Returns (robe, head) masks."""
    rb = P([(cx - sh, top + 2), (cx - sh + 2, top), (cx + sh - 2, top), (cx + sh, top + 2), (cx + hem, bot), (cx - hem, bot)])
    s.put(rb, robe[0], robe[1], robe[2], o=o, k=2)
    if hood:
        hd = E(cx, hy, hr + 2, hr + 2.3) | P([(cx - hr - 2, hy), (cx + hr + 2, hy), (cx + sh - 1, top + 2), (cx - sh + 1, top + 2)])
        s.put(hd, hood[0], hood[1], hood[2], o=o, k=2)
    h = E(cx, hy + (0.5 if hood else 0), hr - (0.8 if hood else 0), hr + (0.3 if hood else 0))
    s.put(h, face[0], face[1], face[2], o=o)
    return rb, h
