"""Monsters A, part 1: Hearthmill and the roads (rat .. bandit_archer)."""
import math
from mon_a import mon, E, R, P, L, U


@mon("rat", 32)
def rat(c):
    c.shape(12, L([(22, 27), (28, 26), (30, 20), (27, 14), (29, 11)], 2), sh=9)
    c.shape(8, E(5, 12, 26, 30), t=2)
    c.shape(12, E(10, 19, 21, 31), ol=None, hl=False, sh=False)
    c.shape(12, E(5, 27, 12, 30), sym=True, sh=9)
    c.px(0, (7, 30), (9, 30), sym=True)
    c.shape(8, E(3, 1, 12, 10), sym=True)
    c.shape(12, E(5, 3, 10, 8), sym=True, ol=None, hl=False, sh=10)
    c.shape(8, U(E(7, 5, 24, 18), P((9, 14), (22, 14), (17, 22), (14, 22))), t=2)
    # floury muzzle
    c.shape(15, E(11, 13, 20, 22), ol=None, sh=12, hl=False)
    c.px(0, (15, 14), (16, 14), (14, 13), (17, 13), (15, 13), (16, 13))
    c.px(13, (15, 13))
    c.px(0, (15, 18), (16, 18), (14, 19), (17, 19))
    c.px(15, (15, 19), (16, 19), (15, 20), (16, 20))
    c.px(0, (15, 21), (16, 21))
    # eyes
    c.px(0, (10, 9), (11, 9), (12, 9), (10, 10), (11, 10), (12, 10), (11, 11), (11, 8), sym=True)
    c.px(15, (10, 9))
    c.px(15, (19, 9))
    # whiskers
    c.ln(0, [(11, 17), (5, 15)], sym=True)
    c.ln(0, [(11, 18), (5, 19)], sym=True)
    # paws
    c.shape(12, E(11, 21, 14, 24), sym=True, sh=9)
    # flour dust
    c.on(15, [(9, 14), (22, 15), (13, 24), (18, 25), (16, 23), (12, 12), (20, 12)])
    c.px(15, (4, 20), (27, 9))
    c.px(0, (3, 20), (5, 20), (4, 19), (4, 21))
    c.px(15, (4, 20))


