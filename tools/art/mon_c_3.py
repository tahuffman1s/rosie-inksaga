"""Monsters C, part 3: the Pale, the Verso, and the end of the book."""
from mon_c_kit import *


def fringe(s, mask, c="9", n=2, seed=1, dens=0.45):
    """A fraying edge outside a shape (so that white things read on white)."""
    r = random.Random(seed)
    g = grow(mask, n + 1) - grow(mask, 1)
    for x, y in sorted(g):
        if s.get(x, y) == -1 and r.random() < dens:
            s.set(x, y, col(c))


@sprite("mon.frozen_word", 32)
def frozen_word(s):
    # a block of ice: front, top and side faces
    front = P([(3, 10), (25, 10), (26, 28), (2, 28)])
    top = P([(3, 10), (8, 4), (29, 4), (25, 10)])
    side = P([(25, 10), (29, 4), (30, 22), (26, 28)])
    s.put(side, "a", "c", "7")
    s.put(top, "f", "f", "d")
    s.put(front, "e", "f", "b", k=2)
    s.ln([(5, 12), (5, 20)], "f"); s.ln([(7, 12), (10, 12)], "f"); s.ln([(21, 25), (24, 22)], "c"); s.ln([(18, 26), (23, 21)], "c")
    s.ln([(10, 6), (14, 6)], "c"); s.ln([(18, 7), (24, 7)], "c")
    # the word inside, in a hand nobody reads now
    s.ln([(5, 23), (6, 17), (8, 22), (9, 17), (10, 23)], "1")
    s.ln([(12, 17), (12, 23), (15, 23), (15, 20), (12, 20)], "1")
    s.ln([(17, 15), (17, 23)], "1"); s.ln([(16, 18), (19, 18)], "1")
    s.ln([(21, 19), (23, 18), (23, 23), (21, 23), (21, 21)], "1")
    s.ln([(5, 25), (23, 25)], "8")
    # two eyes frozen in above it
    s.put(R(8, 13, 10, 14), "0", o=None); s.put(R(17, 13, 19, 14), "0", o=None); s.px(9, 13, "f"); s.px(18, 13, "f")
    # frost spikes, icicles, a crack
    s.put(P([(9, 4), (11, 0), (13, 4)]), "f", "f", "c"); s.put(P([(19, 4), (22, -1), (24, 4)]), "f", "f", "c")
    s.put(P([(1, 11), (-1, 6), (4, 9)]), "f", "f", "c")
    for x, l in ((5, 3), (12, 2), (20, 3)):
        s.put(P([(x - 1, 28), (x + 1, 28), (x, 28 + l)]), "f", o="0")
    s.ln([(26, 13), (28, 16), (27, 20)], "4")
    for x, y in ((30, 27), (1, 2), (29, 1)):
        s.pxs([(x, y - 1), (x, y + 1), (x - 1, y), (x + 1, y)], "6")


@sprite("mon.hollow_monk", 32)
def hollow_monk(s):
    rb, h = robed(s, robe=("9", "c", "6"), hood=("9", "c", "6"), face=("0", "0", "0"), hy=8.5, hr=6, hem=10.5, sh=7.5)
    s.put(P([(15.5, 0), (19, 4), (12, 4)]), "9", "c", "6")
    s.put(E(15.5, 9.5, 4.6, 5.6), "0", o="0")                        # nothing under the hood
    s.ln([(12, 6), (10, 10), (11, 13)], "5")
    # sleeves joined over the belly
    slv = L([(8, 16), (9, 21), (15.5, 23), (22, 21), (23, 16)], 5, sm=1)
    s.put(slv, "9", "c", "6", k=1)
    s.put(E(15.5, 23, 2.6, 2.6), "0", o="0")                         # and nothing in the sleeves
    s.ln([(15, 26), (15, 29)], "6"); s.ln([(10, 26), (9, 29)], "6"); s.ln([(21, 26), (22, 29)], "6")
    # prayer beads with a blank disc
    for x, y in ((18, 26), (19, 27), (20, 28), (19, 29)):
        s.px(x, y, "2")
    # ash falling off him
    for x, y in ((3, 6), (5, 14), (27, 9), (28, 18), (2, 23), (29, 26), (25, 3), (6, 2)):
        s.px(x, y, "5")
    for x, y in ((4, 10), (27, 13), (3, 28), (28, 22)):
        s.px(x, y, "9")
    s.dith({(x, y) for x, y in rb if y > 27 and (x < 8 or x > 23)})


@sprite("mon.white_thing", 48)
def white_thing(s):
    c = 23.5
    body = E(c, 25, 15, 19) | E(c, 37, 19, 9) | E(c, 12, 10, 10)
    arms = L([(10, 22), (4, 30), (5, 40)], 7, 5, sm=2) | L([(37, 22), (43, 30), (42, 40)], 7, 5, sm=2)
    horn = P([(15, 8), (10, 1), (19, 5)]) | P([(32, 8), (37, 1), (28, 5)])
    claws = set()
    for hx in (5, 42):
        for d in (-3, 0, 3):
            claws |= P([(hx + d - 1, 40), (hx + d + 1, 40), (hx + d, 46)])
    allm = (body | arms | horn | claws) & R(1, 1, 46, 46)
    fringe(s, allm, "8", 2, 3, 0.4)
    s.put(allm, "f", o="0")
    # faint inner contours only
    for x, y in edge(arms) & body:
        s.set(x, y, col("b"))
    for hx in (5, 42):
        for d in (-2, 1):
            s.ln([(hx + d, 41), (hx + d, 43)], "9")
    for x, y in edge(E(c + 2, 27, 13, 17)) - E(c, 25, 13, 17):
        if s.get(x, y) == 15:
            s.set(x, y, col("d"))
    # the teeth: all there is to see of it
    mouth = P([(11, 20), (36, 20), (33, 33), (c, 37), (14, 33)])
    s.put(mouth, "0", o="0")
    for x in range(12, 35, 4):
        s.put(P([(x, 21), (x + 3, 21), (x + 1.5, 27)]), "f", o=None)
    for x in range(16, 31, 4):
        s.put(P([(x, 34), (x + 3, 34), (x + 1.5, 28)]), "f", o=None)
    s.ln([(20, 31), (23, 33), (27, 31)], "5")
    s.ln([(4, 46), (43, 46)], "9"); s.pxs([(2, 46), (45, 46)], "c")


