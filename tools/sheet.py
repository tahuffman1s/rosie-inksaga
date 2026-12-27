#!/usr/bin/env python3
"""Draws sprites from .spr files onto a contact sheet, so they can be looked at.

    tools/sheet.py OUT.png [--scale N] [--match PREFIX] FILE.spr [FILE.spr ...]

Each sprite is shown at SCALE (default 4) on a checker of two light greys (so that
see-through pixels can be told from white), with its name under it.
Also checks the files: wrong row widths, bad characters and duplicate names are printed.
"""
import sys
from PIL import Image, ImageDraw


def load(path):
    sprites, errors = [], []
    cur = None
    for n, line in enumerate(open(path, encoding="utf-8").read().split("\n"), 1):
        l = line.rstrip()
        if l.startswith("@"):
            p = l[1:].split()
            if len(p) != 3 or not p[1].isdigit() or not p[2].isdigit():
                errors.append(f"{path}:{n}: expected `@ name width height`")
                cur = None
                continue
            cur = {"name": p[0], "w": int(p[1]), "h": int(p[2]), "rows": [], "line": n}
            sprites.append(cur)
        elif l == "" or l.startswith(";"):
            continue
        elif cur is None:
            errors.append(f"{path}:{n}: pixels before a header")
        else:
            if len(l) != cur["w"]:
                errors.append(f"{path}:{n}: {cur['name']}: row is {len(l)} wide, not {cur['w']}")
            bad = [c for c in l if c not in "0123456789abcdef."]
            if bad:
                errors.append(f"{path}:{n}: {cur['name']}: bad characters {''.join(sorted(set(bad)))!r}")
            cur["rows"].append(l)
    for s in sprites:
        if len(s["rows"]) != s["h"]:
            errors.append(f"{path}:{s['line']}: {s['name']}: {len(s['rows'])} rows, not {s['h']}")
    return sprites, errors


def main():
    args = sys.argv[1:]
    scale, match = 4, ""
    out = args.pop(0)
    files = []
    while args:
        a = args.pop(0)
        if a == "--scale":
            scale = int(args.pop(0))
        elif a == "--match":
            match = args.pop(0)
        else:
            files.append(a)
    sprites, errors, seen = [], [], {}
    for f in files:
        s, e = load(f)
        errors += e
        for sp in s:
            if sp["name"] in seen:
                errors.append(f"{f}:{sp['line']}: {sp['name']} is also in {seen[sp['name']]}")
            seen[sp["name"]] = f
        sprites += s
    sprites = [s for s in sprites if s["name"].startswith(match)]
    for e in errors:
        print("ERROR:", e)
    if not sprites:
        print("no sprites")
        return 1
    pad, label = 8, 14
    cell_w = max(max(s["w"] for s in sprites) * scale, 110) + pad
    cols = max(1, min(len(sprites), 1400 // cell_w))
    rows_h, y = [], 0
    for i in range(0, len(sprites), cols):
        h = max(s["h"] for s in sprites[i:i + cols]) * scale + label + pad
        rows_h.append((y, h))
        y += h
    img = Image.new("L", (cols * cell_w + pad, y + pad), 200)
    d = ImageDraw.Draw(img)
    for i, s in enumerate(sprites):
        cx = pad + (i % cols) * cell_w
        cy = pad + rows_h[i // cols][0]
        for py in range(min(s["h"], len(s["rows"]))):
            row = s["rows"][py].ljust(s["w"], ".")
            for px in range(s["w"]):
                c = row[px]
                if c == "." or c not in "0123456789abcdef":
                    v = 215 if (px + py) % 2 else 190
                else:
                    v = int(c, 16) * 17
                d.rectangle([cx + px * scale, cy + py * scale, cx + px * scale + scale - 1, cy + py * scale + scale - 1], fill=v)
        d.text((cx, cy + s["h"] * scale + 1), s["name"][-18:], fill=0)
    img.save(out)
    print(f"{len(sprites)} sprites -> {out} ({img.width}x{img.height}); {len(errors)} errors")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
