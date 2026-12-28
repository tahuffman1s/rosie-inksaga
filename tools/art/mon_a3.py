"""Monsters A, part 3: the Thornwood (squirrel .. bear)."""
from mon_a import mon, E, R, P, L, U


@mon("squirrel", 32)
def squirrel(c):
    F, H, S = 8, 11, 5
    # great bushy tail behind, curling over
    tail = U(E(17, 1, 30, 16), P((20, 12), (30, 10), (29, 24), (22, 28), (18, 24)))
    c.shape(6, tail, hl=9, sh=3, t=2)
    c.shape(11, U(E(20, 4, 27, 12), P((22, 10), (27, 10), (26, 22), (22, 24))), ol=None, hl=13, sh=False)
    c.on(6, [(22, 7), (24, 9), (23, 13), (25, 16), (23, 19), (25, 12)])
    # feet
    c.shape(F, E(5, 26, 13, 30), hl=H, sh=S)
    c.shape(F, E(15, 26, 23, 30), hl=H, sh=S)
    c.px(0, (7, 30), (9, 30), (18, 30), (20, 30))
    # body
    c.shape(F, E(6, 13, 22, 29), hl=H, sh=S, t=2)
    c.shape(13, E(10, 17, 18, 28), ol=None, hl=False, sh=False)
    # ears with tufts
    c.shape(F, P((7, 7), (6, 0), (11, 4)), hl=H, sh=S)
    c.shape(F, P((16, 4), (20, 0), (20, 7)), hl=H, sh=S)
    # head
    c.shape(F, U(E(5, 3, 22, 16), E(8, 10, 19, 18)), hl=H, sh=S, t=2)
    c.shape(13, E(9, 11, 18, 17), ol=None, hl=False, sh=False)
    # hollow white eyes
    c.shape(15, E(7, 6, 11, 10), ol=0, hl=False, sh=False)
    c.shape(15, E(16, 6, 20, 10), ol=0, hl=False, sh=False)
    c.px(12, (10, 10), (19, 10), (11, 9), (20, 9))
    # nose and buck teeth
    c.px(0, (13, 12), (14, 12), (13, 13), (14, 13), (12, 14), (15, 14), (13, 15), (14, 15))
    c.px(15, (13, 16), (14, 16), (13, 17), (14, 17))
    c.px(0, (13, 18), (14, 18), (12, 16), (12, 17), (15, 16), (15, 17))
    # paws holding an empty nut shell
    c.shape(5, E(11, 19, 17, 25), hl=8, sh=2)
    c.shape(0, E(13, 20, 16, 23), ol=None, hl=False, sh=False)
    c.shape(F, E(8, 20, 12, 23), hl=H, sh=S)
    c.shape(F, E(16, 20, 20, 23), hl=H, sh=S)


@mon("thornling", 32)
def thornling(c):
    # legs
    c.shape(5, L([(12, 24), (10, 28), (10, 30)], 2), hl=8)
    c.shape(5, L([(19, 24), (21, 28), (21, 30)], 2), hl=8)
    c.shape(5, P((6, 31), (10, 29), (11, 31)), hl=8)
    c.shape(5, P((25, 31), (21, 29), (20, 31)), hl=8)
    # thorns all around
    for (a, b, t) in (((8, 8), (11, 11), (3, 3)), ((15, 5), (18, 6), (17, 0)), ((23, 8), (21, 11), (28, 3)),
                      ((26, 14), (25, 18), (31, 15)), ((5, 14), (6, 18), (0, 16)), ((24, 21), (21, 24), (28, 26)),
                      ((7, 21), (10, 24), (3, 26)), ((11, 6), (13, 6), (10, 1)), ((26, 10), (26, 13), (30, 9)),
                      ((5, 10), (5, 13), (1, 9))):
        c.shape(11, P(a, b, t), hl=14, sh=7)
    # the briar ball
    c.shape(4, E(5, 5, 26, 26), hl=7, sh=2, t=2)
    # tangled canes
    for pts in ([(7, 12), (12, 8), (19, 8), (24, 13)], [(6, 17), (12, 21), (20, 22), (25, 17)],
                [(10, 7), (8, 15), (12, 24)], [(21, 7), (23, 15), (19, 24)], [(13, 6), (18, 14), (14, 25)]):
        c.lnon(9, pts)
    c.on(12, [(9, 10), (16, 7), (22, 10), (8, 18), (23, 19), (15, 23)])
    # dark hollow with eyes
    c.shape(1, E(9, 11, 22, 19), ol=None, hl=False, sh=False)
    c.pat(10, 13, ["ff", "fff", " ff"])
    c.pat(19, 13, [" ff", "fff", "ff"])
    c.px(0, (11, 14), (20, 14))
    c.pat(13, 17, ["f f f f"])
    # leaves and a bud
    c.shape(12, P((20, 3), (25, 1), (24, 6)), hl=14, sh=8)
    c.shape(14, E(4, 3, 8, 7), hl=15, sh=10)
    c.px(6, (6, 5), (5, 4))


