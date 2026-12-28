"""Common theme: the fallback for every tile name, and the shared objects."""
from tiles_out_lib import *

OBJ = {}


def obj(name, text):
    OBJ[name] = A("tile.obj." + name, text)


obj("well", """
................
....11111111....
..11dddddddd11..
.1dd11111111dd1.
.1d1445444441d1.
1dd1444f45441dd1
1bd1444444441db1
1bbd11111111dbb1
1b8bddddddddb8b1
1bb8bbb8bbb8bbb1
18bbb8bbb8bbb881
1bb8bbb8bbb8b881
.18bb8bbb8bb881.
.11888888888811.
...1111111111...
................
""")

obj("sign", """
................
.11111111111111.
.1eeeeeeeeeeeb1.
.1e444e4444eeb1.
.1eeeeeeeeeeeb1.
.1e4444e444eeb1.
.1ebbbbbbbbbbb1.
.11111111111111.
......1961......
......1961......
......1961......
......1961......
......1961......
.....119611.....
.....111111.....
................
""")

obj("bed", """
.11111111111111.
.18888888888861.
.11111111111111.
.1ffffffffffff1.
.1ff11111111ff1.
.1ff1ffffffd1f1.
.1ff11111111ff1.
.1eeeeeeeeeeee1.
.11111111111111.
.1999999999999 1
.1cccccccccccc1.
.19999999999991.
.19999999999991.
.1cccccccccccc1.
.11111111111111.
.11..........11.
""".replace("9 1", "971"))

obj("counter", """
................
1111111111111111
eeeeeeeeeeeeeeee
eeedeeeeeeedeeee
cccccccccccccccc
1111111111111111
9999999199999991
9888888198888881
9888888198888881
9888888198888881
9888888198888881
9888888198888881
9888888198888881
9666666196666661
1111111111111111
................
""")

obj("hearth", """
1111111111111111
1dcdddcdddcdddc1
1ddcdddcdddcddd1
1111111111111111
1dc1000000001dc1
1cd1000f00001cd1
1dc100fef0001dc1
1cd100fdf0f01cd1
1dc10fedff001dc1
1cd10fdcdef01cd1
1dc1fdc8cdf01dc1
1cd1fd8558df1cd1
1dc1155115511dc1
1cd1111111111cd1
1dcdddcdddcdddc1
1111111111111111
""")

obj("shelf", """
1111111111111111
1999999999999971
1111111111111111
13c5e3ac5ec3a5e1
13c5e3ac5ec3a5e1
13c5e3ac5ec3a5e1
13c5e3ac5ec3a5e1
1999999999999971
1111111111111111
1e3c5ea3c5e33ac1
1e3c5ea3c5e3ac51
1e3c5ea3c5ea3c51
1e3c5ea3c5ea3c51
1999999999999971
1111111111111111
1711111111111171
""")

obj("table", """
................
.11111111111111.
1eeeeeeeeeeeeee1
1eddddddddddddc1
1eddddddddddddc1
1eddddddddddddc1
1eddddddddddddc1
1eddddddddddddc1
1ecccccccccccc c1
1111111111111111
1888888888888861
.11111111111111.
.181........181.
.181........181.
.181........181.
.111........111.
""".replace("c c1", "cc1"))

obj("stool", """
................
................
................
....11111111....
...1eeeeeeee1...
...1eddddddc1...
...1eddddddc1...
...1eccccccc1...
...1111111111...
...1888888861...
....11111111....
....181..181....
....181..181....
....111..111....
................
................
""")

obj("barrel", """
................
....11111111....
..11cccccccc11..
.1cc99999999cc1.
.11cccccccccc11.
.1ec11111111871.
.13333333333331.
1eddcc9cc9c98871
1eddcc9cc9c98871
1eddcc9cc9c98871
.13333333333331.
.1edcc9cc9c9871.
.1edcc9cc9c9871.
..111111111111..
................
................
""")

obj("lamp", """
......1111......
.....1cccc1.....
....11111111....
....1feffef1....
....1ffeeff1....
....1feffef1....
.....111111.....
......1761......
......1861......
......1861......
......1861......
......1861......
......1861......
.....118611.....
....11666611....
....11111111....
""")