def boar(c, k, sow=False):
    def pt(x, y):
        return (round(x * k), round(y * k))

    def S(fn, *v):
        return fn(*[round(a * k) for a in v])

    def dot(col, x, y, n=None):
        n = n or (1 if k == 1 else 2)
        x0, y0 = pt(x, y)
        for i in range(n):
            for j in range(n):
                c.px(col, (x0 + i, y0 + j))
    # quills
    n = 13 if sow else 11
    angs = [-68 + 136 * i / (n - 1) for i in range(n)]
    for i, a in enumerate(angs):
        r = (15.5 if i % 2 == 0 else 13) if not sow else (16 if i % 2 == 0 else 13.5)
        cx, cy = 16, 17.5
        x = cx + math.sin(math.radians(a)) * r * 0.98
        y = max(0.7, cy - math.cos(math.radians(a)) * r)
        c.shape(14, L([pt(cx, cy), pt(x, y)], 2 if k == 1 else 3), sh=10, hl=15)
        mx, my = cx + (x - cx) * 0.8, cy + (y - cy) * 0.8
        c.ln(0, [pt(mx, my), pt(x, y)], w=1 if k == 1 else 2)
    # body, legs
    c.shape(4, S(E, 4, 11, 27, 27), t=2, hl=7)
    c.shape(4, S(R, 7, 25, 11, 29), sym=True, hl=7)
    c.shape(1, S(R, 7, 29, 11, 30), sym=True, hl=False, sh=False)
    # ears
    c.shape(5, P(pt(9, 15), pt(4, 9), pt(12, 12)), sym=True, hl=8)
    # head
    c.shape(7, U(S(E, 8, 12, 23, 26), P(pt(10, 20), pt(21, 20), pt(19, 29), pt(12, 29))), t=2 if k > 1 else 1)
    # tusks
    c.shape(15, P(pt(10, 26), pt(12.4, 24), pt(8, 19)), sym=True, sh=11)
    # snout
    c.shape(11, S(E, 11, 21, 20, 28.4), sh=8)
    dot(0, 13, 24)
    dot(0, 17.4 if k > 1 else 18, 24)
    if k > 1:
        c.px(0, pt(13, 24), (pt(13, 24)[0], pt(13, 24)[1] + 2), (pt(18, 24)[0], pt(18, 24)[1] + 2))
    # eyes with angry brows
    ex, ey = pt(11, 17)
    if k == 1:
        c.px(15, (11, 17), (20, 17))
        c.px(0, (12, 17), (19, 17))
        c.ln(0, [(10, 15), (13, 16)], sym=True)
    else:
        c.px(15, (ex, ey), (ex + 1, ey), (ex, ey + 1), sym=True)
        c.px(0, (ex + 2, ey), (ex + 1, ey + 1), (ex + 2, ey + 1), sym=True)
        c.ln(0, [(ex - 2, ey - 3), (ex + 3, ey - 1)], sym=True)
        c.ln(0, [(ex - 2, ey - 2), (ex + 3, ey - 2)], sym=True)
    # bristle marks on the brow
    c.on(4, [pt(15, 14), pt(17, 15), pt(14, 16), pt(16, 18), pt(15.6, 20)])
    if sow:
        # scars and a torn ear
        c.lnon(1, [(27, 19), (33, 30)])
        c.lnon(1, [(29, 19), (26, 23)])
        c.lnon(1, [(31, 23), (28, 27)])
        c.lnon(1, [(12, 30), (16, 36)])
        c.lnon(13, [(13, 30), (17, 36)])
        c.px(None, (7, 14), (8, 15), (7, 15), (8, 16))
        c.px(0, (9, 15), (9, 16), (8, 17), (6, 14))
        # warts, drool
        c.on(13, [(21, 40), (27, 41)])
        c.px(0, (20, 44), (20, 45))
        c.px(13, (21, 44))


@mon("quillboar", 32)
def quillboar(c):
    boar(c, 1)


@mon("blot", 32)
def blot(c):
    body = U(E(6, 7, 25, 30), E(2, 23, 29, 30), P((10, 9), (12, 2), (15, 1), (16, 4), (18, 9)))
    c.shape(2, body, t=2, hl=7, sh=1)
    # falling drops and side lobes
    c.shape(2, E(1, 12, 4, 17), hl=7)
    c.px(0, (2, 10), (3, 11))
    c.shape(2, E(26, 6, 29, 10), hl=7)
    c.px(0, (28, 4), (27, 5))
    c.shape(2, E(26, 16, 28, 19), hl=7)
    # gloss
    c.pat(8, 9, ["  ff", " ff", "ff", "f", "f"])
    c.on(15, [(13, 3), (13, 4), (4, 25), (5, 24), (7, 26)])
    c.on(7, [(20, 27), (22, 26), (23, 24), (24, 22), (18, 28)])
    # eyes
    c.shape(15, E(9, 14, 14, 21), sym=True, ol=None, hl=False, sh=11)
    c.px(0, (12, 17), (13, 17), (12, 18), (13, 18), (12, 19), (13, 19), (11, 18), (11, 19))
    c.px(0, (20, 17), (21, 17), (20, 18), (21, 18), (20, 19), (21, 19), (19, 18), (19, 19))
    # brow + mouth
    c.ln(0, [(9, 12), (13, 13)], sym=True)
    c.pat(13, 24, ["f....f", ".ffff."])
    # drips off the bottom lip of the body
    c.px(0, (5, 31), (26, 31))