@mon("wisp", 32)
def wisp(c):
    flame = P((16, 0), (19, 5), (18, 8), (22, 5), (24, 10), (27, 9), (26, 17), (23, 23), (19, 26), (12, 26),
              (8, 23), (5, 17), (4, 11), (7, 12), (8, 7), (11, 9), (12, 4))
    c.shape(11, flame, hl=13, sh=7, t=2)
    inner = P((16, 6), (18, 11), (21, 11), (22, 17), (20, 22), (17, 24), (13, 24), (10, 21), (9, 15), (11, 13),
              (13, 14), (14, 9))
    c.shape(15, inner, ol=None, hl=False, sh=False)
    # little face
    c.pat(12, 15, ["00", "00", "00"])
    c.pat(18, 15, ["00", "00", "00"])
    c.px(15, (12, 15), (18, 15))
    c.pat(13, 20, ["0    0", " 0000"])
    # sparks
    c.shape(13, P((2, 4), (3, 2), (4, 4), (3, 6)), hl=False, sh=False)
    c.shape(13, P((27, 2), (28, 0), (29, 2), (28, 4)), hl=False, sh=False)
    c.shape(13, P((28, 21), (29, 19), (30, 21), (29, 23)), hl=False, sh=False)
    # trailing tail and its shadow on the ground
    c.shape(11, P((13, 26), (18, 26), (16, 29)), hl=13, sh=7)
    for x in range(10, 22):
        if x % 2 == 0:
            c.px(0, (x, 31))
    for x in range(12, 20):
        c.px(0, (x, 30) if x % 2 else (x, 31))