obj("grave", """
................
.....111111.....
...11dddddd11...
..1deeeeeeeec1..
..1dee1111eec1..
..1deee11eeec1..
..1deee11eeec1..
..1deeeeeeeec1..
..1de666666ec1..
..1deeeeeeeec1..
..1de66666eec1..
..1deeeeeeeec1..
..1dccccccccc1..
.11111111111111.
.19a9a99a9a9a91.
..111111111111..
""")

obj("altar", """
................
.11111111111111.
1ffffffffffffff1
1feeeeeeeeeeeeb1
1111111111111111
.1dddddddddddd1.
.1ddddd11ddddd1.
.1dddd1dd1dddd1.
.1ddd1d11d1ddd1.
.1dddd1dd1dddd1.
.1ddddd11ddddd1.
.1dddddddddddd1.
.1bbbbbbbbbbbb1.
1cccccccccccccc1
1111111111111111
................
""")

obj("statue", """
......1111......
.....1eeec1.....
.....1eedc1.....
......1ec1......
....11eeec11....
...1eeeeeecc1...
...1e1eeec1c1...
...1e1eeec1c1...
....11eeec11....
.....1eeec1.....
.....1e1cc1.....
.....1eeec1.....
...1111111111...
..1eeeeeeeecc1..
..1eddddddccc1..
..111111111111..
""")

obj("fence", """
................
................
................
..11......11....
.1ed1....1ed1...
.1ed1....1ed1...
1111111111111111
eeeedeeeeeeedeee
1111111111111111
.1ed1....1ed1...
.1ed1....1ed1...
1111111111111111
ccccdcccccccdccc
1111111111111111
.1ed1....1ed1...
.1111....1111...
""")

obj("crate", """
................
.11111111111111.
.1eeeeeeeeeeee1.
.1e1111111111b1.
.1e19dddddd91b1.
.1e1d9dddd9d1b1.
.1e1dd9dd9dd1b1.
.1e1ddd99ddd1b1.
.1e1ddd99ddd1b1.
.1e1dd9dd9dd1b1.
.1e1d9dddd9d1b1.
.1e19dddddd91b1.
.1e1111111111b1.
.1bbbbbbbbbbbb1.
.11111111111111.
................
""")

obj("pot", """
................
................
.....111111.....
....1d5555b1....
.....1dccb1.....
....1dcccbb1....
...1dfccccb91...
..1dfcccccbb91..
..1dccccccbb91..
..1dccccccbb91..
..1dcccccbbb91..
...1dcccbbb91...
...1bbbbbb991...
....11999911....
.....111111.....
................
""")

obj("jars", """
................
..1111....1111..
..1dd1....1dd1..
.11dd11..11dd11.
.1dccb1..1dccb1.
.1dccb1111dccb1.
.1dccb1dd1dccb1.
.1dccb1dd1dccb1.
.1dcc11dd11ccb1.
.1dcc1dccb1ccb1.
.1dbb1dccb1bbb1.
.11111dccb11111.
.....1dccb1.....
.....1dbbb1.....
.....111111.....
................
""")

obj("anvil", """
................
................
................
.11111111111111.
1ccccccccccccc71
.1177777777771..
...1177777711...
.....197771.....
.....197771.....
.....197771.....
....11977711....
...1997777771...
..199777777771..
..111111111111..
................
................
""")

obj("rubble", """
................
................
................
................
......1111......
.....1ddcb1.....
..11.1dccb1.11..
.1db11cbb911db1.
1dcb911111dccb91
1cbb91dd1dcbbb91
.1991dccb1b99911
..11dccbb91111..
...1cbbb991.....
....111111......
................
................
""")

obj("bush", """
................
................
....1111..111...
..11caa7117a71..
.1caaa7aa7a7771.
.1aa7aaa7a77741.
1ca7aa7a7777a441
1aaa7a7777474741
1a7a77a774747441
17a7777747474441
.177747474444441
.14747444444441.
..114444444411..
....11111111....
................
................
""")