@mon("crow", 32)
def crow(c):
    # tail
    c.shape(2, P((22, 21), (30, 27), (28, 30), (24, 28), (19, 25)), hl=6)
    # legs
    c.shape(10, L([(15, 26), (14, 30)], 1), sh=False, hl=False)
    c.shape(10, L([(20, 26), (20, 30)], 1), sh=False, hl=False)
    c.shape(10, L([(11, 31), (16, 31)], 1), sh=False, hl=False)
    c.shape(10, L([(18, 31), (23, 31)], 1), sh=False, hl=False)
    # body
    c.shape(3, E(10, 11, 27, 28), t=2, hl=7, sh=1)
    # chest feathers
    c.on(7, [(13, 20), (15, 22), (12, 23), (14, 25), (17, 24)])
    # wing
    c.shape(2, P((17, 13), (25, 13), (29, 20), (27, 26), (21, 25), (16, 19)), hl=6, sh=1)
    c.lnon(6, [(19, 17), (26, 19)])
    c.lnon(6, [(19, 20), (26, 22)])
    c.lnon(6, [(21, 23), (26, 24)])
    # head
    c.shape(3, E(8, 2, 21, 15), t=2, hl=7, sh=1)
    c.px(3, (13, 1), (15, 0), (16, 1))
    c.px(0, (12, 1), (14, 0), (16, 0), (17, 1), (14, 1), (15, 1))
    # coin
    c.shape(15, E(1, 9, 7, 15), sh=10)
    c.px(8, (4, 11), (4, 12), (4, 13), (3, 11), (5, 13))
    # beak over the coin
    c.shape(10, P((10, 7), (3, 10), (10, 11)), hl=13, sh=False)
    c.shape(8, P((10, 13), (5, 13), (10, 11)), hl=False, sh=6)
    # eye
    c.px(15, (12, 6), (13, 6), (12, 7), (13, 5), (12, 5), (11, 6), (13, 7))
    c.px(0, (12, 6), (13, 6))
    c.px(15, (12, 5))
    # brow
    c.ln(0, [(10, 4), (14, 4)])


@mon("inkhound", 32)
def inkhound(c):
    K, H = 2, 7
    # tail
    c.shape(K, L([(26, 12), (29, 8), (30, 3)], 2), hl=H)
    # far legs
    c.shape(1, L([(14, 20), (15, 29)], 2), hl=4)
    c.shape(1, L([(23, 18), (22, 24), (24, 29)], 2), hl=4)
    # body: deep chest, tucked waist
    c.shape(K, P((9, 10), (20, 10), (27, 11), (28, 15), (25, 18), (19, 17), (15, 22), (10, 22), (8, 16)), hl=H, sh=1)
    # ribs
    c.lnon(H, [(15, 14), (14, 19)])
    c.lnon(H, [(18, 13), (17, 17)])
    c.lnon(H, [(21, 13), (20, 16)])
    # near legs
    c.shape(K, L([(10, 20), (9, 25), (10, 29)], 2), hl=H)
    c.shape(K, P((8, 29), (11, 29), (11, 30), (6, 30)), hl=H)
    c.shape(K, L([(26, 15), (28, 21), (26, 25), (27, 29)], 2), hl=H)
    c.shape(K, P((25, 29), (28, 29), (28, 30), (23, 30)), hl=H)
    # neck
    c.shape(K, P((8, 9), (13, 8), (14, 14), (9, 16)), hl=H, ol=None)
    # ears
    c.shape(K, P((8, 5), (9, 0), (11, 5)), hl=H)
    c.shape(K, P((12, 5), (15, 1), (15, 7)), hl=H)
    # head and long snout
    c.shape(K, U(E(6, 4, 15, 12), P((1, 9), (7, 6), (10, 12), (7, 15), (2, 14), (1, 12))), hl=H, sh=1)
    c.px(0, (1, 10), (2, 9))
    # teeth
    c.px(15, (3, 13), (5, 13), (7, 13))
    c.ln(0, [(3, 12), (9, 12)])
    # white eyes
    c.px(15, (8, 7), (9, 7), (9, 8), (12, 7), (13, 7), (13, 8))
    c.px(0, (7, 6), (8, 6), (11, 6), (12, 6))
    # ink drips
    for x, y0, n in ((12, 23, 2), (17, 20, 3), (21, 19, 2), (5, 16, 2), (29, 9, 1)):
        for j in range(n):
            c.px(0, (x, y0 + j))
    c.px(0, (17, 25), (21, 23), (5, 20), (12, 27))
    c.shape(1, E(13, 29, 21, 31), hl=6, sh=False)