@mon("briar_stag", 48)
def briar_stag(c):
    F, H, S = 8, 11, 5
    # thorn-bush antlers
    for pts in ([(21, 14), (16, 9), (10, 7), (5, 2)], [(16, 9), (15, 3)], [(10, 7), (9, 1)], [(10, 7), (3, 9)],
                [(13, 8), (6, 13)], [(18, 11), (20, 5)]):
        c.shape(5, L(pts, 2), sym=True, hl=8, sh=3)
    # thorns
    for a, b in (((13, 5), (12, 3)), ((7, 5), (5, 6)), ((16, 6), (18, 5)), ((6, 9), (5, 11)), ((9, 10), (9, 12)),
                 ((4, 3), (2, 2)), ((20, 8), (22, 7)), ((2, 9), (1, 7))):
        c.ln(0, [a, b], sym=True)
    # blossoms and leaves
    for x, y in ((3, 0), (13, 0), (0, 9), (7, 12), (19, 2)):
        c.shape(15, E(x, y, x + 3, y + 3), sym=True, hl=False, sh=12)
        c.px(5, (x + 1, y + 1), (x + 2, y + 2), sym=True)
    for x, y in ((8, 3), (15, 6)):
        c.shape(12, P((x, y), (x + 3, y - 2), (x + 3, y + 1)), sym=True, hl=14, sh=8)
    # hind quarters and far legs
    c.shape(S, E(15, 22, 32, 38), hl=F, sh=3)
    c.shape(S, R(15, 34, 17, 44), sym=True, hl=F, sh=3)
    # front legs
    c.shape(F, R(18, 33, 21, 44), sym=True, hl=H, sh=S)
    c.shape(1, R(18, 44, 21, 46), sym=True, hl=4, sh=False)
    c.shape(1, R(15, 44, 17, 45), sym=True, hl=4, sh=False)
    # chest
    c.shape(F, E(16, 21, 31, 38), hl=H, sh=S, t=2)
    c.shape(13, P((20, 24), (27, 24), (29, 30), (24, 37), (23, 37), (18, 30)), ol=None, hl=15, sh=False)
    c.on(9, [(22, 27), (25, 29), (23, 31), (21, 30), (26, 32), (24, 34)])
    # briars wound about the body
    c.lnon(3, [(17, 26), (22, 33), (30, 30)])
    c.px(0, (19, 28), (25, 33), (28, 30))
    # ears
    c.shape(F, P((20, 16), (12, 14), (14, 19), (20, 19)), sym=True, hl=H, sh=S)
    c.on(13, [(15, 16), (16, 17), (17, 17)], sym=True)
    # head: long face
    c.shape(F, U(E(18, 11, 29, 22), P((19, 17), (28, 17), (27, 28), (20, 28))), hl=H, sh=S, t=2)
    c.shape(12, E(20, 24, 27, 30), hl=14, sh=9)
    c.shape(1, P((22, 25), (25, 25), (24, 27), (23, 27)), ol=None, hl=False, sh=False)
    c.px(0, (23, 28), (24, 28), (22, 29), (25, 29))
    # eyes
    c.pat(19, 17, ["000", "0f0", "00"])
    c.pat(26, 17, ["000", "0f0", " 00"])
    c.lnon(H, [(23, 13), (23, 22)])
    c.lnon(H, [(24, 13), (24, 22)])


@mon("dryad", 32)
def dryad(c):
    B, BH, BS = 7, 10, 4
    # leafy hair mass
    hair = U(E(6, 0, 25, 13), E(4, 6, 12, 18), E(19, 6, 27, 18))
    c.shape(10, hair, hl=13, sh=6, t=2)
    for x, y in ((8, 3), (12, 1), (18, 2), (22, 4), (6, 9), (24, 10), (7, 14), (23, 15), (15, 3)):
        c.on(14, [(x, y), (x + 1, y)])
        c.on(5, [(x + 1, y + 1)])
    # root feet
    c.shape(B, P((13, 25), (12, 30), (7, 31), (14, 31), (15, 26)), hl=BH, sh=BS)
    c.shape(B, P((18, 25), (19, 30), (24, 31), (17, 31), (16, 26)), hl=BH, sh=BS)
    # branch arms with twig fingers
    c.shape(B, L([(11, 14), (6, 18), (4, 23)], 2), hl=BH, sh=BS)
    c.shape(B, L([(20, 14), (25, 17), (28, 13)], 2), hl=BH, sh=BS)
    for a, b in (((4, 23), (1, 25)), ((4, 24), (3, 28)), ((5, 24), (6, 27)), ((28, 13), (27, 9)), ((29, 12), (31, 9)),
                 ((29, 13), (31, 14))):
        c.ln(0, [a, b])
    c.shape(13, P((26, 9), (28, 6), (29, 9)), hl=15, sh=9)
    # bark body, a skirt of leaves
    c.shape(B, P((12, 12), (19, 12), (20, 17), (18, 20), (19, 26), (12, 26), (13, 20), (11, 17)), hl=BH, sh=BS)
    c.lnon(BS, [(14, 14), (14, 25)])
    c.lnon(BS, [(17, 15), (17, 25)])
    skirt = P((12, 19), (19, 19), (23, 26), (20, 25), (18, 28), (16, 25), (13, 28), (11, 25), (8, 26))
    c.shape(11, skirt, hl=14, sh=7)
    c.lnon(5, [(13, 21), (12, 25)])
    c.lnon(5, [(16, 21), (16, 24)])
    c.lnon(5, [(19, 21), (20, 24)])
    # face
    c.shape(13, U(E(11, 4, 20, 13), P((12, 10), (19, 10), (16, 15), (15, 15))), hl=15, sh=9)
    c.pat(12, 8, ["00", "0f"])
    c.pat(18, 8, ["00", "f0"])
    c.px(0, (11, 7), (20, 7))
    c.px(9, (15, 11))
    c.px(0, (14, 13), (15, 13), (16, 13), (17, 13))
    # fringe of leaves over the brow
    c.shape(10, P((10, 7), (11, 3), (16, 2), (20, 3), (21, 7), (18, 5), (16, 7), (14, 5)), hl=13, sh=6)
    # a thorn rose in her hair
    c.shape(15, E(19, 1, 23, 5), hl=False, sh=11)
    c.px(5, (21, 3), (20, 2))