obj("boulder", """
................
................
.....111111.....
...11eeeedd11...
..1eeedddddcc1..
.1eeddddddccc91.
.1edddddd1ccc91.
1eedddddcc1cc991
1edddddcccc19991
1ddddcccccc99991
1dddccccc9999981
1cccccc999999881
.1cc99999998881.
..111111111111..
................
................
""")

obj("pillar", """
..111111111111..
..1eeeeeeeedc1..
...1111111111...
....1eddcb91....
....1eddcb91....
....1eddcb91....
....1eddcb91....
....1eddcb91....
....1eddcb91....
....1eddcb91....
....1eddcb91....
....1eddcb91....
...1111111111...
..1eeeeeeeedc1..
..1dccccccccb1..
..111111111111..
""")

OAK = """
.....111111.....
...11cccc8811...
..1cccc88cc881..
.1ccc888ccc8841.
.1cc8888c888441.
1cc88cc888848441
1c88cccc88cc4441
188ccc888ccc8441
18888848cc888441
.18844488888441.
.14444448844441.
..114441144411..
......1751......
......1751......
.....117511.....
.....111111.....
"""
obj("tree", OAK)

A("tile.chest", """
................
................
..111111111111..
.1eeeeeeeeeeee1.
1eddddddddddddb1
1eddddddddddddb1
1111111ff1111111
1333331ff1333331
1cbbbbb11bbbbb91
1cbbbbbbbbbbbb91
1cbbbbbbbbbbbb91
1c99999999999991
1111111111111111
.11..........11.
................
................
""")

A("tile.chest.open", """
..111111111111..
.1dddddddddddd1.
.1d9999999999b1.
.1d9999999999b1.
.1d9999ff9999b1.
1111111111111111
1300000000f00031
130f000000000031
1111111111111111
1cbbbbb11bbbbb91
1cbbbbbbbbbbbb91
1cbbbbbbbbbbbb91
1c99999999999991
1111111111111111
.11..........11.
................
""")

DOOR = """
................
....11111111....
...1bbbbbbbb1...
..1bb111111bb1..
..1b18868861b1..
..1b18868861b1..
..1b13333331b1..
..1b18868861b1..
..1b18868861b1..
..1b188688e1b1..
..1b18868861b1..
..1b18868861b1..
..1b13333331b1..
..1b18868861b1..
..1b18868861b1..
..111111111111..
"""

# A square-headed door for timber and board walls.
DOOR_SQ = """
................
..111111111111..
..1bbbbbbbbbb1..
..1b11111111b1..
..1b18868861b1..
..1b18868861b1..
..1b13333331b1..
..1b18868861b1..
..1b18868861b1..
..1b188688e1b1..
..1b18868861b1..
..1b18868861b1..
..1b13333331b1..
..1b18868861b1..
..1b18868861b1..
..111111111111..
"""

WINDOW = """
................
................
..111111111111..
..1dddddddddd1..
..1d355dd333d1..
..1d533dd333d1..
..1d333dd333d1..
..1dddddddddd1..
..1d333dd335d1..
..1d333dd353d1..
..1d333dd333d1..
..1dddddddddd1..
..111111111111..
...1bbbbbbbb1...
...1111111111...
................
"""

CAVE = """
...1111111111...
.11cbbbbbbbb911.
1cbb11111111b991
1cb1000000001b91
1b100000000001b1
1b100000000001b1
1b100000000001b1
1b100000000001b1
1b100000000001b1
1b100000000001b1
1b100000000001b1
1b100000000001b1
1b100022220001b1
1b100222222001b1
1910222222220191
1111222222221111
"""

PEAK = """
.......11.......
......1ee1......
.....1eee61.....
.....1eed661....
....1eedd6661...
....1edd66661...
...1eedd666661..
...1edddc666661.
..1eeddc6666661.
..1eddcd66666661
.1eeddcc6666666 1
.1edddcd66866661
1eedddc668666661
1eddcdc666666861
1edddcd668666661
1111111111111111
""".replace("6 1", "61")


