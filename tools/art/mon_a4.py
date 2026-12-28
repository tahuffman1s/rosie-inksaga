"""Monsters A, part 4: deep Thornwood and the first mines (faded_warden .. kobold)."""
from mon_a import mon, E, R, P, L, U


@mon("faded_warden", 32)
def faded_warden(c):
    F, H, S = 5, 8, 3
    SK, SKH, SKS = 13, 15, 10
    # long bow (viewer's left), held upright, strung
    c.shape(5, L([(7, 1), (3, 6), (1, 15), (3, 25), (7, 30)], 2), hl=8, sh=3)
    c.ln(0, [(8, 2), (8, 29)])
    # legs
    c.shape(9, R(13, 23, 15, 28), hl=12, sh=6)
    c.shape(9, R(18, 23, 20, 28), hl=12, sh=6)
    c.shape(3, P((11, 30), (12, 27), (15, 27), (15, 30)), hl=6)
    c.shape(3, P((18, 30), (18, 27), (21, 27), (23, 30)), hl=6)
    # long white hair falling behind the shoulders
    c.shape(14, P((11, 4), (22, 4), (25, 18), (21, 14), (12, 14), (8, 18)), hl=15, sh=10)
    # quiver over the shoulder, pale fletchings
    c.shape(4, P((23, 14), (26, 8), (29, 9), (26, 15)), hl=7, sh=2)
    c.shape(9, P((27, 7), (28, 5), (29, 7)), hl=False, sh=False)
    # bare arms: a few strokes of the old script left, the rest rubbed to a grey smear
    c.shape(SK, L([(12, 14), (8, 17), (4, 15)], 4), hl=SKH, sh=SKS)
    c.shape(SK, L([(21, 14), (24, 18), (24, 23)], 4), hl=SKH, sh=SKS)
    c.on(2, [(11, 15), (10, 17), (22, 15), (24, 17)])
    c.on(9, [(9, 16), (8, 17), (7, 16), (6, 16), (23, 18), (24, 19), (23, 20), (24, 21)])
    c.on(11, [(5, 15), (24, 22)])
    # dark tunic, belted, a quiver strap across it
    c.shape(F, P((12, 12), (21, 12), (22, 20), (24, 26), (17, 24), (9, 26), (11, 20)), hl=H, sh=S, t=2)
    c.lnon(11, [(20, 13), (13, 19)])
    c.shape(1, R(12, 20, 21, 20), ol=None, hl=False, sh=False)
    c.px(13, (16, 20), (17, 20))
    # long pointed ears
    c.shape(SK, P((12, 6), (5, 2), (12, 10)), hl=SKH, sh=SKS)
    c.shape(SK, P((21, 6), (28, 2), (21, 10)), hl=SKH, sh=SKS)
    # narrow face, the features worn faint
    c.shape(SK, U(E(11, 2, 22, 11), P((12, 8), (21, 8), (17, 14), (16, 14))), hl=SKH, sh=SKS)
    c.on(7, [(13, 8), (14, 8), (19, 8), (20, 8)])
    c.on(10, [(14, 9), (19, 9), (16, 11), (17, 11)])
    # hair parted, a dark circlet
    c.shape(14, P((11, 6), (12, 2), (16, 0), (17, 0), (21, 2), (22, 6), (17, 3), (16, 3)), hl=15, sh=10)
    c.px(0, (16, 4), (17, 4))
    # drifting flecks
    for x, y in ((29, 14), (28, 27)):
        c.px(9, (x, y))
        c.px(0, (x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1))