@mon("jar_thing", 32)
def jar_thing(c):
    # spider legs
    for pts in ([(9, 13), (5, 6), (1, 11)], [(8, 17), (3, 15), (0, 23)], [(9, 22), (5, 22), (3, 30)]):
        c.shape(4, L(pts, 1), sym=True, hl=False, sh=False)
    c.px(0, (1, 12), (0, 24), (3, 31), sym=True)
    # the jar
    c.shape(13, U(E(7, 6, 24, 26), R(11, 23, 20, 27)), hl=15, sh=9, t=2)
    # clay neck and lid with a cord
    c.shape(7, R(11, 4, 20, 6), hl=10, sh=4)
    c.shape(7, P((12, 3), (14, 1), (17, 1), (19, 3)), hl=10, sh=4)
    c.ln(13, [(21, 7), (24, 10)])
    c.px(0, (25, 11), (24, 12))
    # the face pressed against the glass
    c.shape(9, E(10, 10, 21, 23), ol=None, hl=11, sh=7)
    c.shape(15, E(11, 13, 14, 16), ol=0, hl=False, sh=False)
    c.shape(15, E(17, 13, 20, 16), ol=0, hl=False, sh=False)
    c.px(0, (13, 15), (18, 15), (12, 15), (19, 15))
    c.pat(13, 18, ["000000", "0 f  0", "000000"])
    c.px(12, (15, 17), (16, 17))
    # palms flat on the glass
    c.pat(8, 17, ["b b", "bbb", "bb"])
    c.pat(21, 17, ["b b", "bbb", " bb"])
    # glare
    c.ln(15, [(9, 11), (12, 8)])
    c.px(15, (9, 13), (22, 21))
    c.ln(7, [(22, 12), (23, 18)])


@mon("root_serpent", 32)
def root_serpent(c):
    F, H, S = 8, 11, 4
    # coils on the ground
    c.shape(F, E(3, 21, 28, 30), hl=H, sh=S, t=2)
    c.shape(F, E(7, 17, 25, 26), hl=H, sh=S, t=2)
    c.shape(1, E(12, 20, 20, 23), ol=None, hl=False, sh=False)
    # tail tip
    c.shape(F, L([(26, 26), (30, 23), (31, 18)], 2), hl=H, sh=S)
    c.ln(0, [(31, 18), (29, 15)])
    # rearing neck
    neck = L([(15, 21), (20, 16), (19, 10), (13, 7)], 5)
    c.shape(F, neck, hl=H, sh=S)
    # head: a knotted root
    c.shape(F, U(E(5, 2, 17, 11), P((3, 8), (9, 5), (12, 12), (5, 13))), hl=H, sh=S, t=2)
    # the twist of the grain
    for a, b in (((16, 9), (20, 12)), ((17, 13), (21, 16)), ((15, 17), (19, 20)), ((6, 24), (10, 28)),
                 ((11, 25), (15, 29)), ((17, 25), (21, 29)), ((22, 23), (26, 27)), ((9, 19), (12, 23)),
                 ((20, 19), (23, 22))):
        c.lnon(S, [a, b])
    # knot eyes
    c.pat(8, 5, ["000", "0f0", "00"])
    c.pat(13, 4, ["000", "0f0", " 00"])
    # mouth and forked rootlet tongue
    c.ln(0, [(4, 11), (10, 10)])
    c.ln(0, [(4, 12), (1, 14)])
    c.ln(0, [(1, 14), (0, 12)])
    c.ln(0, [(1, 14), (0, 17)])
    c.px(15, (6, 12), (9, 11))
    # rootlets
    for a, b in (((12, 2), (11, 0)), ((15, 3), (17, 0)), ((17, 5), (20, 3)), ((22, 12), (25, 10)),
                 ((23, 15), (26, 16)), ((4, 24), (1, 22)), ((27, 28), (30, 30))):
        c.ln(0, [a, b])
    c.shape(13, P((18, 0), (21, 0), (20, 2)), hl=15, sh=9)


