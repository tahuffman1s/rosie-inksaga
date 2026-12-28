"""Monsters A, part 2: the barrows and the Faded (bookwyrm_larva .. barrow_king)."""
from mon_a import mon, E, R, P, L, U


@mon("bookwyrm_larva", 32)
def larva(c):
    F, H, S = 12, 15, 8
    # grub segments, back to front
    c.shape(F, E(22, 19, 30, 29), hl=H, sh=S)
    c.shape(F, E(17, 15, 28, 30), hl=H, sh=S, t=2)
    c.shape(F, E(11, 15, 23, 30), hl=H, sh=S, t=2)
    c.shape(F, E(6, 16, 17, 30), hl=H, sh=S, t=2)
    for x in (9, 13, 17, 21, 25):
        c.px(0, (x, 30), (x + 1, 30))
        c.px(0, (x, 31))
    c.on(6, [(14, 20), (20, 19), (25, 21), (15, 23), (21, 23), (26, 24)])
    # tail spike
    c.shape(7, P((29, 21), (31, 16), (30, 24)), hl=10)
    # horns
    c.shape(14, P((7, 6), (4, 0), (10, 4)), sh=10)
    c.shape(14, P((13, 4), (17, 0), (16, 6)), sh=10)
    # back frill
    c.shape(6, P((15, 8), (20, 6), (19, 11), (22, 11), (20, 15), (16, 14)), hl=9)
    # dragon head
    c.shape(7, U(E(4, 3, 17, 15), P((2, 10), (14, 10), (13, 17), (4, 17))), hl=10, sh=4, t=2)
    c.on(4, [(10, 5), (12, 6), (14, 8), (8, 4)])
    # eyes: slit pupils, heavy brows
    c.px(15, (5, 8), (6, 8), (7, 8), (6, 9), (11, 8), (12, 8), (13, 8), (12, 9))
    c.px(0, (6, 8), (12, 8), (4, 7), (5, 7), (6, 7), (7, 8), (11, 7), (12, 7), (13, 7), (14, 7), (10, 8))
    c.px(0, (6, 12), (10, 12))
    # the book in its jaws
    c.shape(4, P((0, 17), (13, 15), (14, 24), (1, 26)), hl=7, sh=2)
    c.shape(15, P((2, 18), (12, 17), (12, 23), (3, 24)), ol=None, hl=False, sh=11)
    c.ln(6, [(4, 20), (10, 19)])
    c.ln(6, [(4, 22), (9, 21)])
    c.px(0, (7, 17), (7, 18), (7, 23), (7, 24))
    # upper jaw and fangs over the book
    c.shape(7, P((2, 13), (14, 13), (13, 16), (3, 16)), hl=10, sh=4)
    c.px(15, (4, 17), (4, 18), (7, 17), (10, 17), (10, 18), (12, 17))
    c.px(0, (5, 14), (10, 14))
    # crumbs of paper
    c.px(15, (1, 28), (4, 29), (16, 26))
    c.px(0, (0, 28), (2, 28), (1, 27), (1, 29), (3, 29), (5, 29), (4, 28), (4, 30))


@mon("scarecrow", 32)
def scarecrow(c):
    # pole behind
    c.shape(5, R(15, 10, 16, 30), hl=False, sh=False)
    # legs, mid-stride
    c.shape(6, L([(13, 22), (11, 27), (12, 30)], 3), hl=9, sh=3)
    c.shape(6, L([(18, 22), (20, 26), (22, 29)], 3), hl=9, sh=3)
    for x, y in ((10, 31), (12, 31), (13, 30), (21, 31), (23, 31), (24, 30), (9, 30)):
        c.px(0, (x, y))
    c.px(14, (11, 31), (22, 31))
    # arms on the cross-bar
    c.shape(9, P((11, 12), (3, 11), (2, 16), (11, 17)), hl=12, sh=6)
    c.shape(9, P((20, 12), (28, 11), (29, 16), (20, 17)), hl=12, sh=6)
    # straw hands
    for dy in (11, 13, 15, 17):
        c.ln(0, [(3, 14), (0, dy)], sym=True)
    c.px(14, (1, 13), (2, 14), (1, 15), sym=True)
    # coat
    c.shape(9, P((11, 11), (20, 11), (22, 23), (17, 22), (15, 24), (12, 22), (9, 23)), hl=12, sh=6, t=2)
    c.shape(4, R(13, 15, 15, 17), ol=None, hl=6, sh=False)
    c.px(0, (17, 14), (17, 17), (17, 20))
    c.shape(3, R(11, 19, 20, 19), ol=None, hl=False, sh=False)
    # straw at the neck
    for x in (11, 13, 15, 17, 19):
        c.px(14, (x, 11), (x + 1, 12))
        c.px(0, (x + 1, 11))
    # sack head
    c.shape(13, E(10, 2, 21, 13), hl=15, sh=9)
    # button eyes
    c.shape(1, E(11, 6, 14, 9), ol=None, hl=False, sh=False)
    c.shape(1, E(17, 6, 20, 9), ol=None, hl=False, sh=False)
    c.px(15, (12, 7), (13, 8), (18, 7), (19, 8))
    # stitched mouth
    c.ln(0, [(12, 11), (19, 11)])
    c.px(0, (12, 10), (14, 10), (16, 10), (18, 10), (13, 12), (15, 12), (17, 12), (19, 12))
    # floppy hat
    c.shape(4, P((12, 3), (14, 0), (18, 0), (22, 2), (24, 0), (21, 4)), hl=7, sh=2)
    c.shape(4, L([(7, 3), (24, 3)], 2), hl=7, sh=2)
    c.px(11, (14, 2), (15, 2), (16, 2), (17, 2), (18, 2))


