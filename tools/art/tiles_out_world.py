"""The world map theme: land seen from afar, the place markers, the ship."""
from tiles_out_lib import *
import tiles_out_common as C
from tiles_out_common import tallgrass, flowers, sky_clouds, PEAK
from tiles_out_themes import reg, sandripples, PALM


def stamp(g, text, x0, y0):
    rows = [l.strip() for l in text.strip().split("\n")]
    for j, r in enumerate(rows):
        for i, c in enumerate(r):
            if c != "." and 0 <= y0 + j < 16 and 0 <= x0 + i < 16:
                g[y0 + j][x0 + i] = c
    return g


MINITREE = """
..111..
.1c881.
1c88841
1888441
1884441
.11411.
..151..
..111..
"""

MINIPINE = """
...1...
..1f1..
.1ff41.
..1f41.
.1ff441
1fff441
1111111
..151..
"""

MINIPALM = """
.11.11.
1771771
1.171.1
..161..
..191..
..161..
.11911.
..111..
"""

HILLS = """
................
................
................
................
.....1111.......
...11eeee11.....
..1eeedddcc1....
.1eeddddccc1111.
1eeddddccc1eedc1
1eddddcc1eedddc1
1111111111111111
................
................
................
................
................
"""

WSTONE = """
................
................
................
......1111......
.....1eedc1.....
.....1eddc1.....
....1eeddc91....
....1ed1dc91....
....1eddcc91....
....1ed1dc91....
....1eddcc91....
...1eeddcc991...
...1edddcc991...
..111111111111..
................
................
"""

MOUNT = """
.......11.......
......1ff1......
.....1fffd1.....
.....1ffe661....
....1ffed6661...
....1fedd6661...
...1eedd666661..
...1edddc666661.
..1eeddc6666661.
..1eddcd66666661
.1eeddcc66666661
.1edddcd66866661
1eedddc668666661
1eddcdc666666861
1edddcd668666661
1111111111111111
"""

# ---- place markers