@mon("briar_mother", 48)
def briar_mother(c):
    B, BH, BS = 7, 10, 4
    # crown of thorns
    for a, b, t in (((16, 8), (19, 7), (11, 0)), ((19, 6), (22, 5), (19, 0)), ((22, 5), (25, 5), (24, 0)),
                    ((25, 5), (28, 6), (29, 0)), ((28, 6), (31, 8), (36, 1)), ((14, 10), (16, 8), (7, 5)),
                    ((31, 8), (33, 10), (40, 5))):
        c.shape(12, P(a, b, t), hl=15, sh=8)
    # hair: hanging briars
    hair = P((15, 9), (32, 9), (36, 16), (37, 28), (34, 24), (33, 31), (30, 22), (17, 22), (14, 31), (13, 24),
             (10, 28), (11, 16))
    c.shape(4, hair, hl=7, sh=2, t=2)
    for a, b in (((13, 14), (12, 25)), ((34, 14), (35, 25)), ((15, 20), (14, 28)), ((32, 20), (33, 28))):
        c.lnon(9, [a, b])
    for x, y in ((11, 20), (36, 21), (13, 27), (34, 28)):
        c.px(0, (x, y))
    # root skirt spreading to the ground
    skirt = P((18, 28), (29, 28), (33, 36), (40, 42), (46, 46), (38, 46), (33, 44), (31, 46), (27, 44), (24, 46),
              (20, 44), (16, 46), (14, 44), (9, 46), (1, 46), (7, 42), (14, 36))
    c.shape(B, skirt, hl=BH, sh=BS, t=2)
    for a, b in (((20, 30), (16, 43)), ((23, 30), (22, 44)), ((26, 30), (28, 43)), ((29, 31), (34, 42)),
                 ((16, 36), (8, 44)), ((32, 37), (41, 45))):
        c.lnon(BS, [a, b])
    # great branch arms, clawed
    c.shape(B, L([(17, 22), (9, 20), (5, 12)], 4), hl=BH, sh=BS)
    c.shape(B, L([(30, 22), (38, 20), (42, 12)], 4), hl=BH, sh=BS)
    for a, b in (((4, 11), (1, 6)), ((5, 11), (5, 5)), ((6, 11), (9, 6)), ((3, 13), (0, 12)),
                 ((43, 11), (46, 6)), ((42, 11), (42, 5)), ((41, 11), (38, 6)), ((44, 13), (47, 12))):
        c.shape(B, L([a, b], 1), hl=False, sh=False)
    # thorns on the arms
    for a, b in (((9, 19), (8, 16)), ((12, 20), (12, 17)), ((7, 16), (10, 15)), ((38, 19), (39, 16)),
                 ((35, 20), (35, 17)), ((40, 16), (37, 15))):
        c.ln(0, [a, b])
    # torso of bark
    c.shape(B, P((17, 20), (30, 20), (31, 25), (28, 29), (29, 34), (18, 34), (19, 29), (16, 25)), hl=BH, sh=BS, t=2)
    c.lnon(BS, [(21, 23), (21, 33)])
    c.lnon(BS, [(26, 24), (26, 33)])
    c.shape(1, E(22, 26, 25, 30), ol=None, hl=False, sh=False)
    c.px(15, (23, 27))
    # roses
    for x, y in ((14, 32), (31, 33), (8, 22), (36, 23)):
        c.shape(15, E(x, y, x + 4, y + 4), hl=False, sh=11)
        c.px(5, (x + 2, y + 2), (x + 1, y + 1), (x + 3, y + 2))
    # face
    c.shape(13, U(E(17, 8, 30, 19), P((18, 15), (29, 15), (25, 22), (22, 22))), hl=15, sh=9, t=2)
    # stern glowing eyes
    c.pat(18, 12, ["00", "0000", " 0ff0", "  00"])
    c.pat(25, 12, ["   00", " 0000", "0ff0", " 00"])
    c.px(9, (23, 16), (24, 16), (23, 17))
    c.ln(0, [(21, 19), (26, 19)])
    c.px(0, (20, 20), (27, 20))
    c.px(9, (19, 17), (28, 17))
    # brow band of the crown
    c.shape(4, P((16, 11), (17, 7), (23, 5), (24, 5), (30, 7), (31, 11), (27, 9), (24, 10), (23, 10), (20, 9)),
            hl=7, sh=2)
    c.px(15, (23, 7), (24, 7))


