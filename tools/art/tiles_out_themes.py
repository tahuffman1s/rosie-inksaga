"""The outdoor themes of the lands of Aumeren."""
from tiles_out_lib import *
import tiles_out_common as C
from tiles_out_common import tallgrass, flowers, shingles, sky_clouds, DOOR, DOOR_SQ, WINDOW, PEAK, CAVE, OAK


def is_grid(v):
    return isinstance(v[0][0], str)


def reg(T, tid, d):
    """Names the sprites of a theme tile.<tid>.<what>[.n] and lists them."""
    t = {}
    for name, val in d.items():
        if isinstance(val, str):          # an existing sprite
            t[name] = [val]
            continue
        if name.endswith(".top"):
            put(f"tile.{tid}.{name}", val)
            continue
        grids = [val] if is_grid(val) else val
        names = []
        for i, g in enumerate(grids):
            n = f"tile.{tid}.{name}" + ("" if i == 0 else f".{i + 1}")
            put(n, g)
            names.append(n)
        t[name] = names
    t["ground_bg"] = [t["ground"][0]]
    T[tid] = t


# ---------------------------------------------------------------- hand-drawn objects

PINE = """
.......11.......
......1a71......
.....1aa771.....
....1aa77441....
.....1a7741.....
....1aa77441....
...1aaa774441...
..1aa7a7744441..
....1aa77441....
...1aa7774441...
..1aaa77744441..
.1aa7a777444441.
.11111175111111.
......1751......
.....117511.....
.....111111.....
"""

SNOWPINE = """
.......11.......
......1ff1......
.....1fffd1.....
....1ffdd441....
.....1f7741.....
....1fffd441....
...1ffffdd441...
..1ffdfd744441..
....1f777441....
...1ffffd4441...
..1fffffdd4441..
.1ffdfdd7744441.
.11111175111111.
......1751......
.....117511.....
.....111111.....
"""

PALM = """
...11....11.....
.1177111177111..
1777a71177a7771.
17117a7117a71171
.1.17aa11aa71.1.
...17a1661a71...
..17a116611a71..
..171.1691.171..
..11..1961..11..
......1691......
......1961......
......1691......
......1961......
.....119611.....
.....111111.....
................
"""

CACTUS = """
................
......1111......
.....1ca771.....
.....1ca771.11..
.11..1ca7711a71.
1ca1.1ca7711a71.
1ca1.1ca7711a71.
1ca111ca7711a71.
1caaaaca77aaa71.
.1777cca777771..
..1111ca77111...
.....1ca771.....
.....1ca771.....
.....1ca771.....
.....1ca771.....
.....111111.....
"""

BIGTREE = """
...1111111111...
.11cccc88cc8811.
1ccc888ccc888441
1cc88cc88848c441
188ccc888cc84441
1888484cc8884441
.14444488444441.
..111175751111..
....17757551....
....17577551....
....17757551....
....17577551....
....17757551....
...1177575511...
..117757755511..
..111111111111..
"""

# A wind-bent tree of the coast.
BENT = """
................
......1111111...
...111cc8c88811.
..1ccc8cc8884441
.1cc88c888444411
1c88c88844441 1..
18888444411.....
.1444411751.....
..1111.1751.....
.......1751.....
......17551.....
......1751......
......1751......
.....117511.....
.....111111.....
................
""".replace("1 1..", "11..")

MOTHLAMP = """
......1111......
.11..1ffff1..11.
1dd11ffeeff11dd1
1ddd1feffef1ddd1
.1dd1ffeeff1dd1.
..11.1ffff1.11..
......1111......
.......11.......
......1861......
......1681......
......1861......
......1681......
......1861......
.....118611.....
....11866811....
....11111111....
"""

BRAZIER = """
................
.......f........
......fef..f....
.....fedef......
.....fdcdf......
..111fd8df111...
..1cccccccc91...
...1c999991.....
....1c9991......
.....1111.......
......191.......
......191.......
.....11911......
....1199911.....
....1111111.....
................
"""

POST = """
................
.....111111.....
....1dddddd1....
....1cddddc1....
....11111111....
....1ca98861....
....1ca98861....
....13333331....
....1ca98861....
....1ca98861....
....1ca98861....
....1ca98861....
....1ca98861....
....1ca98861....
....1ca98861....
....11111111....
"""

FERN = """
................
................
.......1........
..1...171...1...
.171..171..171..
.1a71.1a1.17a1..
..1a7117117a1...
1..1a71a17a1..1.
71..1a7a7a1..17.
a71..17a71..17a.
1a711.1a1.117a1.
.1aa7117117aa1..
..11aa7a7aa11...
....1177711.....
......111.......
................
"""

CATTAIL = """
................
...11......11...
...141.11..141..
...141141..141..
...141141..141..
...11.141...1...
....1.141...1...
....1..1...1....
.1..1..1...1..1.
.71.1..1..1..17.
.171.1.1..1.171.
..1711.1.1.171..
...171171171....
....1a7a7a1.....
.....11111......
................
"""

LILYROAD = """
................
...11111111.....
.11dddddddd11...
1ddddddbddddd1..
1dddddbdddddd91.
1ddddbddddddd91.
1dddbdddd11dd91.
1ddbddddd1.1191.
1dddddddd1..11..
.1ddddddd91.....
..11ddddd991....
....11111111....
................
................
................
................
"""

DOME = """
.......11.......
......1771......
....11555511....
...1595555531...
..195955555331..
.19595555555331.
.15955555555331.
1595555555553331
1555555555553331
1555555555533331
1111111111111111
1fdfdfdfdfdfdfd1
1eeeeeeeeeeeeee1
1111111111111111
................
................
"""

ARCHWIN = """
................
................
.....111111.....
....11333311....
....13353331....
....13533331....
....11111111....
....13313331....
....13313331....
....13313331....
....11111111....
................
................
................
................
................
"""