@mon("sprite", 32)
def sprite(c):
    # leaf wings
    wing = P((14, 16), (8, 8), (2, 6), (0, 12), (3, 19), (9, 21))
    c.shape(11, wing, sym=True, hl=14, sh=7)
    c.lnon(4, [(13, 16), (2, 9)], sym=True)
    c.lnon(4, [(8, 13), (4, 16)], sym=True)
    c.lnon(4, [(6, 11), (6, 8)], sym=True)
    c.lnon(4, [(10, 14), (8, 18)], sym=True)
    # legs
    c.shape(5, L([(14, 23), (12, 27), (12, 30)], 2), sym=True, hl=8)
    c.shape(5, P((8, 30), (13, 29), (13, 30)), sym=True, hl=8)
    # body
    c.shape(6, E(12, 15, 19, 25), hl=9)
    c.lnon(3, [(14, 19), (17, 19)])
    c.lnon(3, [(14, 22), (17, 22)])
    # arms with twig fingers
    c.shape(5, L([(12, 17), (8, 22), (6, 25)], 2), sym=True, hl=8)
    c.ln(0, [(6, 25), (3, 26)], sym=True)
    c.ln(0, [(6, 26), (4, 29)], sym=True)
    c.ln(0, [(7, 26), (7, 29)], sym=True)
    # twig horns
    c.shape(5, L([(12, 5), (9, 1)], 2), sym=True, hl=8)
    c.ln(0, [(10, 3), (6, 2)], sym=True)
    c.shape(13, E(4, 0, 6, 2), sym=True, hl=False, sh=False)
    # ears
    c.shape(8, P((10, 8), (3, 4), (9, 12)), sym=True, hl=11)
    # head
    c.shape(10, U(E(8, 3, 23, 15), P((11, 13), (20, 13), (16, 18), (15, 18))), hl=13, sh=6)
    # slanted eyes under hard brows
    c.ln(0, [(10, 6), (14, 9)], sym=True)
    c.px(15, (10, 8), (11, 8), (11, 9), (12, 9), (12, 10), (13, 10), (11, 10), sym=True)
    c.px(0, (12, 9), (10, 9), (11, 11), (12, 11), (13, 11), sym=True)
    # mean grin
    c.pat(10, 12, ["0          0", " 0000000000", " 0f0f0f0f00", "  00000000"])
    c.px(0, (15, 10), (16, 10))


BIGFISH = ["0...............",
           ".0..000000.....0",
           "..00fcfcfc000.0.",
           "..0fcfcfcfc9c000",
           "..00c9c9c9000.0.",
           ".0..000000.....0",
           "0..............."]
SMALLFISH = ["0.0000..0",
             ".0fcfc00.",
             "0.0000..0"]


@mon("silverfish", 32)
def silverfish(c):
    def stamp(rows, x, y, flip=False, vert=False, down=False):
        if flip:
            rows = [r[::-1] for r in rows]
        if vert:
            rows = ["".join(col) for col in zip(*rows)]
            if down:
                rows = rows[::-1]
        c.pat(x, y, rows)

    # a gnawed page
    c.shape(15, P((20, 24), (29, 23), (31, 26), (30, 31), (22, 31), (23, 29), (20, 28)), sh=11, hl=False)
    for x, y, n in ((23, 25, 5), (24, 27, 5), (25, 29, 4)):
        for i in range(n):
            c.on(6, [(x + i, y)])
    stamp(BIGFISH, 0, 1)
    stamp(BIGFISH, 15, 7, flip=True)
    stamp(BIGFISH, 1, 10, vert=True)
    stamp(BIGFISH, 9, 15)
    stamp(BIGFISH, 6, 24, flip=True)
    stamp(SMALLFISH, 20, 1)
    stamp(SMALLFISH, 11, 10, flip=True)
    stamp(SMALLFISH, 27, 15, vert=True)
    stamp(SMALLFISH, 22, 20, flip=True)
    stamp(SMALLFISH, 10, 28, vert=True, down=True)
    # far specks
    for x, y in ((17, 4), (30, 3), (9, 22), (16, 31), (1, 28)):
        c.px(0, (x, y), (x + 1, y))