def house(g, x0, y0, w, rh, wh, roof="5", wall="e", door=True):
    """A little house: a roof that narrows upward, a wall under it."""
    for i in range(rh):
        inset = rh - 1 - i
        a, b = x0 + inset, x0 + w - 1 - inset
        H(g, a, b, y0 + i, roof)
        P(g, a, y0 + i, "1"); P(g, b, y0 + i, "1")
        if i == 0:
            H(g, a, b, y0, "1")
        elif a + 1 < b:
            P(g, a + 1, y0 + i, sh(roof, 3))
    yb = y0 + rh
    H(g, x0, x0 + w - 1, yb - 1 + 0, g[yb - 1][x0 + 1]) if False else None
    R(g, x0 + 1, yb, x0 + w - 2, yb + wh - 1, wall)
    H(g, x0, x0 + w - 1, yb, "1")
    V(g, x0 + 1, yb, yb + wh, "1"); V(g, x0 + w - 2, yb, yb + wh, "1")
    H(g, x0 + 1, x0 + w - 2, yb + wh, "1")
    if door:
        V(g, x0 + w // 2, yb + wh - 2, yb + wh - 1, "1")
    return g


def tower(g, x0, y0, w, h, wall="d", cone=None, crenel=True):
    R(g, x0, y0, x0 + w - 1, y0 + h - 1, "1")
    R(g, x0 + 1, y0 + 1, x0 + w - 2, y0 + h - 2, wall)
    V(g, x0 + w - 2, y0 + 1, y0 + h - 2, sh(wall, -4))
    V(g, x0 + 1, y0 + 1, y0 + h - 2, sh(wall, 2))
    if crenel:
        for x in range(x0, x0 + w, 2):
            P(g, x, y0 - 1, "1")
    if cone:
        for i in range(cone):
            a, b = x0 - 1 + (cone - 1 - i), x0 + w - (cone - 1 - i)
            H(g, a, b, y0 - cone + i, "5")
            P(g, a, y0 - cone + i, "1"); P(g, b, y0 - cone + i, "1")
        H(g, x0 - 1, x0 + w, y0, "1")
    return g


def markers():
    m = {}
    g = grid(".")
    house(g, 0, 6, 7, 3, 4)
    house(g, 8, 3, 8, 4, 5, roof="7")
    house(g, 4, 9, 7, 3, 3)
    m["town"] = g

    g = grid(".")
    tower(g, 6, 2, 4, 10, cone=3, crenel=False)
    tower(g, 0, 6, 4, 9)
    tower(g, 12, 6, 4, 9)
    R(g, 3, 9, 12, 14, "1"); R(g, 4, 10, 11, 13, "d")
    for x in (4, 6, 8, 10):
        P(g, x, 8, "1"); P(g, x + 1, 8, "1") if x % 4 == 0 else None
    R(g, 7, 11, 8, 13, "1")
    P(g, 1, 9, "1"); P(g, 13, 9, "1"); P(g, 7, 5, "1")
    m["city"] = g

    g = grid(".")
    house(g, 1, 7, 7, 3, 3, roof="8")
    house(g, 8, 5, 7, 3, 4, roof="6")
    m["village"] = g

    m["cave"] = art("""
................
................
.....111111.....
...11dddccc11...
..1dddcccc9991..
.1ddcc111199991.
.1dcc1000019991.
1ddc100000019991
1dcc100000019991
1dc1000000001991
1cc1000000001991
1111000000001111
................
................
................
................
""")

    m["ruin"] = art("""
................
................
..11............
.1ed1.....11....
.1ec1....1ed1...
.1ec1....1ec1...
.1ec1.11.1ec1...
.1ec11ed11ec1.1.
.1ec11ec11ec11e1
.1ec11ec11ec11c1
.1ec11ec11ec11c1
1111111111111111
1edddcdddcdddcc1
1111111111111111
................
................
""")

    g = grid(".")
    tower(g, 5, 5, 6, 10, cone=4, crenel=False)
    P(g, 7, 8, "1"); P(g, 8, 8, "1"); P(g, 7, 9, "1"); P(g, 8, 9, "1")
    R(g, 7, 12, 8, 13, "1")
    P(g, 8, 0, "1"); P(g, 9, 0, "1")
    m["tower"] = g

    g = grid(".")
    tower(g, 0, 3, 5, 12)
    tower(g, 11, 3, 5, 12)
    R(g, 4, 7, 11, 14, "1"); R(g, 5, 8, 10, 13, "d")
    for x in (5, 7, 9):
        P(g, x, 6, "1"); P(g, x + 1, 6, "1") if x == 9 else None
    R(g, 7, 10, 8, 13, "1"); P(g, 6, 11, "1"); P(g, 9, 11, "1"); R(g, 6, 12, 9, 13, "1")
    P(g, 2, 6, "1"); P(g, 13, 6, "1"); P(g, 2, 9, "1"); P(g, 13, 9, "1")
    V(g, 2, 0, 1, "1"); P(g, 3, 0, "1"); V(g, 13, 0, 1, "1"); P(g, 14, 0, "1")
    m["keep"] = g

    g = grid(".")
    house(g, 0, 3, 8, 3, 4, roof="6")
    # a quay and a boat
    R(g, 0, 11, 9, 12, "1"); H(g, 1, 8, 11, "c")
    for x in (2, 5, 8):
        V(g, x, 13, 14, "1")
    stamp(g, """
...1...
..11...
.1f1...
1ff1...
1111...
1111111
.19991.
..111..
""", 9, 5)
    for (x, y) in ((10, 14), (11, 14), (13, 15), (14, 15), (3, 15), (4, 15)):
        P(g, x, y, "9")
    m["port"] = g

    g = grid(".")
    house(g, 5, 6, 10, 3, 5, roof="6")
    tower(g, 1, 5, 5, 10, cone=4, crenel=False)
    P(g, 3, 7, "1"); P(g, 3, 8, "1"); R(g, 3, 11, 3, 13, "1")
    # the eye in a ring of Aumra over the door
    V(g, 3, 0, 0, "1")
    P(g, 11, 10, "f"); P(g, 12, 11, "1")
    m["abbey"] = g

    m["stone"] = art("""
................
................
.......111......
..11..1edc1.....
.1ec1.1edc1..11.
.1ec1.1edc1.1ec1
.1ec1.1edc1.1ec1
.1ec1.1edc1.1ec1
.1ec1.1edc1.1ec1
.1111.1edc1.1111
...11.11111.....
..1ec1...111....
..1ec1..1edc1...
..1111..11111...
................
................
""")

    m["camp"] = art("""
................
................
................
......11........
.....1ee1.......
....1eeed1......
....1ee1d1...f..
...1eee1dd1.fef.
...1ee111d1.fdf.
..1eee111dd1f8f.
..1ee11111d1181.
.11111111111111.
................
................
................
................
""")

    g = art(C.OAK)
    m["forest"] = g

    g = art(MOUNT)
    for (x, y) in ((7, 10), (8, 10), (6, 11), (7, 11), (8, 11), (9, 11), (6, 12), (7, 12), (8, 12), (9, 12), (6, 13), (7, 13), (8, 13), (9, 13), (6, 14), (7, 14), (8, 14), (9, 14)):
        g[y][x] = "0"
    for (x, y) in ((6, 10), (9, 10), (5, 11), (10, 11), (5, 12), (10, 12), (5, 13), (10, 13), (5, 14), (10, 14)):
        g[y][x] = "1"
    m["peak"] = g
    return m


SHIP_L = """
........1.......
.....1111.......
........1.......
....11111111....
...1ffffffff1...
...1fffffffe1...
..1ffffffffe1...
..1fffffffee1...
..1ffffffeee1...
...111111111....
11.....1.....111
1a11111111111a91
.1a999999999991.
..155555555551..
...1111111111...
.ff..fff..ff.ff.
"""

SHIP_D = """
.......11.......
.......1111.....
.......11.......
..1111111111111.
..1ffffffffffe1.
..1ffffffffffe1.
..1fffff11fffe1.
..1ffff1ff1ffe1.
..1fffff11fffe1.
..1feeeeeeeeee1.
..1111111111111.
.11....11....11.
.1a1111111111a1.
..1a99999999a1..
...1155555511...
.ff..111111..ff.
"""

SHIP_U = """
.......11.......
.....1111.......
.......11.......
..1111111111111.
..1eeeeeeeeeec1.
..1eeeeeeeeeec1.
..1eeeeeeeeeec1.
..1eeeeeeeeeec1.
..1eeeeeeeeeec1.
..1ecccccccccc1.
..1111111111111.
.11....11....11.
.1a1111111111a1.
..1a9f99f99fa1..
...1155555511...
.ff..111111..ff.
"""


def build(T):
    put("char.ship.l", art(SHIP_L))
    put("char.ship.d", art(SHIP_D))
    put("char.ship.u", art(SHIP_U))
    for n, g in markers().items():
        put("tile.w." + n, g)

    mead = ground(2001, "d", "v/.", "a", 5, hi="f", nhi=3)
    mead2 = ground(2002, "d", "/..", "a", 5, hi="f", nhi=3)
    scrub = ground(2003, "c", ".-", "a", 4, hi="e", nhi=3)
    for (x, y) in ((2, 3), (10, 5), (5, 11), (12, 12)):
        stamp(scrub, ".11.\n1771\n.11.", x, y)
    sand = grid("e")
    for y in range(0, 16, 4):
        for x in range(0, 16, 4):
            P(sand, x + (2 if y % 8 else 0), y + 1, "b")
            P(sand, x + (0 if y % 8 else 2), y + 3, "f")
    dunes = grid("e")
    for (x, y) in ((0, 2), (8, 6), (2, 11), (10, 14)):
        mark(dunes, x, y, "c", "9"); mark(dunes, x + 5, y + 1, "\\", "9"); mark(dunes, x + 1, y + 1, "=", "f"); mark(dunes, x + 1, y - 1, "=", "c")
    snow = grid("f")
    for (x, y) in ((1, 3), (9, 9), (12, 1), (4, 13)):
        mark(snow, x, y, "~", "b")
    for (x, y) in ((6, 6), (14, 13), (2, 9)):
        P(snow, x, y, "c")
    pale = ground(2006, "f", ".-", "e", 2, mind=7)
    marsh = grid("c")
    for (x, y) in ((1, 2), (9, 5), (4, 10), (12, 13)):
        mark(marsh, x, y, "=", "7"); mark(marsh, x + 1, y + 1, "=", "f")
    for (x, y) in ((6, 1), (13, 8), (1, 12), (8, 12)):
        V(marsh, x, y, y + 2, "4"); P(marsh, x - 1, y, "4"); P(marsh, x + 1, y + 1, "4")
    forest = grid(".")
    stamp(forest, MINITREE, 0, 0); stamp(forest, MINITREE, 8, 2); stamp(forest, MINITREE, 3, 8)
    pines = grid(".")
    stamp(pines, MINIPINE, 0, 0); stamp(pines, MINIPINE, 8, 2); stamp(pines, MINIPINE, 3, 8)
    palms = grid(".")
    stamp(palms, MINIPALM, 1, 1); stamp(palms, MINIPALM, 8, 6)
    bridge = planks(2007, "c", "6", grain="a", hi="e", vertical=True, nails=None)
    for y in (0, 15):
        H(bridge, 0, 15, y, "1")
    for y in (1, 14):
        H(bridge, 0, 15, y, "8")
    reg(T, "world", {
        "sky": sky_clouds(2),
        "ground": [mead, mead2],
        "detail": scrub,
        "grass": tallgrass(2008, mead, dark="7"),
        "flowers": flowers(2009, mead),
        "road": ground(2010, "f", ".o-", "a", 9, lo="d", nlo=6, mind=3),
        "bridge": bridge,
        "floor": sand,
        "door": dunes,
        "stool": snow,
        "cave": pale,
        "shallows": marsh,
        "water": [water(2011, "8", "f", deep="6", n=4, nd=2), water(2012, "8", "f", deep="6", n=3, nd=3)],
        "tree": forest,
        "bush": palms,
        "boulder": art(HILLS),
        "peak": [over(grid("d"), art(MOUNT)), over(grid("d"), remap(art(MOUNT), "fe"))],
        "fence": pines,
        "statue": art(WSTONE),
    })