@sprite("mon.blank_elemental", 32)
def blank_elemental(s):
    c = 15.5
    m = E(c, 6.5, 4.5, 5) | P([(8, 12), (23, 12), (21, 22), (24, 30), (17, 30), (c, 25), (14, 30), (7, 30), (10, 22)])
    m |= L([(9, 13), (4, 16), (2, 22)], 4, 3) | L([(22, 13), (27, 10), (29, 4)], 4, 3)
    m &= R(1, 1, 30, 30)
    # the torn edge of the picture around the hole
    r = random.Random(2)
    torn = grow(m, 3) - grow(m, 1)
    for x, y in sorted(torn):
        if 0 <= x < 32 and 0 <= y < 32:
            near = (x, y) in grow(m, 2)
            if near or r.random() < 0.55:
                s.set(x, y, col("5" if near else "8"))
    s.put(m, "f", o="0")
    for x, y in m:                                                  # the depth of the hole: shadow under its top-left lip
        if (x - 1, y - 1) not in m or (x, y - 1) not in m:
            s.set(x, y, col("c"))
    # curls of paper peeled back
    s.put(P([(24, 22), (28, 20), (27, 25)]), "e", "f", "a"); s.put(P([(6, 25), (2, 26), (5, 29)]), "e", "f", "a")
    s.put(P([(19, 2), (23, 1), (21, 5)]), "e", "f", "a")


@sprite("mon.paladin", 32)
def paladin(s):
    W = ("e", "f", "a")
    s.put(L([(27, 28), (27, 3)], 2.4), "d", "f", o="0"); s.put(P([(26, 3), (29, 3), (27.5, 0)]), "f", o="0")   # sword up
    s.put(R(24, 19, 30, 20), "5", "8", "3")
    for a in (-1, 1):
        s.put(R(15.5 + a * 4 - 2.5, 23, 15.5 + a * 4 + 2.5, 28), *W)
        s.put(R(15.5 + a * 4.5 - 3, 28, 15.5 + a * 4.5 + 3, 30), "c", "f", "8")
    s.put(P([(8, 13), (23, 13), (22, 24), (9, 24)]), *W, k=2)        # cuirass
    s.put(P([(13, 13), (18, 13), (19, 26), (12, 26)]), "4", "7", "2")   # dark tabard with a blank disc
    s.put(E(15.5, 18, 2, 2), "f", o="0")
    s.put(E(7, 14, 4, 3.5), *W); s.put(E(24, 14, 4, 3.5), *W)        # pauldrons
    s.put(L([(25, 16), (27, 20)], 3.5), "c", "f", "8")
    s.put(E(27, 21, 2.3, 2.3), "c", "f", "8")
    sh = P([(1, 14), (11, 14), (11, 23), (6, 29), (1, 23)])          # shield, blank
    s.put(sh, "f", "f", "c", k=2); s.ln([(3, 16), (9, 16)], "9"); s.ln([(3, 16), (3, 22)], "9")
    helm = E(15.5, 7, 6.5, 6.8)
    s.put(helm, "e", "f", "a", k=2)
    s.put(E(15.5, 8, 4, 4.6), "f", "f", "f", o="0")                  # the blank mask in the helm
    s.ln([(15, 0), (15, 2)], "0"); s.put(P([(14, 1), (17, 1), (20, -1), (21, 3), (17, 3)]), "5", "8", o="0")   # plume
    s.ln([(10, 11), (21, 11)], "7")
    s.pxs([(9, 16), (22, 16), (10, 22), (21, 22)], "8")


@sprite("mon.erasure", 32)
def erasure(s):
    # lines of a page, and the streak that goes through them
    for i, y in enumerate(range(3, 31, 4)):
        s.scr(1, 30, y, "5", i + 20)
    streak = P([(0, 31), (0, 24), (20, 5), (28, 9), (9, 31)])
    s.cut(grow(streak, 1))
    s.put(streak, "f", o="6")
    for x, y in edge(grow(streak, 1)):                              # dashed rim, ragged
        if (x * 2 + y * 3) % 5 < 2:
            s.set(x, y, col("0"))
    for k in (4, 8, 12):                                            # speed lines inside
        s.ln([(1 + k * .3, 29 - k * .4), (14 + k * .5, 15 - k * .2)], "d")
    # its head: the rubber itself
    rub = P([(19, 3), (27, 0), (31, 8), (24, 12)])
    s.put(rub, "f", "f", "c", k=2)
    s.ln([(21, 6), (26, 10)], "9")
    s.put(R(23, 3, 24, 4), "0", o=None); s.put(R(27, 5, 28, 6), "0", o=None)   # eyes
    s.ln([(22, 8), (24, 10)], "0")
    # crumbs
    for x, y in ((14, 6), (11, 10), (30, 14), (27, 17), (17, 2), (22, 20)):
        s.px(x, y, "0"); s.px(x + 1, y, "7")


@sprite("mon.great_white_thing", 64)
def great_white_thing(s):
    c = 31.5
    m = P([(1, 60), (5, 44), (12, 30), (18, 16), (26, 6), (33, 3), (40, 7), (46, 18), (52, 30), (58, 44), (62, 60)])
    m |= E(20, 40, 16, 20) | E(44, 40, 16, 20) | E(c, 20, 13, 15)
    m &= R(1, 2, 62, 60)
    fringe(s, m, "7", 3, 5, 0.4)
    s.put(m, "f", o="0")
    r = random.Random(4)
    for x, y in sorted(edge(grow(m, 1))):                            # the outline frays
        if r.random() < 0.18:
            s.set(x, y, col("8"))
    # shoulders: the faintest contours
    for mk in (E(18, 46, 12, 16), E(45, 46, 12, 16)):
        for x, y in edge(mk):
            if y < 44 and (x + y) % 3 and s.get(x, y) == 15:
                s.set(x, y, col("d"))
    # the one eye
    s.put(E(c, 24, 10, 7), "f", "f", "d", o="0")
    s.put(E(c, 24, 5.5, 5.5), "8", "b", "5", o="0")
    for i in range(10):
        a = i * math.pi / 5
        s.px(int(round(c + math.cos(a) * 4)), int(round(24 + math.sin(a) * 4)), "4")
    s.put(E(c, 24, 2.6, 2.6), "0", o=None); s.px(30, 22, "f"); s.px(29, 22, "f"); s.px(30, 23, "f")
    s.ln([(20, 18), (26, 15), (37, 15), (43, 18)], "0", sm=1)         # heavy lid
    s.ln([(22, 31), (28, 33), (35, 33), (41, 31)], "9", sm=1)
    # the world at its feet, for scale: hills, pines, a tower, being whited out
    land = P([(0, 63), (0, 58), (8, 55), (16, 58), (26, 56), (36, 59), (46, 55), (56, 58), (63, 56), (63, 63)])
    s.put(land, "4", "7", "2", o="0")
    for x in (4, 7, 19, 23, 43, 49, 59):
        s.put(P([(x, 57), (x - 1.5, 60), (x + 1.5, 60)]), "1", o=None)
    s.put(R(30, 53, 32, 59), "2", o="0"); s.put(P([(29, 53), (33, 53), (31, 50)]), "2", o="0"); s.px(31, 56, "f")
    for x0, x1 in ((2, 12), (40, 52), (20, 28)):
        s.ln([(x0, 61), (x1, 61)], "7")
    # birds
    for x, y in ((8, 20), (54, 14), (57, 24), (5, 32)):
        s.pxs([(x - 1, y - 1), (x, y), (x + 1, y - 1)], "0")


