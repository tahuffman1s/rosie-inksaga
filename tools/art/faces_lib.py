"""Small layer toolkit for 32x32 portraits and icons (see faces.py, icons.py)."""
import math
from PIL import Image, ImageDraw

T = 255
HEX = "0123456789abcdef"


class L:
    def __init__(s, w=32, h=None):
        s.w, s.h = w, h or w
        s.im = Image.new("L", (s.w, s.h), T)
        s.d = ImageDraw.Draw(s.im)

    def ell(s, x0, y0, x1, y1, c, o=None):
        s.d.ellipse((x0, y0, x1, y1), fill=c, outline=o); return s

    def rect(s, x0, y0, x1, y1, c, o=None):
        s.d.rectangle((x0, y0, x1, y1), fill=c, outline=o); return s

    def poly(s, pts, c, o=None):
        s.d.polygon(pts, fill=c, outline=o); return s

    def line(s, pts, c, w=1):
        s.d.line(pts, fill=c, width=w); return s

    def px(s, c, *pts):
        for x, y in pts:
            if 0 <= x < s.w and 0 <= y < s.h:
                s.im.putpixel((x, y), c)
        return s

    def get(s, x, y):
        if 0 <= x < s.w and 0 <= y < s.h:
            return s.im.getpixel((x, y))
        return T

    def rows(s, x, y, pat, pal=None, mirror=False, only=False):
        """pat: list of strings; hex digit = that grey, letters from pal, '.' skip,
        '_' erase. mirror: also draw flipped about the centre line.
        only: draw only on pixels already filled."""
        pal = pal or {}
        for j, r in enumerate(pat):
            for i, ch in enumerate(r):
                if ch == ".":
                    continue
                c = T if ch == "_" else (pal[ch] if ch in pal else HEX.index(ch))
                for xx in ([x + i, s.w - 1 - (x + i)] if mirror else [x + i]):
                    if only and s.get(xx, y + j) == T:
                        continue
                    s.px(c, (xx, y + j))
        return s

    def shade_right(s, src, c, depth=2, also_bottom=False):
        """paint c on filled pixels of colour src near the right (and bottom) edge."""
        im = s.im.copy()
        for y in range(s.h):
            for x in range(s.w):
                if im.getpixel((x, y)) != src:
                    continue
                edge = any((x + k >= s.w) or im.getpixel((x + k, y)) == T for k in range(1, depth + 1))
                if also_bottom and not edge:
                    edge = (y + 1 >= s.h) or im.getpixel((x, y + 1)) == T
                if edge:
                    s.im.putpixel((x, y), c)
        return s

    def lit_left(s, src, c, depth=1):
        im = s.im.copy()
        for y in range(s.h):
            for x in range(s.w):
                if im.getpixel((x, y)) != src:
                    continue
                if any((x - k < 0) or im.getpixel((x - k, y)) == T for k in range(1, depth + 1)) or \
                        (y - 1 < 0 or im.getpixel((x, y - 1)) == T):
                    s.im.putpixel((x, y), c)
        return s

    def head(s, c, top=5, bot=23, hw=7, jawy=17, chinw=3, cx=16, ry=None, square=0.0):
        """scanline head: skull ellipse above, tapering jaw below. cx is the first
        pixel right of the centre line."""
        ry = ry or (jawy - top) * 0.75
        for y in range(top, bot + 1):
            if y < top + ry:
                t = (top + ry - y - 0.5) / ry
                w = hw * math.sqrt(max(0.0, 1 - t * t))
            elif y <= jawy:
                w = hw
            else:
                t = (y - jawy) / max(1, bot - jawy)
                e = 1.6 + square * 3
                w = chinw + (hw - chinw) * (1 - t ** e)
            w = max(1, int(round(w)))
            s.d.line((cx - w, y, cx + w - 1, y), fill=c)
        return s


def comp(base, layer, outline=1):
    """draw layer on base; outline: grey to ring the layer's shape with (or None)."""
    w, h = layer.w, layer.h
    src = layer.im
    if outline is not None:
        for y in range(h):
            for x in range(w):
                if src.getpixel((x, y)) != T:
                    continue
                for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                    xx, yy = x + dx, y + dy
                    if 0 <= xx < w and 0 <= yy < h and src.getpixel((xx, yy)) != T:
                        base.im.putpixel((x, y), outline)
                        break
    for y in range(h):
        for x in range(w):
            v = src.getpixel((x, y))
            if v != T:
                base.im.putpixel((x, y), v)
    return base


def stack(size, layers, bg=None):
    b = L(size[0], size[1]) if isinstance(size, tuple) else L(size)
    if bg is not None:
        b.rect(0, 0, b.w, b.h, bg)
    for it in layers:
        if isinstance(it, tuple):
            comp(b, it[0], it[1])
        else:
            comp(b, it)
    return b


def emit(f, name, layer):
    f.write(f"@ {name} {layer.w} {layer.h}\n")
    for y in range(layer.h):
        f.write("".join("." if (v := layer.im.getpixel((x, y))) == T else HEX[v] for x in range(layer.w)) + "\n")
    f.write("\n")