@mon("moss_troll", 48)
def moss_troll(c):
    SK, SH, SS = 7, 10, 4
    M, MH, MS = 11, 13, 8
    # short legs
    c.shape(SK, R(14, 34, 21, 43), hl=SH, sh=SS, t=2)
    c.shape(SK, R(26, 34, 33, 43), hl=SH, sh=SS, t=2)
    c.shape(SK, P((10, 46), (13, 41), (22, 41), (22, 46)), hl=SH, sh=SS)
    c.shape(SK, P((25, 46), (25, 41), (34, 41), (37, 46)), hl=SH, sh=SS)
    c.px(0, (13, 46), (16, 46), (19, 46), (28, 46), (31, 46), (34, 46))
    # hulking body
    c.shape(SK, U(E(7, 8, 40, 38), E(4, 12, 20, 28), E(27, 12, 43, 28)), hl=SH, sh=SS, t=2)
    # belly
    c.shape(9, E(15, 23, 32, 37), ol=None, hl=False, sh=6)
    c.px(0, (23, 32), (24, 33))
    # long arms, fists on the ground
    c.shape(SK, L([(8, 20), (5, 30), (6, 38)], 7), hl=SH, sh=SS)
    c.shape(SK, L([(39, 20), (42, 30), (41, 38)], 7), hl=SH, sh=SS)
    c.shape(SK, E(1, 36, 11, 45), hl=SH, sh=SS, t=2)
    c.shape(SK, E(36, 36, 46, 45), hl=SH, sh=SS, t=2)
    for x in (4, 7, 39, 42):
        c.ln(0, [(x, 41), (x, 44)])
    # mantle of moss over head and shoulders
    moss = P((4, 16), (6, 10), (12, 6), (17, 7), (20, 3), (27, 3), (30, 7), (35, 6), (41, 10), (43, 16), (41, 22),
             (38, 18), (35, 23), (32, 18), (30, 15), (17, 15), (15, 18), (12, 23), (9, 18), (6, 22))
    c.shape(M, moss, hl=MH, sh=MS, t=2)
    for i, (x, y) in enumerate(((8, 13), (11, 10), (14, 12), (18, 9), (22, 6), (26, 5), (29, 9), (33, 10), (36, 12),
                                (39, 14), (10, 16), (37, 17), (24, 8), (20, 12), (27, 12), (13, 18), (34, 16))):
        c.on(6 if i % 2 else 14, [(x, y), (x + 1, y)])
    # head, low between the shoulders
    c.shape(SK, E(16, 11, 31, 26), hl=SH, sh=SS, t=2)
    c.shape(M, P((15, 15), (18, 10), (24, 9), (29, 10), (32, 15), (28, 14), (24, 15), (20, 14)), hl=MH, sh=MS)
    # small eyes, big nose, tusks
    c.pat(18, 16, ["0000", " f0", "  0"])
    c.pat(26, 16, ["0000", " 0f", " 0"])
    c.shape(SH, E(21, 16, 26, 23), hl=13, sh=SS)
    c.px(0, (22, 22), (25, 22))
    c.ln(0, [(18, 24), (29, 24)])
    c.shape(15, P((19, 24), (20, 20), (21, 24)), hl=False, sh=11)
    c.shape(15, P((26, 24), (27, 20), (28, 24)), hl=False, sh=11)
    # mushrooms
    for x, y in ((7, 5), (35, 1), (40, 6)):
        c.shape(13, R(x + 2, y + 3, x + 3, y + 6), hl=False, sh=9)
        c.shape(15, P((x, y + 3), (x + 1, y + 1), (x + 4, y + 1), (x + 5, y + 3)), hl=False, sh=11)
        c.px(5, (x + 1, y + 2), (x + 3, y + 2))
    c.shape(13, R(13, 2, 14, 6), hl=False, sh=9)
    c.shape(15, P((10, 2), (12, 0), (15, 0), (17, 2)), hl=False, sh=11)
    c.px(5, (12, 1), (14, 1))
    # ferns hanging from the arms
    c.on(MH, [(5, 26), (6, 27), (4, 29), (42, 27), (43, 30), (41, 25)])
    c.on(M, [(5, 27), (6, 28), (42, 28), (41, 26)])