@mon("quillboar_sow", 48)
def sow(c):
    boar(c, 1.5, sow=True)


@mon("vellum_bat", 32)
def vellum_bat(c):
    wing = P((14, 12), (9, 4), (1, 1), (0, 9), (1, 17), (4, 14), (7, 21), (10, 17), (13, 23), (15, 18))
    c.shape(13, wing, sym=True, hl=15, sh=9)
    # written lines on the parchment
    for y, x0, x1 in ((6, 3, 8), (8, 2, 9), (10, 2, 10), (12, 3, 11), (14, 6, 11), (16, 8, 11)):
        for x in range(x0, x1 + 1):
            if (x + y) % 4 != 0:
                c.on(6, [(x, y)], sym=True)
    # finger bones
    c.lnon(2, [(13, 11), (1, 2)], sym=True)
    c.lnon(2, [(12, 12), (4, 13)], sym=True)
    c.lnon(2, [(13, 13), (10, 16)], sym=True)
    c.px(0, (1, 0), (0, 1), sym=True)
    # feet
    c.ln(0, [(14, 24), (13, 28)], sym=True)
    c.ln(0, [(14, 26), (15, 28)], sym=True)
    # body
    c.shape(4, E(11, 11, 20, 25), hl=8, sh=2)
    c.on(8, [(14, 17), (16, 19), (15, 21), (17, 16), (14, 22)])
    # ears
    c.shape(4, P((11, 9), (9, 0), (15, 6)), sym=True, hl=8)
    c.on(12, [(11, 4), (11, 5), (12, 6), (11, 6)], sym=True)
    # head
    c.shape(4, E(10, 5, 21, 15), hl=8, sh=2)
    c.px(15, (12, 9), (13, 9), (12, 10), (13, 10), sym=True)
    c.px(0, (13, 10), (18, 10))
    c.px(0, (11, 8), (12, 8), (13, 8), sym=True)
    c.px(9, (15, 11), (16, 11))
    c.px(0, (15, 12), (16, 12), (13, 13), (14, 13), (17, 13), (18, 13))
    c.px(15, (14, 14), (17, 14), (14, 13), (17, 13))


@mon("bully", 32)
def bully(c):
    SK = 12
    # legs and boots
    c.shape(5, R(9, 23, 14, 29), sym=True, hl=8)
    c.shape(2, P((7, 28), (14, 28), (14, 30), (6, 30)), sym=True, hl=6)
    # cudgel (raised, viewer's left)
    c.shape(7, P((3, 12), (5, 13), (9, 3), (7, 0), (3, 0), (1, 3)), hl=10, sh=4)
    c.on(3, [(4, 3), (6, 5), (3, 6), (5, 8)])
    c.px(15, (3, 1))
    # raised arm
    c.shape(SK, L([(9, 15), (5, 13), (4, 11)], 4), sh=8)
    c.shape(9, L([(10, 15), (7, 14)], 4), hl=13, sh=6)
    # other arm, fist on hip
    c.shape(9, L([(22, 15), (26, 18), (25, 21)], 4), hl=13, sh=6)
    c.shape(SK, E(22, 20, 26, 24), sh=8)
    # barrel torso: shirt, vest, belt
    c.shape(9, P((8, 12), (23, 12), (25, 18), (24, 24), (7, 24), (6, 18)), hl=13, sh=6, t=2)
    c.shape(4, P((8, 12), (12, 12), (13, 23), (7, 23), (6, 18)), ol=None, hl=7, sh=False)
    c.shape(4, P((23, 12), (19, 12), (18, 23), (24, 23), (25, 18)), ol=None, hl=False, sh=2)
    c.ln(0, [(12, 12), (13, 23)])
    c.ln(0, [(19, 12), (18, 23)])
    c.px(0, (15, 15), (15, 18), (15, 21))
    c.shape(2, R(7, 22, 24, 23), hl=False, sh=False)
    c.px(13, (15, 22), (16, 22), (15, 23), (16, 23))
    # thick neck and head
    c.shape(SK, U(E(10, 3, 21, 13), R(10, 9, 21, 13)), sh=8, hl=14)
    # ears
    c.shape(SK, E(8, 7, 10, 10), sym=True, sh=8)
    # stubble jaw
    for x, y in ((11, 12), (13, 13), (15, 13), (17, 13), (19, 13), (20, 12), (12, 11), (19, 11), (11, 10), (20, 10)):
        c.on(8, [(x, y)])
    # brow, eyes, nose, scowl
    c.ln(0, [(11, 6), (14, 8)])
    c.ln(0, [(20, 6), (17, 8)])
    c.px(0, (13, 9), (18, 9))
    c.px(15, (12, 9), (19, 9))
    c.px(8, (15, 10), (16, 10), (16, 9))
    c.ln(0, [(13, 12), (18, 12)])
    c.px(0, (12, 13), (19, 13))
    c.px(15, (14, 11))
    # a bad hat: dented bowler, too small
    c.shape(3, U(P((11, 4), (11, 1), (14, 0), (16, 1), (18, 0), (20, 2), (20, 4))), hl=7, sh=1)
    c.shape(3, L([(8, 5), (23, 4)], 2), hl=7)
    c.on(11, [(12, 3), (13, 3), (14, 3), (15, 3), (16, 3), (17, 3), (18, 3), (19, 3)])