STONE = """
................
.....11111......
....1eedc11.....
....1eddcc1.....
...1eeddcc91....
...1ed1dcc91....
...1edd1cc91....
...1eddcc991....
...1ed1dcc91....
...1eddcc991....
..1eeddccc991...
..1edddcc9991...
..1eddccc9991...
.1111111111111..
................
................
"""


def railing():
    g = grid(".")
    for x in (1, 5, 9, 13):
        V(g, x, 3, 14, "1")
        P(g, x, 2, "1")
        P(g, x + 1, 3, "5")
    for y in (5, 12):
        H(g, 0, 15, y, "1")
        H(g, 0, 15, y + 1, "4")
    for x in (1, 5, 9, 13):
        P(g, x, 6, "1")
        P(g, x, 13, "1")
    return g


def ropefence():
    g = grid(".")
    for x0 in (1, 9):
        R(g, x0, 3, x0 + 3, 14, "1")
        R(g, x0 + 1, 4, x0 + 2, 13, "b")
        V(g, x0 + 2, 5, 13, "8")
        H(g, x0 + 1, x0 + 2, 4, "e")
    for (xs, y) in (((5, 8), 6), ((6, 7), 7), ((13, 0), 6), ((14, 15), 7)):
        for x in xs:
            P(g, x, y, "1")
    for x in (5, 6, 7, 8, 13, 14, 15, 0):
        pass
    return g


# ---------------------------------------------------------------- textures

def timber(seed, brace=0, footing=True, shadow=True):
    r = rng(seed)
    g = grid("e")
    speck(g, r, 5, "c", 3)
    speck(g, r, 3, "f", 3)
    if brace == 1:
        for i in range(10):
            P(g, 3 + i, 11 - i, "4"); P(g, 4 + i, 11 - i, "5")
    elif brace == 2:
        for i in range(10):
            P(g, 13 - i, 11 - i, "4"); P(g, 12 - i, 11 - i, "5")
    elif brace == 3:
        V(g, 8, 2, 13, "4"); V(g, 9, 2, 13, "5")
    V(g, 0, 0, 15, "3"); V(g, 1, 0, 15, "5")
    H(g, 0, 15, 0, "3" if not shadow else "1"); H(g, 0, 15, 1, "4"); H(g, 2, 15, 2, "c" if not shadow else "b")
    if footing:
        H(g, 0, 15, 11, "3"); H(g, 0, 15, 12, "5")
        R(g, 0, 13, 15, 14, "a")
        for x in (3, 9, 14):
            P(g, x, 13, "6")
        for x in (0, 6, 12):
            P(g, x, 14, "6")
        H(g, 0, 15, 15, "1")
    else:
        H(g, 0, 15, 14, "3"); H(g, 0, 15, 15, "5")
    return g


def boards(seed, base="a", joint="5", hi="c", lo="8", vertical=True, footing=True):
    """Weathered board wall."""
    r = rng(seed)
    g = grid(base)
    for x0 in range(0, 16, 4):
        V(g, x0, 0, 15, joint)
        V(g, x0 + 1, 0, 15, hi)
        for _ in range(2):
            y = r.randrange(2, 13)
            V(g, x0 + 2 + r.randrange(2), y, y + r.randrange(1, 3), lo)
        if r.random() < .5:
            y = r.randrange(3, 12)
            H(g, x0 + 1, x0 + 3, y, joint)
    if not vertical:
        g = [[g[x][y] for x in range(16)] for y in range(16)]
    H(g, 0, 15, 0, "1"); H(g, 0, 15, 1, sh(base, -4))
    if footing:
        H(g, 0, 15, 14, sh(base, -5)); H(g, 0, 15, 15, "1")
    return g


def logs(seed, base="5", line="1", hi="8", lo="3", snow=False, footing=True):
    """Dark round timber, laid in courses."""
    r = rng(seed)
    g = grid(base)
    for y0 in range(0, 16, 4):
        H(g, 0, 15, y0, hi)
        H(g, 0, 15, y0 + 2, lo)
        H(g, 0, 15, y0 + 3, line)
        x = r.randrange(16)
        H(g, x, x + 2, y0 + 1, lo)
        x = r.randrange(16)
        H(g, x, x + 3, y0 + 1, hi)
    # log ends at the corner post
    for y0 in range(0, 16, 4):
        R(g, 0, y0, 2, y0 + 2, "a")
        P(g, 1, y0 + 1, "5")
        V(g, 3, y0, y0 + 2, line)
    if snow:
        H(g, 0, 15, 0, "f")
        for x in (2, 3, 7, 8, 9, 13):
            P(g, x, 1, "f")
    else:
        H(g, 0, 15, 0, "1")
    return g