@mon("letter", 32)
def letter(c):
    # bent corners, flapping like wings
    c.shape(13, P((3, 9), (0, 2), (6, 7)), hl=15, sh=9)
    c.shape(13, P((28, 7), (31, 0), (25, 6)), hl=15, sh=9)
    # envelope, a little askew
    c.shape(15, P((2, 8), (29, 6), (30, 25), (3, 27)), sh=11, hl=False, t=2)
    c.ln(0, [(3, 27), (12, 19)])
    c.ln(0, [(30, 25), (20, 18)])
    # flap
    c.shape(13, P((2, 8), (29, 6), (16, 19)), sh=10, hl=15)
    # furious eyes on the flap
    c.pat(8, 10, ["ffff", "ff00", " f00"])
    c.pat(20, 9, ["ffff", "00ff", "00f"])
    c.ln(0, [(6, 8), (13, 11)], w=2)
    c.ln(0, [(25, 7), (19, 10)], w=2)
    c.px(0, (7, 10), (7, 11), (8, 12), (9, 13), (10, 13), (24, 9), (24, 10), (23, 11), (22, 12), (21, 12))
    # wax seal mouth, biting
    c.shape(4, U(E(11, 15, 21, 25), E(9, 18, 12, 21), E(20, 20, 23, 23), E(14, 24, 17, 27)), hl=8, sh=2)
    c.shape(0, P((12, 19), (20, 19), (19, 23), (13, 23)), ol=None, hl=False, sh=False)
    c.pat(12, 19, ["f f f f f", "", "", "  f f f"])
    c.pat(13, 20, ["f f f f"])
    # address lines
    c.ln(7, [(22, 22), (27, 22)])
    c.ln(7, [(23, 24), (27, 24)])
    # flutter marks
    c.px(0, (1, 20), (0, 23), (31, 15), (31, 18), (8, 30), (13, 31), (24, 29), (27, 30))


@mon("wight", 32)
def wight(c):
    B, BS = 14, 10
    # rotted cloak
    cloak = P((9, 12), (22, 12), (26, 20), (27, 30), (24, 28), (22, 31), (19, 28), (16, 31), (13, 28),
              (10, 31), (8, 28), (4, 30), (5, 20))
    c.shape(4, cloak, hl=7, sh=2, t=2)
    c.lnon(2, [(11, 16), (9, 27)])
    c.lnon(2, [(21, 17), (23, 27)])
    c.px(None, (7, 24), (24, 23), (25, 24))
    c.px(0, (7, 23), (6, 24), (8, 24), (7, 25))
    # ribcage in the open cloak
    c.shape(1, P((13, 14), (18, 14), (19, 24), (12, 24)), ol=None, hl=False, sh=False)
    for y in (15, 17, 19, 21):
        c.ln(B, [(13, y), (18, y)])
    c.ln(BS, [(15, 14), (15, 23)])
    c.ln(BS, [(16, 14), (16, 23)])
    # barrow-blade (viewer's left), bony hand
    c.shape(11, P((3, 21), (5, 21), (5, 6), (4, 3), (3, 6)), hl=14, sh=7)
    c.on(5, [(4, 9), (3, 13), (4, 17), (5, 11)])
    c.shape(6, L([(1, 21), (7, 21)], 2), hl=9)
    c.shape(4, L([(10, 14), (6, 19), (5, 22)], 3), hl=7, sh=2)
    c.shape(B, E(3, 22, 6, 25), sh=BS)
    # reaching claw (viewer's right)
    c.shape(4, L([(21, 14), (25, 15), (27, 12)], 3), hl=7, sh=2)
    c.shape(B, E(26, 8, 29, 11), sh=BS)
    c.ln(0, [(26, 8), (25, 5)])
    c.ln(0, [(28, 8), (28, 4)])
    c.ln(0, [(29, 9), (31, 6)])
    c.px(B, (26, 7), (27, 6), (28, 6), (30, 8))
    # skull
    c.shape(B, U(E(9, 3, 22, 12), R(12, 10, 19, 14)), sh=BS, hl=15, t=2)
    c.shape(0, E(11, 6, 14, 10), sym=True, ol=None, hl=False, sh=False)
    c.px(15, (13, 8), (18, 8))
    c.px(0, (15, 10), (16, 10), (15, 11), (16, 11))
    c.ln(0, [(12, 13), (19, 13)])
    c.px(0, (13, 14), (15, 14), (17, 14), (13, 12), (15, 12), (17, 12), (19, 12))
    # crown
    c.shape(11, P((9, 5), (9, 0), (12, 3), (14, 0), (16, 3), (18, 0), (20, 3), (22, 0), (22, 5)), hl=14, sh=7)
    c.px(0, (12, 5), (15, 5), (19, 5))
    c.px(15, (15, 4), (16, 4))