@mon("bandit", 32)
def bandit(c):
    SK = 12
    # legs
    c.shape(4, L([(13, 22), (10, 26), (10, 29)], 4), hl=7)
    c.shape(4, L([(18, 22), (21, 26), (21, 29)], 4), hl=7)
    c.shape(2, P((6, 30), (8, 28), (12, 28), (12, 30)), hl=6)
    c.shape(2, P((25, 30), (23, 28), (19, 28), (19, 30)), hl=6)
    # short sword (viewer's left), blade up
    c.shape(14, P((4, 17), (6, 16), (5, 5), (3, 2), (2, 6)), hl=15, sh=9)
    c.lnon(9, [(4, 6), (4, 15)])
    c.shape(3, L([(1, 17), (8, 16)], 2), hl=7)
    # sword arm
    c.shape(7, L([(11, 14), (7, 17)], 4), hl=10, sh=4)
    c.shape(SK, E(3, 17, 7, 21), sh=8)
    # other arm: loot bag
    c.shape(7, L([(20, 14), (25, 17), (25, 20)], 4), hl=10, sh=4)
    c.shape(10, U(E(22, 21, 29, 28), P((24, 21), (27, 21), (28, 18), (23, 18))), hl=13, sh=7)
    c.ln(0, [(24, 21), (27, 21)])
    c.px(0, (25, 24), (26, 25), (25, 26))
    # torso
    c.shape(7, P((10, 12), (21, 12), (22, 23), (9, 23)), hl=10, sh=4)
    c.ln(3, [(11, 13), (20, 21)])
    c.ln(3, [(11, 14), (19, 21)])
    c.shape(2, R(10, 21, 21, 22), hl=False, sh=False)
    c.px(13, (15, 21), (16, 21), (15, 22), (16, 22))
    # head
    c.shape(SK, E(10, 2, 21, 14), sh=8, hl=14)
    # kerchief mask
    c.shape(3, P((10, 9), (21, 9), (21, 12), (18, 15), (16, 17), (13, 15), (10, 12)), hl=6, sh=1)
    c.lnon(6, [(13, 12), (15, 14)])
    # head scarf with knot tails
    c.shape(3, P((10, 6), (11, 2), (15, 1), (20, 2), (21, 6), (16, 5)), hl=7, sh=1)
    c.shape(3, P((21, 5), (25, 4), (26, 7), (22, 7)), hl=7)
    c.shape(3, P((22, 7), (25, 9), (24, 11)), hl=7)
    # eyes
    c.px(15, (12, 7), (13, 7), (18, 7), (19, 7))
    c.px(0, (13, 7), (18, 7), (12, 6), (13, 6), (14, 7), (17, 7), (18, 6), (19, 6))


