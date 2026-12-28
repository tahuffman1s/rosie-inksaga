#!/usr/bin/env python3
"""The portrait of Duchess the cow (data/script/intro2.ink).
Rewrites the part of data/sprites/intro2.spr after the line `; portraits`; the small sprites
above it are drawn by hand."""
import os
from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
FILE = os.path.join(HERE, "../../data/sprites/intro2.spr")
g = lambda v: v * 17


def new():
    im = Image.new("L", (32, 32), g(14))
    return im, ImageDraw.Draw(im)


def cow(eyes=True, chew=0):
    im, d = new()
    # Shoulders, ears, horns.
    d.ellipse((2, 24, 29, 44), fill=g(15), outline=0)
    d.ellipse((18, 26, 27, 36), fill=g(2))
    for x0, x1 in ((0, 8), (23, 31)):
        d.ellipse((x0, 8, x1, 14), fill=g(12), outline=0)
    d.polygon([(8, 7), (5, 1), (11, 5)], fill=g(9), outline=0)
    d.polygon([(23, 7), (26, 1), (20, 5)], fill=g(9), outline=0)
    # Head, with a dark patch over one eye.
    d.rounded_rectangle((7, 4, 24, 26), 6, fill=g(15), outline=0)
    d.pieslice((15, 5, 27, 17), 90, 300, fill=g(2))
    d.line((24, 9, 24, 20), fill=0)
    if eyes:
        d.rectangle((10, 12, 12, 15), fill=0)
        d.point((10, 12), fill=g(15))
        d.rectangle((19, 12, 21, 15), fill=g(15))
        d.rectangle((20, 13, 21, 15), fill=0)
    else:
        d.line((10, 14, 12, 14), fill=0)
        d.line((19, 14, 21, 14), fill=g(12))
    # The muzzle; it goes from side to side.
    d.ellipse((6 + chew, 18, 25 + chew, 29), fill=g(11), outline=0)
    for x in (11, 19):
        d.rectangle((x + chew, 21, x + 1 + chew, 22), fill=g(2))
    d.line((12 + chew * 2, 26, 19 + chew * 2, 26), fill=g(2))
    # A stalk of hay.
    d.line((19 + chew * 2, 26, 28 + chew, 23), fill=g(4))
    return im


OUT = [("face.folk.duchess.0", cow()), ("face.folk.duchess.0.blink", cow(False)), ("face.folk.duchess.0.talk", cow(True, 1))]
text = open(FILE).read().split("; portraits")[0]
text += "; portraits (tools/art/intro2.py)\n"
for name, im in OUT:
    text += f"@ {name} 32 32\n" + "".join("".join(f"{im.getpixel((x, y)) // 17:x}" for x in range(32)) + "\n" for y in range(32)) + "\n"
open(FILE, "w").write(text)