def stairs(up):
    g = grid("1")
    tones = "cdef" if up else "9753"
    for i in range(4):
        y0 = 12 - i * 4 if up else i * 4
        # the steps narrow as they go away
        inset = i if up else 3 - i
        t = tones[i]
        R(g, 1 + inset, y0, 14 - inset, y0 + 1, t)
        H(g, 1 + inset, 14 - inset, y0 + 2, sh(t, -4))
        H(g, 0, 15, y0 + 3, "1")
        for x in list(range(0, 1 + inset)) + list(range(15 - inset, 16)):
            V(g, x, y0, y0 + 2, "5" if up else "2")
        V(g, inset, y0, y0 + 2, "1")
        V(g, 15 - inset, y0, y0 + 2, "1")
    return g


def thin():
    import math
    g = grid(".")
    for i in range(28):
        a = i / 28 * 2 * math.pi
        x = int(round(7.5 + 6.5 * math.cos(a)))
        y = int(round(8.5 + 4.6 * math.sin(a)))
        g[y][x] = "f" if i % 2 == 0 else "4"
    for (x, y, c) in ((7, 8, "f"), (8, 8, "f"), (7, 7, "4"), (8, 9, "4"), (3, 2, "f"), (3, 1, "4"), (2, 2, "4"), (4, 2, "4"), (3, 3, "4"),
                      (12, 1, "f"), (11, 14, "4"), (13, 2, "4")):
        g[y][x] = c
    return g


def rub():
    g = grid(".")
    for y in range(3, 14):
        for x in range(3, 14):
            if (x + y) % 3 == 0:
                g[y][x] = "b"
    for (x, y) in ((6, 5), (7, 5), (8, 5), (9, 5), (5, 6), (10, 6), (5, 7), (10, 7), (5, 8), (10, 8), (6, 9), (7, 9), (8, 9), (9, 9), (7, 7), (8, 7),
                   (7, 10), (8, 11), (7, 12)):
        g[y][x] = "8"
    return g


def faint():
    # what bleeds through before a rubbing: three dots, for those who look
    g = grid(".")
    for (x, y) in ((5, 11), (8, 9), (11, 7)):
        g[y][x] = "8"
    return g


def blank(seed):
    r = rng(seed)
    g = grid("f")
    # a fraying edge: short torn strokes near the border, nothing in the middle
    for (x, y) in scatter(r, 9, 3):
        if 4 <= x <= 11 and 4 <= y <= 11:
            continue
        k = r.choice("-/\\.i")
        mark(g, x, y, k, r.choice("ed"))
    for _ in range(5):
        x, y = r.choice([(r.randrange(16), r.choice([0, 15])), (r.choice([0, 15]), r.randrange(16))])
        P(g, x, y, "e")
    return g


def build(T):
    stone = bricks(11, "a", "5", hi="c", lo="8", vary=1)
    R(stone, 0, 0, 15, 0, "5")
    put("tile.common.wall", stone)
    top = grid("6")
    r = rng(5)
    speck(top, r, 6, "8", 3)
    speck(top, r, 4, "4", 3)
    H(top, 0, 15, 15, "4")
    put("tile.common.wall.top", top)
    gr = put("tile.common.ground", ground(1, "d", ".-", "b", 6, hi="e", nhi=5))
    put("tile.common.ground.2", ground(2, "d", "./", "b", 5, hi="e", nhi=4))
    put("tile.common.detail", ground(3, "d", "ov", "a", 3, hi="f", nhi=3, mind=6))
    put("tile.common.road", ground(4, "f", ".-", "c", 6, mind=3))
    put("tile.common.bridge", planks(5, "c", "6", grain="a", hi="e", nails="5"))
    put("tile.common.floor", planks(6, "d", "9", grain="b", hi=None))
    put("tile.common.peak", over(gr, art(PEAK)))
    put("tile.common.water", water(7, "9", "f", deep="7"))
    put("tile.common.shallows", water(8, "c", "f", deep="a", n=3, nd=2))
    put("tile.common.grass", tallgrass(9, gr))
    put("tile.common.flowers", flowers(10, gr))
    put("tile.common.door", over(stone, art(DOOR)))
    put("tile.common.window", over(stone, art(WINDOW)))
    put("tile.common.roof", shingles(12, "8", "4", "a"))
    put("tile.common.roof.top", shingles(12, "8", "4", "a", eave=False))
    put("tile.common.cave", over(gr, art(CAVE)))
    put("tile.common.up", stairs(True))
    put("tile.common.down", stairs(False))
    put("tile.common.sky", sky_clouds(13))
    put("tile.blank", blank(1))
    put("tile.blank.2", blank(2))
    put("tile.blank.3", blank(3))
    put("tile.thin", thin())
    put("tile.rub", rub())
    put("tile.rub.faint", faint())
    put("tile.dark", grid("0"))
    t = {
        "sky": ["tile.common.sky"], "ground_bg": ["tile.common.ground"],
        "ground": ["tile.common.ground", "tile.common.ground.2"],
        "blank": ["tile.blank", "tile.blank.2", "tile.blank.3"],
        "void": ["tile.dark"],
    }
    for n in "detail road bridge wall peak water shallows grass floor door flowers up down window roof cave".split():
        t[n] = ["tile.common." + n]
    for n in OBJ:
        t[n] = ["tile.obj." + n]
    T["common"] = t