@sprite("mon.errata_shade", 32)
def errata_shade(s):
    D = ("2", "5", "0")
    pool = E(15.5, 29, 12, 2.5)
    s.put(pool, "2", "5", "0")
    tail = L([(15.5, 16), (17, 22), (13, 26), (15.5, 29)], 9, 4, sm=2)
    s.put(tail, *D, k=1)
    s.put(P([(5, 13), (26, 13), (29, 24), (23, 21), (20, 25), (11, 25), (8, 21), (2, 24)]), "3", "6", "0")   # cloak in rags
    s.put(P([(9, 13), (22, 13), (21, 22), (10, 22)]), *D)
    s.put(L([(22, 14), (26, 17), (27, 12)], 3.4), *D)                # sword arm
    s.put(L([(27, 13), (29, 1)], 1.8), "2", "6", o="0")
    s.ln([(25, 11), (30, 12)], "0")
    s.put(L([(9, 14), (5, 18), (4, 22)], 3.4), *D)
    for d in (-1, 1, 3):
        s.ln([(3 + d, 23), (2 + d, 26)], "0")
    s.put(E(15.5, 7.5, 6, 6.3), *D, k=1)
    s.put(P([(9, 5), (7, 0), (13, 3)]), *D); s.put(P([(14, 2), (17, -1), (19, 3)]), *D); s.put(P([(22, 5), (25, 1), (19, 3)]), *D)   # hair spikes
    s.put(R(11, 7, 13, 8), "f", o=None); s.put(R(18, 7, 20, 8), "f", o=None)      # eyes burning white
    s.pxs([(11, 7), (20, 7)], "2")
    s.ln([(13, 11), (18, 11)], "8")
    s.ln([(6, 29), (12, 29)], "8"); s.ln([(18, 30), (24, 30)], "6")
    s.dith(tail & R(0, 24, 31, 27), None, 0)


@sprite("mon.proof_reader", 32)
def proof_reader(s):
    c = 15.5
    s.put(L([(26, 31), (24, 1)], 2.4), "c", "f", o="0")              # the long pencil
    s.put(P([(22.6, 3), (25.6, 3), (24, -1)]), "0", o="0"); s.ln([(23, 4), (26, 4)], "0")
    s.ln([(25, 29), (27, 29)], "0"); s.put(R(25, 30, 27, 31), "7", o="0")
    for a in (-1, 1):
        s.put(R(c + a * 2 - 1, 24, c + a * 2 + 1, 29), "3", "5", "1")
        s.put(R(c + a * 2.5 - 2, 30, c + a * 2.5 + 2, 30), "1", o="0")
    coat = P([(11, 11), (20, 11), (21, 26), (10, 26)])
    s.put(coat, "4", "7", "2", k=1)
    s.ln([(15, 13), (15, 25)], "1"); s.pxs([(17, 15), (17, 18), (17, 21)], "c")
    s.put(P([(13, 11), (18, 11), (15.5, 15)]), "f", "f", "c", o="1")   # collar
    s.put(L([(20, 12), (24, 15), (24.5, 18)], 2.6), "4", "7", "2")   # arm to the pencil
    s.put(E(24.8, 19, 1.8, 1.8), "e", "f", "b")
    s.put(L([(11, 12), (7, 15), (5, 12)], 2.6), "4", "7", "2")       # other hand holds a proof sheet
    s.put(P([(1, 5), (8, 4), (9, 13), (2, 14)]), "f", "f", "d"); s.scr(3, 7, 7, "6", 1); s.scr(3, 7, 9, "6", 2); s.ln([(3, 11), (7, 11)], "0")
    s.put(R(14, 8, 17, 10), "d", "f", "b")                            # long neck
    s.put(E(c, 5, 4.2, 4.8), "e", "f", "b")                          # egg head, bald
    s.put(E(13, 5.5, 2.4, 2.4), "f", o="0", m2=True)                 # spectacles
    s.px(13, 6, "0", m2=True)
    s.ln([(15, 5), (16, 5)], "0"); s.ln([(14, 8), (17, 8)], "0")
    s.px(11, 2, "f")