@mon("memory_eater", 32)
def memory_eater(c):
    F, H, S = 6, 9, 3
    # hind leg
    c.shape(F, P((20, 31), (21, 25), (28, 25), (30, 31)), hl=H, sh=S)
    c.px(15, (21, 30), (24, 30), (27, 30))
    # hunched body, the back arched high
    c.shape(F, E(9, 9, 31, 29), hl=H, sh=S, t=2)
    c.on(S, [(22, 20), (23, 21), (24, 20), (26, 24), (27, 25), (18, 25), (19, 26)])
    # three stoppered jars of taken memories, strapped along the hump
    for x, y in ((10, 4), (17, 0), (24, 4)):
        c.shape(15, U(E(x, y + 3, x + 6, y + 10), R(x + 2, y + 2, x + 4, y + 3)), hl=False, sh=11)
        c.shape(4, R(x + 1, y, x + 5, y + 1), hl=7, sh=2)
        c.px(7, (x + 2, y + 6), (x + 4, y + 7), (x + 3, y + 8))
        c.px(0, (x + 3, y + 6))
    c.lnon(1, [(9, 16), (16, 14), (25, 14), (31, 17)])
    c.lnon(1, [(13, 12), (13, 15)])
    c.lnon(1, [(20, 11), (20, 14)])
    c.lnon(1, [(27, 12), (27, 15)])
    # front leg, long digging claws
    c.shape(F, L([(13, 21), (12, 27)], 4), hl=H, sh=S)
    for x in (10, 12, 14):
        c.shape(15, P((x, 28), (x + 1, 28), (x - 1, 31)), hl=False, sh=False)
    # low head and a long straight snout, tapering to a point
    c.shape(F, U(E(5, 12, 14, 21), P((6, 15), (10, 20), (1, 29), (0, 29), (0, 26))), hl=H, sh=S)
    c.px(0, (1, 27))
    c.lnon(S, [(5, 21), (7, 22)])
    c.lnon(S, [(3, 23), (5, 24)])
    # a small round ear, a small sad eye
    c.shape(F, E(12, 10, 15, 13), hl=H, sh=S)
    c.pat(8, 15, ["000", "0f0", " 0"])
    # a white thread of memory being drawn up into the snout
    c.px(15, (2, 30), (3, 31), (5, 30))
    c.px(0, (2, 31), (4, 31), (4, 30), (6, 30), (5, 31))


