#!/usr/bin/env python3
"""Draws a mock scene from a text map with a theme, to look at the tiles together.

    python3 tools/art/tiles_out_mock.py OUT.png THEME MAPFILE [--bw]
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from PIL import Image
import tiles_out as M
import tiles_out_lib as L

CH = {'.': 'ground', ',': 'detail', ':': 'road', '=': 'bridge', '#': 'wall', '^': 'peak', 't': 'tree', 'y': 'bush', '~': 'water',
      '-': 'shallows', '"': 'grass', 'o': 'boulder', '_': 'floor', '+': 'door', '|': 'pillar', '*': 'flowers', '%': 'blank',
      '<': 'up', '>': 'down', 'w': 'well', 's': 'sign', 'b': 'bed', 'c': 'counter', 'h': 'hearth', 'k': 'shelf', 'm': 'table',
      'q': 'stool', 'u': 'barrel', 'v': 'window', 'l': 'lamp', 'g': 'grave', 'a': 'altar', 'i': 'statue', 'f': 'fence',
      'r': 'roof', 'd': 'cave', 'x': 'crate', 'p': 'pot', 'j': 'jars', 'n': 'anvil', 'z': 'rubble', ' ': 'void'}


def main():
    out, theme, mapfile = sys.argv[1:4]
    bw = "--bw" in sys.argv
    T = M.main()
    rows = [l.rstrip("\n") for l in open(mapfile) if l.strip("\n")]
    w = max(len(r) for r in rows)
    rows = [r.ljust(w) for r in rows]
    S = 3
    img = Image.new("L", (w * 16 * S, len(rows) * 16 * S), 255)
    px = img.load()

    def spr(name, x, y, variant=True):
        v = T[theme].get(name) or T["common"][name]
        s = v[(x * 7 + y * 13 + (x * y) % 3) % len(v)] if variant else v[0]
        if name in ("wall", "roof"):
            base = v[0]
            same = y + 1 < len(rows) and CH[rows[y + 1][x]] == name
            s = base + ".top" if same and base + ".top" in L.SPR else s
        return L.SPR[s]

    def draw(s, x, y):
        for j in range(16):
            for i in range(16):
                c = s[j][i]
                if c == ".":
                    continue
                v = int(c, 16) * 17
                if bw:
                    # ordered dither to pure black and white
                    b = [[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]
                    v = 255 if int(c, 16) > b[(y * 16 + j) % 4][(x * 16 + i) % 4] else 0
                for a in range(S):
                    for bb in range(S):
                        px[(x * 16 + i) * S + a, (y * 16 + j) * S + bb] = v

    for y, r in enumerate(rows):
        for x, c in enumerate(r):
            n = CH[c]
            s = spr(n, x, y)
            if any("." in row for row in s):
                draw(spr("ground", x, y), x, y)
            draw(s, x, y)
    img.save(out)


if __name__ == "__main__":
    main()