@sprite("mon.last_line", 32)
def last_line(s):
    INK = "1"
    s.ln([(0, 28), (31, 28)], "9")                                   # the ruled line it stood up from
    # cursive along the line...
    pts = [(0, 27), (1, 24), (2, 27), (4, 24), (5, 27), (7, 20), (8, 27), (10, 24), (11, 27), (13, 24), (14, 27), (17, 27)]
    s.ln(pts, INK)
    s.ln([(6, 22), (9, 22)], INK); s.px(13, 21, "0")
    # ...then rearing like a snake
    neck = [(17, 27), (23, 26), (26, 21), (20, 17), (13, 14), (12, 8), (17, 4), (22, 5)]
    s.put(L(neck, 3.2, 3.6, sm=2), "1", "5", "0")
    hood = E(15, 9, 5.5, 4.5)
    # head: a final flourish
    head = E(22.5, 5.5, 4.2, 3.4)
    s.put(head, "1", "5", "0")
    s.put(R(22, 4, 23, 5), "f", o=None); s.px(23, 5, "0")
    s.ln([(26, 7), (29, 9), (31, 8)], "0"); s.ln([(29, 9), (30, 11)], "0")   # forked tongue
    s.ln([(19, 2), (16, 0)], "0"); s.ln([(21, 1), (20, -1)], "0")      # ascenders like horns
    # loops of letters down the body
    s.put(E(27, 21, 2.5, 3) - E(27, 21, 1, 1.5), "1", o=None)
    s.put(E(11, 12, 2.5, 3) - E(11, 12, 1, 1.5), "1", o=None)
    s.ln([(13, 14), (8, 17), (6, 15)], INK)
    s.put(E(29.5, 27, 1.2, 1.2), "0", o=None)                          # full stop
    s.scr(1, 13, 30, "8", 3); s.scr(19, 30, 30, "8", 5)
    for x, y in ((24, 13), (9, 22), (29, 15)):
        s.px(x, y, "5")