@mon("ghost_knight", 32)
def ghost_knight(c):
    F, H, S, O = 13, 15, 10, 3
    # fading lower body: wisps
    c.shape(F, P((10, 22), (21, 22), (22, 26), (19, 30), (17, 27), (15, 31), (13, 27), (11, 30), (9, 26)),
            hl=H, sh=S, ol=O)
    # sword (viewer's left) held upright
    c.shape(F, P((4, 18), (6, 18), (6, 4), (5, 1), (4, 4)), hl=H, sh=S, ol=O)
    c.shape(S, L([(2, 18), (8, 18)], 2), hl=F, ol=O)
    c.shape(S, R(4, 20, 5, 23), hl=False, sh=False, ol=O)
    # arms
    c.shape(F, L([(10, 13), (6, 16), (5, 20)], 4), hl=H, sh=S, ol=O)
    c.shape(F, L([(21, 13), (25, 16)], 4), hl=H, sh=S, ol=O)
    # shield (viewer's right)
    c.shape(F, P((20, 14), (29, 14), (29, 21), (25, 27), (20, 21)), hl=H, sh=S, ol=O, t=2)
    c.ln(S, [(24, 15), (24, 25)])
    c.ln(S, [(21, 18), (28, 18)])
    # cuirass
    c.shape(F, P((9, 11), (22, 11), (21, 23), (10, 23)), hl=H, sh=S, ol=O, t=2)
    # pauldrons
    c.shape(F, E(6, 9, 12, 14), hl=H, sh=S, ol=O)
    c.shape(F, E(19, 9, 25, 14), hl=H, sh=S, ol=O)
    # faint text across the plate
    for y, xs in ((14, (11, 12, 13, 15, 16, 18, 19)), (16, (11, 13, 14, 15, 17, 18)), (18, (12, 13, 15, 16, 17, 19)),
                  (20, (12, 14, 15, 17, 18))):
        for x in xs:
            c.on(7, [(x, y)])
    # helm
    c.shape(F, U(E(10, 1, 21, 9), R(10, 5, 21, 11)), hl=H, sh=S, ol=O, t=2)
    c.shape(1, R(11, 5, 20, 6), ol=None, hl=False, sh=False)
    c.px(15, (13, 5), (13, 6), (18, 5), (18, 6))
    c.ln(O, [(15, 2), (15, 4)])
    c.ln(O, [(16, 7), (16, 10)])
    c.px(O, (13, 9), (14, 9), (18, 9), (19, 9))
    # plume
    c.shape(S, P((15, 1), (17, 0), (22, 1), (24, 5), (21, 3)), hl=F, ol=O)
    # see-through gaps: holes where the world shows
    c.px(None, (12, 25), (19, 26), (16, 28), (14, 12), (27, 23), (10, 28), (21, 28))
    for x, y in ((8, 29), (23, 30), (16, 31)):
        c.px(O, (x, y))


