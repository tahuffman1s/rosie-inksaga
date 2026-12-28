"""Monsters C, part 1: the Lamplit Mire and Asterane's ghosts."""
from mon_c_kit import *


@sprite("mon.bog_mother", 48)
def bog_mother(s):
    s.put(E(23.5, 43.5, 22, 3), "8", "c", "5")                       # marsh water
    for a in (-1, 1):                                               # open weed arms
        c = 23.5
        s.put(L([(c + a * 15, 30), (c + a * 20, 24), (c + a * 20, 15)], 6, 3, sm=2), "5", "8", "2")
        for d in (-2, 0, 2):
            s.put(L([(c + a * 20 + d, 14), (c + a * 20 + d * 1.6, 9 - abs(d) // 2 * -1)], 1.5), "5")
    body = (E(23.5, 29, 16, 17) | E(23.5, 38, 20, 7)) & R(0, 0, 47, 43)
    s.put(body, "6", "9", "3", k=2)
    for i, x in enumerate(range(5, 44, 3)):                         # hanging strands of weed
        y0 = 13 + int(abs(x - 23.5) ** 1.7 / 9)
        pts = [(x + (1 if (j + i) % 2 else 0), y) for j, y in enumerate(range(y0, 43, 3))]
        s.ln(pts, "3")
        s.ln([(p[0] - 1, p[1]) for p in pts[:-2]], "9")
    s.put(E(23.5, 27.5, 9, 10), "c", "e", "9", k=2)                 # the face
    s.put(L([(13, 22), (16, 16), (23.5, 14), (31, 16), (34, 22)], 4, sm=2), "5", "8", "3")   # weed fringe
    for x, y, l in ((14, 22, 9), (33, 22, 10), (17, 19, 3), (30, 19, 4), (21, 17, 2), (26, 17, 3)):
        s.ln([(x, y), (x, y + l)], "3"); s.px(x, y + l + 1, "0")
    # kind eyes (closed, smiling), terrible mouth
    for a in (0, 1):
        ex = 18 if a == 0 else 25
        s.pxs([(ex, 25), (ex + 1, 24), (ex + 2, 24), (ex + 3, 24), (ex + 4, 25)], "0")
        s.pxs([(ex + 1, 26), (ex + 3, 26)], "9")
    s.pxs([(23, 28), (24, 28)], "8")
    mouth = P([(16, 30), (31, 30), (29, 35), (23.5, 37), (18, 35)])
    s.put(mouth, "1", o="0")
    for x in range(17, 31, 2):
        s.px(x, 31, "f"); s.px(x, 32, "f" if x % 4 == 1 else "1")
    for x in range(20, 28, 2):
        s.px(x, 35, "f")
    s.pxs([(15, 29), (32, 29)], "0")
    # cattails and a flower on top
    for x, h in ((17, 9), (30, 11), (36, 6)):
        s.ln([(x, 14 + (36 - x) // 9), (x, 14 - h + 3)], "2")
        s.put(R(x - 1, 14 - h - 2, x, 14 - h + 2), "3", "7", o="0")
    s.put(E(23.5, 10, 2.5, 2.5), "e", "f", "b"); s.px(23, 10, "4"); s.ln([(23, 13), (23, 14)], "2")
    for x in (4, 11, 37, 44):
        s.ln([(x, 44), (x + 3, 44)], "e")


@sprite("mon.toad_knight", 32)
def toad_knight(s):
    s.put(L([(26, 30), (27, 2)], 1.6), "9", "c", o="0")              # reed lance
    s.put(R(26, 3, 28, 8), "4", "7", o="0"); s.px(27, 1, "c")
    s.put(E(7, 28, 5, 2.5), "7", "a", "4", m2=True)                  # feet
    s.pxs([(3, 29), (6, 30), (9, 29)], "3", m2=True)
    s.put(E(15.5, 22, 10.5, 7.5), "8", "b", "5", k=2)                # body
    s.put(E(15.5, 24, 7, 5), "d", "f", "a")                          # pale belly
    s.pxs([(11, 23), (14, 26), (19, 24), (17, 22)], "a")
    s.put(E(15.5, 14, 10.5, 6), "8", "b", "5")                       # wide head
    s.ln([(7, 17), (11, 19), (20, 19), (24, 17)], "0")               # grim mouth
    # a proper steel helmet: a broad dome pulled down over the whole head, a riveted
    # brim, a nasal bar, and two holes cut for the eyes to bulge through
    s.put(P([(14, 2), (17, 2), (19, 0), (22, 1), (20, 4), (17, 5), (14, 5)]), "4", "7", "2", o="0")   # crest
    dome = E(15.5, 11, 11, 9) & R(0, 0, 31, 11)
    s.put(dome, "c", "f", "8", k=2)
    s.ln([(15, 3), (15, 10)], "f"); s.ln([(16, 3), (16, 10)], "8")    # the ridge
    s.put(R(3, 12, 28, 13), "a", "d", "6", o="0")                    # brim
    s.pxs([(5, 12), (9, 12), (13, 12), (18, 12), (22, 12), (26, 12)], "3")
    s.put(R(14, 14, 17, 17), "c", "f", "8", o="0")                   # nasal
    s.put(E(8, 8, 3.6, 3.6), "8", "b", "5", m2=True)                 # bulging eyes
    s.put(E(8, 8, 2.2, 2.2), "f", o="0", m2=True)
    s.pxs([(8, 8), (9, 8)], "0", m2=True)
    s.put(E(5, 22, 3.5, 4.5), "c", "f", "8")                         # little round shield
    s.px(5, 22, "3"); s.pxs([(4, 21), (6, 23), (4, 23), (6, 21)], "8")
    s.put(E(25.5, 20, 2.3, 2.3), "8", "b", "5")                      # hand on the lance


@sprite("mon.lurker", 32)
def lurker(s):
    s.put(E(15.5, 26.5, 15, 4.5), "2", "5", "0")                     # black water
    head = (E(15.5, 17, 11, 9) | E(8.5, 9.5, 4.2, 4.2) | E(22.5, 9.5, 4.2, 4.2)) & R(0, 0, 31, 24)
    s.put(head, "4", "7", "2", k=2)
    for ex in (8.5, 22.5):
        s.put(E(ex, 9.5, 2.8, 2.8), "f", "f", "c", o="0")
        s.ln([(int(ex), 8), (int(ex), 11)], "0")
    s.pxs([(13, 14), (18, 14)], "1")                                 # nostrils
    s.pxs([(11, 12), (20, 12), (15, 11), (6, 15), (25, 16)], "7")
    jaw = P([(4, 18), (27, 18), (25, 24), (6, 24)])
    s.put(jaw, "0", o="0")
    for x in range(5, 27, 3):                                        # teeth
        s.put(P([(x, 19), (x + 2, 19), (x + 1, 22)]), "f", o=None)
    for x in range(7, 26, 3):
        s.put(P([(x, 24), (x + 2, 24), (x + 1, 22)]), "e", o=None)
    s.put(E(15.5, 25.5, 12, 1.6), "2", o=None)
    for x0, x1, y in ((3, 8, 25), (12, 20, 26), (23, 29, 25), (6, 12, 28), (18, 26, 28), (11, 20, 30)):
        s.ln([(x0, y), (x1, y)], "9" if y < 28 else "6")
    s.pxs([(2, 22), (29, 21), (28, 23)], "5")


@sprite("mon.will_o_lantern", 32)
def will_o_lantern(s):
    glow = E(15.5, 15, 13, 13) - E(15.5, 15, 10.5, 10.5)
    s.dith(glow & {(x, y) for x, y in glow if (x * 3 + y) % 4 < 2}, "9")
    s.put(L([(13, 3), (13, 1), (18, 1), (18, 3)], 1), "2", o="0")     # ring
    s.put(P([(10, 7), (15.5, 3), (21, 7)]), "5", "8", "2")           # cap
    s.put(R(9, 7, 22, 8), "4", "8", "2")
    s.put(R(10, 10, 21, 21), "e", "f", "b", k=2)                     # glass
    s.put(R(9, 22, 22, 23), "4", "8", "2")
    s.put(R(11, 24, 20, 25), "3", "6", "1")
    for x in (10, 21):
        s.ln([(x, 9), (x, 22)], "2")
    s.ln([(15, 9), (15, 10)], "2"); s.ln([(16, 9), (16, 10)], "2")
    fl = P([(15.5, 11), (19, 17), (18, 20), (13, 20), (12, 17)])     # flame with a face
    s.put(fl, "f", o="6")
    s.pxs([(14, 16), (17, 16)], "0"); s.ln([(14, 18), (15, 19), (16, 19), (17, 18)], "0")
    # nobody carries it: a few ghost fingers of mist, and a tail
    s.ln([(15, 26), (14, 28), (16, 30), (15, 31)], "7")
    s.ln([(17, 26), (18, 28), (17, 30)], "a")
    s.ln([(22, 3), (25, 4), (26, 7), (25, 9)], "8", sm=1)
    s.pxs([(4, 12), (27, 13), (5, 20), (26, 21), (3, 16), (28, 17)], "5")
    s.pxs([(4, 11), (4, 13), (3, 12), (5, 12), (27, 20), (27, 22), (26, 21), (28, 21)], "b")


@sprite("mon.ghost_scribe", 32)
def ghost_scribe(s):
    O = "3"
    robe = P([(11, 13), (20, 13), (24, 29), (21, 31), (18, 29), (15, 31), (12, 29), (9, 31), (7, 29)])
    s.put(robe, "c", "e", "9", o=O, k=2)
    s.ln([(15, 15), (15, 27)], "9"); s.ln([(12, 18), (11, 27)], "a"); s.ln([(19, 18), (20, 27)], "9")
    s.put(L([(11, 15), (6, 18), (4, 15)], 3.2), "c", "e", "9", o=O)   # left arm holds a slate
    s.put(R(1, 10, 6, 16), "8", "b", "5", o=O); s.scr(2, 5, 12, "f", 1); s.scr(2, 5, 14, "f", 2)
    s.put(L([(20, 15), (24, 13), (26, 8)], 3.2), "c", "e", "9", o=O)  # right arm writes in the air
    s.put(L([(26, 7), (29, 1)], 1.5), "f", o=O); s.px(26, 8, "0")    # quill
    s.put(E(15.5, 8.5, 5, 5.2), "e", "f", "b", o=O)                  # head
    s.put(P([(9, 5), (22, 5), (19, 2), (12, 2)]), "9", "c", "6", o=O)  # scholar's flat cap
    s.put(R(9, 5, 22, 5), "6", o=O)
    s.ln([(22, 6), (23, 9)], "6")
    s.pxs([(13, 9), (18, 9)], "0"); s.pxs([(13, 8), (18, 8)], "5"); s.ln([(14, 12), (17, 12)], "6")
    s.put(P([(13, 12), (18, 12), (15.5, 17)]), "f", o="9")           # beard
    s.dith(R(0, 26, 31, 31) & robe)                                  # fades away below
    # glowing letters hanging in the air
    for x, y in ((23, 2), (20, 0), (27, 11), (29, 14)):
        pass
    s.scr(18, 23, 1, "5", 3); s.scr(27, 30, 11, "5", 4); s.scr(26, 31, 14, "8", 5); s.scr(27, 30, 17, "b", 6)


@sprite("mon.regret", 32)
def regret(s):
    c = 15.5
    body = P([(9, 19), (22, 19), (28, 30), (3, 30)])
    s.put(body, "5", "8", "3", k=2)                                  # slumped on its knees
    s.ln([(15, 26), (15, 29)], "3"); s.ln([(16, 26), (16, 29)], "8")
    s.put(E(c, 11, 7, 7.5), "b", "d", "8", k=2)                      # bowed grey head
    hair = (E(c, 9, 8, 7) - E(c, 15, 9, 8.5)) | L([(8, 9), (7, 15), (8, 19)], 2.4) | L([(23, 9), (24, 15), (23, 19)], 2.4)
    s.put(hair, "3", "5", "1")                                       # lank dark hair
    s.pxs([(12, 4), (16, 3), (19, 5)], "7")
    s.ln([(13, 17), (14, 16), (17, 16), (18, 17)], "0")               # a mouth turned down, under the hands
    for a in (-1, 1):                                               # bare forearms up to the face
        s.put(L([(c + a * 9.5, 27), (c + a * 9, 22), (c + a * 4.5, 16)], 3.6), "d", "f", "a")
        s.put(L([(c + a * 10, 28), (c + a * 10, 24)], 5), "5", "8", "3")     # sleeve fallen back to the elbow
    # two hands pressed over the eyes: separate pale ovals, smaller than the face, so the
    # brow shows above them and the mouth below (hands, not a visor)
    for a in (-1, 1):
        s.put(E(c + a * 3.4, 12.5, 2.7, 3.7), "f", "f", "c")
        for fx in (2.4, 4.4):                                       # the fingers, parted
            x = int(round(c + a * fx))
            s.ln([(x, 9), (x, 11)], "6")
        s.px(int(round(c + a * 1.2)), 15, "c")                       # heel of the thumb
    for x, y in ((11, 17), (20, 18), (12, 21)):                      # tears
        s.px(x, y, "f"); s.px(x, y + 1, "f"); s.px(x, y + 2, "0")
    s.ln([(2, 31), (29, 31)], "9")


@sprite("mon.sentinel", 48)
def sentinel(s):
    c = 23.5
    s.put(L([(40, 2), (38, 46)], 1.6), "9", "d", o="0")              # glaive
    s.put(P([(40, 0), (44, 6), (41, 13), (39, 6)]), "e", "f", "a")
    s.put(P([(16, 30), (31, 30), (27, 46), (20, 46)]), "8", "b", "5", k=2)      # tapering skirt-body
    s.put(P([(20, 44), (27, 44), (23.5, 47)]), "5", o="0")
    s.put(P([(13, 15), (34, 15), (30, 31), (17, 31)]), "b", "e", "8", k=2)      # chest
    s.put(E(c, 22, 4, 4), "3", "1", "5"); s.put(E(c, 22, 2, 2), "f", o=None)    # heart-lens
    s.ln([(17, 27), (30, 27)], "6"); s.ln([(18, 30), (29, 30)], "6")
    s.put(E(11, 16, 5, 4), "c", "f", "8"); s.put(E(36, 16, 5, 4), "c", "f", "8")   # pauldrons
    s.put(L([(9, 19), (6, 28), (9, 36)], 3, 2, sm=1), "9", "c", "6")          # thin arms
    s.put(L([(38, 19), (40, 26), (39, 31)], 3, 2, sm=1), "9", "c", "6")
    s.put(E(9, 38, 2.5, 2.5), "c", "f", "8"); s.put(E(39, 32, 2.5, 2.5), "c", "f", "8")
    s.put(R(22, 10, 25, 14), "6", "9", "4")                                   # neck
    s.put(P([(c, 0), (30, 6), (28, 12), (19, 12), (17, 6)]), "d", "f", "a", k=2)  # tall mask-head
    s.ln([(23, 1), (23, 5)], "8")
    s.put(R(19, 7, 28, 8), "1", o=None); s.pxs([(21, 7), (26, 7)], "f"); s.pxs([(21, 8), (26, 8)], "c")
    s.put(P([(15, 6), (11, 1), (17, 4)]), "a", "d", o="0"); s.put(P([(32, 6), (36, 1), (30, 4)]), "8", "b", o="0")
    # the right half is only half there
    half = {(x, y) for x in range(26, 48) for y in range(0, 48) if x - 26 > (y % 7) - 3}
    s.dith(half & {(x, y) for x, y in half if s.get(x, y) > 0 and x < 37})
    s.scr(14, 20, 18, "5", 9); s.scr(15, 20, 20, "5", 10)


@sprite("mon.hydra", 48)
def hydra(s):
    s.put(E(23.5, 43.5, 22, 3.5), "8", "c", "5")
    necks = [
        ([(15, 40), (8, 32), (6, 22), (9, 14)], (9, 11), -1),
        ([(32, 40), (39, 33), (41, 24), (38, 17)], (38, 14), 1),
        ([(23.5, 42), (26, 32), (21, 22), (23.5, 13)], (23.5, 9), 0),
    ]
    s.put(E(23.5, 40, 14, 5) & R(0, 0, 47, 43), "6", "9", "3", k=2)
    for pts, (hx, hy), a in necks:
        n = L(pts, 9 if a == 0 else 7, 6 if a == 0 else 5, sm=2)
        s.put(n, "6", "9", "3", k=2)
        belly = L([(p[0] + 1, p[1] + 1) for p in pts], 3.5 if a == 0 else 2.5, 2, sm=2) & n
        s.put(belly, "c", o=None)
        for x, y in sorted(belly):
            if y % 3 == 0:
                s.px(x, y, "8")
    for pts, (hx, hy), a in necks:
        if a == 0:
            s.put(E(hx, hy, 7, 6.5), "a", "d", "6", k=2)
            s.put(P([(18, 10), (29, 10), (27, 16), (20, 16)]), "0", o="0")       # open mouth
            for x in (19, 22, 25, 27):
                s.put(P([(x, 10), (x + 1, 10), (x + .5, 13)]), "f", o=None)
            s.ln([(23, 13), (23, 18), (21, 20)], "4"); s.ln([(23, 18), (25, 20)], "4")
            s.put(E(19.5, 6, 2, 1.8), "f", o="0"); s.put(E(27.5, 6, 2, 1.8), "f", o="0")
            s.pxs([(20, 6), (27, 6)], "0")
            s.pxs([(22, 8), (25, 8)], "2")
            s.put(P([(17, 3), (15, 0), (20, 2)]), "c", o="0"); s.put(P([(30, 3), (32, 0), (27, 2)]), "c", o="0")
        else:
            # side heads: serpent heads in profile, turned outward, jaws agape
            ax, ay = (11, 15) if a < 0 else (36, 18)

            def T(pts):
                return [(ax - a * x, ay + y) for x, y in pts]     # a=-1: as drawn (faces left)
            s.put(P(T([(0, -3), (-9, -3), (-9, 4), (-1, 3)])), "1", o=None)                # the dark of the gape
            s.put(P(T([(3, 1), (4, -5), (1, -9), (-4, -9), (-8, -7), (-11, -4), (-10, -3), (-3, -2), (0, 1)])),
                  "a", "d", "6", k=2 if a < 0 else 1)                                      # skull and upper jaw
            s.put(P(T([(2, 1), (-2, 1), (-8, 4), (-9, 5), (-4, 6), (2, 4)])), "9", "c", "5")   # lower jaw
            for fx, fl in ((-9, 4), (-6, 3)):
                s.put(P(T([(fx, -3), (fx + 1, -3), (fx + .5, -3 + fl)])), "f", o=None)       # fangs
            s.put(P(T([(-6, 4), (-5, 4), (-5.5, 2)])), "f", o=None)
            s.put(P(T([(-4, -7), (-1, -6), (-1, -5), (-3, -5)])), "f", o="0")              # a slit eye under a brow
            (ex, ey), = T([(-2, -6)])
            s.px(ex, ey, "0")
            s.ln(T([(-6, -8), (0, -5)]), "0")
            (nx, ny), = T([(-9, -5)])
            s.px(nx, ny, "0")
            s.ln(T([(-4, 2), (-10, 1), (-12, -1)]), "3"); s.ln(T([(-10, 1), (-12, 2)]), "3")   # forked tongue
    for x in (3, 12, 30, 40):
        s.ln([(x, 44), (x + 4, 44)], "e")
    s.ln([(16, 42), (30, 42)], "c")


@sprite("mon.unfinished", 64)
def unfinished(s):
    c = 31.5
    G = "c"                                                         # construction lines
    for m in (E(c, 12, 11, 11), E(c, 32, 17, 15)):
        for x, y in edge(m):
            if (x + y) % 3:
                s.set(x, y, col(G))
    s.ln([(c, 0), (c, 63)], G); s.ln([(10, 24), (53, 24)], G)
    W = "f"
    # sword (drawn, finished: shaded)
    s.put(P([(54, 3), (57, 6), (56, 36), (52, 36)]), "d", "f", "9")
    s.ln([(54, 6), (54, 35)], "8")
    s.put(R(48, 36, 60, 38), "6", "9", "3"); s.put(R(53, 39, 55, 45), "4", "7"); s.put(E(54, 47, 2, 2), "8", "b", "5")
    # legs
    for a in (-1, 1):
        leg = P([(c + a * 3, 44), (c + a * 12, 44), (c + a * 13, 58), (c + a * 4, 58)])
        s.put(leg, W, o="0")
        s.put(P([(c + a * 3, 58), (c + a * 15, 58), (c + a * 16, 62), (c + a * 3, 62)]), W, o="0")
        s.ln([(c + a * 4, 51), (c + a * 12, 51)], "0")
    # torso, tasset
    s.put(P([(18, 22), (45, 22), (42, 40), (21, 40)]), W, o="0")
    s.put(P([(20, 40), (43, 40), (46, 48), (17, 48)]), W, o="0")
    s.ln([(c, 24), (c, 39)], "0"); s.ln([(22, 34), (41, 34)], "0")
    for x in (24, 31, 38):
        s.ln([(x, 41), (x - 1, 47)], "0")
    # arms: left holds a shield, right the sword
    s.put(L([(15, 26), (11, 34), (13, 42)], 7, 6, sm=1), W, o="0")
    s.put(L([(48, 26), (52, 33), (54, 40)], 7, 6, sm=1), W, o="0")
    s.put(E(15, 24, 6, 5), W, o="0"); s.put(E(48, 24, 6, 5), W, o="0")
    sh = P([(2, 30), (20, 30), (20, 44), (11, 54), (2, 44)])
    s.put(sh, W, o="0")
    s.ln([(11, 32), (11, 51)], "0"); s.ln([(4, 38), (18, 38)], "0")
    s.put(E(54, 41, 3.5, 3.5), W, o="0")
    # helm
    helm = P([(22, 6), (26, 2), (37, 2), (41, 6), (41, 18), (36, 23), (27, 23), (22, 18)])
    s.put(helm, W, o="0")
    s.put(R(25, 10, 38, 12), "0", o=None); s.ln([(c, 12), (c, 21)], "0"); s.ln([(32, 12), (32, 21)], "0")
    s.pxs([(27, 16), (29, 16), (27, 18), (29, 18), (35, 16), (37, 16), (35, 18), (37, 18)], "0")
    s.pxs([(28, 11), (35, 11)], "f"); s.pxs([(29, 11), (36, 11)], "9")
    s.put(L([(31, 2), (30, -1), (36, 0), (40, 3)], 2.5, 1, sm=1), W, o="0")   # plume
    # the finished parts: properly shaded (left half of helm, left pauldron, one greave)
    def shadefill(mask, base, hi, lo):
        for x, y in mask:
            if s.get(x, y) == 15:
                s.set(x, y, col(base))
    shadefill(helm & R(0, 0, 31, 30), "9", "c", "6")
    for x, y in helm & R(22, 3, 25, 20):
        if s.get(x, y) == 9: s.set(x, y, 13)
    for x, y in helm & R(29, 13, 31, 22):
        if s.get(x, y) == 9: s.set(x, y, 6)
    shadefill(E(15, 24, 6, 5), "8", "", "")
    for x, y in E(14, 22, 4, 2):
        if s.get(x, y) == 8: s.set(x, y, 12)
    shadefill(P([(18, 22), (31, 22), (31, 33), (21, 33)]), "a", "", "")
    for x, y in R(19, 23, 22, 33):
        if s.get(x, y) == 10: s.set(x, y, 14)
    for x, y in R(28, 23, 30, 33):
        if s.get(x, y) == 10: s.set(x, y, 7)
    shadefill(sh & R(0, 0, 10, 37), "7", "", "")
    for x, y in R(3, 31, 4, 37):
        if s.get(x, y) == 7: s.set(x, y, 11)
    # the unfinished parts: outline rubbed into dashes, pieces blank
    def rub(box, mod=3):
        for x, y in box:
            if s.get(x, y) == 0 and (x + 2 * y) % mod == 0:
                s.set(x, y, -1)
    leg = R(33, 41, 50, 63)
    s.cut({(x, y) for x, y in leg if s.get(x, y) == 15})
    for x, y in leg:
        if s.get(x, y) == 0 and (x * 2 + y * 3) % 5 >= 3:
            s.set(x, y, -1)
    for x, y in sh & R(0, 44, 20, 56):
        if s.get(x, y) == 15 and (x + y) % 2:
            s.set(x, y, -1)
    rub(R(0, 44, 20, 56), 3)
    for x, y in L([(31, 2), (30, -1), (36, 0), (40, 3)], 2.5, 1, sm=1):
        pass
    # scribbled regrets: handwriting inside and a struck-out line
    s.scr(34, 41, 26, "6", 1); s.scr(34, 40, 28, "6", 2); s.scr(34, 41, 30, "6", 3)
    s.scr(13, 18, 41, "6", 4); s.scr(13, 18, 43, "6", 5)
    s.scr(20, 29, 60, "5", 6)
    s.ln([(4, 60), (14, 60)], "3"); s.ln([(3, 61), (15, 59)], "0")


@sprite("mon.spill", 64)
def spill(s):
    r = random.Random(7)
    base = E(31.5, 56, 31, 7) | E(31.5, 44, 26, 16) | E(28, 26, 19, 18)
    crest = L([(22, 16), (30, 6), (42, 5), (50, 12), (50, 20), (45, 23)], 12, 5, sm=2)   # curling wave crest
    body = (base | crest) & R(1, 1, 62, 62)
    for x in (4, 10, 17, 25, 34, 43, 51, 58):                       # ragged running edge at the bottom
        body |= R(x, 58, x + 2, 62)
    s.put(body, "1", "5", "0", k=2)
    # gloss
    for pts in ([(12, 30), (14, 22), (19, 15)], [(27, 8), (33, 5), (41, 5)], [(7, 48), (9, 42)], [(20, 40), (22, 36)]):
        s.ln(pts, "c", sm=1)
    s.ln([(15, 21), (18, 16)], "f"); s.ln([(30, 6), (36, 4)], "f")
    for pts in ([(40, 26), (47, 30), (52, 38)], [(22, 30), (30, 34), (36, 42)], [(10, 54), (22, 56)], [(40, 54), (56, 55)]):
        s.ln(pts, "4", sm=1)
    # drips from the crest
    for x, y0, l in ((44, 24, 7), (48, 22, 4), (40, 25, 3)):
        s.put(L([(x, y0), (x, y0 + l)], 1.5), "1", o="0"); s.put(E(x, y0 + l + 1.5, 1.5, 1.8), "1", "6", o="0")
    # many white eyes
    eyes = [(22, 24, 4.5, 3.5), (38, 16, 3.5, 3), (33, 30, 3, 2.5), (13, 38, 3, 2.5), (45, 40, 4, 3),
            (26, 46, 3.5, 2.6), (53, 50, 2.5, 2), (9, 51, 2.5, 2), (37, 52, 2.5, 2), (19, 54, 2, 1.6),
            (47, 30, 2, 1.8), (30, 17, 2, 1.6), (15, 28, 1.8, 1.5), (56, 43, 1.8, 1.5), (43, 9, 1.8, 1.5)]
    for i, (x, y, rx, ry) in enumerate(eyes):
        s.put(E(x, y, rx, ry), "f", "f", "b", o="0")
        dx = (31.5 - x) / 14; dy = 0.4
        if rx >= 3:
            s.put(E(x + dx, y + dy, 1.3, 1.3), "0", o=None)
        else:
            s.px(int(round(x + dx / 2)), int(y), "0")
    # a mouth of ink strings
    s.put(P([(24, 36), (40, 35), (38, 41), (27, 42)]), "0", o="5")
    for x in range(26, 39, 3):
        s.ln([(x, 36), (x, 40)], "7")
    for x in (2, 14, 30, 46, 60):
        s.px(x, 63, "0")