@sprite("mon.unwritten_beast", 48)
def unwritten_beast(s):
    c = 23.5
    # only its edge has been sketched, in dots: a hulking, horned, hump-backed brute.
    # What has been written in ink is the part that hurts: eyes, jaws, claws.
    body = E(c, 27, 19, 12) | E(c, 20, 15, 10)
    legs = set()
    for x in (10, 37):
        legs |= R(x - 5, 30, x + 5, 44) | P([(x - 7, 45), (x - 5, 41), (x + 5, 41), (x + 7, 45)])
    for x in (19, 28):
        legs |= R(x - 3, 36, x + 3, 44)
    head = P([(11, 15), (36, 15), (40, 23), (33, 35), (14, 35), (7, 23)])
    horns = L([(12, 16), (5, 11), (4, 2)], 5, 1, sm=2) | L([(35, 16), (42, 11), (43, 2)], 5, 1, sm=2)
    spines = set()
    for x in (15, 20, 25, 30):
        spines |= P([(x, 12), (x + 3, 12), (x + 1.5, 5 if x in (20, 25) else 7)])
    allm = (body | legs | head | horns | spines) & R(1, 1, 46, 45)
    s.put(allm, "f", o=None)

    def dotted(mask, c0="0"):
        ring = grow(mask, 2) - mask
        for x, y in ring:
            if ((x // 2) + (y // 2)) % 2 == 0 and 0 <= x < 48 and 0 <= y < 48:
                s.set(x, y, col(c0))
    dotted(allm)
    for x, y in edge(head) | (edge(horns) & (head | body)):          # the head over the chest, dotted
        if (x + y) % 3 == 0 and (x, y) in allm and 2 < y:
            s.set(x, y, col("5"))
    for x in (14, 33):                                              # where the legs part
        for y in range(37, 45, 2):
            s.px(x, y, "7")
    # eyes: narrow and slanted, solid ink with a cold white point
    for a in (-1, 1):
        ex = c + a * 7
        s.put(P([(ex - a * 4, 19), (ex + a * 3, 22), (ex + a * 3, 23), (ex - a * 2, 22)]), "0", o=None)
        s.ln([(ex - a * 6, 16), (ex + a * 4, 20)], "0")              # the brow
    s.pxs([(21, 25), (26, 25)], "0"); s.pxs([(21, 26), (26, 26)], "0")   # nostrils
    # jaws: wide open, crowded with teeth
    mouth = P([(12, 27), (35, 27), (32, 34), (15, 34)])
    s.put(mouth, "0", o="0")
    for i, x in enumerate(range(13, 34, 3)):
        long = i in (1, 5)
        s.put(P([(x, 27), (x + 2, 27), (x + 1, 32 if long else 30)]), "f", o=None)
    for x in range(17, 31, 3):
        s.put(P([(x, 34), (x + 2, 34), (x + 1, 31)]), "f", o=None)
    # claws
    for x in (10, 37):
        for d in (-5, -1, 3):
            s.put(P([(x + d, 44), (x + d + 2, 44), (x + d + 1, 47)]), "0", o=None)
    for x in (19, 28):
        s.pxs([(x - 2, 45), (x, 45), (x + 2, 45), (x - 2, 46), (x, 46), (x + 2, 46)], "0")
    # a note where the rest should be
    s.scr(17, 30, 37, "7", 1); s.scr(19, 28, 39, "9", 3)


VAEL_HEAD = [
    "....000000....",
    "..0088866400..",
    ".088866666440.",
    "0886feeeee6440",
    "086feeeeeeee40",
    "06eeeeeeeeee40",
    "06e55eeee55e40",
    "0be000ee000eb0",
    "0bef2feef2feb0",
    "0eeeeebbeeeeb0",
    "0eeeeebbeeeeb0",
    ".0beeb99beeb0.",
    ".0eeeeeeeeeb0.",
    ".0bee3333eeb0.",
    "..0eeeeeeeb0..",
    "...0beeeb00...",
    "....00000.....",
]
VAEL_HEAD_BIG = [
    "....00000000....",
    "..00888866440..",
    ".08886666644440.",
    ".086feeeeeee640.",
    "086feeeeeeeee640",
    "06e5555ee5555e40",
    "06e0000ee0000e40",
    "0b0ffff00ffff0b0",
    "0be6666ee6666eb0",
    "0eeeeeebbeeeeeb0",
    "0eeeeeebbeeeeeb0",
    "0beeeeb99beeeb90",
    ".0eeeeeeeeeeeb0.",
    ".0bee333333eb90.",
    ".0beeeeeeeeeb90.",
    "..0beeeeeeeb90..",
    "...0beeeeeb90...",
    "....00bbbb00....",
    "......0000......",
]


@sprite("mon.vael", 48)
def vael(s):
    c = 23.5
    s.put(E(c, 46.5, 15, 1), "9", o=None)
    for a in (-1, 1):                                               # shoes
        s.put(R(c + a * 3.5 - 2, 45, c + a * 3.5 + 2, 46), "2", "5", "0")
    coat = P([(14, 20), (18, 17), (29, 17), (33, 20), (34, 31), (37, 44), (10, 44), (13, 31)])
    s.put(coat, "8", "b", "5", k=2)
    s.ln([(23, 26), (23, 44)], "3"); s.ln([(24, 26), (24, 44)], "a")
    for y in (29, 34, 39):
        s.px(26, y, "2"); s.px(26, y + 1, "d")
    s.ln([(13, 36), (11, 43)], "5"); s.ln([(33, 34), (36, 43)], "4"); s.ln([(18, 36), (16, 43)], "a"); s.ln([(29, 36), (31, 43)], "5")
    s.put(R(10, 43, 37, 44), "5", "7", "3", o=None)
    # waistcoat and white neckcloth between the lapels
    s.put(P([(20, 17), (27, 17), (25, 27), (22, 27)]), "3", "5", "1")
    s.put(P([(21, 17), (26, 17), (23.5, 22)]), "f", "f", "c")
    s.put(P([(18, 17), (22, 17), (22, 27), (16, 22)]), "a", "d", "7")    # lapels
    s.put(P([(29, 17), (25, 17), (25, 27), (31, 22)]), "7", "a", "5")
    s.pxs([(23, 24), (24, 24)], "c")
    # right arm (ours) hangs easy; the cuff and fingers are black with ink
    s.put(L([(33, 21), (36, 27), (36, 33)], 5), "8", "b", "5")
    s.put(R(34, 33, 38, 35), "1", "3", o="0"); s.pxs([(34, 36), (38, 36), (38, 37)], "1")
    s.put(E(36, 37.5, 2, 2.2), "e", "f", "b"); s.pxs([(35, 39), (36, 40), (37, 39), (35, 40)], "0")
    s.px(36, 42, "0")                                                 # a drop falling
    # left arm holds a closed book to the chest
    s.put(L([(14, 21), (11, 28), (15, 32)], 5), "8", "b", "5")
    book = P([(12, 23), (21, 22), (22, 33), (13, 34)])
    s.put(book, "3", "6", "1", k=1)
    s.ln([(21, 23), (22, 32)], "e"); s.ln([(20, 23), (21, 32)], "0")
    s.put(R(15, 25, 18, 28), "d", "f", o="0")                          # a blank plate on the cover
    s.put(R(11, 30, 15, 32), "1", "3", o="0")                          # cuff
    s.put(E(16.5, 32, 2.2, 1.8), "e", "f", "b"); s.pxs([(18, 32), (18, 33), (17, 33)], "0")
    # high collar, head
    s.put(P([(18, 15), (23, 15), (21, 19)]), "d", "f", "a"); s.put(P([(29, 15), (24, 15), (26, 19)]), "b", "d", "8")
    s.blit(17, 0, VAEL_HEAD)


@sprite("mon.vael_crowned", 64)
def vael_crowned(s):
    c = 31.5
    # the world going white behind him
    disc = E(c, 28, 30, 27) & R(1, 1, 62, 63)
    fringe(s, disc, "6", 3, 2, 0.45)
    s.put(disc, "f", o=None)
    for x, y in edge(grow(disc, 1)):
        if (x * 2 + y * 3) % 5 < 3:
            s.set(x, y, 0)
    for i in range(24):                                             # rays of blankness
        a = i * math.pi / 12 + .13
        if math.sin(a) > 0.5 or (math.sin(a) < -0.8):
            continue
        r0, r1 = (21, 27) if i % 2 else (17, 28)
        s.ln([(c + math.cos(a) * r0 * 1.1, 28 + math.sin(a) * r0), (c + math.cos(a) * r1 * 1.1, 28 + math.sin(a) * r1)], "d")
    # what is left of the world: hills, a tower, pines, fraying upward into nothing
    land = P([(0, 63), (0, 51), (6, 48), (12, 51), (18, 49), (22, 53), (40, 53), (45, 48), (52, 51), (58, 47), (63, 50), (63, 63)])
    s.put(land, "4", "7", "2", o="0")
    s.put(R(4, 40, 7, 48), "3", "6", o="0"); s.put(P([(3, 40), (8, 40), (5.5, 36)]), "2", o="0"); s.px(5, 43, "f"); s.px(6, 46, "f")
    for x, yy in ((48, 44), (52, 46), (56, 42), (60, 45)):
        s.put(P([(x, yy), (x - 2, yy + 5), (x + 2, yy + 5)]), "1", o="0")
    for x in range(64):                                             # it is being rubbed out from the top down
        for y in range(34, 60):
            v = s.get(x, y)
            if v < 0 or v == 15:
                continue
            lvl = 4 if y < 46 else 3 if y < 50 else 2 if y < 54 else 1 if y < 58 else 0
            pat = ((x % 2 == 0 and y % 2 == 0), ) 
            hit = (lvl == 4 and (x + y) % 2 == 0) or (lvl == 3 and (x + y) % 2 == 0 and y % 2 == 0)
            if hit:
                s.set(x, y, 15)
    for x0, x1, y in ((1, 9, 55), (46, 62, 56), (3, 14, 59), (50, 60, 60)):
        s.ln([(x0, y), (x1, y)], "7")
    for x, y in ((2, 52), (9, 53), (46, 52), (55, 53), (61, 54)):
        s.px(x, y, "1")
    for x0, y0 in ((8, 31), (12, 27), (50, 39), (55, 35), (46, 36)):     # words lifting off the land
        s.scr(x0, x0 + 4, y0, "5", x0)
    # the Author
    coat = P([(21, 29), (26, 25), (37, 25), (42, 29), (43, 45), (49, 61), (12, 61), (20, 45)])
    coat |= P([(20, 45), (7, 58), (12, 61)])                         # coat-tail blown out
    s.put(coat, "7", "a", "4", k=2)
    s.ln([(31, 36), (31, 61)], "2"); s.ln([(32, 36), (32, 61)], "9")
    for y in (40, 46, 52, 58):
        s.px(34, y, "1"); s.px(34, y + 1, "d")
    for x0, x1 in ((22, 16), (26, 23), (39, 42), (43, 47)):
        s.ln([(x0, 47), (x1, 60)], "4")
    s.ln([(18, 49), (10, 58)], "a")
    s.put(R(12, 60, 49, 61), "4", "6", "2", o=None)
    s.put(P([(27, 25), (36, 25), (33, 37), (30, 37)]), "2", "5", "0")       # waistcoat
    s.put(P([(28, 25), (35, 25), (31.5, 31)]), "f", "f", "c")
    s.put(P([(26, 25), (29, 25), (30, 37), (23, 31)]), "a", "d", "7")       # lapels
    s.put(P([(37, 25), (34, 25), (33, 37), (40, 31)]), "8", "b", "5")
    s.put(R(39, 31, 42, 51), "e", "f", "b"); s.ln([(39, 47), (42, 47)], "2"); s.ln([(39, 49), (42, 49)], "2")   # stole
    s.put(R(21, 31, 24, 51), "e", "f", "b"); s.ln([(21, 47), (24, 47)], "2"); s.ln([(21, 49), (24, 49)], "2")
    # left arm (ours): the open book of the world, its pages going blank
    s.put(L([(22, 30), (15, 37), (15, 46)], 6), "7", "a", "4", k=1)
    s.put(R(12, 46, 18, 48), "1", "3", o="0")
    s.put(E(15, 50, 3, 2.2), "e", "f", "b"); s.pxs([(13, 51), (15, 52), (17, 51)], "0")
    lp = P([(3, 36), (14, 39), (14, 47), (3, 44)]); rp = P([(15, 39), (26, 36), (26, 44), (15, 47)])
    s.put(P([(3, 44), (14, 47), (15, 47), (26, 44), (26, 46), (15, 49), (14, 49), (3, 46)]), "3", "6", "1")
    s.put(lp, "f", "f", "d"); s.put(rp, "f", "f", "d")
    for i, y in enumerate((38, 40, 42)):
        s.ln([(5, y), (8, y + 1)], "2"); s.ln([(10, y + 1), (12, y + 2)], "2")
    s.ln([(17, 41), (19, 40)], "9"); s.px(22, 39, "c")                # the facing page already blank
    # right arm (ours) raised: the Pen, held like a sceptre
    s.put(L([(41, 30), (49, 34), (53, 28)], 6), "7", "a", "4", k=1)
    s.put(R(50, 24, 56, 26), "1", "3", o="0"); s.pxs([(51, 27), (55, 27), (55, 28)], "1")
    s.put(L([(53, 24), (56, 10)], 3), "3", "7", "1")
    s.put(P([(53, 11), (60, 10), (58.5, 0)]), "f", "f", "b"); s.ln([(57, 4), (57, 9)], "0"); s.put(R(56, 9, 57, 10), "0", o=None)   # the nib
    s.put(E(54, 21, 3.2, 2.8), "e", "f", "b"); s.ln([(52, 20), (56, 20)], "9"); s.ln([(52, 22), (56, 22)], "9")
    for x, y in ((51, 4), (62, 14)):                                  # it shines
        s.pxs([(x, y - 2), (x, y - 1), (x, y + 1), (x, y + 2), (x - 2, y), (x - 1, y), (x + 1, y), (x + 2, y)], "0")
    # collar, head, crown
    s.put(P([(26, 23), (31, 23), (29, 28)]), "d", "f", "a"); s.put(P([(37, 23), (32, 23), (34, 28)]), "b", "d", "8")
    s.blit(24, 6, VAEL_HEAD_BIG)
    crown = R(24, 5, 39, 8)
    for x in (25, 28.25, 31.5, 34.75, 38):
        crown |= P([(x - 1.6, 5), (x + 1.6, 5), (x, -1 if x == 31.5 else 1)])
    s.put(crown, "f", "f", "c", k=1)
    s.ln([(24, 8), (39, 8)], "7"); s.pxs([(26, 6), (27, 6), (31, 6), (32, 6), (36, 6), (37, 6)], "0")
    s.pxs([(31, 2), (32, 2)], "8")


@sprite("mon.editor", 64)
def editor(s):
    c = 31.5
    # the great robe
    robe = P([(7, 62), (13, 34), (20, 22), (43, 22), (50, 34), (56, 62)])
    s.put(robe, "3", "6", "1", k=3)
    for x0, x1 in ((17, 12), (22, 19), (41, 44), (46, 51)):
        s.ln([(x0, 36), (x1, 61)], "1"); s.ln([(x0 + 1, 36), (x1 + 1, 61)], "6" if x0 < 30 else "2")
    # the stole: a galley proof, corrected
    stole = P([(26, 26), (37, 26), (39, 62), (24, 62)])
    s.put(stole, "e", "f", "b", o="0")
    for y in range(31, 61, 3):
        s.scr(27, 36, y, "7", y)
    s.ln([(27, 34), (36, 34)], "0"); s.ln([(27, 46), (33, 46)], "0"); s.ln([(29, 55), (37, 55)], "0")   # deletions
    s.ln([(30, 41), (31, 39), (32, 41)], "0")                         # a caret
    s.ln([(27, 50), (36, 52)], "0"); s.ln([(27, 52), (36, 50)], "0")
    # sleeves, wide, and pale hands
    for a in (-1, 1):
        slv = P([(c + a * 10, 24), (c + a * 20, 28), (c + a * 28, 44), (c + a * 21, 49), (c + a * 15, 38)])
        s.put(slv, "4", "7", "1", k=2)
        s.put(P([(c + a * 28, 44), (c + a * 21, 49), (c + a * 20, 46), (c + a * 26, 42)]), "9", "c", "6")
        s.ln([(c + a * 14, 30), (c + a * 21, 42)], "1")
    # the pen (our left): a quill tall as he is, nib down
    s.put(L([(8, 20), (8, 55)], 2.4), "d", "f", "8")
    vane = P([(8, 0), (12, 5), (13, 14), (11, 24), (8, 27), (5, 24), (3, 14), (4, 5)])
    s.put(vane, "e", "f", "b", k=2)
    s.ln([(8, 2), (8, 26)], "5")
    for y in range(5, 24, 3):
        s.ln([(8, y + 2), (4 if y < 20 else 6, y)], "8"); s.ln([(8, y + 2), (12 if y < 20 else 10, y)], "8")
    s.cut(R(11, 9, 13, 10) | R(3, 16, 4, 17)); s.pxs([(11, 9), (4, 16)], "0"); s.pxs([(11, 11), (5, 18), (12, 8), (4, 15)], "0")
    s.put(P([(6, 54), (10, 54), (8, 63)]), "f", "f", "9"); s.ln([(8, 56), (8, 60)], "0")
    s.put(E(8, 46, 4.5, 4), "e", "f", "b"); s.ln([(5, 45), (11, 45)], "9"); s.ln([(5, 47), (11, 47)], "9")
    # the knife (our right): a scraping blade, edge up
    blade = P([(53, 44), (57, 44), (59, 22), (56, 10), (53, 22)])
    s.put(blade, "e", "f", "a", k=1)
    s.ln([(56, 13), (56, 42)], "8"); s.px(57, 15, "f")
    s.put(R(51, 44, 59, 45), "3", "6"); s.put(R(54, 46, 56, 53), "2", "5")
    s.put(E(55, 47.5, 4.5, 4), "e", "f", "b"); s.ln([(52, 46), (58, 46)], "9"); s.ln([(52, 48), (58, 48)], "9")
    # mantle over the shoulders
    mantle = P([(15, 30), (20, 21), (43, 21), (48, 30), (40, 28), (c, 31), (23, 28)])
    s.put(mantle, "9", "c", "6", k=2)
    for x in range(17, 47, 3):
        y = max(yy for xx, yy in mantle if xx == x)
        s.px(x, y, "1")
    # the hood, and in it the blank circle
    hood = E(c, 13, 13, 12.5) | P([(19, 14), (44, 14), (46, 24), (17, 24)])
    s.put(hood, "3", "6", "1", k=3)
    s.put(P([(c, -1), (37, 3), (26, 3)]), "3", "6", "1")
    s.put(E(c, 13.5, 9.6, 9.6), "1", o=None)                           # the dark of the hood
    s.put(E(c, 13.5, 7.6, 7.6), "f", "f", "f", o="0")
    s.ln([(22, 6), (20, 12), (21, 19)], "8", sm=1); s.ln([(26, 3), (30, 2)], "8")
    s.put(E(c, 27.5, 2.5, 2.5), "f", o="0")                           # a blank seal at the throat
    # the hem is coming off the page
    for x in range(7, 57):
        if x % 4 < 2:
            s.px(x, 63, "0")
    s.dith({(x, y) for x, y in robe if y > 58 and not (24 <= x <= 39)}, None, 0)
    # correction marks adrift
    s.ln([(60, 56), (63, 59)], "0"); s.ln([(63, 56), (60, 59)], "0")
    s.ln([(0, 34), (2, 31), (4, 34)], "0")
    s.ln([(45, 4), (51, 4)], "0"); s.scr(44, 51, 6, "7", 2)


@sprite("mon.first_giant", 64)
def first_giant(s):
    ST = ("7", "a", "4")
    # the mountain that is half of him
    mt = P([(1, 62), (6, 44), (12, 30), (18, 14), (21, 8), (25, 16), (30, 26), (36, 62)])
    s.put(mt, *ST, k=3)
    s.put(P([(18, 14), (21, 8), (25, 16), (23, 19), (21, 16), (19, 20), (16, 19)]), "f", "f", "c", o=None)   # snow
    s.ln([(21, 20), (17, 34), (19, 44), (14, 60)], "4"); s.ln([(22, 20), (18, 34), (20, 44), (15, 60)], "a")
    s.ln([(10, 36), (8, 50), (10, 60)], "4")
    for x, y in ((6, 50), (10, 44), (13, 53), (4, 57), (24, 40), (9, 58)):   # pines, tiny
        s.put(P([(x, y - 4), (x - 2, y), (x + 2, y)]), "1", o=None); s.px(x, y + 1, "1")
    # torso
    torso = P([(24, 62), (26, 34), (32, 28), (50, 28), (56, 36), (55, 62)])
    s.put(torso, *ST, k=3)
    # right arm (ours) and fist on the ground
    s.put(E(53, 33, 8, 7), *ST, k=2)
    s.put(L([(56, 36), (59, 46), (57, 54)], 9, 8), *ST, k=2)
    s.put(R(51, 53, 62, 62), "8", "b", "5", k=2)
    for x in (54, 57, 60):
        s.ln([(x, 54), (x, 58)], "3")
    s.ln([(49, 38), (52, 44)], "4"); s.pxs([(57, 30), (55, 29)], "c")
    # head: brow like a cliff, beard of strata
    head = P([(29, 6), (36, 2), (46, 3), (51, 9), (51, 22), (46, 30), (41, 36), (35, 30), (30, 22)])
    s.put(head, "8", "b", "5", k=2)
    s.put(P([(29, 10), (52, 10), (51, 14), (40, 16), (30, 14)]), "5", "8", "2")       # brow
    s.put(R(33, 15, 37, 17), "0", o=None); s.put(R(43, 15, 47, 17), "0", o=None)
    s.put(R(34, 16, 36, 16), "f", o=None); s.put(R(44, 16, 46, 16), "f", o=None)      # eyes like lamps far down
    s.put(P([(39, 16), (42, 16), (43, 23), (38, 23)]), "9", "c", "6")                 # nose
    beard = P([(32, 24), (49, 24), (47, 34), (41, 41), (35, 34)])
    s.put(beard, "b", "e", "8", k=1)
    for y in (27, 30, 33, 36):
        s.ln([(34 + (y - 24) // 3, y), (47 - (y - 24) // 3, y)], "7")
    s.ln([(36, 25), (45, 25)], "0")                                   # mouth
    s.put(P([(33, 4), (36, 2), (46, 3), (48, 5), (40, 6)]), "f", "f", "c", o=None)    # snow on his head
    # the First Writing cut into his chest, alight
    runes = [[(31, 42), (31, 50)], [(31, 43), (34, 41)], [(31, 46), (34, 44)],
             [(38, 41), (41, 45), (38, 49), (35.5, 45), (38, 41)],
             [(45, 50), (45, 41)], [(42, 44), (45, 41), (48, 44)],
             [(33, 53), (36, 55), (33, 57), (36, 59)],
             [(40, 53), (44, 59)], [(44, 53), (40, 59)], [(42, 52), (42, 60)],
             [(49, 53), (49, 59)], [(47, 55), (51, 57)]]
    for rn in runes:
        s.ln([(x + 1, y + 1) for x, y in rn], "2")
    for rn in runes:
        s.ln(rn, "f")
    # cloud about the peak, rubble at the foot
    s.put(E(10, 18, 6, 2.5) | E(14, 16, 4, 2.5), "f", "f", "d", o="7")
    s.put(E(29, 5, 4, 2), "f", "f", "d", o="7")
    for x in (3, 22, 40, 47):
        s.put(E(x, 61.5, 2.5, 1.5), "8", "b", "5")


def mark(s, kind, x, y, c="0"):
    if kind == "caret":
        s.ln([(x, y + 3), (x + 2, y), (x + 4, y + 3)], c)
    elif kind == "x":
        s.ln([(x, y), (x + 3, y + 3)], c); s.ln([(x + 3, y), (x, y + 3)], c)
    elif kind == "dele":
        for p in edge(E(x + 2, y + 3, 2.2, 2.2)):
            s.set(p[0], p[1], col(c))
        s.ln([(x + 3, y + 1), (x + 6, y - 2), (x + 4, y - 3)], c)
    elif kind == "pil":
        s.put(R(x, y, x + 2, y + 2), c, o=None); s.ln([(x + 2, y), (x + 2, y + 6)], c); s.ln([(x + 4, y), (x + 4, y + 6)], c); s.ln([(x, y), (x + 5, y)], c)
    elif kind == "tick":
        s.ln([(x, y + 2), (x + 1, y + 4), (x + 5, y)], c)
    elif kind == "strike":
        s.scr(x, x + 7, y + 1, "7", x + y); s.ln([(x - 1, y + 1), (x + 8, y + 1)], c)
    elif kind == "hash":
        s.ln([(x + 1, y), (x + 1, y + 4)], c); s.ln([(x + 3, y), (x + 3, y + 4)], c); s.ln([(x, y + 1), (x + 4, y + 1)], c); s.ln([(x, y + 3), (x + 4, y + 3)], c)
    elif kind == "q":
        s.ln([(x, y + 1), (x + 1, y), (x + 2, y), (x + 3, y + 1), (x + 2, y + 3), (x + 2, y + 4)], c); s.px(x + 2, y + 6, c)
    elif kind == "stet":
        for i in range(0, 8, 2):
            s.px(x + i, y, c)


@sprite("mon.proofreader_boss", 64)
def proofreader_boss(s):
    c = 31.5
    # the storm: rings of swept lines
    for rr, col_ in ((29, "9"), (25, "b")):
        for x, y in edge(E(c, 32, rr, rr * .98)):
            a = math.atan2(y - 32, x - c)
            if int((a + math.pi) * 6) % 3 != 0 and 0 <= x < 64 and 0 <= y < 64:
                s.set(x, y, col(col_))
    # the giant pencil, across everything
    pen = L([(6, 60), (55, 9)], 4.2)
    s.put(pen, "d", "f", "9", k=1)
    s.put(P([(53, 7), (58, 10), (61, 2)]), "e", o="0"); s.put(P([(58, 4), (60, 6), (61, 2)]), "0", o="0")
    s.put(L([(6, 60), (9, 57)], 4.2), "6", "8", "3")
    # coat: tall, narrow
    coat = P([(24, 24), (39, 24), (41, 44), (46, 62), (17, 62), (22, 44)])
    s.put(coat, "3", "6", "1", k=2)
    s.ln([(31, 28), (31, 61)], "0"); s.ln([(32, 28), (32, 61)], "7")
    for y in (33, 39, 45, 51, 57):
        s.px(34, y, "e")
    s.ln([(23, 48), (19, 61)], "6"); s.ln([(40, 48), (44, 61)], "1")
    s.put(P([(27, 24), (36, 24), (31.5, 31)]), "f", "f", "c", o="0")
    s.ln([(31, 26), (31, 29)], "0"); s.ln([(32, 26), (32, 29)], "0")   # a black tie
    # four thin arms
    arms = [([(24, 26), (15, 30), (13, 40)], (13, 42)), ([(39, 26), (48, 22), (50, 14)], (50, 12)),
            ([(24, 30), (16, 40), (20, 49)], (21, 50)), ([(39, 30), (48, 34), (43, 41)], (42, 42))]
    for pts, (hx, hy) in arms:
        s.put(L(pts, 3.4, sm=1), "3", "6", "1")
        s.put(E(hx, hy, 2.6, 2.6), "e", "f", "b")
    s.put(L([(18, 47.5), (26, 39.2)], 4.2), "d", "f", "9", o=None)      # pencil passes over two hands' grip
    s.put(L([(38, 26.7), (46, 18.4)], 4.2), "d", "f", "9", o=None)
    # a red-pencilled proof in one hand, a blank page in another
    s.put(P([(8, 36), (16, 35), (17, 46), (9, 47)]), "f", "f", "d"); s.scr(10, 15, 38, "6", 1); s.ln([(10, 41), (15, 41)], "0"); s.scr(10, 15, 44, "6", 2)
    s.put(E(13, 42, 2.4, 2.4), "e", "f", "b")
    # neck and head: bald dome, enormous spectacles
    s.put(R(29, 18, 34, 24), "d", "f", "a")
    s.put(E(c, 11, 8, 9), "e", "f", "b", k=2)
    for a in (-1, 1):
        s.put(E(c + a * 5.5, 12, 5.2, 5.2), "f", "f", "f", o="0")
        for x, y in edge(E(c + a * 5.5, 12, 5.2, 5.2)):
            s.set(x, y, 0)
        s.ln([(c + a * 5.5 - 3, 13), (c + a * 5.5 - 1, 9)], "b")
        s.put(E(c + a * 5.5 + .5, 12.5, 1.2, 1.2), "0", o=None)
    s.ln([(30, 11), (33, 11)], "0")
    s.ln([(19, 11), (16, 9)], "0"); s.ln([(44, 11), (47, 9)], "0")
    s.ln([(29, 19), (34, 19)], "0"); s.px(28, 20, "0"); s.px(35, 20, "0")      # thin displeased mouth
    s.ln([(27, 3), (29, 2)], "f")
    # the marks themselves
    for kind, x, y in (("caret", 3, 8), ("x", 12, 3), ("dele", 20, 6), ("pil", 46, 30), ("tick", 54, 22), ("strike", 50, 45),
                       ("hash", 4, 22), ("q", 57, 34), ("x", 50, 55), ("caret", 2, 50), ("dele", 5, 28), ("tick", 40, 2),
                       ("stet", 48, 60), ("strike", 3, 16), ("x", 58, 14), ("hash", 56, 52), ("stet", 22, 2), ("q", 2, 40)):
        mark(s, kind, x, y, "0")
    for x in (19, 22, 41, 44):
        s.put(R(x - 2, 62, x + 3, 63), "1", o="0")