@mon("faded_soldier", 32)
def faded_soldier(c):
    F, H, S = 8, 11, 5
    # legs
    c.shape(6, R(10, 23, 13, 29), hl=9, sh=3)
    c.shape(6, R(17, 23, 20, 29), hl=9, sh=3)
    c.shape(3, P((8, 31), (9, 28), (13, 28), (14, 31)), hl=6)
    c.shape(3, P((16, 31), (17, 28), (21, 28), (22, 31)), hl=6)
    # sword hanging loose from the hand (viewer's right), its point trailing on the ground
    c.shape(14, P((24, 23), (26, 22), (31, 30), (30, 31)), hl=15, sh=10)
    c.shape(4, L([(22, 25), (27, 21)], 2), hl=7)
    # arms hanging
    c.shape(F, L([(8, 16), (6, 20), (6, 23)], 3), hl=H, sh=S)
    c.shape(13, E(4, 23, 8, 26), sh=10)
    c.shape(F, L([(23, 16), (25, 19), (25, 21)], 3), hl=H, sh=S)
    c.shape(13, E(23, 20, 27, 23), sh=10)
    # mail coat
    c.shape(F, P((9, 14), (22, 14), (23, 25), (8, 25)), hl=H, sh=S, t=2)
    for y in (17, 19, 21):
        c.on(S, [(9, y), (22, y)])
    # dark tabard; the device on it is a pale rubbed-out patch
    c.shape(4, P((11, 14), (20, 14), (21, 26), (16, 28), (10, 26)), hl=6, sh=2)
    c.shape(12, E(13, 17, 18, 22), ol=None, hl=False, sh=False)
    c.on(9, [(14, 19), (16, 21), (17, 18), (15, 20)])
    c.shape(1, R(10, 23, 21, 23), ol=None, hl=False, sh=False)
    # pauldrons
    c.shape(10, E(5, 13, 11, 18), hl=13, sh=6)
    c.shape(10, E(20, 13, 26, 18), hl=13, sh=6)
    # head: no face at all, only the smear where it was dragged away
    c.shape(14, E(10, 4, 21, 15), hl=15, sh=11)
    c.ln(11, [(13, 10), (19, 10)])
    c.ln(11, [(15, 12), (20, 12)])
    c.px(9, (14, 10), (18, 12))
    c.px(11, (23, 10), (24, 10), (26, 10), (23, 12), (25, 12), (28, 11))
    # kettle helm
    c.shape(6, E(11, 0, 20, 8), hl=10, sh=3)
    c.shape(6, L([(8, 6), (23, 6)], 2), hl=10, sh=3)
    # fading: bits of him drifting off
    c.px(9, (3, 12), (3, 29))
    c.px(0, (2, 12), (4, 12), (3, 11), (3, 13), (2, 29), (4, 29), (3, 28), (3, 30))


def robe(c, F, H, S, hem=30):
    c.shape(F, P((10, 11), (21, 11), (24, 20), (26, hem), (5, hem), (7, 20)), hl=H, sh=S, t=2)
    c.lnon(S, [(12, 17), (10, hem - 1)])
    c.lnon(S, [(19, 17), (21, hem - 1)])
    c.lnon(S, [(15, 22), (15, hem - 1)])


@mon("redactor", 32)
def redactor(c):
    F, H, S = 5, 8, 2
    robe(c, F, H, S)
    # rope belt
    c.shape(12, R(9, 20, 22, 21), ol=None, hl=False, sh=9)
    c.ln(12, [(13, 21), (12, 26)])
    # pumice knife raised (viewer's left)
    c.shape(13, P((2, 13), (1, 5), (3, 2), (6, 5), (6, 13)), hl=15, sh=9)
    c.on(7, [(3, 5), (4, 8), (2, 9), (5, 7), (4, 11), (3, 7)])
    c.shape(F, L([(10, 13), (6, 15), (4, 15)], 4), hl=H, sh=S)
    c.shape(13, E(2, 13, 6, 17), sh=9)
    # other sleeve: hand hidden, held out
    c.shape(F, P((20, 12), (27, 17), (27, 22), (23, 22), (20, 18)), hl=H, sh=S)
    c.shape(1, E(24, 19, 26, 21), ol=None, hl=False, sh=False)
    # hood
    c.shape(F, P((8, 12), (9, 5), (13, 1), (18, 1), (22, 5), (23, 12), (16, 15)), hl=H, sh=S, t=2)
    c.shape(1, E(10, 3, 21, 13), ol=None, hl=False, sh=False)
    # the blank white mask
    c.shape(15, E(11, 4, 20, 13), ol=None, hl=False, sh=12)
    c.px(12, (15, 12), (16, 12))


