#!/usr/bin/env python3
"""Mock scenes for the indoor themes, to look at the tiles in use.

    python3 tools/art/tiles_in_mock.py OUT.png THEME [THEME ...]   (x3, a room and a dungeon each)
"""
import os
import sys
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import sheet  # noqa: E402

NAMES = {'.': 'ground', ',': 'detail', ':': 'road', '=': 'bridge', '#': 'wall', '^': 'peak', '~': 'water',
         '-': 'shallows', '"': 'grass', 'o': 'boulder', '_': 'floor', '+': 'door', '|': 'pillar', '*': 'flowers',
         '<': 'up', '>': 'down', 'k': 'shelf', 'm': 'table', 'v': 'window', 'l': 'lamp', 'g': 'grave', 'a': 'altar',
         'i': 'statue', 'f': 'fence', 'd': 'cave', 'x': 'crate', 'j': 'jars', 'n': 'anvil', 'z': 'rubble', 'b': 'bed'}
OPAQUE_OK = set('.,:=#^~-"_+*<>vd')

ROOM = """
#################
#vv#+#vv#k#vv#d##
#..l.:..,...l..>#
#.|..:....|.....#
#.___:___...z.o.#
#.___:___..@.n..#
#.___:___.......#
+::::::::::::::+#
#.,..:.*..|..|..#
#.@..:.."".---..#
#.i..:..""-~~~-.#
#.g.a:.j..-~~~-.#
#<...:.b.x.-=-..#
######+##########
"""
DUNGEON = """
^^^^^^^^^^^^^^^^^
^####^^^^^#####^^
^#..#^^^^^#.,.#^^
^#.@#######...#^^
^#..::::::+...###
^#..#####:#..z..#
^####^^^#:#.....#
^^^^^^^^#:###d###
^#####^^#:#^^^^^^
^#~~~######^#####
^#~-.::::::##.,>#
^#~-..@.,.:::...#
^#~~-..*..####l.#
^################
"""


def load():
    sprites = {}
    for f in sorted(os.listdir(os.path.join(ROOT, "data", "sprites"))):
        if f.endswith(".spr"):
            s, _ = sheet.load(os.path.join(ROOT, "data", "sprites", f))
            for sp in s:
                sprites[sp["name"]] = sp
    themes, cur = {}, None
    for line in open(os.path.join(ROOT, "data", "db", "themes_in.db")):
        line = line.split("#")[0].strip()
        if line.startswith("[theme"):
            cur = themes.setdefault(line[7:-1].strip(), {})
        elif "=" in line and cur is not None:
            k, v = line.split("=", 1)
            cur[k.strip()] = v.split()
    return sprites, themes


def blit(img, sp, x, y):
    for j, row in enumerate(sp["rows"]):
        for i, ch in enumerate(row):
            if ch != ".":
                v = int(ch, 16) * 17
                img.putpixel((x + i, y + j), v)


PERSON = ["................", ".....111111.....", "....13333331....", "...1333333331...", "...13cccccc31...",
          "...1c1cccc1c1...", "...1cccccccc1...", "....1cc11cc1....", "...1177777711...", "..177777777771..",
          "..17c777777c71..", "..1c17777771c1..", "...117777771....", "....1771771.....", "....1331331.....",
          "....111.111....."]


def scene(sprites, theme, text):
    rows = [r for r in text.split("\n") if r]
    w, h = max(len(r) for r in rows), len(rows)
    rows = [r.ljust(w) for r in rows]
    img = Image.new("L", (w * 16, h * 16), 0)
    for y, row in enumerate(rows):
        for x, ch in enumerate(row):
            if ch == " ":
                continue
            person = ch == "@"
            if person:
                ch = "."
            names = theme.get(NAMES.get(ch, "?"))
            gnames = theme["ground"]
            g = sprites[gnames[(x * 7 + y * 13) % len(gnames)]]
            if ch not in OPAQUE_OK or names is None:
                blit(img, g, x * 16, y * 16)
            if names is None:
                for i in range(3, 13):
                    for j in range(3, 13):
                        img.putpixel((x * 16 + i, y * 16 + j), 90 if (i + j) % 2 else 160)
            else:
                name = names[(x * 7 + y * 13) % len(names)]
                if ch == "#" and y + 1 < h and rows[y + 1][x] == "#" and name + ".top" in sprites:
                    name = names[0] + ".top"
                blit(img, sprites[name], x * 16, y * 16)
            if person:
                blit(img, {"rows": PERSON}, x * 16, y * 16)
    return img


def main():
    out, ids = sys.argv[1], sys.argv[2:]
    sprites, themes = load()
    imgs = []
    for tid in ids:
        a, b = scene(sprites, themes[tid], ROOM), scene(sprites, themes[tid], DUNGEON)
        im = Image.new("L", (a.width + b.width + 8, max(a.height, b.height)), 255)
        im.paste(a, (0, 0)), im.paste(b, (a.width + 8, 0))
        imgs.append(im)
    full = Image.new("L", (imgs[0].width, sum(i.height + 8 for i in imgs)), 255)
    y = 0
    for im in imgs:
        full.paste(im, (0, y))
        y += im.height + 8
    full = full.resize((full.width * 3, full.height * 3), Image.NEAREST)
    full.save(out)


if __name__ == "__main__":
    main()