# ---- shared texture makers, used by the themes too ----

def tallgrass(seed, gr, dark="6", mid="a", hi=None):
    """Tall grass: tufts of blades over the ground. Monsters hide here."""
    r = rng(seed)
    g = copy(gr)
    for (x, y) in ((0, 0), (8, 0), (4, 5), (12, 5), (0, 10), (8, 10), (5, 13), (13, 14)):
        x += r.choice([0, 0, 1])
        P(g, x + 2, y, dark)
        for dx in (0, 2, 4):
            P(g, x + dx, y + 1, dark)
        for dx in (1, 2, 3):
            P(g, x + dx, y + 2, dark)
        P(g, x + 2, y + 3, mid)
        P(g, x + 1, y + 3, mid)
        if hi:
            P(g, x + 1, y + 1, hi)
            P(g, x + 3, y + 1, hi)
    return g


def flowers(seed, gr, petal="5", heart="f", stem="9", n=4):
    r = rng(seed)
    g = copy(gr)
    for i, (x, y) in enumerate(scatter(r, n, 6)):
        P(g, x, y - 1, petal)
        P(g, x - 1, y, petal)
        P(g, x + 1, y, petal)
        P(g, x, y + 1, petal)
        P(g, x, y, heart)
        for (dx, dy) in ((-1, -1), (1, -1), (-1, 1), (1, 1), (0, -2), (-2, 0), (2, 0)):
            P(g, x + dx, y + dy, stem)
        P(g, x, y + 2, heart)
        P(g, x, y + 3, stem)
        if i % 2:
            P(g, x + 1, y + 3, stem)
    return g


def shingles(seed, base, line, hi, eave=True, bh=4, bw=4):
    """Scalloped roof tiles in staggered rows."""
    g = grid(base)
    for row in range(16 // bh):
        y0 = row * bh
        off = (row % 2) * (bw // 2)
        H(g, 0, 15, y0 + bh - 1, line)
        for b in range(16 // bw):
            x0 = off + b * bw
            V(g, x0, y0, y0 + bh - 2, line)
            H(g, x0 + 1, x0 + bw - 1, y0, hi)
            P(g, x0, y0 + bh - 1, base)
    if eave:
        H(g, 0, 15, 14, "1")
        H(g, 0, 15, 15, sh(base, 3))
        H(g, 0, 15, 13, sh(base, -2))
    return g


def sky_clouds(seed, base="e", cloud="f", shade="c"):
    g = grid(base)
    for (x, y, w) in ((1, 3, 7), (9, 10, 6)):
        H(g, x + 1, x + w - 2, y - 1, cloud)
        H(g, x, x + w - 1, y, cloud)
        H(g, x + 1, x + w, y + 1, shade)
    H(g, 12, 14, 5, shade)
    H(g, 3, 5, 13, shade)
    return g