@mon("censor", 32)
def censor(c):
    F, H, S = 14, 15, 10
    robe(c, F, H, S)
    # dark stole
    c.shape(3, P((12, 11), (14, 11), (14, 27), (12, 27)), hl=6, sh=1)
    c.shape(3, P((17, 11), (19, 11), (19, 27), (17, 27)), hl=6, sh=1)
    c.px(14, (13, 25), (18, 25), (13, 22), (18, 22))
    # long black brush (viewer's right), dripping
    c.shape(8, R(26, 8, 27, 30), hl=11, sh=5)
    c.shape(1, P((24, 9), (29, 9), (29, 4), (27, 0), (26, 0), (24, 4)), hl=5, sh=False)
    c.shape(11, R(24, 9, 29, 10), hl=14, sh=7)
    c.px(0, (30, 3), (30, 4), (30, 7), (23, 6))
    # sleeves
    c.shape(F, P((20, 12), (25, 15), (27, 18), (24, 21), (20, 18)), hl=H, sh=S)
    c.shape(12, E(25, 16, 28, 19), sh=8)
    c.shape(F, P((11, 12), (6, 16), (5, 22), (9, 22), (11, 18)), hl=H, sh=S)
    c.shape(1, E(6, 20, 8, 21), ol=None, hl=False, sh=False)
    # dark cowl, blank mask
    c.shape(3, P((9, 13), (9, 6), (22, 6), (22, 13), (16, 16)), hl=6, sh=1)
    c.shape(15, E(11, 5, 20, 14), ol=0, hl=False, sh=12)
    # tall mitre with a struck-out line
    c.shape(F, P((10, 6), (12, 1), (15, 0), (16, 0), (19, 1), (21, 6)), hl=H, sh=S)
    c.shape(3, R(10, 5, 21, 6), hl=False, sh=False, ol=None)
    c.ln(3, [(13, 3), (18, 3)])


@mon("faded_captain", 48)
def faded_captain(c):
    F, H, S = 9, 12, 6
    # banner with no device (viewer's left), torn
    c.shape(14, P((9, 3), (26, 2), (24, 6), (27, 9), (23, 12), (25, 15), (20, 15), (17, 17), (14, 15), (9, 16)),
            hl=15, sh=10, t=2)
    c.px(None, (15, 8), (16, 8), (16, 9))
    c.px(0, (14, 8), (15, 7), (16, 7), (17, 8), (17, 9), (16, 10), (15, 9))
    c.lnon(10, [(12, 5), (11, 14)])
    c.lnon(10, [(19, 4), (18, 13)])
    c.shape(6, R(7, 1, 8, 46), hl=9, sh=4)
    c.shape(12, P((6, 3), (7, 0), (8, 0), (9, 3)), hl=15)
    # tattered cloak behind
    cloak = P((18, 20), (38, 20), (42, 30), (44, 43), (40, 40), (38, 45), (35, 41), (20, 41), (17, 45), (15, 40),
              (11, 43), (13, 30))
    c.shape(4, cloak, hl=7, sh=2, t=2)
    c.px(None, (14, 36), (15, 36), (41, 35), (42, 36))
    c.px(0, (13, 36), (16, 36), (14, 35), (15, 35), (14, 37), (15, 37), (40, 35), (41, 34), (42, 35), (41, 36),
         (42, 37), (43, 36))
    # legs and boots
    c.shape(7, R(21, 33, 26, 43), hl=10, sh=4)
    c.shape(7, R(30, 33, 35, 43), hl=10, sh=4)
    c.shape(3, P((18, 46), (20, 41), (26, 41), (27, 46)), hl=6, sh=1)
    c.shape(3, P((29, 46), (30, 41), (36, 41), (38, 46)), hl=6, sh=1)
    # sword arm (viewer's right), blade hanging to the ground
    c.shape(13, P((41, 31), (44, 31), (46, 43), (46, 47), (43, 43)), hl=15, sh=9)
    c.lnon(9, [(43, 32), (45, 43)])
    c.shape(5, L([(38, 31), (46, 30)], 2), hl=8)
    c.shape(F, L([(36, 22), (40, 26), (41, 29)], 5), hl=H, sh=S)
    c.shape(13, E(39, 27, 43, 31), sh=10)
    # arm to the banner pole
    c.shape(F, L([(20, 22), (13, 25), (9, 24)], 5), hl=H, sh=S)
    c.shape(13, E(5, 22, 10, 27), sh=10)
    c.px(0, (6, 24), (7, 24), (8, 24), (9, 24))
    # breastplate
    c.shape(11, P((19, 19), (37, 19), (36, 30), (33, 34), (23, 34), (20, 30)), hl=14, sh=7, t=2)
    c.lnon(7, [(28, 20), (28, 33)])
    c.lnon(7, [(22, 26), (34, 26)])
    # the crest is rubbed out
    c.on(13, [(25, 22), (26, 23), (30, 22), (31, 23), (27, 24), (29, 24), (26, 21)])
    c.shape(3, R(21, 33, 35, 34), hl=False, sh=False)
    c.px(13, (27, 33), (28, 33), (29, 33), (27, 34), (28, 34), (29, 34))
    # pauldrons
    c.shape(F, E(15, 17, 23, 23), hl=H, sh=S)
    c.shape(F, E(33, 17, 41, 23), hl=H, sh=S)
    # head: smudged face
    c.shape(13, E(21, 6, 35, 20), hl=14, sh=10, t=2)
    for x, y in ((24, 12), (25, 12), (26, 13), (27, 13), (30, 12), (31, 13), (32, 13), (33, 13), (26, 17), (27, 17),
                 (28, 18), (29, 17), (30, 17), (31, 18), (28, 15)):
        c.on(10, [(x, y)])
    for x, y in ((23, 13), (28, 12), (34, 14), (32, 18)):
        c.on(11, [(x, y)])
    # officer's helm with a ragged plume
    c.shape(7, U(E(21, 4, 35, 13), R(21, 9, 35, 10)), hl=10, sh=4, t=2)
    c.shape(7, P((27, 10), (29, 10), (29, 15), (28, 16), (27, 15)), hl=10, sh=4)
    c.shape(3, P((26, 5), (27, 1), (31, 0), (36, 2), (39, 7), (35, 5), (36, 9), (32, 5), (30, 6)), hl=6, sh=1)
    # drifting flecks
    for x, y in ((3, 34), (45, 14), (41, 5)):
        c.px(9, (x, y))
        c.px(0, (x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1))