@mon("wolf", 32)
def wolf(c):
    F, H, S = 11, 14, 7
    # tail, bushy and low
    c.shape(F, P((25, 13), (30, 16), (31, 23), (28, 26), (27, 20), (24, 17)), hl=H, sh=S)
    # far legs
    c.shape(S, L([(15, 20), (16, 29)], 3), hl=F, sh=5)
    c.shape(S, L([(22, 19), (21, 24), (23, 29)], 3), hl=F, sh=5)
    # body
    c.shape(F, P((8, 9), (19, 10), (27, 11), (28, 17), (25, 20), (19, 19), (15, 22), (9, 22), (7, 16)), hl=H, sh=S, t=2)
    # script along the flank
    # (two written lines: dark words of uneven length, with ascenders and tails)
    for y, words in ((13, ((15, 17), (19, 22), (24, 25))), (16, ((16, 19), (21, 22), (24, 25)))):
        for x0, x1 in words:
            c.on(2, [(x, y) for x in range(x0, x1 + 1)])
    c.on(2, [(15, 12), (20, 12), (24, 12), (17, 14), (22, 14), (18, 15), (21, 15), (16, 17), (25, 17)])
    # near legs
    c.shape(F, L([(10, 20), (9, 25), (10, 29)], 3), hl=H, sh=S)
    c.shape(F, P((7, 29), (11, 28), (11, 30), (6, 30)), hl=H, sh=S)
    c.shape(F, L([(26, 17), (28, 22), (26, 26), (27, 29)], 3), hl=H, sh=S)
    c.shape(F, P((24, 29), (28, 28), (28, 30), (23, 30)), hl=H, sh=S)
    # ruff
    c.shape(F, P((6, 10), (13, 6), (15, 12), (14, 18), (11, 16), (9, 19), (8, 15), (5, 15)), hl=H, sh=S)
    # ears
    c.shape(F, P((6, 5), (6, 0), (10, 4)), hl=H, sh=S)
    c.shape(F, P((11, 4), (14, 0), (15, 6)), hl=H, sh=S)
    c.px(5, (7, 3), (13, 3))
    # head
    c.shape(F, U(E(4, 3, 15, 13), P((0, 10), (5, 7), (10, 12), (7, 16), (2, 16), (0, 13))), hl=H, sh=S)
    c.px(0, (0, 11), (1, 10), (1, 11))
    # snarl
    c.ln(0, [(2, 14), (9, 13)])
    c.px(15, (3, 15), (5, 15), (7, 14))
    c.px(0, (4, 15), (6, 15))
    # eyes
    c.px(0, (6, 7), (7, 8), (8, 8), (11, 7), (12, 8), (13, 8), (7, 7), (12, 7))
    c.px(15, (7, 9), (12, 9))
    c.px(0, (8, 9), (13, 9))


