#!/usr/bin/env python3
"""Generates the indoor tiles: data/sprites/tiles_in.spr and data/db/themes_in.db.

    python3 tools/art/tiles_in.py

Every sprite is `tile.in.<theme>.<what>`. Edit a theme function, run, then look:
    python3 tools/sheet.py /tmp/x.png --scale 6 --match tile.in.hall data/sprites/tiles_in.spr
    python3 tools/art/tiles_in_mock.py /tmp/mock.png hall
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tiles_in_lib import *  # noqa: E402,F403

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SPRITES = {}  # name -> Tile, in order
THEMES = []


class Theme:
    def __init__(self, tid, note=""):
        self.id, self.note = tid, note
        self.lines = {}  # tile name -> [sprite names]
        self.sky = self.ground_bg = None
        THEMES.append(self)

    def sprite(self, suffix, tile):
        name = f"tile.in.{self.id}.{suffix}"
        assert name not in SPRITES, name
        SPRITES[name] = tile
        return name

    def put(self, key, tile, suffix=None):
        """Add a sprite for the map tile `key` (a further call adds a variant)."""
        have = self.lines.setdefault(key, [])
        if suffix is None:
            suffix = key if not have else f"{key}.{len(have) + 1}"
        have.append(self.sprite(suffix, tile))
        return tile

    def alias(self, key, other):
        self.lines[key] = list(self.lines[other]) if other in self.lines else [f"tile.in.{self.id}.{other}"]

    def walls(self, tex, facetile, toptile, far=None):
        self.put("wall", facetile)
        self.sprite("wall.top", toptile)
        self.lines["peak"] = [f"tile.in.{self.id}.wall.top"]
        self.sky = self.sprite("far", far if far is not None else tex)

    def wall_variant(self, facetile):
        """A further wall face; it gets a copy of the top, in case the game asks for `<variant>.top`."""
        n = len(self.lines["wall"]) + 1
        self.lines["wall"].append(self.sprite(f"wall.{n}", facetile))
        self.sprite(f"wall.{n}.top", SPRITES[f"tile.in.{self.id}.wall.top"].copy())

    def grounds(self, tiles):
        for t in tiles:
            self.put("ground", t)
        self.ground_bg = self.lines["ground"][0]


def carpet(seed, base, line, dot, style="lattice"):
    t = Tile(base, seed)
    for y in range(N):
        for x in range(N):
            if style == "lattice":
                if (x + y) % 8 == 0 or (x - y) % 8 == 0:
                    t.p[y][x] = line
                if (x % 8, y % 8) in ((4, 0), (0, 4)):
                    t.p[y][x] = dot
            elif style == "cross":
                if (x % 8, y % 8) in ((3, 4), (5, 4), (4, 3), (4, 5)):
                    t.p[y][x] = line
                if (x % 8, y % 8) == (4, 4) or (x % 8, y % 8) == (0, 0):
                    t.p[y][x] = dot
            elif style == "weave":
                if (x // 2 + y // 2) % 2 == 0 and y % 2 == 0:
                    t.p[y][x] = line
                if (x % 4, y % 4) == (1, 3):
                    t.p[y][x] = dot
            elif style == "diamond":
                d = abs(x % 8 - 3.5) + abs(y % 8 - 3.5)
                if d == 3 or d == 4:
                    t.p[y][x] = line
                if d <= 1:
                    t.p[y][x] = dot
            elif style == "stripe":
                if y % 4 == 0:
                    t.p[y][x] = line
                if y % 4 == 2 and x % 4 == (y // 4) % 2 * 2:
                    t.p[y][x] = dot
    return t


def obj(fn):
    """Build a see-through object tile with a function drawing on it, then outline it."""
    t = Tile()
    fn(t)
    t.outline(1)
    return t


MUSH = [" 111 ", "1ded1", "1111 ", " 1c1 "]
MUSH2 = [" 11 ", "1ee1", " 11 "]
WEED = ["4 4 ", "444 ", " 4 4", " 44 "]
MOSS = [" 77 ", "7577", " 75 "]
BONE = ["1  11", "1ff1 ", " 11f1", "   11"]
STRAW = ["9  8", " 98 ", "8  9"]
SHARD = [" 1 ", "1f1", "1c1", " 1 "]
SPOTS4 = [(2, 2), (10, 4), (5, 10), (11, 11)]
SPOTS3 = [(2, 3), (10, 8), (4, 11)]


# ============================================================ the themes

def house():
    th = Theme("house", "timber interior: boards, plaster, rugs")
    g = [boards(f"house{i}", 13, 9, 11, var=(0, 0, -1), joints=0.5) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("hd")
    d.stamp(4, 4, ["9a9", "a8a", "9a9"]).stamp(11, 12, ["a9", "9a"])
    th.put("detail", d)
    th.put("road", carpet("hroad", 9, 6, 13, "lattice"))
    th.put("floor", carpet("hrug", 11, 7, 14, "diamond"))
    th.put("flowers", scatter(g[1], [STRAW], SPOTS4, seed="hf"))
    th.alias("grass", "flowers")
    th.put("bridge", boards("hbridge", 11, 6, 9, var=(0, 1), joints=0.3).transpose())
    # plaster between dark timbers
    tex = Tile(10, "hplaster").speck(11, 14).speck(9, 6)
    tex.vl(0, 0, 15, 4), tex.vl(1, 0, 15, 3), tex.vl(2, 0, 15, 9)
    fc = tex.copy()
    fc.rect(0, 0, 16, 2, 4), fc.hl(0, 15, 0, 7), fc.hl(0, 15, 2, 2), fc.hl(3, 15, 3, 8)
    fc.rect(0, 13, 16, 2, 5), fc.hl(0, 15, 13, 7), fc.hl(0, 15, 12, 2)
    fc.hl(0, 15, 15, 1)
    top = Tile(3, "htop")
    for y in (3, 7, 11, 15):
        top.hl(0, 15, y, 1)
    top.speck(5, 10, only={3})
    th.walls(tex, fc, top, far=tex)
    dr = door(fc, "rect", frame=6, edge=2, glimpse=(9, 5))
    dr.vl(4, 4, 15, 8), dr.vl(5, 4, 15, 7), dr.set(5, 9, 2)  # the door leaf, swung open
    th.put("door", dr)
    th.put("window", window(fc, "pane", glass=14, frame=3, trim=None))
    th.put("up", stairs_up(12, 5, 6, hi=14))
    th.put("down", stairs_down(12, 6, 7))
    cv = g[0].copy("hcave")
    cv.rect(2, 2, 12, 12, 2), cv.rect(3, 3, 10, 10, 0)
    cv.vl(6, 3, 12, 6), cv.vl(10, 3, 12, 6)
    for y in (5, 8, 11):
        cv.hl(6, 10, y, 7)
    th.put("cave", cv)
    th.put("pillar", pillar("post", 9, 7, 4))
    th.put("rubble", rubble("hrub", 11, 8, 5, n=5))
    th.put("lamp", lamp("candle", 10, 7, 4))
    th.put("boulder", boulder("hb", 11, 8, 5))


def hall():
    th = Theme("hall", "stone interior: keeps, temples, the Athenaeum")
    g = [flags(f"hall{i}", lay, 13, 9, hi=1, var=(0, 0, -1)) for i, lay in enumerate([L_BIG, L_MIX, L_MIX2])]
    th.grounds(g)
    d = g[0].copy("halld")
    crack(d, 3, 2, 6, 8, "a"), crack(d, 10, 9, 5, 8, "b")
    th.put("detail", d)
    c = carpet("hallroad", 8, 6, 12, "diamond")
    th.put("road", c)
    fl = Tile(14, "hallfloor")
    for y in range(N):
        for x in range(N):
            if (x // 8 + y // 8) % 2:
                fl.p[y][x] = 10
            if x % 8 == 7 or y % 8 == 7:
                fl.p[y][x] = 8
    th.put("floor", fl)
    th.put("flowers", scatter(g[0], [PAGE, PAGE2], SPOTS3, seed="hallf"))
    th.alias("grass", "detail")
    tex = flags("hallwall", brick_layout(8, 5, 4)[:6] + [(0, 15, 16, 1)], 8, 5, hi=1, var=(0, 0, -1))
    tex = flags("hallwall", [(0, 0, 8, 5), (8, 0, 8, 5), (4, 5, 8, 5), (12, 5, 8, 5), (0, 10, 8, 6), (8, 10, 8, 6)], 8, 5, hi=2, var=(0, 0, -1))
    fc = face(tex, 12, 5, 6)
    top = top_block("halltop", 4, 6, 2, speck=5)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "arch", frame=12, edge=3, glimpse=(8, 4)))
    th.put("window", window(fc, "arch", glass=15, frame=2, trim=11, dim=12))
    th.put("up", stairs_up(13, 6, 8))
    th.put("down", stairs_down(13, 7, 8))
    th.put("cave", door(fc, "wide", frame=None, edge=3, inner=0, glimpse=None))
    th.put("pillar", pillar("round", 14, 11, 7))
    th.put("rubble", rubble("hallrub", 13, 10, 6))
    th.put("boulder", boulder("hallb", 12, 9, 6))
    th.put("lamp", lamp("brazier", 9, 6, 3))
    th.put("water", water("hallw", 8, lo=6))
    th.put("shallows", shallows("halls", 10, 13))
    th.put("bridge", flags("hallbr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 11, 6, hi=2))


def cave():
    th = Theme("cave", "natural rock")
    g = [rock(f"cave{i}", [(0.12, 11), (0.6, 13), (0.28, 12)], maxf=3, n=6).speck(10, 5).speck(14, 6) for i in range(3)]
    th.grounds(g)
    d = g[1].copy("caved")
    blob(d, 3, 4, 3, 2, 14, 10, 7), blob(d, 10, 10, 3, 3, 14, 10, 7), d.set(7, 8, 8), d.set(12, 4, 8)
    th.put("detail", d)
    th.put("road", Tile(14, "caveroad").speck(12, 14).speck(15, 10).speck(10, 3))
    th.put("floor", Tile(13, "cavefl").speck(11, 18).speck(15, 10).speck(9, 4))
    th.put("flowers", scatter(g[0], [MOSS, [" f ", "fcf", " 8 "]], SPOTS4, seed="cavef"))
    th.put("grass", scatter(g[2], [MUSH, MUSH2], SPOTS3, seed="caveg"))
    tex = rock("cavewall", [(0.25, 5), (0.5, 7), (0.25, 8)], maxf=2, n=5)
    for x, y, n in [(3, 2, 6), (9, 5, 7), (13, 1, 5)]:
        crack(tex, x, y, n, 3, "cw")
    tex.speck(10, 5)
    fc = face(tex, 10, None, 4)
    for x in (2, 3, 7, 11, 12):
        fc.set(x, 1, 10)
    for x in (5, 9, 14):
        fc.set(x, 14, 2), fc.set(x, 13, 4)
    top = rock("cavetop", [(0.45, 2), (0.47, 3), (0.08, 4)], maxf=2, n=5)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "rough", frame=None, edge=2, inner=1, glimpse=(8, 4)))
    th.put("cave", door(fc, "rough", frame=None, edge=1, inner=0, glimpse=None))
    th.put("up", stairs_up(12, 6, 5, hi=14))
    th.put("down", stairs_down(12, 7, 6))
    th.put("pillar", pillar("stalag", 11, 8, 5))
    th.put("rubble", rubble("caverub", 11, 8, 5))
    th.put("boulder", boulder("caveb", 11, 8, 5))
    th.put("lamp", lamp("torch", 8, 6, 3))
    th.put("water", water("cavew", 7, lo=5, hi=13))
    th.put("shallows", shallows("caves", 10, 13))
    th.put("bridge", boards("cavebr", 10, 5, 8, var=(0, 1), joints=0.3).transpose())


def mine():
    th = Theme("mine", "timber props, rails, ore glints")
    g = [rock(f"mine{i}", [(0.2, 11), (0.55, 12), (0.25, 13)], maxf=3, n=6).speck(9, 8).speck(14, 5) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("mined")
    d.stamp(3, 3, [" 1 ", "1f1", " 1 "]).stamp(10, 9, ["11 ", "1f1", " 11"]).set(7, 12, 8)
    th.put("detail", d)

    def rails(base):
        t = base.copy("rails")
        for x in (1, 6, 11):
            t.rect(x, 2, 3, 12, 7), t.vl(x, 2, 13, 9), t.vl(x + 2, 2, 13, 4)
            t.set(x + 1, 1, 4), t.set(x + 1, 14, 4)
            t.hl(x, x + 2, 1, 4), t.hl(x, x + 2, 14, 4)
        for y in (4, 11):
            t.hl(0, 15, y - 1, 2), t.hl(0, 15, y, 13), t.hl(0, 15, y + 1, 2)
        return t
    th.put("road", rails(g[1]))
    th.put("floor", rails(g[1]).transpose())
    th.put("flowers", scatter(g[2], [[" 1 ", "1f1", " 1 "], ["1f1"]], [(2, 2), (9, 5), (5, 11), (12, 12)], seed="minef"))
    th.alias("grass", "detail")
    tex = rock("minewall", [(0.3, 6), (0.5, 7), (0.2, 9)], maxf=2, n=5)
    crack(tex, 9, 4, 6, 4, "m")
    for (x, y) in [(6, 6), (12, 9), (8, 11)]:
        tex.stamp(x, y, ["3f", "f3"])
    fc = face(tex, 10, None, 4)
    fc.rect(0, 0, 16, 3, 5), fc.hl(0, 15, 0, 8), fc.hl(0, 15, 3, 2), fc.set(4, 1, 3), fc.set(11, 1, 3)
    fc.rect(0, 3, 3, 13, 5), fc.vl(0, 3, 15, 8), fc.vl(3, 3, 15, 2), fc.set(1, 7, 3), fc.set(1, 11, 3)
    fc.hl(0, 15, 15, 1)
    top = rock("minetop", [(0.45, 2), (0.47, 3), (0.08, 4)], maxf=2, n=5)
    top.set(5, 5, 7), top.set(11, 10, 6)
    th.walls(tex, fc, top)
    dr = door(fc, "rect", frame=6, edge=2, glimpse=(8, 4))
    th.put("door", dr)
    th.put("cave", door(fc, "rect", frame=6, edge=2, inner=0, glimpse=None))
    th.put("up", stairs_up(11, 5, 6, hi=13))
    th.put("down", stairs_down(12, 6, 6))
    th.put("pillar", pillar("post", 9, 6, 3))
    th.put("lamp", lamp("hang", 8, 5, 3))
    rb = rubble("minerub", 10, 7, 4)
    rb.set(3, 10, 15), rb.set(9, 11, 15), rb.set(5, 6, 15)
    th.put("rubble", rb)
    th.put("boulder", boulder("mineb", 10, 7, 4))

    def cart(t):
        t.rect(2, 5, 12, 6, 7), t.hl(2, 13, 5, 10), t.hl(3, 12, 10, 4), t.vl(13, 6, 10, 4)
        t.rect(3, 11, 10, 1, 4)
        t.vl(6, 6, 9, 4), t.vl(10, 6, 9, 4)
        t.stamp(3, 2, ["  7a7  a7 ", " 7a777a777"]), t.set(5, 2, 15), t.set(10, 3, 15)
        t.rect(3, 12, 3, 3, 3), t.set(4, 13, 9), t.rect(10, 12, 3, 3, 3), t.set(11, 13, 9)
    th.put("anvil", obj(cart))
    th.put("water", water("minew", 7, lo=5, hi=13))
    th.put("shallows", shallows("mines", 10, 12))
    th.put("bridge", boards("minebr", 10, 5, 8, var=(0, 1), joints=0.3).transpose())


def ruin():
    th = Theme("ruin", "barrows and ghost-text ruins")
    g = []
    for i, lay in enumerate([L_MIX, L_BIG, L_MIX3]):
        t = flags(f"ruin{i}", lay, 14, 11, var=(0, 0, 1))
        crack(t, 2 + 5 * i, 1 + 3 * i, 5, 10, "r")
        g.append(t)
    th.grounds(g)
    d = g[1].copy("ruind")
    crack(d, 9, 2, 8, 8, "rd"), crack(d, 2, 9, 5, 8, "rd2"), d.stamp(11, 11, ["99", "9c"])
    th.put("detail", d)
    rd = flags("ruinroad", L_SLAB, 15, 12)
    rd.speck(13, 8, only={15})
    th.put("road", rd)
    fl = g[1].copy("ruinfl")  # the writing shows through the floor
    for y in (2, 10):
        script_row(fl, y, 1, 6, 11, "fl"), script_row(fl, y, 9, 14, 11, "fl2")
    th.put("floor", fl)
    th.put("flowers", scatter(g[0], [PAGE, PAGE2], SPOTS3, seed="ruinf"))
    th.put("grass", scatter(g[2], [WEED], SPOTS4, seed="ruing"))
    tex = flags("ruinwall", [(0, 0, 8, 5), (8, 0, 8, 5), (4, 5, 8, 5), (12, 5, 8, 5), (0, 10, 8, 6), (8, 10, 8, 6)], 9, 6, hi=1, var=(0, 0, 1))
    tex = flags("ruinwall", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 8, 5), (8, 11, 8, 5)], 9, 6, hi=1)
    plain = tex.copy("ruinplain")
    script_row(tex, 6, 1, 14, 13, "rw", h=4)
    fc = face(tex, 13, None, 6)
    fc.set(4, 0, 9), fc.set(5, 0, 9), fc.set(12, 0, 9)
    top = top_block("ruintop", 6, 8, 4, speck=5)
    th.walls(tex, fc, top)
    f2 = plain.copy("ruinf2")
    script_row(f2, 1, 2, 9, 12, "rw2", h=3), script_row(f2, 12, 9, 14, 12, "rw3", h=2)
    crack(f2, 11, 2, 9, 4, "rw")
    th.wall_variant(face(f2, 13, None, 6))
    f3 = plain.copy("ruinf3")
    script_row(f3, 6, 3, 12, 14, "rw4", h=4)
    crack(f3, 3, 1, 5, 5, "rx")
    th.wall_variant(face(f3, 13, None, 6))
    th.put("door", door(fc, "arch", frame=13, edge=4, glimpse=(9, 5)))
    th.put("cave", door(fc, "rough", frame=None, edge=3, inner=0, glimpse=None))
    wn = window(fc, "lancet", glass=15, frame=3, trim=12, dim=13)
    th.put("window", wn)
    th.put("up", stairs_up(14, 8, 9, hi=15))
    th.put("down", stairs_down(14, 8, 9))
    th.put("pillar", pillar("broken", 15, 12, 8))
    th.put("rubble", rubble("ruinrub", 14, 11, 7))
    th.put("boulder", boulder("ruinb", 13, 10, 7))
    lm = lamp("bowl", 12, 9, 6)
    th.put("lamp", lm)

    def coffin(t):
        t.rect(3, 2, 10, 12, 11), t.rect(4, 3, 8, 9, 13), t.hl(3, 12, 2, 14), t.vl(3, 2, 13, 14)
        t.vl(12, 3, 13, 7), t.hl(4, 12, 13, 7), t.hl(3, 12, 12, 9)
        t.vl(7, 4, 10, 9), t.hl(5, 9, 6, 9)
        script_row(t, 9, 5, 10, 10, "cf", h=2)
    th.put("grave", obj(coffin))
    th.put("water", water("ruinw", 8, lo=6))
    th.put("shallows", shallows("ruins", 11, 14))
    th.put("bridge", flags("ruinbr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 12, 7, hi=2))


def keep():
    th = Theme("keep", "castle dungeon and battlements")
    g = [flags(f"keep{i}", lay, 12, 8, hi=1, var=(0, 0, 1)) for i, lay in enumerate([L_SLAB, [(8, 0, 16, 8), (0, 8, 16, 8)], [(0, 0, 16, 8), (0, 8, 8, 8), (8, 8, 8, 8)]])]
    for t in g:
        t.speck(11, 6, only={12, 13})
    th.grounds(g)
    d = g[0].copy("keepd")
    crack(d, 4, 1, 5, 7, "k"), d.stamp(10, 10, ["7 7", " 7 "])
    th.put("detail", d)
    rd = flags("keeproad", L_SLAB, 14, 10, hi=1)
    th.put("road", rd)
    st = g[0].copy("keepstraw")
    for (x, y) in [(1, 2), (6, 4), (11, 1), (3, 9), (9, 10), (13, 13), (5, 13), (12, 6)]:
        st.stamp(x, y, [["f  ", " f7", "  f"], ["  f", " f ", "f7 "], ["f7f"]][(x + y) % 3])
    th.put("floor", st)
    th.put("flowers", scatter(g[1], [BONE], [(2, 3), (9, 10)], seed="keepf"))
    th.alias("grass", "floor")
    tex = flags("keepwall", [(0, 0, 16, 7), (8, 7, 16, 8), (0, 15, 16, 1)], 7, 3, hi=2, sh=-1)
    tex.speck(6, 8, only={7}), tex.hl(0, 15, 15, 7)
    fc = face(tex, 11, 3, 5)
    top = top_block("keeptop", 4, 6, 2, speck=3)
    top.rect(4, 4, 8, 8, 3), top.hl(4, 11, 11, 5), top.vl(11, 4, 11, 5), top.hl(4, 11, 4, 1), top.vl(4, 4, 11, 1)
    th.walls(tex, fc, top)
    dr = door(fc, "arch", frame=10, edge=2, glimpse=(7, 4))
    th.put("door", dr)
    gate = door(fc, "arch", frame=10, edge=2, inner=0, glimpse=None)
    for x in (5, 7, 9, 11):
        gate.vl(x, 3 if x in (7, 9) else 4, 15, 8)
    for y in (6, 11):
        gate.hl(4, 11, y, 8)
    th.put("cave", gate)
    th.put("window", window(fc, "slit", trim=11, frame=2))
    th.put("up", stairs_up(12, 5, 7))
    th.put("down", stairs_down(12, 6, 7))
    th.put("pillar", pillar("square", 12, 9, 5))
    rb = rubble("keeprub", 12, 9, 5, n=4)
    rb.over(obj(lambda t: t.stamp(8, 3, [" ff ", "f1f1", "ffff", " f1f"])))
    th.put("rubble", rb)
    th.put("boulder", boulder("keepb", 11, 8, 5))
    th.put("lamp", lamp("brazier", 8, 5, 3))

    def merlon(t):
        t.rect(0, 9, 16, 6, 8), t.hl(0, 15, 9, 11), t.hl(0, 15, 14, 5)
        t.rect(1, 3, 6, 6, 8), t.hl(1, 6, 3, 11), t.vl(6, 4, 8, 5)
        t.rect(10, 3, 5, 6, 8), t.hl(10, 14, 3, 11), t.vl(14, 4, 8, 5)
        t.vl(7, 10, 13, 5)
    th.put("fence", obj(merlon))
    th.put("water", water("keepw", 7, lo=5))
    th.put("shallows", shallows("keeps", 10, 12))
    th.put("bridge", boards("keepbr", 10, 4, 8, var=(0, 1), joints=0.3).transpose())


def lavatile(seed, crust=None):
    t = rock(seed, [(0.5, 15), (0.3, 14), (0.2, 12)], maxf=2, n=4)
    g = tnoise(seed + "c", 2, 4)
    for y in range(N):
        for x in range(N):
            if g[y][x] > (0.86 if crust is None else crust):
                t.p[y][x] = 4
            elif g[y][x] > (0.80 if crust is None else crust - 0.07):
                t.p[y][x] = 8
    return t


def forge():
    th = Theme("forge", "Dvarrin deep halls: basalt and fire")
    lays = [L_BOND, L_MIX, L_MIX3]
    g = [flags(f"forge{i}", lay, 11, 7, hi=1, var=(0, 0, -1)) for i, lay in enumerate(lays)]
    th.grounds(g)
    d = g[0].copy("forged")  # a glowing crack
    for (x, y) in [(3, 3), (4, 4), (5, 4), (6, 5), (7, 6), (7, 7), (8, 8), (9, 8), (10, 9), (11, 10), (11, 11)]:
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            if d.get(x + dx, y + dy) != 15:
                d.set(x + dx, y + dy, 4)
    for (x, y) in [(3, 3), (4, 4), (5, 4), (6, 5), (7, 6), (7, 7), (8, 8), (9, 8), (10, 9), (11, 10), (11, 11)]:
        d.set(x, y, 15)
    th.put("detail", d)
    rd = flags("forgeroad", L_BIG, 13, 8, hi=1)
    for (x, y) in [(3, 3), (11, 3), (3, 11), (11, 11)]:
        rd.stamp(x - 1, y - 1, [" 8 ", "8a8", " 8 "])
    th.put("road", rd)
    gr = Tile(9, "forgegrate")
    for y in range(N):
        for x in range(N):
            if x % 4 == 3 or y % 4 == 3:
                gr.p[y][x] = 12
            elif x % 4 == 0 or y % 4 == 0:
                gr.p[y][x] = 3
            else:
                gr.p[y][x] = 5
    th.put("floor", gr)
    th.put("flowers", scatter(g[1], [[" 4 ", "4f4", " 4 "], ["4f4"]], SPOTS4, seed="forgef"))
    th.alias("grass", "detail")
    tex = flags("forgewall", [(0, 0, 5, 16), (5, 0, 6, 16), (11, 0, 5, 16)], 4, 2, hi=2, var=(0, 1))
    plain = tex.copy("forgeplain")
    crack(tex, 7, 3, 9, 15, "fw")
    fc = face(tex, 8, 2, 2)
    top = rock("forgetop", [(0.5, 1), (0.42, 2), (0.08, 3)], maxf=2, n=5)
    th.walls(tex, fc, top)
    th.wall_variant(face(plain, 8, 2, 2))
    f3 = plain.copy("forgef3")
    crack(f3, 2, 6, 5, 15, "fx"), crack(f3, 12, 2, 6, 14, "fy")
    th.wall_variant(face(f3, 8, 2, 2))
    th.put("door", door(fc, "trap", frame=9, edge=1, glimpse=(8, 5)))
    fm = door(fc, "wide", frame=7, edge=1, inner=0, glimpse=(15, 13, 8))
    th.put("cave", fm)
    wn = window(fc, "slit", trim=7, frame=1)
    for y in range(3, 12):
        wn.set(7, y, 15), wn.set(8, y, 13)
    wn.set(6, 7, 15), wn.set(9, 7, 13)
    th.put("window", wn)
    th.put("up", stairs_up(11, 4, 5, hi=13))
    th.put("down", stairs_down(11, 5, 5))
    th.put("pillar", pillar("square", 9, 6, 3, band=(15, 6, 9)))
    th.put("rubble", rubble("forgerub", 8, 5, 3))
    th.put("boulder", boulder("forgeb", 8, 5, 3))
    th.put("lamp", lamp("bowl", 7, 5, 3))
    th.put("anvil", obj(anvil_shape(9, 6, 3)))
    th.put("water", lavatile("lava"))
    th.put("water", lavatile("lava2"))
    sh = rock("forgesh", [(0.3, 5), (0.5, 6), (0.2, 7)], maxf=2, n=4)
    crack(sh, 1, 2, 9, 15, "s1"), crack(sh, 9, 0, 7, 15, "s2"), crack(sh, 4, 10, 8, 14, "s3")
    th.put("shallows", sh)
    th.put("bridge", flags("forgebr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 9, 4, hi=2))


def anvil_shape(hi, mid, sh):
    def f(t):
        t.rect(2, 4, 12, 3, mid), t.hl(2, 13, 4, hi), t.hl(3, 13, 6, sh)
        t.set(1, 5, mid), t.set(0, 5, mid), t.set(1, 4, hi)
        t.rect(5, 7, 6, 2, sh), t.rect(6, 9, 4, 2, mid), t.vl(6, 9, 10, hi)
        t.rect(3, 11, 10, 3, mid), t.hl(3, 12, 11, hi), t.hl(3, 12, 13, sh), t.vl(12, 11, 13, sh)
    return f


def dvarrin():
    th = Theme("dvarrin", "Gravenhold: carved floors, runed walls")
    g = []
    for i in range(3):
        t = flags(f"dv{i}", L_BIG, 13, 9, hi=1)
        for (ox, oy) in ((0, 0), (8, 0), (0, 8), (8, 8)):
            if i == 0:
                for k in range(2, 5):
                    t.set(ox + k, oy + 2, 11), t.set(ox + k, oy + 4, 11), t.set(ox + 2, oy + k, 11), t.set(ox + 4, oy + k, 11)
            elif i == 1:
                t.stamp(ox + 1, oy + 1, ["  b  ", " b b ", "b   b", " b b ", "  b  "])
            else:
                t.stamp(ox + 1, oy + 1, ["bbb  ", "b    ", "b bbb", "    b", "  bbb"])
        g.append(t)
    th.grounds(g)
    d = g[0].copy("dvd")
    crack(d, 5, 3, 7, 8, "dv")
    th.put("detail", d)
    rd = Tile(14, "dvroad")
    for y in range(N):
        for x in range(N):
            if (x % 8 in (0, 7)) or (y % 8 in (0, 7)):
                rd.p[y][x] = 12
            if (x % 8, y % 8) in ((3, 3), (4, 3), (3, 4), (4, 4)):
                rd.p[y][x] = 8
            if (x % 8 in (2, 5) and 2 <= y % 8 <= 5) or (y % 8 in (2, 5) and 2 <= x % 8 <= 5):
                rd.p[y][x] = 11
    th.put("road", rd)
    th.put("floor", carpet("dvfloor", 12, 8, 15, "diamond"))
    th.alias("flowers", "detail"), th.alias("grass", "detail")
    tex = flags("dvwall", [(0, 0, 8, 4), (8, 0, 8, 4), (0, 4, 16, 8), (4, 12, 8, 4), (12, 12, 8, 4)], 8, 4, hi=2)
    tex.rect(0, 5, 16, 6, 6), tex.hl(0, 15, 4, 4), tex.hl(0, 15, 11, 10)
    for k, x in enumerate((1, 5, 9, 13)):
        rune(tex, x, 5, k + 1, 13)
    fc = face(tex, 12, 4, 5)
    top = top_block("dvtop", 5, 7, 3)
    top.rect(4, 4, 8, 8, 4), top.hl(4, 11, 4, 3), top.vl(4, 4, 11, 3), top.hl(5, 11, 11, 7), top.vl(11, 5, 11, 7)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "trap", frame=12, edge=3, glimpse=(9, 5)))
    th.put("cave", door(fc, "trap", frame=12, edge=3, inner=0, glimpse=None))
    wn = fc.copy("dvwin")  # a crystal set in a niche
    wn.rect(4, 2, 8, 11, 2), wn.rect(5, 3, 6, 9, 5)
    wn.stamp(6, 4, [" ff ", "fffc", "ffcc", "fccc", " cc ", " cc "], {"f": 15, "c": 12})
    wn.hl(5, 10, 11, 9)
    th.put("window", wn)
    th.put("up", stairs_up(13, 6, 8))
    th.put("down", stairs_down(13, 7, 8))
    pl = pillar("square", 13, 10, 6)
    rune(pl, 6, 5, 2, 4)
    th.put("pillar", pl)
    th.put("rubble", rubble("dvrub", 12, 9, 6))
    th.put("boulder", boulder("dvb", 11, 8, 5))
    th.put("lamp", lamp("crystal", 10, 7, 4))
    th.put("anvil", obj(anvil_shape(10, 6, 3)))
    th.put("water", water("dvw", 8, lo=6))
    th.put("shallows", shallows("dvs", 10, 13))
    th.put("bridge", flags("dvbr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 11, 6, hi=2))


def bookwall(seed, lip=True):
    t = Tile(2, seed)
    shelves = [(2, 5), (7, 10), (12, 14)]
    for (y0, y1) in shelves:
        x = 1
        while x < 15:
            w = t.r.choice([1, 1, 2, 2, 2, 3])
            w = min(w, 15 - x)
            c = t.r.choice([5, 7, 9, 11, 13, 14, 6, 10])
            hgt = t.r.choice([0, 0, 0, 1, 1])
            if t.r.random() < 0.08:
                x += 1
                continue
            for y in range(y0 + hgt, y1 + 1):
                for i in range(w):
                    t.set(x + i, y, c)
            if w >= 2:
                for y in range(y0 + hgt, y1 + 1):
                    t.set(x + w - 1, y, clamp(c - 2))
                t.set(x, y0 + hgt + 1, clamp(c + 2 if c < 12 else c - 5))
            x += w
        t.hl(0, 15, y1 + 1, 6)
    t.vl(0, 0, 15, 4), t.vl(15, 0, 15, 3)
    t.hl(0, 15, 0, 8), t.hl(0, 15, 1, 3)
    t.hl(0, 15, 15, 1)
    return t


def library():
    th = Theme("library", "shelving for walls, parquet, reading lamps")
    PARQ = [(0, 0, 8, 4), (0, 4, 8, 4), (8, 0, 4, 8), (12, 0, 4, 8), (0, 8, 4, 8), (4, 8, 4, 8), (8, 8, 8, 4), (8, 12, 8, 4)]
    g = [flags(f"lib{i}", PARQ, 13, 10, var=(0, 0, 1, -1)) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("libd")
    d.stamp(5, 5, ["a9a", "9 9", "a9a"])
    th.put("detail", d)
    th.put("road", carpet("libroad", 8, 6, 12, "cross"))
    th.put("floor", carpet("librug", 10, 7, 14, "lattice"))
    th.put("flowers", scatter(g[1], [PAGE, PAGE2], SPOTS3, seed="libf"))
    th.alias("grass", "flowers")
    fc = bookwall("libwall")
    top = Tile(4, "libtop")
    top.hl(0, 15, 0, 7), top.vl(0, 0, 15, 6), top.hl(0, 15, 15, 2), top.vl(15, 0, 15, 2)
    top.hl(2, 13, 5, 3), top.hl(2, 13, 10, 3), top.hl(2, 13, 6, 5), top.hl(2, 13, 11, 5)
    far = bookwall("libfar")
    far.hl(0, 15, 0, 6), far.hl(0, 15, 1, 2), far.hl(0, 15, 15, 6)
    th.walls(far, fc, top, far=far)
    th.wall_variant(bookwall("libwall2"))
    th.wall_variant(bookwall("libwall3"))
    panel = Tile(6, "libpanel")
    panel.rect(0, 0, 16, 2, 4), panel.hl(0, 15, 0, 8), panel.hl(0, 15, 15, 1), panel.vl(0, 0, 15, 4), panel.vl(15, 0, 15, 3)
    th.put("door", door(panel, "arch", frame=9, edge=2, glimpse=(9, 5)))
    th.put("cave", door(panel, "arch", frame=9, edge=2, inner=0, glimpse=None))
    th.put("window", window(panel, "arch", glass=15, frame=2, trim=9, dim=12))
    th.put("up", stairs_up(12, 5, 6, hi=14))
    th.put("down", stairs_down(12, 6, 7))
    th.put("pillar", pillar("round", 10, 7, 4))
    th.put("lamp", lamp("lantern", 10, 7, 4))

    def heap(t):
        for (x, y, w, c) in [(2, 11, 6, 9), (7, 12, 6, 12), (4, 8, 6, 6), (9, 9, 5, 10), (5, 5, 5, 13)]:
            t.rect(x, y, w, 3, c), t.hl(x, x + w - 1, y + 1, 15), t.set(x, y + 1, c)
    th.put("rubble", obj(heap))

    def case(t):
        t.rect(1, 1, 14, 14, 2)
        b = bookwall("libcase")
        for y in range(2, 14):
            for x in range(2, 14):
                t.p[y][x] = b.p[y][x]
        t.hl(1, 14, 1, 8), t.hl(1, 14, 14, 3)
    th.put("shelf", obj(case))

    def desk(t):
        t.rect(1, 4, 14, 7, 9), t.hl(1, 14, 4, 12), t.hl(1, 14, 10, 5), t.rect(1, 11, 14, 1, 4)
        t.rect(2, 12, 2, 3, 6), t.rect(12, 12, 2, 3, 6)
        t.rect(4, 5, 8, 4, 15), t.vl(7, 5, 8, 9), t.vl(8, 5, 8, 9)
        t.hl(5, 6, 6, 11), t.hl(9, 10, 6, 11), t.hl(5, 6, 7, 11), t.hl(9, 10, 7, 11)
    th.put("table", obj(desk))
    th.put("boulder", boulder("libb", 11, 8, 5))


def tomb():
    th = Theme("tomb", "Qasrethi tomb: sandstone and painted bands")
    g = [flags(f"tomb{i}", lay, 14, 11, var=(0, 0, -1)).speck(12, 7, only={14, 13}) for i, lay in enumerate([L_BOND, L_BIG, L_MIX2])]
    th.grounds(g)
    d = g[0].copy("tombd")
    d.stamp(3, 3, ["cb  ", " cbc", "  cb"]).stamp(9, 10, ["bc ", " cb"]).set(12, 4, 10)
    th.put("detail", d)
    rd = Tile(14, "tombroad")
    for y in range(N):
        for x in range(N):
            if y % 8 in (0, 7):
                rd.p[y][x] = 10
            elif (x + (y % 8)) % 4 == 0 and y % 8 in (2, 3, 4, 5):
                rd.p[y][x] = 9
            elif (x - (y % 8)) % 4 == 3 and y % 8 in (2, 3, 4, 5):
                rd.p[y][x] = 12
    th.put("road", rd)
    th.put("floor", carpet("tombfl", 13, 9, 6, "diamond"))
    sand = Tile(15, "tombsand").speck(13, 20).speck(11, 5)
    for (x, y) in [(2, 3), (9, 6), (4, 11), (11, 13)]:
        sand.stamp(x, y, [" cc ", "c  c"])
    th.put("flowers", sand)
    th.alias("grass", "detail")
    tex = flags("tombwall", [(0, 0, 8, 4), (8, 0, 8, 4), (4, 10, 8, 6), (12, 10, 8, 6), (0, 4, 16, 6)], 10, 7, hi=1)
    tex.rect(0, 4, 16, 6, 14), tex.hl(0, 15, 4, 3), tex.hl(0, 15, 9, 3)
    for x in range(N):  # a painted band of teeth
        k = x % 4
        for y in range(5, 9):
            if (y - 5) >= (k if k < 2 else 3 - k) + 1:
                tex.p[y][x] = 3
    fc = face(tex, 13, None, 7)
    top = top_block("tombtop", 6, 8, 4, speck=7)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "trap", frame=13, edge=3, glimpse=(10, 6)))
    th.put("cave", door(fc, "trap", frame=13, edge=3, inner=0, glimpse=None))
    wn = fc.copy("tombwin")  # a painted eye in a ring (Aumra)
    wn.rect(3, 4, 10, 6, 13)
    wn.stamp(3, 4, ["  333333  ", " 3ffffff3 ", "3ff3113ff3", "3ff3113ff3", " 3ffffff3 ", "  333333  "])
    th.put("window", wn)
    th.put("up", stairs_up(14, 8, 9, hi=15))
    th.put("down", stairs_down(14, 8, 9))
    th.put("pillar", pillar("round", 14, 12, 8, band=(4, 5, 10)))
    th.put("rubble", rubble("tombrub", 14, 11, 7))
    th.put("boulder", boulder("tombb", 13, 10, 7))
    th.put("lamp", lamp("bowl", 11, 8, 5))

    def mirror(t):
        t.ellipse(7.5, 6, 5.2, 5.6, 6)
        t.ellipse(7.5, 6, 4.2, 4.6, 15)
        for i in range(4):
            t.set(5 + i, 8 - i, 11), t.set(7 + i, 8 - i, 11)
        t.set(10, 8, 12), t.set(9, 9, 12)
        t.rect(7, 12, 2, 1, 6), t.rect(5, 13, 6, 2, 6), t.hl(5, 10, 13, 9)
    th.put("statue", obj(mirror))

    def sarc(t):
        t.rect(3, 1, 10, 14, 10), t.rect(4, 2, 8, 11, 13), t.hl(3, 12, 1, 14), t.vl(3, 1, 14, 14)
        t.vl(12, 2, 14, 6), t.hl(4, 12, 14, 6), t.hl(4, 11, 13, 8)
        t.ellipse(7.5, 4.5, 2.2, 2.2, 8), t.set(7, 4, 2), t.set(8, 4, 2)
        t.hl(5, 10, 8, 4), t.hl(5, 10, 10, 8), t.hl(5, 10, 11, 4)
    th.put("grave", obj(sarc))


def seacave():
    th = Theme("seacave", "wet rock, tide pools, barnacles")
    g = [rock(f"sea{i}", [(0.15, 10), (0.5, 12), (0.35, 13)], maxf=3, n=6).speck(15, 9).speck(9, 3) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("sead")
    for (x, y) in [(3, 3), (5, 4), (4, 6), (10, 10), (12, 9), (11, 12), (13, 3)]:
        d.stamp(x, y, ["5f", "55"])
    th.put("detail", d)
    th.put("road", Tile(14, "searoad").speck(12, 16).speck(15, 12).speck(10, 3))
    th.put("floor", Tile(15, "seafl").speck(13, 22).speck(11, 5))
    star = [" 4 ", "444", "4 4"]
    th.put("flowers", scatter(g[1], [star, ["5f", "55"], WEED], SPOTS4, seed="seaf"))
    th.put("grass", scatter(g[2], [["6 6 ", "6 66", "66 6", " 666", " 66 "]], SPOTS3, seed="seag"))
    tex = rock("seawall", [(0.3, 4), (0.5, 6), (0.2, 7)], maxf=2, n=5)
    tex.speck(11, 6)
    crack(tex, 6, 3, 6, 2, "sw")
    for (x, y) in [(2, 11), (4, 12), (9, 12), (13, 11), (11, 10)]:
        tex.stamp(x, y, ["2e", "22"])
    fc = face(tex, 10, None, 3)
    for x in (1, 5, 6, 10, 14):
        fc.set(x, 1, 10)
    top = rock("seatop", [(0.45, 2), (0.47, 3), (0.08, 4)], maxf=2, n=5).speck(8, 4)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "rough", frame=None, edge=2, inner=1, glimpse=(8, 4)))
    th.put("cave", door(fc, "rough", frame=None, edge=1, inner=0, glimpse=None))
    th.put("up", stairs_up(12, 6, 5, hi=14))
    th.put("down", stairs_down(12, 7, 6))
    th.put("pillar", pillar("stalag", 10, 7, 4))
    rb = rubble("searub", 11, 8, 5, n=4)
    rb.over(obj(lambda t: t.stamp(9, 3, [" ee ", "eded", "edde", " ee "])))
    th.put("rubble", rb)
    th.put("boulder", boulder("seab", 10, 7, 4))
    th.put("lamp", lamp("hang", 8, 5, 3))
    th.put("water", water("seaw", 8, lo=6))
    th.put("water", water("seaw2", 8, lo=6))
    pool = g[0].copy("seapool")
    pool.ellipse(7.5, 7.5, 6, 5.2, 6)
    pool.ellipse(7.5, 7.8, 5, 4.2, 9)
    pool.hl(4, 7, 6, 15), pool.hl(8, 10, 10, 15), pool.set(10, 6, 13), pool.set(5, 9, 7)
    th.put("shallows", pool)
    th.put("shallows", shallows("seas", 10, 13))
    th.put("bridge", boards("seabr", 10, 5, 8, var=(0, 1), joints=0.3).transpose())


def ship():
    th = Theme("ship", "decks, hull walls, hatches, rope")
    g = [boards(f"ship{i}", 14, 9, 12, bh=4, var=(0, 0, -1), joints=0.5, ngrain=1).transpose() for i in range(3)]
    th.grounds(g)
    d = g[0].copy("shipd")
    d.stamp(5, 6, [" aa ", "a99a", " aa "]).set(11, 3, 9)
    th.put("detail", d)
    th.put("road", carpet("shiproad", 11, 8, 14, "weave"))
    gr = Tile(4, "shipgrate")
    for y in range(N):
        for x in range(N):
            if x % 4 in (0, 1) or y % 4 in (0, 1):
                gr.p[y][x] = 10 if (x % 4 == 0 or y % 4 == 0) else 7
            else:
                gr.p[y][x] = 2
    th.put("floor", gr)
    coil = obj(lambda t: (t.ellipse(7.5, 9, 5.5, 4.5, 11), t.ellipse(7.5, 9, 3.4, 2.4, 6), t.ellipse(7.5, 9, 1.6, 1, 2),
                          t.hl(4, 9, 5, 13), t.set(3, 6, 13), t.hl(6, 10, 13, 8), t.set(12, 10, 8), t.stamp(11, 4, ["b ", " b", " b"])))
    th.put("boulder", coil)
    th.alias("flowers", "detail"), th.alias("grass", "detail")
    tex = boards("shiphull", 7, 3, 5, bh=4, var=(0, 0, 1), nails=10, ngrain=1)
    fc = tex.copy("shipface")
    fc.rect(0, 0, 16, 2, 5), fc.hl(0, 15, 0, 10), fc.hl(0, 15, 2, 2)
    fc.vl(0, 2, 15, 4), fc.vl(1, 2, 15, 9), fc.vl(2, 3, 15, 3)
    fc.hl(0, 15, 14, 4), fc.hl(0, 15, 15, 1)
    top = Tile(3, "shiptop")
    top.hl(0, 15, 0, 6), top.vl(0, 0, 15, 5), top.hl(0, 15, 15, 1), top.vl(15, 0, 15, 1)
    top.hl(2, 13, 7, 2), top.hl(2, 13, 8, 5)
    th.walls(tex, fc, top)
    dr = door(fc, "rect", frame=9, edge=2, glimpse=(9, 5))
    th.put("door", dr)
    th.put("window", window(fc, "port", glass=15, frame=2, trim=11, dim=12))
    hatch = g[0].copy("shiphatch")
    hatch.rect(1, 1, 14, 14, 2), hatch.rect(2, 2, 12, 12, 9), hatch.rect(3, 3, 10, 10, 0)
    for y in (5, 8, 11):
        hatch.hl(5, 10, y, 7 if y > 5 else 9)
    hatch.vl(5, 3, 12, 6), hatch.vl(10, 3, 12, 6)
    th.put("down", hatch)
    th.put("cave", door(fc, "rect", frame=9, edge=2, inner=0, glimpse=None))
    th.put("up", stairs_up(13, 5, 6, hi=15))
    th.put("pillar", pillar("mast", 11, 8, 5))
    th.put("rubble", obj(lambda t: (t.stamp(1, 4, ["   88       ", "  8aa8   88 ", "   8aa8 8a8 ", "    8aa8a8  ", "  99 8aa8   ", " 9bb98aa8   ", "  9bb9 8a8  ", "   99   88  "]),)))
    th.put("lamp", lamp("lantern", 10, 7, 4))

    def rail(t):
        t.rect(0, 4, 16, 2, 9), t.hl(0, 15, 4, 12), t.rect(0, 10, 16, 1, 7)
        for x in (3, 11):
            t.rect(x, 6, 2, 8, 8), t.vl(x, 6, 13, 11)
    th.put("fence", obj(rail))
    th.put("water", water("shipw", 8, lo=6))
    th.put("shallows", shallows("ships", 10, 14))
    th.put("bridge", boards("shipbr", 11, 5, 9, var=(0, 1), joints=0.3))


def ice():
    th = Theme("ice", "glacier")
    g = []
    for i in range(3):
        t = rock(f"ice{i}", [(0.8, 15), (0.2, 14)], maxf=1, n=3)
        crack(t, 2 + 4 * i, 1 + 2 * i, 6, 12, "i"), crack(t, 11 - 3 * i, 8 + i, 5, 12, "j")
        t.speck(13, 4, only={15})
        g.append(t)
    th.grounds(g)
    d = g[0].copy("iced")
    crack(d, 5, 2, 10, 10, "id"), crack(d, 8, 6, 5, 10, "ie"), d.set(4, 2, 8)
    th.put("detail", d)
    th.put("road", Tile(15, "iceroad").speck(13, 12).speck(12, 4))
    sn = rock("icesnow", [(0.25, 13), (0.75, 15)], maxf=2, n=4)
    th.put("floor", sn)
    th.put("flowers", scatter(g[1], [SHARD, [" 9 ", "9f9"]], SPOTS4, seed="icef"))
    th.alias("grass", "flowers")
    tex = rock("icewall", [(0.3, 8), (0.45, 10), (0.25, 12)], maxf=2, n=5)
    for (x, y, n) in [(2, 3, 4), (7, 6, 5), (12, 2, 3)]:
        tex.vl(x, y, y + n, 15)
    for (x, y, n) in [(5, 2, 7), (10, 7, 5), (15, 3, 6)]:
        crack(tex, x, y, n, 5, "iw")
    fc = face(tex, 15, None, 7, line=3)
    for x in (2, 6, 7, 12):
        fc.set(x, 1, 15)
    top = rock("icetop", [(0.4, 7), (0.45, 8), (0.15, 10)], maxf=2, n=5)
    top = rock("icetop", [(0.5, 7), (0.42, 8), (0.08, 9)], maxf=2, n=5)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "point", frame=15, edge=5, glimpse=(11, 7), inner=3))
    th.put("cave", door(fc, "rough", frame=None, edge=4, inner=1, glimpse=None))
    th.put("up", stairs_up(14, 9, 9, hi=15))
    th.put("down", stairs_down(14, 9, 10))
    th.put("pillar", pillar("stalag", 15, 12, 8))
    th.put("rubble", rubble("icerub", 15, 12, 8))
    th.put("boulder", boulder("iceb", 15, 12, 8))
    th.put("lamp", lamp("brazier", 8, 5, 3))
    th.put("water", water("icew", 7, lo=5))
    th.put("shallows", shallows("ices", 11, 15))
    th.put("bridge", boards("icebr", 10, 5, 8, var=(0, 1), joints=0.3).transpose())


def sewer():
    th = Theme("sewer", "brick vaults and channels")
    g = [flags(f"sewer{i}", brick_layout(8, 4, 4 if i != 1 else 2), 12, 9, var=(0, 0, 1, -1)) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("sewerd")
    d.stamp(3, 5, [" 77 ", "7557", " 77 "]).stamp(10, 10, ["77", "75"]).set(12, 3, 7)
    th.put("detail", d)
    th.put("road", flags("sewerroad", brick_layout(4, 8, 0), 14, 11, var=(0, 0, -1)))
    grt = g[0].copy("sewergr")
    grt.rect(2, 2, 12, 12, 3)
    for x in range(3, 13):
        for y in range(3, 13):
            grt.p[y][x] = 10 if x % 3 == 0 else 1
    th.put("floor", grt)
    th.put("flowers", scatter(g[1], [MOSS], SPOTS4, seed="sewerf"))
    th.put("grass", scatter(g[2], [WEED, MOSS], SPOTS4, seed="sewerg"))
    tex = flags("sewerwall", brick_layout(8, 4), 7, 4, hi=1, var=(0, 0, 1, -1))
    fc = face(tex, 10, 4, 5)
    for (x, y, n) in [(4, 9, 5), (11, 11, 3)]:
        fc.vl(x, y, y + n, 4)  # damp streaks
    top = flags("sewertop", brick_layout(8, 4), 3, 1, var=(0, 1))
    th.walls(tex, fc, top)
    th.put("door", door(fc, "arch", frame=9, edge=2, glimpse=(8, 4)))
    pipe = door(fc, "round", frame=10, edge=2, inner=0, glimpse=(9, 9))
    th.put("cave", pipe)
    drain = fc.copy("sewerdrain")
    drain.rect(4, 4, 8, 7, 2), drain.rect(5, 5, 6, 5, 0)
    for x in (6, 8, 10):
        drain.vl(x, 5, 9, 9)
    drain.vl(7, 11, 14, 9), drain.vl(9, 11, 13, 9), drain.hl(4, 11, 3, 10)
    th.put("window", drain)
    th.put("up", stairs_up(12, 5, 6, hi=14))
    th.put("down", stairs_down(12, 6, 7))
    th.put("pillar", pillar("square", 11, 8, 5))
    th.put("rubble", rubble("sewerrub", 10, 7, 4))
    th.put("boulder", boulder("sewerb", 10, 7, 4))
    th.put("lamp", lamp("hang", 8, 5, 3))
    th.put("water", water("sewerw", 7, hi=11, lo=5, dots=9))
    th.put("water", water("sewerw2", 7, hi=11, lo=5, dots=9))
    th.put("shallows", shallows("sewers", 9, 12, hi=13))
    th.put("bridge", boards("sewerbr", 10, 4, 8, var=(0, 1), joints=0.3).transpose())


def abbey():
    th = Theme("abbey", "the Moon Abbey / Ashen Monastery")
    g = [flags(f"abbey{i}", lay, 12, 9, var=(0, 0, 1)).speck(11, 8, only={12, 13}) for i, lay in enumerate([L_MIX3, L_BOND, L_MIX])]
    th.grounds(g)
    d = g[0].copy("abbeyd")
    d.speck(9, 10).speck(14, 6)  # drifted ash
    th.put("detail", d)
    th.put("road", carpet("abbeyroad", 8, 6, 11, "stripe"))
    th.put("floor", carpet("abbeymat", 13, 10, 8, "weave"))
    ash = g[1].copy("abbeyash")
    for (x, y) in SPOTS4:
        ash.stamp(x, y, [" ee ", "efee", " ee "])
    th.put("flowers", ash)
    th.alias("grass", "detail")
    tex = flags("abbeywall", [(0, 0, 8, 5), (8, 0, 8, 5), (4, 5, 8, 5), (12, 5, 8, 5), (0, 10, 8, 6), (8, 10, 8, 6)], 7, 4, hi=1, var=(0, 0, -1))
    fc = face(tex, 10, 4, 5)
    top = top_block("abbeytop", 3, 5, 1, speck=4)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "point", frame=10, edge=2, glimpse=(8, 4)))
    th.put("cave", door(fc, "point", frame=10, edge=2, inner=0, glimpse=None))
    th.put("window", window(fc, "lancet", glass=15, frame=2, trim=10, dim=12))
    th.put("up", stairs_up(12, 5, 7))
    th.put("down", stairs_down(12, 6, 7))
    th.put("pillar", pillar("round", 12, 9, 5))
    th.put("rubble", rubble("abbeyrub", 11, 8, 5))
    th.put("boulder", boulder("abbeyb", 11, 8, 5))
    th.put("lamp", lamp("candle", 9, 6, 3))

    def urns(t):
        t.rect(1, 1, 14, 14, 3)
        for y0 in (2, 8):
            t.rect(2, y0, 12, 5, 1)
            for x in (2, 6, 10):
                t.rect(x + 1, y0, 2, 1, 9), t.rect(x, y0 + 1, 4, 3, 11), t.vl(x, y0 + 1, y0 + 3, 14)
                t.vl(x + 3, y0 + 1, y0 + 3, 7), t.rect(x + 1, y0 + 4, 2, 1, 7)
            t.hl(1, 14, y0 + 5, 6)
        t.hl(1, 14, 1, 7)
    th.put("shelf", obj(urns))

    def urn(t):
        t.rect(6, 3, 4, 1, 9), t.rect(5, 4, 6, 2, 11), t.rect(4, 6, 8, 6, 11), t.rect(5, 12, 6, 2, 9)
        t.vl(4, 6, 11, 14), t.vl(5, 4, 12, 14), t.vl(11, 6, 11, 7), t.vl(10, 5, 13, 7), t.hl(4, 11, 8, 5)
        t.set(7, 2, 6), t.set(8, 2, 6)
    th.put("jars", obj(urn))

    def altar(t):
        t.rect(1, 5, 14, 3, 12), t.hl(1, 14, 5, 15), t.hl(1, 14, 7, 8)
        t.rect(2, 8, 12, 6, 10), t.vl(2, 8, 13, 13), t.vl(13, 8, 13, 6), t.hl(2, 13, 13, 6)
        t.stamp(4, 9, [" 333333 ", "3      3", " 3 33 3 "])  # the closed eye of Morrow
        for x in (3, 11):
            t.rect(x, 2, 2, 3, 14), t.set(x, 1, 15)
    th.put("altar", obj(altar))
    th.put("water", water("abbeyw", 8, lo=6))
    th.put("shallows", shallows("abbeys", 10, 12))
    th.put("bridge", flags("abbeybr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 10, 6, hi=2))


def asterane():
    th = Theme("asterane", "the ghost-text capital")
    g = []
    for i in range(3):
        t = flags(f"ast{i}", L_BIG if i < 2 else L_ONE, 15, 12)
        for (ox, oy) in ((0, 0), (8, 0), (0, 8), (8, 8)):
            if (i + ox // 8 + oy // 8) % 2 == 0:
                script_row(t, oy + 2, ox + 1, ox + 5, 12, f"a{i}{ox}{oy}", h=3)
            else:
                t.stamp(ox + 2, oy + 2, [" c ", "c c", " c "])
        g.append(t)
    th.grounds(g)
    d = g[0].copy("astd")
    crack(d, 4, 4, 7, 10, "ad")
    th.put("detail", d)
    rd = Tile(15, "astroad")
    for y in range(N):
        for x in range(N):
            if y % 8 in (0, 7):
                rd.p[y][x] = 11
    script_row(rd, 2, 1, 14, 10, "ar", h=4), script_row(rd, 10, 1, 14, 10, "ar2", h=4)
    th.put("road", rd)
    star = Tile(14, "aststar")
    for y in range(N):
        for x in range(N):
            dx, dy = abs(x - 7.5), abs(y - 7.5)
            if dx + dy < 7 and (dx < 1 or dy < 1 or abs(dx - dy) < 1):
                star.p[y][x] = 9
            elif dx + dy < 8 and dx + dy >= 7:
                star.p[y][x] = 11
            if x == 15 or y == 15:
                star.p[y][x] = 11
    th.put("floor", star)
    th.put("flowers", scatter(g[1], [PAGE, PAGE2], SPOTS3, seed="astf"))
    th.alias("grass", "detail")
    tex = Tile(10, "astwall").speck(11, 12)
    tex.vl(0, 0, 15, 13), tex.vl(1, 0, 15, 12), tex.vl(2, 0, 15, 7)
    script_row(tex, 4, 4, 14, 13, "aw", h=3), script_row(tex, 9, 4, 14, 8, "aw2", h=3)
    fc = face(tex, 15, 7, 7)
    fc.hl(0, 15, 2, 13)
    top = top_block("asttop", 6, 9, 4)
    top.stamp(5, 5, ["  8   ", " 8 8  ", "8   8 ", " 8 8  ", "  8   "])
    th.walls(tex, fc, top)
    th.put("door", door(fc, "point", frame=15, edge=5, glimpse=(10, 6)))
    th.put("cave", door(fc, "point", frame=15, edge=5, inner=0, glimpse=None))
    th.put("window", window(fc, "lancet", glass=15, frame=4, trim=14, dim=13))
    th.put("up", stairs_up(14, 8, 10, hi=15))
    th.put("down", stairs_down(14, 9, 10))
    th.put("pillar", pillar("thin", 15, 13, 9))
    th.put("rubble", rubble("astrub", 15, 12, 8))
    th.put("boulder", boulder("astb", 14, 11, 8))
    th.put("lamp", lamp("orb", 13, 10, 6))
    th.put("water", water("astw", 9, lo=7))
    th.put("shallows", shallows("asts", 11, 14))
    th.put("bridge", flags("astbr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 13, 9, hi=2))


def colophon():
    th = Theme("colophon", "the last mountain: white on white")
    g = [Tile(15, f"col{i}").speck(14, 9 + i).speck(13, 2) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("cold")
    d.stamp(3, 4, ["dd  ", "  dc", "   d"]).stamp(9, 10, [" d", "dc", "d "])
    th.put("detail", d)
    rd = Tile(15, "colroad")
    for y in (3, 7, 11, 15):  # ruled lines, like a page
        for x in range(N):
            if (x + y) % 5 != 0:
                rd.p[y][x] = 13
    th.put("road", rd)
    fl = Tile(15, "colfl")
    script_row(fl, 2, 1, 14, 13, "c1"), script_row(fl, 7, 1, 14, 13, "c2"), script_row(fl, 12, 1, 14, 13, "c3")
    th.put("floor", fl)
    th.put("flowers", scatter(g[1], [["bbb ", "bffb", " bbb"], ["bb", "bb"]], SPOTS4, seed="colf"))
    th.alias("grass", "detail")
    tex = Tile(11, "colwall").speck(12, 16).speck(10, 6)
    for (x, y, n) in [(3, 4, 6), (9, 2, 9), (13, 6, 5)]:
        tex.vl(x, y, y + n, 9)
        tex.vl(x + 1, y + 1, y + n - 1, 13)
    fc = tex.copy("colface")
    # a torn paper edge at the top, a soft foot
    edge = [1, 2, 1, 1, 3, 2, 1, 2, 2, 1, 1, 2, 3, 1, 2, 1]
    for x in range(N):
        for y in range(edge[x]):
            fc.p[y][x] = 15
        fc.p[edge[x]][x] = 8
    fc.hl(0, 15, 14, 9), fc.hl(0, 15, 15, 6)
    top = Tile(14, "coltop")
    for y in range(N):
        for x in range(N):
            if (x - y) % 4 == 0:
                top.p[y][x] = 12
    top.speck(15, 10)
    th.walls(tex, fc, top)
    th.put("door", door(fc, "arch", frame=15, edge=7, inner=5, glimpse=(12, 8)))
    th.put("cave", door(fc, "rough", frame=None, edge=7, inner=3, glimpse=None))
    th.put("window", window(fc, "lancet", glass=15, frame=7, trim=13, dim=15, glint=13))
    th.put("up", stairs_up(15, 11, 12, hi=15, edge=8))
    th.put("down", stairs_down(15, 11, 12, edge=6))
    th.put("pillar", pillar("round", 15, 14, 11, ol=7))
    th.put("rubble", rubble("colrub", 15, 14, 11, ol=7))
    th.put("boulder", boulder("colb", 15, 14, 11, ol=7))
    th.put("lamp", lamp("orb", 14, 12, 9, ol=6))
    th.put("water", water("colw", 12, hi=15, lo=10))
    th.put("shallows", shallows("cols", 13, 15, lo=11))
    th.put("bridge", flags("colbr", [(0, 0, 16, 5), (0, 5, 16, 6), (0, 11, 16, 5)], 14, 10, hi=1))


def tent():
    th = Theme("tent", "canvas, crates, bedrolls")
    g = [rock(f"tent{i}", [(0.25, 12), (0.75, 13)], maxf=2, n=4).speck(11, 6).speck(14, 6) for i in range(3)]
    th.grounds(g)
    d = g[0].copy("tentd")
    blob(d, 4, 5, 3, 2, 14, 10, 7), d.stamp(10, 10, ["8 8", " 8 "])
    th.put("detail", d)
    th.put("road", carpet("tentroad", 10, 7, 13, "stripe"))
    cv = Tile(14, "tentfloor")
    for y in range(N):
        for x in range(N):
            if (x % 2 == 0 and y % 4 == 1) or (x % 2 == 1 and y % 4 == 3):
                cv.p[y][x] = 12
    th.put("floor", cv)
    th.put("flowers", scatter(g[1], [STRAW], SPOTS4, seed="tentf"))
    th.alias("grass", "flowers")
    tex = Tile(10, "tentwall")
    for x0, c in [(0, 12), (1, 11), (4, 8), (5, 9), (8, 12), (9, 11), (12, 8), (13, 9)]:
        tex.vl(x0, 0, 15, c)
    fc = tex.copy("tentface")
    fc.hl(0, 15, 0, 13), fc.hl(0, 15, 1, 6)
    for x in range(0, 16, 2):
        fc.set(x, 2, 6)
    fc.hl(0, 15, 14, 6), fc.hl(0, 15, 15, 2)
    for x in (2, 10):
        fc.set(x, 13, 3), fc.set(x, 14, 3)
    top = Tile(7, "tenttop")
    for y in range(N):
        for x in range(N):
            if (x + y) % 8 == 0:
                top.p[y][x] = 5
            elif (x + y) % 8 == 1:
                top.p[y][x] = 9
    th.walls(tex, fc, top)
    th.put("door", door(fc, "tri", frame=None, edge=3, inner=1, glimpse=(9, 5)))
    th.put("cave", door(fc, "tri", frame=None, edge=3, inner=0, glimpse=None))
    wn = fc.copy("tentwin")
    wn.rect(4, 4, 8, 6, 3), wn.rect(5, 5, 6, 4, 15), wn.hl(5, 10, 8, 12), wn.stamp(4, 3, ["9bbbbbb9"])
    th.put("window", wn)
    th.put("pillar", pillar("post", 11, 8, 5))
    th.put("lamp", lamp("lantern", 10, 7, 4))

    sk = Tile()
    for (cx, cy, rx, ry, c) in [(4.5, 10.5, 3.4, 3.4, 11), (11, 11, 3.4, 3, 9), (8, 6, 3, 3, 12)]:
        one = Tile()
        one.ellipse(cx, cy, rx, ry, c if c else 9)
        one.set(int(cx) - 1, int(cy) - 2, 15), one.set(int(cx) - 2, int(cy) - 1, 15), one.set(int(cx) + 2, int(cy) + 1, 6)
        one.outline(1)
        sk.over(one)
    sk.set(8, 2, 9), sk.set(7, 2, 1), sk.set(9, 2, 1), sk.set(8, 1, 1)
    th.put("rubble", sk)

    def bedroll(t):
        t.rect(3, 2, 10, 12, 11), t.rect(3, 2, 10, 3, 14), t.hl(3, 12, 5, 6)
        t.vl(3, 6, 13, 13), t.vl(12, 6, 13, 7), t.hl(3, 12, 13, 7)
        for y in (8, 11):
            t.hl(4, 11, y, 8)
        t.rect(5, 3, 6, 1, 15)
    th.put("bed", obj(bedroll))

    def crates(t):
        t.rect(1, 6, 9, 9, 9), t.hl(1, 9, 6, 12), t.hl(1, 9, 14, 5), t.vl(9, 6, 14, 5), t.hl(2, 8, 10, 5), t.vl(5, 7, 13, 6)
        t.rect(8, 2, 7, 7, 10), t.hl(8, 14, 2, 13), t.vl(14, 3, 8, 6), t.hl(8, 14, 8, 6), t.vl(11, 3, 7, 6)
    th.put("crate", obj(crates))
    th.put("up", stairs_up(12, 5, 6, hi=14))
    th.put("down", stairs_down(12, 6, 7))
    th.put("boulder", boulder("tentb", 11, 8, 5))


# ============================================================ output

def main():
    for f in (house, hall, cave, mine, ruin, keep, forge, dvarrin, library, tomb, seacave, ship,
              ice, sewer, abbey, asterane, colophon, tent):
        f()
    spr = os.path.join(ROOT, "data", "sprites", "tiles_in.spr")
    db = os.path.join(ROOT, "data", "db", "themes_in.db")
    with open(spr, "w") as out:
        out.write("; Indoor tiles. GENERATED by tools/art/tiles_in.py: edit that, not this.\n")
        for name, t in SPRITES.items():
            out.write(f"\n@ {name} 16 16\n{t.text()}\n")
    with open(db, "w") as out:
        out.write("# Indoor themes. GENERATED by tools/art/tiles_in.py: edit that, not this.\n")
        out.write("# A tile a theme does not name falls back to [theme common].\n")
        for th in THEMES:
            out.write(f"\n# {th.note}\n[theme {th.id}]\n")
            out.write(f"sky = {th.sky}\nground_bg = {th.ground_bg}\n")
            for key, names in th.lines.items():
                out.write(f"{key} = {' '.join(names)}\n")
    print(f"{len(SPRITES)} sprites, {len(THEMES)} themes")


if __name__ == "__main__":
    main()