@mon("thorn_knight", 32)
def thorn_knight(c):
    F, H, S = 7, 10, 4
    T = 14                                   # the pale thorns

    def thorn(a, b, t):
        c.shape(T, P(a, b, t), hl=15, sh=10)
    # legs: rooted greaves, a thorn at each knee
    c.shape(F, R(11, 22, 14, 29), hl=H, sh=S)
    c.shape(F, R(17, 22, 20, 29), hl=H, sh=S)
    c.shape(F, P((7, 31), (10, 28), (14, 28), (15, 31)), hl=H, sh=S)
    c.shape(F, P((16, 31), (17, 28), (21, 28), (24, 31)), hl=H, sh=S)
    thorn((11, 24), (11, 26), (8, 22))
    thorn((20, 24), (20, 26), (23, 22))
    # thornwood lance (viewer's left): a straight bough bristling with thorns
    c.shape(F, P((3, 27), (5, 27), (5, 5), (4, 0), (3, 5)), hl=H, sh=S)
    for a, b, t in (((3, 9), (3, 7), (0, 5)), ((5, 12), (5, 10), (8, 8)), ((3, 16), (3, 14), (0, 12)),
                    ((5, 24), (5, 22), (8, 20))):
        thorn(a, b, t)
    # round shield: a slice of trunk, ringed, thorns round the rim (viewer's right)
    for a, b, t in (((28, 15), (30, 17), (31, 13)), ((29, 21), (29, 23), (31, 24)),
                    ((24, 25), (26, 25), (26, 28)), ((21, 13), (23, 13), (21, 10))):
        thorn(a, b, t)
    c.shape(11, E(19, 13, 30, 25), hl=13, sh=8, t=2)
    c.shape(11, E(22, 16, 27, 22), ol=5, hl=False, sh=False)
    c.px(5, (24, 19), (25, 19))
    # arm
    c.shape(F, L([(10, 13), (6, 16), (5, 19)], 4), hl=H, sh=S)
    c.shape(F, E(2, 18, 7, 22), hl=H, sh=S)
    # cuirass: bark with grain, a briar wound across it
    c.shape(F, P((9, 11), (22, 11), (21, 19), (19, 24), (12, 24), (10, 19)), hl=H, sh=S, t=2)
    c.lnon(S, [(13, 13), (14, 23)])
    c.lnon(S, [(17, 12), (17, 23)])
    c.lnon(1, [(11, 21), (20, 13)])
    c.on(T, [(12, 19), (15, 18), (16, 15), (19, 15)])
    # pauldrons bristling with thorns
    for a, b, t in (((5, 10), (7, 8), (2, 5)), ((8, 8), (11, 9), (9, 3)),
                    ((21, 9), (24, 8), (23, 3)), ((25, 8), (27, 10), (30, 5))):
        thorn(a, b, t)
    c.shape(F, E(5, 8, 12, 14), hl=H, sh=S)
    c.shape(F, E(19, 8, 26, 14), hl=H, sh=S)
    # helm with a slit of light
    c.shape(F, U(E(10, 1, 21, 9), R(10, 5, 21, 11)), hl=H, sh=S, t=2)
    c.shape(0, R(11, 6, 20, 7), ol=None, hl=False, sh=False)
    c.px(15, (12, 6), (13, 6), (13, 7), (18, 6), (19, 6), (18, 7))
    c.ln(0, [(15, 7), (15, 10)])
    c.ln(0, [(16, 7), (16, 10)])
    c.px(0, (12, 9), (13, 9), (18, 9), (19, 9))
    # a crown of thorns for a crest
    thorn((12, 2), (14, 1), (12, -3))
    thorn((15, 1), (16, 1), (16, -4))
    thorn((17, 1), (19, 2), (19, -3))


