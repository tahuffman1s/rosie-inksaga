"""Small pixel-art toolkit for the 'monsters B' sprites (see mon_b.py).

A sprite is built from *parts*: each part is a mask made of simple shapes,
filled with a base grey, lit from the top left (highlight edge, shadow edge)
and ringed with a black outline.  Later parts cover earlier ones, so limbs keep
their own outlines.  Details (eyes, cracks, teeth) are then put on flat.
"""
import random
from PIL import Image, ImageDraw, ImageChops

T = 255
HEX = "0123456789abcdef"
REG = []


def mon(name, size):
    def deco(fn):
        REG.append((name, size, fn))
        return fn
    return deco


# shape descriptors
def E(x0, y0, x1, y1):
    return ("e", x0, y0, x1, y1)


def R(x0, y0, x1, y1):
    return ("r", x0, y0, x1, y1)


def P(*pts):
    return ("p", list(pts))


def L(pts, w=1):
    return ("l", list(pts), w)


def _shift(m, dx, dy):
    o = Image.new("L", m.size, 0)
    o.paste(m, (dx, dy))
    return o


class C:
    def __init__(s, name, w, h=None):
        s.name, s.w, s.h = name, w, h or w
        s.im = Image.new("L", (s.w, s.h), T)

    # ---- masks
    def mask(s, shapes, mirror=False):
        m = Image.new("L", (s.w, s.h), 0)
        d = ImageDraw.Draw(m)
        if isinstance(shapes, tuple):
            shapes = [shapes]
        for sh in shapes:
            k = sh[0]
            if k == "e":
                d.ellipse(sh[1:5], fill=255)
            elif k == "r":
                d.rectangle(sh[1:5], fill=255)
            elif k == "p":
                d.polygon(sh[1], fill=255, outline=255)
            elif k == "l":
                pts, w = sh[1], sh[2]
                d.line(pts, fill=255, width=w)
                if w >= 3:
                    r = (w - 1) / 2.0
                    for (x, y) in pts:
                        d.ellipse((x - r, y - r, x + r, y + r), fill=255)
        if mirror:
            m = ImageChops.lighter(m, m.transpose(Image.FLIP_LEFT_RIGHT))
        return m

    def _paint(s, m, v):
        s.im.paste(v, (0, 0), m)

    # ---- an outlined, shaded part
    def part(s, base, shapes, hi=None, lo=None, hl=1, sh=1, ol=0, mirror=False, m=None):
        if m is None:
            m = s.mask(shapes, mirror)
        if hi is None:
            hi = min(15, base + 3)
        if lo is None:
            lo = max(1, base - 3)
        if ol is not None:
            ring = m
            for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                ring = ImageChops.lighter(ring, _shift(m, dx, dy))
            s._paint(ring, ol)
        s._paint(m, base)
        if hl:
            h = ImageChops.subtract(m, _shift(m, hl, hl))
            s._paint(h, hi)
        if sh:
            d = ImageChops.subtract(m, _shift(m, -sh, -sh))
            s._paint(d, lo)
        return m

    # ---- flat details
    def fill(s, v, shapes, mirror=False, clip=None):
        m = s.mask(shapes, mirror)
        if clip is not None:
            m = ImageChops.darker(m, clip)
        s._paint(m, v)
        return m

    def ln(s, v, pts, w=1, mirror=False, clip=None):
        return s.fill(v, L(pts, w), mirror, clip)

    def px(s, v, *pts, mirror=False):
        for (x, y) in pts:
            for xx in ((x, s.w - 1 - x) if mirror else (x,)):
                if 0 <= xx < s.w and 0 <= y < s.h:
                    s.im.putpixel((xx, y), v)

    def speck(s, m, v, n, seed=1, inset=1):
        """n random pixels of grey v inside mask m (not on its edge)."""
        rnd = random.Random(seed)
        inner = m
        for i in range(inset):
            e = inner
            for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                e = ImageChops.darker(e, _shift(inner, dx, dy))
            inner = e
        pts = [(x, y) for y in range(s.h) for x in range(s.w) if inner.getpixel((x, y))]
        rnd.shuffle(pts)
        for p in pts[:n]:
            s.im.putpixel(p, v)

    def eye(s, x, y, w=3, h=3, px=1, py=1, white=15, pupil=0, rim=None, mirror=False):
        """white box at x,y (w by h) with a pupil at offset px,py."""
        for mx in ((False, True) if mirror else (False,)):
            x0 = s.w - x - w if mx else x
            ppx = w - 1 - px if mx else px
            if rim is not None:
                ImageDraw.Draw(s.im).rectangle((x0 - 1, y - 1, x0 + w, y + h), fill=rim)
            ImageDraw.Draw(s.im).rectangle((x0, y, x0 + w - 1, y + h - 1), fill=white)
            if pupil is not None:
                s.im.putpixel((x0 + ppx, y + py), pupil)

    def glow(s, x, y, r, core=15, halo=12):
        """a small glowing spot: halo disc with a white core."""
        d = ImageDraw.Draw(s.im)
        d.ellipse((x - r, y - r, x + r, y + r), fill=halo)
        r2 = max(0, r - 1)
        d.ellipse((x - r2, y - r2, x + r2, y + r2), fill=core)

    # ---- output
    def settle(s):
        """centre horizontally and drop to the bottom row."""
        bb = Image.eval(s.im, lambda v: 0 if v == T else 255).getbbox()
        if not bb:
            return
        dx = (s.w - (bb[2] - bb[0])) // 2 - bb[0]
        dy = s.h - bb[3]
        o = Image.new("L", s.im.size, T)
        o.paste(s.im, (dx, dy))
        s.im = o
        return bb

    def rows(s):
        out = []
        for y in range(s.h):
            out.append("".join("." if (v := s.im.getpixel((x, y))) == T else HEX[v] for x in range(s.w)))
        return out


def write(path, header):
    lines = [header]
    for name, size, fn in REG:
        c = C("mon." + name, size)
        fn(c)
        bb = c.settle()
        if bb and ((bb[2] - bb[0]) < size * 0.75 and (bb[3] - bb[1]) < size * 0.75):
            print("small:", name, bb)
        lines.append("")
        lines.append(f"@ {c.name} {c.w} {c.h}")
        lines += c.rows()
    open(path, "w").write("\n".join(lines) + "\n")


def TP(pts, w0, w1):
    """a tapering limb along a polyline, from width w0 to w1: a list of discs."""
    import math
    segs = [(pts[i], pts[i + 1]) for i in range(len(pts) - 1)]
    total = sum(math.dist(a, b) for a, b in segs) or 1
    out, run = [], 0.0
    for a, b in segs:
        d = math.dist(a, b)
        n = max(1, int(d * 1.5))
        for i in range(n + 1):
            t = i / n
            f = (run + d * t) / total
            r = (w0 + (w1 - w0) * f - 1) / 2.0
            x, y = a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t
            out.append(("e", x - r, y - r, x + r, y + r))
        run += d
    return out