@mon("moth", 32)
def moth(c):
    # feathery antennae
    pts = [(13, 6), (12, 4), (10, 2), (8, 1), (6, 0), (4, 0), (2, 1), (1, 3)]
    c.ln(0, pts, sym=True)
    for x, y in pts[1:]:
        c.px(0, (x, y + 1), sym=True)
        if x % 2 == 0:
            c.px(0, (x, y + 2), (x, y + 3), sym=True)
    # wings
    lower = P((14, 16), (6, 17), (2, 22), (4, 27), (9, 26), (13, 21))
    c.shape(7, lower, sym=True, hl=10, sh=4)
    upper = P((14, 11), (9, 7), (2, 7), (0, 10), (1, 15), (5, 18), (14, 17))
    c.shape(10, upper, sym=True, hl=13, sh=6)
    # wing marks: eye spots and bands
    c.shape(14, E(4, 10, 8, 14), sym=True, ol=3, hl=False, sh=False)
    c.px(1, (6, 12), (6, 11), (5, 12), sym=True)
    c.lnon(5, [(10, 9), (11, 16)], sym=True)
    c.lnon(4, [(5, 20), (10, 19)], sym=True)
    c.on(13, [(5, 23), (7, 22), (6, 24), (8, 24)], sym=True)
    # glowing abdomen with shine marks
    c.shape(15, E(12, 15, 19, 29), hl=False, sh=12)
    c.lnon(11, [(13, 19), (18, 19)])
    c.lnon(11, [(13, 22), (18, 22)])
    c.lnon(11, [(14, 25), (17, 25)])
    for x, y in ((10, 24), (9, 25), (10, 28), (9, 29), (12, 30), (11, 31), (15, 31)):
        c.px(0, (x, y), sym=True)
    # thorax fluff and head
    c.shape(12, E(11, 9, 20, 17), hl=15, sh=8)
    c.on(8, [(13, 13), (15, 14), (17, 13), (14, 15), (18, 15), (16, 12)])
    c.shape(9, E(12, 5, 19, 11), hl=12, sh=6)
    c.shape(1, E(12, 6, 14, 9), sym=True, ol=None, hl=False, sh=False)
    c.px(15, (12, 6), (17, 6))
    c.px(0, (15, 10), (16, 10))


@mon("bandit_archer", 32)
def bandit_archer(c):
    SK = 12
    # quiver over the shoulder
    c.shape(6, P((21, 12), (24, 4), (27, 5), (25, 13)), hl=9, sh=3)
    c.ln(0, [(24, 4), (23, 0)])
    c.ln(0, [(26, 4), (26, 0)])
    c.ln(0, [(27, 5), (29, 1)])
    c.px(15, (22, 1), (25, 1), (28, 2), (24, 1), (27, 1), (30, 2))
    # legs
    c.shape(3, R(11, 24, 14, 29), hl=6)
    c.shape(3, R(17, 24, 20, 29), hl=6)
    c.shape(2, P((8, 30), (10, 28), (14, 28), (14, 30)), hl=6)
    c.shape(2, P((16, 30), (16, 28), (20, 28), (22, 30)), hl=6)
    # cloak
    c.shape(6, P((10, 11), (21, 11), (24, 20), (23, 26), (8, 26), (8, 19)), hl=9, sh=3, t=2)
    c.lnon(3, [(13, 15), (12, 25)])
    c.lnon(3, [(18, 15), (19, 25)])
    c.shape(2, R(11, 20, 20, 21), ol=None, hl=False, sh=False)
    # bow (viewer's left)
    bow = L([(7, 1), (4, 5), (3, 11), (3, 17), (4, 23), (7, 27)], 2)
    c.shape(8, bow, hl=11, sh=5)
    c.ln(0, [(7, 1), (15, 13)])
    c.ln(0, [(7, 27), (15, 13)])
    # arrow
    c.ln(0, [(1, 12), (16, 12)])
    c.ln(13, [(2, 13), (15, 13)])
    c.ln(0, [(1, 14), (16, 14)])
    c.pat(0, 11, ["  0", " 0f0", "0ff", " 0f0", "  0"])
    # bow arm and drawing arm
    c.shape(6, L([(10, 14), (6, 14)], 3), hl=9, sh=3)
    c.shape(SK, E(2, 12, 5, 15), sh=8)
    c.shape(6, L([(21, 13), (22, 17), (18, 15)], 3), hl=9, sh=3)
    c.shape(SK, E(15, 12, 18, 15), sh=8)
    # hood
    c.shape(6, P((9, 12), (10, 5), (14, 1), (18, 1), (21, 5), (22, 12), (16, 14)), hl=9, sh=3)
    c.shape(1, E(11, 4, 20, 12), ol=None, hl=False, sh=False)
    c.shape(SK, P((12, 8), (19, 8), (18, 12), (16, 13), (13, 12)), ol=None, hl=False, sh=8)
    c.px(15, (13, 7), (18, 7))
    c.px(15, (12, 7), (17, 7))
    c.px(0, (13, 7), (18, 7))
    c.ln(0, [(14, 11), (17, 11)])