def weave(seed, base="9", dark="4", hi="c"):
    """Woven branches."""
    g = grid(base)
    for y in range(16):
        for x in range(16):
            cell = (x // 4 + y // 4) % 2
            if cell == 0:      # a strand going across
                if y % 4 == 0:
                    g[y][x] = hi
                elif y % 4 == 3:
                    g[y][x] = dark
            else:              # a strand going down
                if x % 4 == 0:
                    g[y][x] = hi
                elif x % 4 == 3:
                    g[y][x] = dark
    return g


def reeds(seed, base="b", dark="7", hi="e", band="3", footing=True):
    """Bundled reeds, bound across."""
    r = rng(seed)
    g = grid(base)
    for x in range(16):
        c = (hi, base, dark, base)[x % 4]
        V(g, x, 0, 15, c)
        if r.random() < .25:
            y = r.randrange(16)
            V(g, x, y, y + 1, dark)
    for y in (3, 10):
        H(g, 0, 15, y, band)
        H(g, 0, 15, y + 1, sh(band, 3))
        for x in range(1, 16, 4):
            P(g, x, y + 1, band)
    H(g, 0, 15, 0, "1")
    if footing:
        H(g, 0, 15, 15, "1")
    return g


def plaster(seed, base="f", shade="d", footing=True, top="1"):
    r = rng(seed)
    g = grid(base)
    marks(g, r, 4, list("-/.i"), shade, 4)
    H(g, 0, 15, 0, top); H(g, 0, 15, 1, "b")
    if footing:
        H(g, 0, 15, 13, shade); H(g, 0, 15, 14, "a"); H(g, 0, 15, 15, "1")
    return g


def cliff(seed, base="a", dark="5", hi="d", lo="8", bands=None):
    """A rock face: columns of stone broken by ledges."""
    r = rng(seed)
    g = grid(base)
    x0 = 0
    for w in (4, 3, 5, 4):
        V(g, x0, 0, 15, hi)
        V(g, x0 + w - 1, 0, 15, dark)
        if w > 3:
            V(g, x0 + w - 2, 0, 15, lo)
        for y in (r.randrange(1, 7), r.randrange(8, 14)):
            H(g, x0, x0 + w - 2, y, dark)
            H(g, x0, x0 + w - 2, y + 1, hi)
            P(g, x0 + w - 2, y + 1, base)
        x0 += w
    return g


def thatch(seed, base="a", dark="6", hi="d", eave=True):
    r = rng(seed)
    g = grid(base)
    for (x, y) in scatter(r, 18, 2):
        V(g, x, y, y + r.randrange(1, 3), dark if r.random() < .55 else hi)
    for y in (7, 15):
        for x in range(16):
            P(g, x, y, dark)
            if (x * 7 + y) % 5 < 2:
                P(g, x, y - 1, dark)
            P(g, x, y + 1, hi)
    if eave:
        for x in range(16):
            g[13][x] = dark if x % 3 else base
            g[14][x] = "1"
            g[15][x] = "4" if x % 4 else "1"
    return g


def straw(seed, base="a", dark="6", hi="d"):
    """Thatch as it lies on the slope: straw running down it, no edges."""
    r = rng(seed)
    g = grid(base)
    for (x, y) in scatter(r, 34, 1):
        V(g, x, y, y + r.randrange(2, 5), dark if r.random() < .45 else hi)
    for x in range(16):
        # The ends of a layer, ragged.
        y = 7 + (x * 5 + seed) % 4
        P(g, x, y, dark)
        P(g, (x + 8) % 16, (y + 8) % 16, dark if x % 3 else base)
    return g


def boards_down(seed):
    """Tarred boards that run down the slope, with battens."""
    r = rng(seed)
    g = grid("5")
    for x in (0, 5, 11):
        V(g, x, 0, 15, "2")
        V(g, x + 1, 0, 15, "8")
    for (x, y) in scatter(r, 8, 2):
        V(g, x, y, y + 2, "4")
    for x in (3, 8, 14):
        P(g, x, (x * 5) % 16, "9")
    return g


def leafroof(seed, base="8", line="3", hi="b", eave=True):
    """Big overlapping leaves."""
    g = grid(base)
    for row in range(4):
        y0 = row * 4
        off = (row % 2) * 4
        for b in range(2):
            x0 = off + b * 8
            # one leaf: 8 wide, pointed bottom, with a midrib
            for x in range(8):
                d = abs(x - 3.5)
                P(g, x0 + x, y0 + 3 - (1 if d > 2 else 0) - (1 if d > 3 else 0), line)
            V(g, x0 + 3, y0, y0 + 2, hi)
            P(g, x0 + 1, y0 + 1, hi)
            P(g, x0 + 5, y0, sh(base, -2))
    if eave:
        H(g, 0, 15, 15, "1")
    return g


def snowroof(seed, eave=True):
    """Deep snow on a roof: the dark shingles show through in rows."""
    r = rng(seed)
    g = grid("f")
    for y0 in (3, 7, 11, 15):
        off = (y0 // 4 % 2) * 4
        for x in range(16):
            k = (x + off) % 8
            if k < 5:
                g[y0][x] = "5" if k in (1, 2, 3) else "9"
            g[(y0 + 1) % 16][x] = "c" if k < 6 else "f"
    if eave:
        for x in range(16):
            g[11][x] = "d"
            g[12][x] = "f" if x % 5 in (1, 2) else "1"
            g[13][x] = "f" if x % 5 in (1, 2) else "5"
            g[14][x] = "1" if x % 5 in (1, 2) else "5"
            g[15][x] = "1"
    return g


def tarred(seed, eave=True):
    """A roof of dark tarred boards."""
    g = planks(seed, "5", "2", grain="4", hi="7", nails="9")
    if eave:
        H(g, 0, 15, 13, "3"); H(g, 0, 15, 14, "1"); H(g, 0, 15, 15, "8")
    return g


def flags(seed):
    """Worn flagstones of uneven size."""
    r = rng(seed)
    g = grid("d")
    for (y0, cuts) in ((0, (0, 6)), (5, (3, 11)), (10, (0, 9)), (13, (5, 13))):
        H(g, 0, 15, y0, "a")
        y1 = {0: 4, 5: 9, 10: 12, 13: 15}[y0]
        for x in cuts:
            V(g, x, y0, y1, "a")
        H(g, 0, 15, y0 + 1, "e")
    speck(g, r, 5, "b", 3)
    return g


def boughs(seed):
    """A platform of split boughs laid side by side, moss in the seams."""
    r = rng(seed)
    g = grid("d")
    for y0 in range(0, 16, 4):
        H(g, 0, 15, y0, "f")
        for x in range(16):
            g[y0 + 3][x] = "9" if (x + y0 + seed) % 7 else "6"
        x = r.randrange(16)
        mark(g, x, y0 + 1, "c", "b")
        x = (x + 7 + r.randrange(4)) % 16
        mark(g, x, y0 + 1, "o", "b")
        P(g, x, y0 + 1, "8")
    return g


def domes(top):
    g = grid("f")
    r = rng(3)
    speck(g, r, 4, "d", 4)
    H(g, 0, 15, 15, "c")
    d = art(DOME)
    if top:
        d = roll(d, 0, 1)
    g = over(g, d)
    H(g, 0, 15, 14 if not top else 15, "b")
    return g


def settled(g):
    """Moved down until it stands on the sprite's last row."""
    g = [list(r) for r in g]
    while all(p == "." for p in g[-1]):
        g = [g[-1]] + g[:-1]
    return g


def terrace():
    """A flat plastered roof."""
    g = grid("f")
    speck(g, rng(21), 7, "c", 3)
    for (x, y) in ((3, 4), (4, 4), (5, 5), (11, 11), (12, 11)):
        P(g, x, y, "d")
    return g


def canopy(seed, dark="3", mid="6", hi="9"):
    """Tree crowns seen as a mass."""
    r = rng(seed)
    g = grid(mid)
    for (x, y) in scatter(r, 6, 5):
        mark(g, x, y, "c", hi)
        mark(g, x + 1, y - 1, "=", hi)
        mark(g, x, y + 3, "c", dark)
        P(g, x + 5, y + 2, dark)
        P(g, x - 1, y + 2, dark)
    speck(g, r, 6, dark, 3)
    return g


def trunks(seed):
    """A wall of close trunks under leaves."""
    r = rng(seed)
    g = grid("2")
    for (x0, w) in ((0, 4), (5, 3), (9, 4), (14, 2)):
        for x in range(x0, x0 + w):
            c = "9" if x == x0 else ("5" if x == x0 + w - 1 else "7")
            V(g, x, 0, 15, c)
        for _ in range(3):
            y = r.randrange(5, 15)
            P(g, x0 + 1, y, "4")
            if w > 2:
                P(g, x0 + 2, y + 1, "4")
    top = canopy(seed + 1)
    for y in range(5):
        for x in range(16):
            if y < 4 or (x * 5 + seed) % 7 < 4:
                g[y][x] = top[y][x]
    for x in range(16):
        if g[5][x] not in "2":
            g[5][x] = sh(g[5][x], -3)
    H(g, 0, 15, 15, "1")
    return g


def bark(seed, base="8", dark="4", hi="b"):
    r = rng(seed)
    g = grid(base)
    for x0 in (0, 3, 6, 10, 13):
        y = r.randrange(16)
        for i in range(16):
            if i % 7 == 6:
                continue
            P(g, x0 + (1 if (y + i) % 16 > 9 else 0), y + i, dark)
            P(g, x0 + 1 + (1 if (y + i) % 16 > 9 else 0), y + i, hi if i % 3 else base)
    return g


def sandripples(seed, base="e", shade="c", hi="f", n=4):
    r = rng(seed)
    g = grid(base)
    for (x, y) in scatter(r, n, 5):
        k = r.choice(["c", "~", "c"])
        mark(g, x, y, k, shade)
        mark(g, x, y - 1, "=", hi)
    speck(g, r, 4, shade, 3)
    return g


def slabs(seed, base="f", joint="c", size=8, shade=None):
    r = rng(seed)
    g = grid(base)
    for i in range(0, 16, size):
        H(g, 0, 15, i + size - 1, joint)
    for row in range(16 // size):
        off = (row % 2) * (size // 2)
        for x in range(off, 16 + off, size):
            V(g, x, row * size, row * size + size - 2, joint)
            if shade:
                P(g, x + 2 + r.randrange(size - 4), row * size + 1 + r.randrange(size - 3), shade)
    return g


def checker(a="e", b="b", size=4):
    return [[a if (x // size + y // size) % 2 == 0 else b for x in range(16)] for y in range(16)]


def door_in(wall, kind=DOOR, m=None):
    d = art(kind)
    if m:
        d = remap(d, m)
    return over(wall, d)


def window_in(wall, kind=WINDOW, m=None):
    d = art(kind)
    if m:
        d = remap(d, m)
    return over(wall, d)


def fade(g):
    """The Pale: what was, almost gone."""
    m = {}
    for i, c in enumerate(HEX):
        m[c] = "b" if i <= 2 else ("d" if i <= 5 else ("e" if i <= 9 else "f"))
    return remap(g, m)


def sky(kind):
    g = grid("e")
    if kind == "clouds":
        return sky_clouds(1)
    if kind == "stone":      # the far walls of a city
        g = bricks(3, "d", "b", bh=4, bw=8)
    elif kind == "sea":
        g = grid("e")
        for (x, y) in ((2, 2), (10, 6), (5, 11), (13, 14)):
            mark(g, x, y, "~", "c")
        mark(g, 11, 2, "v", "9")
    elif kind == "leaves":
        g = canopy(8, "5", "8", "b")
    elif kind == "mist":
        g = grid("c")
        for (x, y, w) in ((0, 2, 9), (7, 7, 8), (3, 12, 10)):
            H(g, x, x + w, y, "e"); H(g, x + 2, x + w + 2, y + 1, "a")
    elif kind == "snow":
        g = grid("d")
        for (x, y) in scatter(rng(4), 9, 4):
            P(g, x, y, "f")
    elif kind == "pale":
        g = grid("f")
        for (x, y) in ((3, 4), (11, 12)):
            mark(g, x, y, "-", "e")
    elif kind == "heat":
        g = grid("f")
        for (x, y) in ((1, 3), (9, 8), (4, 13)):
            mark(g, x, y, "c", "d")
    elif kind == "forest":
        g = canopy(9, "2", "5", "8")
    return g


# ---------------------------------------------------------------- the themes

def build(T):
    obj = lambda n: "tile.obj." + n

    # ---- village: the Caldermark countryside
    gr = ground(101, "d", "vv/i", "9", 7, hi="f", nhi=3)
    wall = timber(1, 0)
    reg(T, "village", {
        "sky": sky("clouds"),
        "ground": [gr, ground(102, "d", "vv/i", "9", 6, hi="f", nhi=3), ground(103, "d", "v/i.", "9", 7, hi="f", nhi=2)],
        "detail": over(ground(104, "d", "v", "a", 3, hi="f", nhi=3, mind=6), art(SMALLSTONES)),
        "road": ground(105, "f", ".-", "c", 7, lo="d", nlo=4, mind=3),
        "bridge": planks(106, "c", "6", grain="a", hi="e", nails="5"),
        "floor": slabs(107, "e", "b", 8, shade="c"),
        "wall": [wall, timber(2, 1), timber(3, 2)],
        "wall.top": timber(4, 3, footing=False, shadow=False),
        "roof": thatch(5),
        "roof.top": thatch(6, eave=False),
        "roof.slope": straw(6),
        "door": door_in(timber(7, 0), DOOR_SQ, "b5"),
        "window": window_in(timber(8, 0), WINDOW, "dc"),
        "tree": art(OAK),
        "water": water(109, "9", "f", deep="7"),
        "shallows": water(110, "c", "f", deep="a", n=4, nd=3),
        "grass": tallgrass(111, gr),
        "flowers": flowers(112, gr),
        "peak": over(gr, art(PEAK)),
        "cave": over(gr, art(CAVE)),
    })

    # ---- city: Highcalder
    cob = cobbles(201, "cdde", "9", hi="f")
    cwall = bricks(202, "c", "6", hi="e", lo="a", vary=0)
    H(cwall, 0, 15, 0, "1"); H(cwall, 0, 15, 1, "8")
    cface = copy(cwall); H(cface, 0, 15, 15, "1")
    ctop = slabs(203, "a", "7", 8)
    for x in range(16):
        ctop[0][x] = "c"; ctop[15][x] = "5"
    reg(T, "city", {
        "sky": sky("stone"),
        "ground": [cob, cobbles(204, "cdde", "9", hi="f"), cobbles(205, "ccde", "9", hi="f")],
        "detail": over(cob, art(GRATE)),
        "road": slabs(206, "f", "c", 8, shade="d"),
        "bridge": bricks(207, "e", "9", hi="f", lo="c", bh=4, bw=8),
        "floor": checker("f", "c", 4),
        "wall": cface,
        "wall.top": ctop,
        "roof": shingles(208, "6", "2", "8"),
        "roof.top": shingles(208, "6", "2", "8", eave=False),
        "door": door_in(cface, DOOR, "b8"),
        "window": window_in(cface, WINDOW, "d8 b8"),
        "tree": remap(art(OAK), "c9 86 43"),
        "bush": remap(C.OBJ["bush"], "a8 75"),
        "lamp": remap(C.OBJ["lamp"], "84 63 73 c5"),
        "fence": railing(),
        "water": water(209, "8", "f", deep="6"),
        "shallows": water(210, "b", "f", deep="9", n=3, nd=2),
        "grass": tallgrass(211, ground(212, "d", "./", "b", 4)),
        "flowers": flowers(213, ground(212, "d", "./", "b", 4)),
        "peak": bricks(214, "9", "3", hi="b", lo="7", bh=8, bw=8),
    })

    # ---- port: Port Sable
    pcob = flags(301)
    bwall = boards(302)
    deck = planks(303, "c", "7", grain="a", hi="e", nails="6")
    reg(T, "port", {
        "sky": sky("sea"),
        "ground": [pcob, flags(304)],
        "detail": over(pcob, art(PUDDLE)),
        "road": planks(305, "e", "a", grain="c", hi=None, nails="8", vertical=True),
        "bridge": pier(),
        "floor": deck,
        "wall": [bwall, boards(306)],
        "wall.top": boards(307, footing=False),
        "roof": tarred(308),
        "roof.top": tarred(308, eave=False),
        "roof.slope": boards_down(308),
        "door": door_in(boards(309), DOOR_SQ, "b3 85 63"),
        "window": window_in(boards(310), WINDOW, "de be"),
        "tree": art(BENT),
        "pillar": art(POST),
        "fence": ropefence(),
        "water": water(311, "7", "f", deep="5", n=5, nd=3),
        "shallows": surf(312),
        "grass": tallgrass(313, ground(314, "d", "./", "b", 4), dark="7"),
        "lamp": remap(C.OBJ["lamp"], "84 63 73"),
        "peak": over(pcob, art(PEAK)),
    })

    # ---- sylvar: Ilvanwy, the Bough-City
    plat = boughs(401)
    plat2 = boughs(402)
    wv = weave(403)
    wface = copy(wv); H(wface, 0, 15, 0, "1"); H(wface, 0, 15, 1, "5"); H(wface, 0, 15, 15, "1")
    sgr = ground(404, "d", "/v.", "9", 6, hi="f", nhi=3)
    reg(T, "sylvar", {
        "sky": sky("leaves"),
        "ground": [plat, plat2],
        "detail": over(plat, art(LEAVES)),
        "road": planks(405, "f", "c", grain="d", hi=None, bh=4, vertical=True, nails="a"),
        "bridge": ropebridge(),
        "floor": sgr,
        "wall": wface,
        "wall.top": wv,
        "roof": leafroof(406),
        "roof.top": leafroof(406, eave=False),
        "door": door_in(wface, DOOR, "b5 87 65"),
        "window": window_in(wface, ARCHWIN, "3f 5d"),
        "tree": art(BIGTREE),
        "bush": art(FERN),
        "lamp": art(MOTHLAMP),
        "fence": remap(C.OBJ["fence"], "e9 d7 c7"),
        "pillar": remap(art(POST), "38"),
        "water": water(407, "6", "c", deep="4", n=3, nd=3),
        "shallows": water(408, "a", "e", deep="8", n=3, nd=2),
        "grass": tallgrass(409, sgr, dark="5", mid="9"),
        "flowers": flowers(410, sgr, petal="f", heart="f", stem="7", n=5),
        "peak": bark(411),
        "boulder": remap(C.OBJ["boulder"], "ec db ca"),
    })

    # ---- marsh: Puddlewick
    mud = ground(501, "c", "-.v", "9", 6, hi="e", nhi=4)
    black = water(502, "3", "9", deep="1", n=3, nd=2, kinds="~=")
    rw = reeds(503)
    reg(T, "marsh", {
        "sky": sky("mist"),
        "ground": [mud, ground(504, "c", "-.i", "9", 6, hi="e", nhi=3)],
        "detail": over(mud, art(PUDDLE)),
        "road": [over(black, art(LILYROAD)), over(black, mirror(art(LILYROAD)))],
        "bridge": pier(base="b", water_c="3"),
        "floor": planks(505, "d", "8", grain="b", hi="e", nails="6"),
        "wall": rw,
        "wall.top": reeds(506, footing=False),
        "roof": thatch(507, "8", "4", "b"),
        "roof.top": thatch(508, "8", "4", "b", eave=False),
        "roof.slope": straw(508, "8", "4", "b"),
        "door": door_in(rw, DOOR, "b4 86 64"),
        "window": window_in(rw, ARCHWIN),
        "tree": remap(art(OAK), "ca 86 43 75"),
        "bush": art(CATTAIL),
        "pillar": remap(art(POST), "ca a8 97 86 64"),
        "fence": ropefence(),
        "water": black,
        "shallows": marshwater(509),
        "grass": tallgrass(510, mud, dark="4", mid="8"),
        "flowers": lotus(black),
        "lamp": remap(art(MOTHLAMP), "d."),
        "peak": over(mud, remap(art(PEAK), "ea d8 c7 64")),
    })

    # ---- snow: Lastlight
    sn = ground(601, "f", "-.~", "c", 5, mind=5)
    lw = logs(602)
    reg(T, "snow", {
        "sky": sky("snow"),
        "ground": [sn, ground(603, "f", "-./", "c", 4, mind=5), ground(604, "f", "..~", "c", 4, mind=5)],
        "detail": over(sn, art(TUFTS)),
        "road": ground(605, "e", "-=.", "b", 8, hi="f", nhi=5, mind=3),
        "bridge": planks(606, "c", "6", grain="a", hi="f", nails="5"),
        "floor": ground(607, "e", "=-", "c", 6, hi="f", nhi=6),
        "wall": lw,
        "wall.top": logs(608, snow=True),
        "roof": snowroof(609),
        "roof.top": snowroof(610, eave=False),
        "door": door_in(lw, DOOR_SQ, "b9 86 64"),
        "window": window_in(lw, WINDOW, "3f 5d d9 b9"),
        "tree": art(SNOWPINE),
        "bush": remap(C.OBJ["bush"], "cf af"),
        "boulder": remap(C.OBJ["boulder"], "ef df"),
        "fence": snowcap(C.OBJ["fence"]),
        "water": water(611, "6", "d", deep="4", n=3, nd=3),
        "shallows": ice(612),
        "grass": tallgrass(613, sn, dark="7", mid="c"),
        "flowers": flowers(614, sn, petal="c", heart="8", stem="c", n=4),
        "peak": over(sn, remap(art(PEAK), "ef df c9")),
        "cave": over(sn, art(CAVE)),
    })

    # ---- pale: the blanked land
    pg = ground(701, "f", "-.", "e", 3, mind=6)
    vt = T["village"]
    reg(T, "pale", {
        "sky": sky("pale"),
        "ground": [pg, ground(702, "f", "./", "e", 2, mind=6), grid("f")],
        "detail": ground(703, "f", "v-", "d", 3, mind=5),
        "road": ground(704, "f", "-", "d", 4, mind=4),
        "bridge": fade(SPR["tile.village.bridge"]),
        "floor": fade(SPR["tile.village.floor"]),
        "wall": fade(SPR["tile.village.wall"]),
        "wall.top": fade(SPR["tile.village.wall.top"]),
        "roof": fade(SPR["tile.village.roof"]),
        "roof.top": fade(SPR["tile.village.roof.top"]),
        "roof.slope": fade(SPR["tile.village.roof.slope"]),
        "door": fade(SPR["tile.village.door"]),
        "window": fade(SPR["tile.village.window"]),
        "tree": halfgone(fade(art(OAK)), 1),
        "bush": halfgone(fade(C.OBJ["bush"]), 2),
        "boulder": halfgone(fade(C.OBJ["boulder"]), 3),
        "fence": halfgone(fade(C.OBJ["fence"]), 4),
        "well": halfgone(fade(C.OBJ["well"]), 5),
        "sign": halfgone(fade(C.OBJ["sign"]), 6),
        "statue": halfgone(fade(C.OBJ["statue"]), 7),
        "lamp": halfgone(fade(C.OBJ["lamp"]), 8),
        "water": water(705, "e", "f", deep="d", n=3, nd=2),
        "shallows": water(706, "f", "e", deep="e", n=2, nd=1),
        "grass": tallgrass(707, pg, dark="c", mid="e"),
        "flowers": flowers(708, pg, petal="e", heart="c", stem="e"),
        "peak": over(pg, fade(art(PEAK))),
        "cave": over(pg, art(CAVE)),
    })

    # ---- desert_city: Zahirat
    sand = sandripples(801)
    ww = plaster(802)
    flat = grid("f")
    speck(flat, rng(5), 5, "d", 3)
    H(flat, 0, 15, 0, "c"); V(flat, 0, 0, 15, "d")
    reg(T, "desert_city", {
        "sky": sky("heat"),
        "ground": [sand, sandripples(803), sandripples(804, n=3)],
        "detail": over(sand, art(SMALLSTONES)),
        "road": slabs(805, "f", "b", 8, shade="d"),
        "bridge": bricks(806, "e", "9", hi="f", lo="c"),
        "floor": mosaic(),
        "wall": ww,
        "wall.top": flat,
        "roof": domes(False),
        "roof.top": domes(True),
        "roof.slope": terrace(),
        "dome": settled(art(DOME)),
        "door": door_in(ww, DOOR, "b5 84 63 ef"),
        "window": window_in(ww, ARCHWIN),
        "tree": art(PALM),
        "bush": remap(C.OBJ["bush"], "a9 76"),
        "lamp": art(BRAZIER),
        "fence": lowwall(),
        "water": water(807, "8", "f", deep="6"),
        "shallows": water(808, "b", "f", deep="9", n=3, nd=2),
        "grass": tallgrass(809, sand, dark="8", mid="b"),
        "flowers": flowers(810, sand),
        "peak": over(sand, remap(art(PEAK), "67")),
        "boulder": remap(C.OBJ["boulder"], "98"),
    })

    # ---- forest: the wild wood
    moss = ground(901, "d", "v/y", "9", 6, hi="f", nhi=3, lo="c", nlo=4)
    reg(T, "forest", {
        "sky": sky("forest"),
        "ground": [moss, ground(902, "d", "v/.", "9", 6, hi="f", nhi=3, lo="c", nlo=4), ground(903, "d", "y/.", "9", 5, hi="f", nhi=3, lo="c", nlo=5)],
        "detail": over(moss, art(MUSHROOMS)),
        "road": ground(904, "f", ".-/", "c", 7, lo="d", nlo=5, mind=3),
        "bridge": planks(905, "c", "6", grain="a", hi="e", nails="5", vertical=True),
        "floor": over(moss, art(LEAVES)),
        "wall": [trunks(906), trunks(907)],
        "wall.top": canopy(908),
        "roof": canopy(909, "2", "5", "8"),
        "roof.top": canopy(910, "2", "5", "8"),
        "tree": remap(art(OAK), "ca 86 43"),
        "bush": art(FERN),
        "boulder": mossy(C.OBJ["boulder"]),
        "water": water(911, "7", "e", deep="5", n=3, nd=3),
        "shallows": water(912, "b", "f", deep="9", n=3, nd=2),
        "grass": tallgrass(913, moss, dark="5", mid="9"),
        "flowers": flowers(914, moss),
        "peak": over(moss, remap(art(PEAK), "67")),
        "cave": over(moss, art(CAVE)),
        "fence": remap(C.OBJ["bush"], "c9"),
    })

    # ---- dunes: the open desert
    dsand = sandripples(1001, n=5)
    rock = cliff(1002, "b", "6", "e", "9")
    rtop = ground(1003, "c", "-/.", "9", 6, hi="e", nhi=5)
    H(rtop, 0, 15, 15, "8")
    reg(T, "dunes", {
        "sky": sky("heat"),
        "ground": [dsand, sandripples(1004, n=4), sandripples(1005, n=5)],
        "detail": over(dsand, art(BONES)),
        "road": ground(1006, "f", ".-", "d", 6, mind=3),
        "bridge": planks(1007, "c", "6", grain="a", hi="e", nails="5"),
        "floor": cracked(1008),
        "wall": [rock, cliff(1009, "b", "6", "e", "9")],
        "wall.top": rtop,
        "door": over(rock, art(CAVE)),
        "window": rock,
        "tree": art(PALM),
        "bush": art(CACTUS),
        "boulder": remap(C.OBJ["boulder"], "ed dc cb 98 87"),
        "water": water(1010, "8", "f", deep="6"),
        "shallows": water(1011, "b", "f", deep="9", n=3, nd=2),
        "grass": tallgrass(1012, dsand, dark="8", mid="b"),
        "flowers": flowers(1013, dsand, petal="f", heart="7", stem="a", n=3),
        "peak": over(dsand, remap(art(PEAK), "67 dc")),
        "cave": over(dsand, art(CAVE)),
        "statue": art(STONE),
    })

    # ---- coastfield: cliffs, shingle, tide pools
    turf = ground(1101, "d", "v/i", "a", 5, hi="f", nhi=4)
    shingle = cobbles(1102, "cdef", "a", bh=4, bw=4)
    cl = cliff(1103, "9", "4", "c", "7")
    ctop2 = copy(turf)
    for x in range(16):
        ctop2[14][x] = "a" if x % 3 else "d"; ctop2[15][x] = "5"
    reg(T, "coastfield", {
        "sky": sky("sea"),
        "ground": [turf, ground(1104, "d", "v/.", "a", 5, hi="f", nhi=4)],
        "detail": over(turf, art(SMALLSTONES)),
        "road": ground(1105, "f", ".-", "c", 7, lo="d", nlo=4, mind=3),
        "bridge": planks(1106, "c", "6", grain="a", hi="e", nails="5"),
        "floor": [shingle, cobbles(1107, "cdef", "a", bh=4, bw=4)],
        "wall": [cl, cliff(1108, "9", "4", "c", "7")],
        "wall.top": ctop2,
        "door": over(cl, art(CAVE)),
        "window": cl,
        "tree": art(BENT),
        "bush": remap(C.OBJ["bush"], "a9"),
        "boulder": remap(C.OBJ["boulder"], "ed dc cb 98 86"),
        "water": water(1109, "7", "f", deep="5", n=5, nd=3),
        "shallows": tidepool(shingle),
        "grass": tallgrass(1110, turf, dark="7", mid="b"),
        "flowers": flowers(1111, turf),
        "peak": over(turf, remap(art(PEAK), "65")),
        "cave": over(turf, art(CAVE)),
        "fence": remap(C.OBJ["fence"], "ec db"),
    })


# ---------------------------------------------------------------- small overlays and odd tiles

SMALLSTONES = """
................
................
................
..........11....
.........1ec1...
.........1ca1...
..........11....
................
................
...11...........
..1ec1..........
..1cc11.........
...11ea1........
.....111........
................
................
"""

GRATE = """
................
................
................
...1111111111...
...1515151515...
...1515151515...
...1515151515...
...1515151515...
...1515151515...
...1515151515...
...1515151515...
...1515151515...
...1111111111...
................
................
................
""".replace("1515151515", "1515151511")

PUDDLE = """
................
................
................
....99999.......
..99fbbbb999....
.9bfbbbbbbbb9...
.9bbbbbbbbbbb9..
..9bbbbbbbbf9...
...999bbbb99....
......9999......
................
................
................
................
................
................
"""

LEAVES = """
................
..8.............
.8a8......8.....
..8a8....8a8....
...8....8a8.....
.........8......
................
.....8..........
....8a8.........
...8a8......88..
....8......8aa8.
............88..
................
................
................
................
"""

TUFTS = """
................
................
................
....7...........
.7..7..7........
..7.7.7.........
..7777..........
................
................
..........7.....
........7.7.7...
.........777....
................
................
................
................
"""

MUSHROOMS = """
................
................
................
................
.....1111.......
....1efef1......
...1efffef1.....
...111cc111.....
.....1cc1..111..
.....1cc1.1efe1.
.....1111.11c11.
...........1c1..
...........111..
................
................
................
"""

BONES = """
................
................
................
................
................
..11......11....
.1ff1....1ff1...
.1fff1111fff1...
..11ffffff11....
.1fff1111fff1...
.1ff1....1ff1...
..11......11....
................
................
................
................
"""


def pier(base="c", water_c="7"):
    """Planks with the water showing at the sides? No: a deck with heavy beams."""
    g = planks(21, base, "6", grain=sh(base, -2), hi=sh(base, 2), nails="5", vertical=True)
    return g


def ropebridge():
    g = planks(22, "d", "7", grain="b", hi="f", bh=4, nails=None, ends=False)
    for x in (0, 15):
        V(g, x, 0, 15, "1")
    for x in (1, 14):
        for y in range(16):
            g[y][x] = "9" if y % 2 else "4"
    return g


def surf(seed):
    g = water(seed, "b", "f", deep="9", n=2, nd=2)
    for (x, y) in ((1, 3), (9, 11)):
        mark(g, x, y, "c", "f"); mark(g, x + 1, y - 1, "=", "f"); mark(g, x + 4, y + 1, "=", "f")
    return g


def marshwater(seed):
    g = water(seed, "8", "c", deep="5", n=2, nd=2, kinds="~=")
    for (x, y) in ((3, 3), (11, 10)):
        R(g, x, y, x + 2, y + 1, "c"); P(g, x + 1, y, "e"); H(g, x, x + 2, y + 2, "4")
    for (x, y) in ((12, 2), (5, 11)):
        V(g, x, y, y + 3, "3"); P(g, x + 1, y + 1, "3"); P(g, x - 1, y + 2, "3")
    return g


def lotus(black):
    g = over(black, art(LILYROAD))
    for (x, y, c) in ((5, 4, "f"), (4, 5, "f"), (6, 5, "f"), (5, 6, "f"), (5, 5, "9"), (4, 4, "1"), (6, 4, "1"), (4, 6, "1"), (6, 6, "1")):
        g[y][x] = c
    return g


def snowcap(g):
    g = copy(g)
    for x in range(16):
        for y in range(16):
            if g[y][x] != ".":
                g[y][x] = "f" if g[y][x] != "1" else "f"
                if y + 1 < 16 and g[y + 1][x] != ".":
                    pass
                break
    return g


def ice(seed):
    r = rng(seed)
    g = grid("e")
    speck(g, r, 5, "f", 3)
    for (x, y) in scatter(r, 3, 6):
        for i in range(4):
            P(g, x + i, y + (i // 2), "b")
        P(g, x + 2, y - 1, "b"); P(g, x + 3, y - 2, "b")
    return g


def halfgone(g, seed):
    """Erases part of a faded thing: the stain has been at it."""
    r = rng(seed)
    g = copy(g)
    side = r.choice([0, 1])
    for y in range(16):
        cut = 10 + r.randrange(-1, 3) + (y % 3)
        for x in range(16):
            xx = x if side else 15 - x
            if xx >= cut and (xx + y) % 2 == 0:
                g[y][x] = "."
            if xx >= cut + 3:
                g[y][x] = "."
    return g


def mosaic():
    g = grid("e")
    for y in range(16):
        for x in range(16):
            a, b = x % 8, y % 8
            if a == 0 or b == 0:
                g[y][x] = "b"
            elif abs(a - 4) + abs(b - 4) == 2:
                g[y][x] = "6"
            elif (a, b) == (4, 4):
                g[y][x] = "f"
    return g


def lowwall():
    g = grid(".")
    R(g, 0, 7, 15, 14, "f")
    H(g, 0, 15, 6, "1"); H(g, 0, 15, 15, "1"); H(g, 0, 15, 13, "c"); H(g, 0, 15, 14, "a")
    for x0 in (1, 9):
        R(g, x0, 3, x0 + 5, 6, "1")
        R(g, x0 + 1, 4, x0 + 4, 6, "f")
        V(g, x0 + 4, 4, 6, "d")
    P(g, 7, 9, "d"); P(g, 12, 11, "d"); P(g, 3, 10, "d")
    return g


def mossy(g):
    g = copy(g)
    for (x, y) in ((4, 4), (6, 3), (7, 5), (3, 6), (9, 4), (5, 6)):
        if g[y][x] != ".":
            g[y][x] = "8"
    return g


def cracked(seed):
    r = rng(seed)
    g = grid("f")
    pts = [(2, 3), (10, 1), (6, 9), (13, 11)]
    for (x, y) in pts:
        for i in range(5):
            P(g, x + i, y + (i % 3 == 2), "c")
            P(g, x - (i % 2), y + i, "c")
    speck(g, r, 4, "d", 3)
    return g


def tidepool(shingle):
    g = copy(shingle)
    p = remap(art(PUDDLE), "97 b9 fe")
    return over(g, p)
