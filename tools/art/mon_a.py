#!/usr/bin/env python3
"""Monster sprites, set A (the first 42 rows of BESTIARY "Sprites to draw").

    python3 tools/art/mon_a.py            # writes data/sprites/mon_a.spr
    python3 tools/art/mon_a.py OUT.spr rat blot ...   # only some, to OUT.spr

Toolkit: every body part is a mask drawn with PIL primitives at native size,
auto-outlined in black, lit from the top left, then stamped on the canvas.
The monsters themselves are in mon_a1.py .. mon_a4.py.
"""
import os
import sys
from PIL import Image, ImageDraw, ImageChops

HEX = "0123456789abcdef"
MONSTERS = []  # (name, size, fn) in table order


def mon(name, size):
    def deco(fn):
        MONSTERS.append((name, size, fn))
        return fn
    return deco


# ---- shape builders: each returns fn(draw) -------------------------------
def E(x0, y0, x1, y1):
    return lambda d: d.ellipse([x0, y0, x1, y1], fill=1)


def R(x0, y0, x1, y1):
    return lambda d: d.rectangle([x0, y0, x1, y1], fill=1)


def P(*pts):
    pts = [tuple(p) for p in pts]
    return lambda d: d.polygon(pts, fill=1, outline=1)


def L(pts, w=1):
    pts = [tuple(p) for p in pts]

    def f(d):
        d.line(pts, fill=1, width=w)
        if w >= 3:
            r = (w - 1) / 2
            for x, y in pts:
                d.ellipse([x - r, y - r, x + r, y + r], fill=1)
    return f


def U(*fns):
    def f(d):
        for fn in fns:
            fn(d)
    return f


class Cv:
    def __init__(self, name, w, h=None):
        self.name, self.w, self.h = name, w, h or w
        self.g = [[None] * self.w for _ in range(self.h)]

    def _mask(self, fn, sym):
        im = Image.new("1", (self.w, self.h), 0)
        fn(ImageDraw.Draw(im))
        if sym:
            im = ImageChops.logical_or(im, im.transpose(Image.FLIP_LEFT_RIGHT))
        return im.load()

    def shape(self, fill, fn, sym=False, ol=0, hl=None, sh=None, t=1, cut=None):
        """Stamp a part. fill grey 0..15; ol outline grey or None; hl/sh override
        the highlight/shadow greys (False = none); t = thickness of the shading."""
        w, h = self.w, self.h
        m = self._mask(fn, sym)
        if hl is None:
            hl = min(15, fill + 3)
        if sh is None:
            sh = max(1, fill - 3)

        def inside(x, y):
            return 0 <= x < w and 0 <= y < h and m[x, y]
        if ol is not None:
            for y in range(h):
                for x in range(w):
                    if not m[x, y] and (inside(x - 1, y) or inside(x + 1, y)
                                        or inside(x, y - 1) or inside(x, y + 1)):
                        self.g[y][x] = ol
        for y in range(h):
            for x in range(w):
                if not m[x, y]:
                    continue
                lit = any(not inside(x - k, y) or not inside(x, y - k)
                          for k in range(1, t + 1))
                drk = any(not inside(x + k, y) or not inside(x, y + k)
                          for k in range(1, t + 1))
                c = fill
                if lit and not drk and hl is not False:
                    c = hl
                elif drk and not lit and sh is not False:
                    c = sh
                self.g[y][x] = c

    def px(self, c, *pts, sym=False):
        for x, y in pts:
            for xx in ((x, self.w - 1 - x) if sym else (x,)):
                if 0 <= xx < self.w and 0 <= y < self.h:
                    self.g[y][xx] = c

    def ln(self, c, pts, sym=False, w=1):
        im = Image.new("1", (self.w, self.h), 0)
        ImageDraw.Draw(im).line([tuple(p) for p in pts], fill=1, width=w)
        if sym:
            im = ImageChops.logical_or(im, im.transpose(Image.FLIP_LEFT_RIGHT))
        m = im.load()
        for y in range(self.h):
            for x in range(self.w):
                if m[x, y]:
                    self.g[y][x] = c

    def on(self, c, pts, sym=False):
        """Like px but only over pixels that are already painted (texture)."""
        for x, y in pts:
            for xx in ((x, self.w - 1 - x) if sym else (x,)):
                if 0 <= xx < self.w and 0 <= y < self.h and self.g[y][xx] is not None:
                    self.g[y][xx] = c

    def lnon(self, c, pts, sym=False):
        """Line drawn only over painted, non-outline pixels."""
        im = Image.new("1", (self.w, self.h), 0)
        ImageDraw.Draw(im).line([tuple(p) for p in pts], fill=1)
        if sym:
            im = ImageChops.logical_or(im, im.transpose(Image.FLIP_LEFT_RIGHT))
        m = im.load()
        for y in range(self.h):
            for x in range(self.w):
                if m[x, y] and self.g[y][x] not in (None, 0):
                    self.g[y][x] = c

    def pat(self, x0, y0, rows, sym=False):
        for j, row in enumerate(rows):
            for i, ch in enumerate(row):
                if ch == " " or ch == ".":
                    continue
                self.px(None if ch == "_" else HEX.index(ch), (x0 + i, y0 + j), sym=sym)

    def eye(self, x, y, sym=False, white=15, pupil=0, big=False):
        """A white eye with a pupil at its lower right (looks at the viewer)."""
        if big:
            self.px(white, (x, y), (x + 1, y), (x, y + 1), sym=sym)
            self.px(pupil, (x + 1, y + 1), sym=sym)
        else:
            self.px(white, (x, y), sym=sym)
            self.px(pupil, (x + 1, y), sym=sym)

    def seal(self, col=0):
        """Outline any painted pixel that touches the see-through background."""
        w, h, g = self.w, self.h, self.g
        add = []
        for y in range(h):
            for x in range(w):
                if g[y][x] is None:
                    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                        xx, yy = x + dx, y + dy
                        if 0 <= xx < w and 0 <= yy < h and g[yy][xx] not in (None, 0, 1):
                            add.append((x, y))
                            break
        for x, y in add:
            g[y][x] = col

    def text(self):
        rows = ["".join("." if v is None else HEX[v] for v in r) for r in self.g]
        return "@ mon.%s %d %d\n%s\n" % (self.name, self.w, self.h, "\n".join(rows))


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    sys.path.insert(0, here)
    import mon_a1, mon_a2, mon_a3, mon_a4  # noqa: F401  (they register monsters)
    args = sys.argv[1:]
    out = os.path.join(here, "..", "..", "data", "sprites", "mon_a.spr")
    want = None
    if args:
        out, want = args[0], set(args[1:])
    parts = ["; Monsters, set A. Generated by tools/art/mon_a.py - edit the generator.\n"]
    for name, size, fn in MONSTERS:
        if want and name not in want:
            continue
        c = Cv(name, size)
        fn(c)
        parts.append(c.text())
    open(out, "w").write("\n".join(parts))
    print("wrote", os.path.normpath(out), len(parts) - 1, "sprites")


if __name__ == "__main__":
    sys.modules["mon_a"] = sys.modules["__main__"]
    main()