@mon("dele", 48)
def dele(c):
    W, K = 14, 2
    # the great quill: shaft (viewer's right) and a vane like a scythe blade
    c.shape(13, L([(41, 45), (36, 26), (32, 7)], 2), hl=15, sh=9)
    vane = P((33, 6), (27, 1), (16, 0), (7, 3), (1, 10), (0, 16), (5, 9), (12, 6), (20, 5), (27, 6), (31, 9))
    c.shape(15, vane, hl=False, sh=11, t=2)
    for x0, y0, x1, y1 in ((26, 2), ) and ():
        pass
    for (x0, y0, x1, y1) in ((28, 6, 25, 2), (24, 6, 20, 1), (20, 5, 15, 1), (15, 5, 10, 3), (10, 6, 6, 5),
                             (6, 8, 3, 8)):
        c.lnon(8, [(x0, y0), (x1, y1)])
    c.px(0, (1, 15), (0, 17))
    # nib and an ink drop
    c.shape(3, P((40, 43), (43, 43), (43, 47), (41, 46)), hl=6)
    c.px(0, (44, 46))
    # legs: one black, one white, wide stance
    c.shape(K, L([(20, 34), (14, 39), (14, 43)], 5), hl=6, sh=1)
    c.shape(W, L([(27, 34), (33, 39), (33, 43)], 5), hl=15, sh=10)
    # curled shoes with bells
    c.shape(W, P((16, 46), (16, 42), (11, 42), (6, 44), (5, 41), (3, 43), (5, 46)), hl=15, sh=10)
    c.shape(K, P((31, 46), (31, 42), (36, 42), (39, 44), (40, 41), (42, 43), (40, 46)), hl=6, sh=1)
    # motley body: split down the middle
    body = P((16, 22), (31, 22), (29, 36), (18, 36))
    c.shape(W, body, hl=15, sh=10, t=2)
    c.shape(K, P((24, 22), (31, 22), (29, 36), (24, 36)), ol=None, hl=False, sh=1)
    for x, y in ((20, 26), (20, 31)):
        c.pat(x - 1, y - 2, [" 0", "000", "000", " 0"])
    for x, y in ((27, 26), (27, 31)):
        c.pat(x - 1, y - 2, [" f", "fff", "fff", " f"])
    c.shape(K, R(18, 35, 23, 36), ol=None, hl=False, sh=False)
    c.shape(W, R(24, 35, 29, 36), ol=None, hl=False, sh=False)
    # arms
    c.shape(K, L([(17, 24), (10, 28), (8, 23)], 4), hl=6, sh=1)
    c.shape(15, E(5, 18, 10, 23), sh=11)
    c.ln(0, [(6, 18), (4, 15)])
    c.ln(0, [(8, 18), (8, 14)])
    c.ln(0, [(10, 19), (12, 16)])
    c.px(15, (5, 17), (8, 16), (8, 17), (10, 18))
    c.shape(W, L([(30, 24), (35, 27), (37, 29)], 4), hl=15, sh=10)
    c.shape(K, E(34, 27, 39, 32), hl=6)
    # ruff
    c.shape(15, P((15, 21), (18, 19), (20, 22), (22, 19), (24, 23), (26, 19), (28, 22), (30, 19), (33, 21),
                  (30, 24), (27, 23), (24, 25), (21, 23), (18, 24)), sh=10, hl=False)
    # cap: two drooping horns with bells
    c.shape(K, P((17, 14), (16, 10), (10, 9), (5, 13), (9, 12), (12, 14), (15, 18)), hl=6, sh=1)
    c.shape(W, P((30, 14), (31, 10), (37, 10), (41, 15), (38, 13), (35, 14), (32, 18)), hl=15, sh=10)
    c.shape(13, E(3, 12, 6, 15), sh=9)
    c.shape(13, E(40, 14, 43, 17), sh=9)
    # grinning mask
    c.shape(15, U(E(16, 9, 31, 21), P((18, 18), (29, 18), (25, 23), (22, 23))), hl=False, sh=11, t=2)
    # two-coloured cap band with a peak
    c.shape(K, P((16, 13), (17, 9), (23, 7), (24, 7), (24, 12), (20, 10)), hl=6, sh=1)
    c.shape(W, P((31, 13), (30, 9), (24, 7), (24, 12), (27, 10)), hl=15, sh=10)
    # laughing eyes, a black tear
    c.pat(18, 13, [" 000", "00000", "0   0"])
    c.pat(25, 13, [" 000", "00000", "0   0"])
    c.pat(27, 16, ["0", "0"])
    # the grin
    c.pat(18, 17, ["0          0", "000000000000", " 0f0f0f0f00", "  0f0f0f00", "   00000"])