@mon("bear", 48)
def bear(c):
    F, H, S = 5, 8, 2
    # hind legs, planted wide
    c.shape(F, E(6, 34, 21, 47), hl=H, sh=S, t=2)
    c.shape(F, E(26, 34, 41, 47), hl=H, sh=S, t=2)
    # the great body: a mountain of shoulders over a heavy belly
    c.shape(F, U(E(4, 14, 43, 45), E(7, 8, 40, 32)), hl=H, sh=S, t=2)
    # shaggy edges
    for a, b, t in (((5, 24), (6, 29), (1, 29)), ((4, 31), (6, 36), (1, 36)),
                    ((42, 24), (41, 29), (46, 29)), ((43, 31), (41, 36), (46, 36))):
        c.shape(F, P(a, b, t), hl=H, sh=S)
    # rough fur on the chest and belly
    for x, y in ((16, 27), (22, 29), (28, 27), (19, 33), (26, 34), (14, 36), (32, 36), (23, 39)):
        c.on(S, [(x, y), (x + 1, y + 1), (x + 2, y)])
    for x, y in ((12, 22), (33, 21), (20, 24)):
        c.on(H, [(x, y), (x + 1, y + 1), (x + 2, y)])
    # claws on the feet
    for x in (8, 12, 16, 30, 34, 38):
        c.shape(15, P((x, 44), (x + 1, 44), (x, 46)), hl=False, sh=False)
    # arm hanging (viewer's left), long claws
    c.shape(F, L([(9, 20), (5, 30), (7, 36)], 9), hl=H, sh=S)
    for x in (3, 6, 9):
        c.shape(15, P((x, 40), (x + 1, 40), (x, 44)), hl=False, sh=False)
    # arm raised to scratch its head (viewer's right)
    c.shape(F, L([(39, 23), (44, 14), (37, 7)], 8), hl=H, sh=S)
    for x, y in ((31, 3), (33, 2), (35, 1)):
        c.shape(15, P((x, y + 2), (x + 1, y + 2), (x - 1, y - 1)), hl=False, sh=False)
    # small round ears
    c.shape(F, E(13, 1, 19, 7), hl=H, sh=S)
    c.shape(F, E(28, 1, 34, 7), hl=H, sh=S)
    c.px(2, (15, 4), (16, 4), (30, 4), (31, 4))
    # head: small against the bulk of him
    c.shape(F, E(14, 3, 33, 21), hl=H, sh=S, t=2)
    # long pale muzzle
    c.shape(11, E(18, 11, 29, 21), hl=13, sh=8)
    c.pat(21, 12, [" 0000", " 0d00", "  00"])
    c.ln(0, [(23, 16), (23, 16)])
    c.ln(0, [(24, 16), (24, 16)])
    # mouth hanging open, he has forgotten to close it
    c.pat(22, 17, ["0000", "0330", "0330", " 00"])
    # small vague eyes looking two ways, brows lifted
    c.pat(15, 7, [" 00", "00f0", "0ff0", " 00"])
    c.pat(29, 6, [" 00", "0ff0", "0f00", " 00"])
    c.ln(0, [(14, 5), (18, 4)])
    c.ln(0, [(29, 3), (33, 4)])
    # a thought that got away
    c.pat(1, 2, [" 000", "0   0", "   0", "  0", "  0", "", "  0"])