def jar(c, x, y, big=False):
    """A glowing memory jar hanging on a string from (x, y)."""
    h = 9 if big else 7
    w = 6 if big else 4
    c.ln(0, [(x, y), (x, y + 2)])
    c.shape(7, R(x - 2, y + 3, x + 2, y + 4), hl=10, sh=4)
    c.shape(15, U(E(x - w // 2 - 1, y + 5, x + w // 2 + 1, y + 5 + h), R(x - 1, y + 4, x + 1, y + 6)),
            hl=False, sh=11)
    # the light inside
    c.px(11, (x - 1, y + 8), (x + 1, y + 8), (x, y + 10))
    c.px(0, (x, y + 8), (x, y + 9))
    # shine marks
    c.px(0, (x - w // 2 - 3, y + 7), (x + w // 2 + 3, y + 7), (x, y + h + 7))


@mon("lacuna", 64)
def lacuna(c):
    SK, SKS = 13, 9
    # her shadow: a hole
    c.shape(0, E(12, 52, 62, 63), hl=False, sh=False)
    for x, y in ((20, 54), (24, 53), (30, 53), (36, 53), (42, 53), (48, 54), (53, 55)):
        c.px(5, (x, y), (x + 1, y), (x + 2, y))
    for x, y in ((30, 60), (38, 61), (46, 60), (52, 59), (24, 61), (42, 58), (34, 58)):
        c.px(4, (x, y))
    # crooked stick hung with jars (viewer's right)
    c.shape(6, L([(53, 58), (52, 34), (53, 14), (57, 7), (61, 9)], 2), hl=9, sh=3)
    c.shape(6, L([(53, 20), (48, 16)], 2), hl=9, sh=3)
    jar(c, 61, 10)
    jar(c, 47, 16)
    # skirt and apron
    c.shape(6, P((16, 36), (46, 36), (50, 50), (51, 58), (11, 58), (12, 50)), hl=9, sh=3, t=2)
    for a, b in (((18, 42), (15, 57)), ((45, 42), (48, 57)), ((22, 40), (20, 57)), ((42, 40), (44, 57))):
        c.lnon(3, [a, b])
    c.shape(13, P((23, 36), (39, 36), (41, 55), (21, 55)), hl=15, sh=10, t=2)
    c.shape(8, R(26, 44, 31, 49), ol=5, hl=False, sh=False)
    c.px(5, (27, 43), (29, 43), (31, 43), (27, 50), (29, 50), (31, 50), (25, 45), (25, 47), (32, 45), (32, 47))
    for x in range(22, 41, 3):
        c.px(10, (x, 55), (x, 54))
    # boots
    c.shape(2, P((19, 61), (20, 57), (28, 57), (29, 61)), hl=6)
    c.shape(2, P((34, 61), (35, 57), (43, 57), (45, 61)), hl=6)
    # stout body under the shawl
    shawl = P((20, 24), (44, 24), (52, 34), (56, 42), (50, 41), (47, 45), (42, 41), (38, 45), (32, 42), (26, 45),
              (22, 41), (17, 45), (14, 41), (7, 42), (12, 34))
    c.shape(9, shawl, hl=12, sh=5, t=2)
    # shawl pattern and fringe
    for x, y in ((16, 34), (22, 32), (28, 34), (34, 32), (40, 34), (46, 32), (19, 38), (25, 38), (31, 38),
                 (37, 38), (43, 38), (49, 37), (13, 38), (25, 28), (31, 28), (37, 28), (43, 28)):
        c.on(4, [(x, y), (x + 1, y + 1), (x - 1, y + 1), (x, y + 2)])
    for x in (9, 15, 20, 24, 29, 35, 40, 45, 49, 53):
        c.px(0, (x, 46 if x % 2 else 47))
    # jars hanging from the shawl
    jar(c, 10, 42, big=True)
    jar(c, 18, 45)
    jar(c, 46, 45)
    # arm (viewer's right) on the stick
    c.shape(9, L([(46, 30), (51, 33)], 6), hl=12, sh=5)
    c.shape(SK, E(49, 30, 56, 36), sh=SKS, hl=15)
    c.px(0, (51, 32), (53, 32), (55, 33))
    # arm (viewer's left) holding up an open jar
    c.shape(9, L([(18, 30), (11, 28), (9, 23)], 6), hl=12, sh=5)
    c.shape(15, U(E(3, 10, 13, 22), R(5, 8, 11, 11)), hl=False, sh=11, t=2)
    c.shape(7, R(4, 7, 12, 8), hl=10, sh=4)
    c.px(11, (6, 15), (10, 15), (8, 18), (7, 13))
    c.px(0, (8, 15), (8, 16), (7, 16), (9, 16))
    for x, y in ((1, 5), (3, 3), (8, 2), (13, 3), (15, 5), (0, 12), (16, 12)):
        c.px(0, (x, y))
    c.shape(SK, E(5, 19, 13, 25), sh=SKS, hl=15)
    c.px(0, (7, 21), (9, 21), (11, 21))
    # head: a kind round face
    c.shape(SK, E(21, 7, 43, 27), hl=15, sh=SKS, t=2)
    # wild grey hair with twigs
    hair = P((20, 16), (19, 9), (24, 4), (31, 2), (38, 3), (43, 7), (45, 15), (42, 12), (38, 8), (32, 7), (26, 9),
             (23, 12))
    c.shape(11, hair, hl=14, sh=7, t=2)
    c.shape(11, E(27, 0, 36, 5), hl=14, sh=7)
    c.ln(0, [(34, 2), (40, 0)])
    c.ln(0, [(37, 1), (38, 3)])
    c.shape(11, P((19, 13), (17, 20), (21, 18)), hl=14, sh=7)
    c.shape(11, P((45, 13), (47, 20), (43, 18)), hl=14, sh=7)
    # smiling eyes, shut
    c.pat(25, 14, [" 0000", "0    0"])
    c.pat(34, 14, [" 0000", "0    0"])
    c.ln(0, [(24, 11), (29, 10)])
    c.ln(0, [(35, 10), (40, 11)])
    # round cheeks, nose, wide smile
    c.shape(11, E(23, 17, 27, 20), ol=None, hl=False, sh=False)
    c.shape(11, E(37, 17, 41, 20), ol=None, hl=False, sh=False)
    c.shape(SK, E(30, 15, 34, 20), ol=None, hl=15, sh=SKS)
    c.px(0, (31, 20), (33, 20))
    c.pat(26, 20, ["0           0", "00         00", " 000000000000", "  0f0f0f0f0", "   0000000"])
    c.px(0, (25, 19), (39, 19))
    c.px(SKS, (30, 26), (33, 26))


@mon("hollow_king", 64)
def hollow_king(c):
    F, H, S, O = 11, 14, 7, 1
    # bare branch arms
    for pts, w in (([(16, 26), (8, 20), (5, 10)], 4), ([(8, 20), (2, 18)], 2), ([(6, 13), (1, 8)], 2),
                   ([(5, 10), (7, 3)], 2), ([(10, 22), (12, 14)], 2)):
        c.shape(F, L(pts, w), sym=True, hl=H, sh=S, ol=O)
    for a, b in (((1, 8), (0, 4)), ((2, 18), (0, 21)), ((7, 3), (5, 0)), ((7, 3), (10, 1)), ((12, 14), (14, 11)),
                 ((2, 9), (0, 10))):
        c.ln(O, [a, b], sym=True)
    # roots
    for pts in ([(18, 50), (10, 56), (2, 60)], [(20, 54), (15, 60), (10, 62)], [(24, 56), (24, 62)]):
        c.shape(F, L(pts, 4), sym=True, hl=H, sh=S, ol=O)
    # the trunk
    trunk = P((17, 14), (46, 14), (47, 30), (49, 44), (54, 58), (9, 58), (14, 44), (16, 30))
    c.shape(F, trunk, hl=H, sh=S, ol=O, t=3)
    # the crown: the splintered top of the trunk, ringed
    crown = P((16, 16), (14, 4), (19, 9), (22, 1), (26, 8), (29, 0), (32, 7), (35, 0), (38, 8), (42, 1), (45, 9),
              (49, 4), (47, 16))
    c.shape(F, crown, hl=H, sh=S, ol=O, t=2)
    c.shape(8, R(16, 13, 47, 16), hl=12, sh=5, ol=O)
    for x in (20, 26, 31, 37, 43):
        c.shape(15, P((x, 13), (x + 1, 12), (x + 2, 13), (x + 2, 15), (x + 1, 16), (x, 15)), hl=False, sh=False, ol=O)
    # bark ridges
    for a, b in (((19, 18), (17, 44)), ((22, 38), (18, 56)), ((44, 18), (46, 44)), ((41, 38), (45, 56)),
                 ((27, 44), (26, 57)), ((36, 44), (37, 57)), ((31, 46), (32, 57)), ((14, 50), (12, 57)),
                 ((49, 50), (51, 57)), ((24, 17), (24, 21)), ((39, 17), (39, 21))):
        c.lnon(S, [a, b])
    # hollow eyes
    c.shape(1, P((20, 24), (25, 21), (29, 23), (28, 29), (23, 30)), ol=None, hl=False, sh=False)
    c.shape(1, P((43, 24), (38, 21), (34, 23), (35, 29), (40, 30)), ol=None, hl=False, sh=False)
    c.shape(15, E(24, 24, 26, 27), ol=None, hl=False, sh=False)
    c.shape(15, E(37, 24, 39, 27), ol=None, hl=False, sh=False)
    c.px(1, (25, 26), (38, 26))
    # brows of bark
    c.shape(S, P((18, 22), (25, 18), (30, 21), (25, 20)), hl=F, sh=4, ol=O)
    c.shape(S, P((45, 22), (38, 18), (33, 21), (38, 20)), hl=F, sh=4, ol=O)
    # nose ridge
    c.shape(F, P((30, 24), (33, 24), (35, 34), (28, 34)), hl=H, sh=S, ol=None)
    c.px(O, (29, 34), (30, 35), (33, 35), (34, 34))
    # the hollow mouth, moaning
    mouth = P((24, 38), (28, 36), (35, 36), (39, 38), (40, 46), (36, 52), (27, 52), (23, 46))
    c.shape(1, mouth, ol=None, hl=False, sh=False)
    c.shape(4, P((27, 44), (36, 44), (35, 50), (28, 50)), ol=None, hl=False, sh=False)
    for x in (26, 30, 34, 37):
        c.shape(F, P((x, 37), (x + 2, 37), (x + 1, 40)), ol=None, hl=False, sh=False)
    for x in (28, 33):
        c.shape(F, P((x, 51), (x + 2, 51), (x + 1, 48)), ol=None, hl=False, sh=False)
    # beard of hanging moss
    for x, y, n in ((21, 47, 5), (42, 47, 5), (24, 52, 4), (39, 52, 4)):
        c.ln(S, [(x, y), (x, y + n)])
    # a ghost: the foot of the tree thins away
    for y in range(54, 64):
        for x in range(64):
            if c.g[y][x] is not None and (x + y) % 2 == 0 and y >= 58:
                c.g[y][x] = None
            elif c.g[y][x] is not None and (x + 2 * y) % 4 == 0:
                c.g[y][x] = None
    # last leaves falling
    for x, y in ((6, 30), (56, 36), (10, 42), (59, 24), (52, 46)):
        c.shape(13, P((x, y), (x + 2, y - 1), (x + 3, y + 1), (x + 1, y + 2)), hl=False, sh=False, ol=O)


@mon("slag_crab", 32)
def slag_crab(c):
    F, H, S = 3, 7, 1
    # legs
    for pts in ([(7, 22), (3, 23), (1, 29)], [(9, 25), (6, 27), (5, 31)], [(12, 26), (10, 29), (10, 31)]):
        c.shape(7, L(pts, 2), sym=True, hl=10, sh=4)
    # big claws at the sides
    c.shape(7, L([(7, 18), (4, 16)], 3), sym=True, hl=10, sh=4)
    c.shape(7, U(E(0, 6, 8, 15), P((1, 8), (1, 2), (5, 6))), sym=True, hl=10, sh=4, t=2)
    c.shape(7, P((5, 7), (8, 3), (9, 9)), sym=True, hl=10, sh=4)
    c.ln(0, [(4, 6), (6, 11)], sym=True)
    # eye stalks above the shell
    c.shape(7, R(12, 6, 13, 11), sym=True, hl=False, sh=False)
    c.shape(15, E(11, 2, 14, 6), sym=True, hl=False, sh=False)
    c.px(0, (13, 4), (13, 5), (12, 5))
    c.px(0, (18, 4), (18, 5), (19, 5))
    # slag shell
    c.shape(F, U(E(5, 9, 26, 25), R(7, 19, 24, 25)), hl=H, sh=S, t=2)
    c.on(H, [(9, 12), (11, 11), (21, 13), (22, 16)])
    # glowing cracks
    for pts in ([(15, 10), (14, 13), (17, 15), (15, 18)], [(14, 13), (10, 14), (8, 17)], [(17, 15), (21, 14), (24, 17)],
                [(21, 14), (22, 11)], [(10, 14), (9, 12)], [(15, 18), (12, 19)], [(19, 18), (21, 19)]):
        c.lnon(15, pts)
    # mouth under the rim of the shell
    c.shape(9, P((10, 21), (21, 21), (19, 27), (12, 27)), hl=12, sh=6)
    c.pat(13, 23, ["000000", "0f00f0", " 0000"])
    # embers
    c.px(15, (28, 19), (3, 19))
    c.px(0, (27, 19), (29, 19), (28, 18), (28, 20), (2, 19), (4, 19), (3, 18), (3, 20))


@mon("kobold", 32)
def kobold(c):
    F, H, S = 8, 11, 5
    # tail
    c.shape(F, L([(20, 25), (26, 27), (30, 24), (30, 20)], 2), hl=H, sh=S)
    # pick over the shoulder (viewer's right)
    c.shape(6, L([(22, 22), (26, 4)], 2), hl=9, sh=3)
    c.shape(12, P((19, 4), (25, 2), (31, 5), (31, 8), (26, 5), (20, 6)), hl=15, sh=8)
    # legs and clawed feet
    c.shape(F, R(11, 24, 13, 28), hl=H, sh=S)
    c.shape(F, R(18, 24, 20, 28), hl=H, sh=S)
    c.shape(F, P((7, 31), (10, 28), (14, 28), (14, 31)), hl=H, sh=S)
    c.shape(F, P((17, 31), (17, 28), (21, 28), (24, 31)), hl=H, sh=S)
    c.px(0, (9, 31), (11, 31), (20, 31), (22, 31))
    # body in a leather apron
    c.shape(F, E(9, 15, 22, 26), hl=H, sh=S)
    c.shape(4, P((12, 17), (19, 17), (20, 26), (11, 26)), hl=7, sh=2)
    c.px(13, (15, 19), (16, 19))
    # arms
    c.shape(F, L([(10, 18), (6, 21), (6, 24)], 3), hl=H, sh=S)
    c.px(0, (5, 26), (7, 26))
    c.shape(F, L([(21, 18), (23, 20)], 3), hl=H, sh=S)
    # big ears
    c.shape(F, P((9, 9), (1, 6), (5, 13), (9, 13)), hl=H, sh=S)
    c.shape(F, P((22, 9), (30, 8), (27, 13), (22, 13)), hl=H, sh=S)
    c.on(13, [(4, 8), (5, 9), (6, 10), (26, 10), (27, 10)])
    # head with a snout
    c.shape(F, U(E(7, 5, 24, 17), E(10, 12, 21, 20)), hl=H, sh=S, t=2)
    # scales
    c.on(S, [(10, 8), (13, 7), (18, 7), (21, 8), (9, 11), (22, 11), (15, 6)])
    # big eyes
    c.shape(15, E(9, 9, 13, 13), ol=0, hl=False, sh=False)
    c.shape(15, E(18, 9, 22, 13), ol=0, hl=False, sh=False)
    c.px(0, (12, 11), (12, 12), (11, 12), (19, 11), (19, 12), (20, 12))
    # nostrils and a toothy mouth
    c.px(0, (14, 14), (17, 14))
    c.pat(11, 16, ["0        0", " 00000000", "  f0f0f0"])
    c.px(0, (13, 19), (15, 19), (17, 19))
    # candle on its head, lit
    c.shape(5, P((11, 7), (13, 5), (18, 5), (20, 7)), hl=8, sh=3)
    c.shape(13, R(15, 3, 16, 5), hl=False, sh=False)
    c.shape(15, P((15, 2), (16, 0), (17, 2)), hl=False, sh=False)
    c.px(0, (13, 1), (19, 1), (12, 3), (20, 3))