@mon("barrow_king", 64)
def barrow_king(c):
    B, BS = 14, 10
    # throne back: a carved barrow-slab
    c.shape(6, P((12, 8), (15, 4), (48, 4), (51, 8), (53, 46), (10, 46)), hl=9, sh=3, t=2)
    c.shape(6, E(9, 2, 16, 9), sym=True, hl=9, sh=3)
    c.shape(1, E(11, 4, 14, 7), sym=True, ol=None, hl=False, sh=False)
    c.px(15, (12, 5), sym=True)
    for y in (12, 18, 24, 30):
        c.pat(14, y, ["3   3", " 3 3", "  3", " 3 3", "3   3"], sym=True)
    c.lnon(3, [(20, 9), (20, 40)], sym=True)
    # the hoard of grave-goods
    mound = U(E(1, 47, 26, 66), E(18, 50, 45, 68), E(37, 47, 62, 66), R(2, 56, 61, 63))
    c.shape(8, mound, hl=11, sh=5, t=2)
    # coins
    for x, y in ((6, 52), (10, 56), (15, 51), (4, 58), (13, 60), (20, 57), (25, 60), (30, 57), (36, 60), (42, 56),
                 (47, 52), (52, 57), (57, 53), (56, 60), (48, 60), (33, 61), (18, 61), (8, 61), (40, 61), (59, 58)):
        c.shape(15, E(x, y, x + 2, y + 1), hl=False, sh=11)
    # urn (left)
    c.shape(10, U(E(2, 40, 12, 52), R(5, 37, 9, 41)), hl=13, sh=6, t=2)
    c.shape(10, R(4, 36, 10, 37), hl=13, sh=6)
    c.lnon(4, [(3, 44), (11, 44)])
    c.on(4, [(4, 46), (6, 47), (8, 46), (10, 47)])
    # round shield (right)
    c.shape(9, E(49, 38, 62, 51), hl=12, sh=5, t=2)
    c.shape(13, E(54, 43, 57, 46), hl=15, sh=9)
    c.lnon(5, [(51, 41), (60, 49)])
    # skulls in the heap
    for x, y in ((16, 53), (44, 54)):
        c.shape(B, U(E(x, y, x + 6, y + 5), R(x + 1, y + 4, x + 5, y + 7)), sh=BS)
        c.px(0, (x + 1, y + 2), (x + 2, y + 2), (x + 4, y + 2), (x + 5, y + 2), (x + 1, y + 3), (x + 2, y + 3),
             (x + 4, y + 3), (x + 5, y + 3), (x + 3, y + 5), (x + 2, y + 7), (x + 4, y + 7))
    # goblet
    c.shape(13, P((27, 52), (33, 52), (31, 56), (31, 59), (33, 60), (27, 60), (29, 59), (29, 56)), hl=15, sh=9)
    # robe: lap and skirts
    c.shape(4, P((19, 24), (44, 24), (47, 44), (44, 56), (19, 56), (16, 44)), hl=7, sh=2, t=2)
    c.lnon(2, [(31, 44), (31, 55)])
    c.lnon(2, [(25, 46), (23, 55)])
    c.lnon(2, [(38, 46), (40, 55)])
    # greaved shins and feet
    c.shape(10, R(21, 43, 27, 55), sym=True, hl=13, sh=6, t=2)
    c.shape(10, E(20, 39, 28, 46), sym=True, hl=13, sh=6)
    c.shape(10, P((18, 59), (20, 54), (28, 54), (29, 59)), sym=True, hl=13, sh=6)
    c.lnon(6, [(22, 49), (26, 49)], sym=True)
    # ribcage
    c.shape(1, P((26, 24), (37, 24), (38, 40), (25, 40)), ol=None, hl=False, sh=False)
    for y in (26, 29, 32, 35):
        c.shape(B, R(26, y, 37, y + 1), ol=None, hl=False, sh=BS)
    c.shape(BS, R(31, 24, 32, 39), ol=None, hl=False, sh=False)
    c.px(1, (26, 35), (37, 35), (26, 36), (37, 36))
    # belt with a great buckle
    c.shape(2, R(20, 40, 43, 42), hl=5, sh=False)
    c.shape(13, R(29, 39, 34, 43), hl=15, sh=9)
    c.px(0, (31, 41), (32, 41))
    # great sword (viewer's right), point down into the hoard
    c.shape(12, P((48, 14), (50, 11), (52, 14), (52, 50), (50, 54), (48, 50)), hl=15, sh=8)
    c.lnon(8, [(50, 14), (50, 50)])
    c.on(5, [(49, 22), (51, 30), (49, 38), (51, 44)])
    c.shape(7, R(45, 13, 55, 14), hl=10, sh=4)
    c.shape(7, R(49, 6, 51, 11), hl=10, sh=4)
    c.shape(11, E(48, 3, 52, 7), hl=14, sh=7)
    # arms
    c.shape(4, L([(21, 27), (16, 34), (15, 41)], 6), hl=7, sh=2)
    c.shape(4, L([(42, 27), (47, 31), (49, 24)], 6), hl=7, sh=2)
    # bony hands: one on the armrest, one on the sword
    c.shape(B, E(11, 40, 18, 45), sh=BS)
    c.px(0, (13, 43), (15, 43), (17, 43), (13, 44), (15, 44), (17, 44))
    c.shape(B, E(46, 17, 53, 23), sh=BS)
    c.px(0, (48, 19), (48, 20), (50, 19), (50, 20), (52, 20))
    # armrest ends
    c.shape(6, R(9, 45, 19, 48), hl=9, sh=3)
    # pauldrons
    c.shape(9, E(14, 20, 26, 29), sym=True, hl=12, sh=5, t=2)
    c.px(0, (17, 20), (16, 18), (17, 19), sym=True)
    c.px(12, (17, 19), sym=True)
    # beard of grave-moss
    c.shape(11, P((26, 21), (37, 21), (36, 27), (34, 25), (33, 30), (31, 27), (30, 31), (29, 26), (27, 28)),
            hl=13, sh=8)
    # skull
    c.shape(B, U(E(23, 6, 40, 20), R(26, 16, 37, 23)), hl=15, sh=BS, t=2)
    c.shape(0, E(25, 11, 30, 17), sym=True, ol=None, hl=False, sh=False)
    c.px(15, (27, 14), (28, 14), (28, 13), (27, 15), sym=True)
    c.px(15, (28, 12), sym=True)
    c.pat(30, 16, [" 00", "0000", "0  0"])
    c.ln(0, [(26, 20), (37, 20)])
    for x in (27, 29, 31, 33, 35):
        c.px(0, (x, 19), (x, 21), (x, 22))
    c.px(0, (24, 18), (25, 19), (39, 18), (38, 19))
    c.lnon(BS, [(31, 7), (33, 10)])
    # crown
    crown = P((23, 10), (22, 2), (26, 6), (28, 0), (31, 5), (32, 0), (33, 5), (36, 0), (38, 6), (41, 2), (40, 10))
    c.shape(11, crown, hl=14, sh=7, t=2)
    c.shape(3, R(23, 9, 40, 10), ol=None, hl=False, sh=False)
    c.px(15, (27, 8), (31, 8), (32, 8), (36, 8))
    c.px(0, (27, 7), (31, 7), (32, 7), (36, 7))
