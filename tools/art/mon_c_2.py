"""Monsters C, part 2: Asterane's court, the Redactors, the Margin."""
from mon_c_kit import *


@sprite("mon.faded_citizen", 32)
def faded_citizen(s):
    for a in (-1, 1):                                               # shuffling legs
        s.put(R(15.5 + a * 3.5 - 1.5, 25, 15.5 + a * 3.5 + 1.5, 29), "6", "8", "4")
        s.put(R(15.5 + a * 3.5 - 2.5 + a, 29, 15.5 + a * 3.5 + 2.5 + a, 30), "4", "6")
    tunic = P([(8, 15), (10, 13), (21, 13), (23, 15), (24, 26), (7, 26)])
    s.put(tunic, "9", "c", "6", k=2)
    s.put(P([(11, 17), (20, 17), (21, 26), (10, 26)]), "d", "e", "a", o="6")   # apron
    s.ln([(10, 20), (21, 20)], "6")
    s.put(L([(8, 15), (5, 20), (5, 25)], 3.2), "9", "c", "6")        # arm hanging
    s.put(E(5, 26.5, 1.8, 1.8), "c", "e", "9")
    s.put(L([(23, 15), (27, 18), (29, 14)], 3.2), "9", "c", "6")     # arm reaching for something
    s.put(E(29, 12.5, 1.8, 1.8), "c", "e", "9")
    s.put(E(15.5, 8, 6.5, 6.5), "c", "e", "9", k=2)                  # head
    s.put((E(15.5, 6.5, 7, 6) - E(15.5, 10.5, 6, 6)) | R(9, 3, 22, 4), "7", "a", "5")   # cap of hair
    # the face is smudged away: smears dragged to the right
    s.ln([(11, 8), (19, 8)], "9"); s.ln([(13, 9), (24, 9)], "a"); s.ln([(12, 11), (22, 11)], "a")
    s.ln([(23, 8), (26, 8)], "b"); s.ln([(24, 11), (27, 11)], "c"); s.pxs([(28, 9), (29, 11), (30, 9)], "c")
    s.pxs([(12, 8), (17, 8)], "6")
    s.dith(R(0, 22, 6, 31) | R(25, 24, 31, 31))
    s.dith({(x, y) for x, y in tunic if x < 10 and y > 20}, None, 1)


def blank_mask(s, cx, cy, rx, ry):
    s.put(E(cx, cy, rx, ry), "f", "f", "c", o="0")


@sprite("mon.scraper", 32)
def scraper(s):
    for a in (-1, 1):                                               # two pumice blades raised
        c = 15.5
        s.put(P([(c + a * 12, 1), (c + a * 15, 2), (c + a * 14, 14), (c + a * 11, 14)]), "b", "e", "8")
        s.pxs([(int(c + a * 13), 4), (int(c + a * 12.5), 7), (int(c + a * 13.5), 10), (int(c + a * 12), 12)], "6")
        s.put(R(c + a * 12.5 - 2.5, 14, c + a * 12.5 + 2.5, 15), "3", "6")
    rb, h = robed(s, robe=("4", "7", "2"), hood=("4", "7", "2"), face=("f", "f", "c"), hy=8.5, hr=5.5, hem=9, sh=7)
    for a in (-1, 1):
        c = 15.5
        s.put(L([(c + a * 7, 16), (c + a * 11, 20), (c + a * 12.5, 17)], 3.6), "4", "7", "2")
        s.put(E(c + a * 12.5, 16.5, 2, 2), "d", "f", "a")
    s.put(P([(15.5, 0), (19, 4), (12, 4)]), "4", "7", "2")           # hood peak
    s.ln([(12, 21), (19, 21)], "1"); s.put(R(14, 20, 17, 22), "9", "c", o="0")   # rope belt
    s.ln([(15, 23), (15, 29)], "2"); s.ln([(11, 24), (10, 29)], "2"); s.ln([(20, 24), (21, 29)], "2")
    s.ln([(13, 8), (14, 8)], "9"); s.ln([(17, 8), (18, 8)], "9")     # the mask has only the ghost of eyes
    s.put(R(11, 30, 14, 30), "1", o="0"); s.put(R(17, 30, 20, 30), "1", o="0")


@sprite("mon.expurgator", 32)
def expurgator(s):
    s.put(L([(24, 24), (24, 9)], 2.2), "5", "8", o="0")              # hammer haft
    ham = P([(17, 2), (19, 0), (29, 0), (31, 2), (31, 7), (29, 9), (19, 9), (17, 7)])   # the great eraser, corners worn round
    s.put(ham, "e", "f", "a", k=2)
    s.put(R(22, 8, 26, 10), "3", "6", "1")                            # iron collar on the haft
    s.pxs([(20, 3), (22, 6), (27, 3), (28, 6), (25, 4)], "b")
    s.pxs([(15, 1), (15, 4), (16, 9), (14, 7)], "7")                  # crumbs fly off it
    body = P([(1, 16), (5, 12), (20, 12), (26, 16), (27, 30), (1, 30)])
    s.put(body, "4", "7", "2", k=2)
    s.put(P([(7, 13), (17, 13), (19, 30), (5, 30)]), "d", "f", "a", o="1")     # white tabard
    s.scr(8, 16, 17, "6", 2); s.scr(8, 16, 20, "6", 3); s.scr(8, 16, 26, "6", 4)
    s.ln([(7, 23), (17, 23)], "0"); s.ln([(7, 24), (17, 24)], "0")             # one line struck out
    s.put(E(12, 8, 5.5, 6), "4", "7", "2", k=1)                      # small hooded head
    s.put(P([(12, 0), (15, 3), (9, 3)]), "4", "7", "2")
    blank_mask(s, 12, 8.5, 3.6, 4.2)
    s.put(L([(3, 16), (2, 23), (5, 26)], 6), "4", "7", "2")          # huge arms
    s.put(L([(24, 16), (26, 20), (25, 23)], 6), "4", "7", "2")
    s.put(E(6, 27, 3.2, 3), "d", "f", "a"); s.ln([(4, 27), (8, 27)], "8")
    s.put(E(24.5, 23.5, 3.2, 3), "d", "f", "a"); s.ln([(22, 23), (27, 23)], "8"); s.ln([(22, 25), (27, 25)], "8")
    s.ln([(2, 30), (26, 30)], "1")


@sprite("mon.blank_hound", 32)
def blank_hound(s):
    far = R(13, 20, 15, 29) | R(20, 21, 22, 29) | R(12, 28, 15, 29) | R(19, 28, 22, 29)
    s.put(far, "d", "e", "b")
    m = E(18, 16.5, 9, 5.2) | E(11, 16, 4.5, 6) | E(24.5, 18, 4.5, 5.5)            # body, chest, haunch
    m |= P([(8, 8), (14, 9), (15, 15), (8, 15)])                                    # neck
    m |= E(9.5, 7.5, 5, 4.5) | P([(1, 8), (6, 5), (9, 11), (2, 12)])                # head, long muzzle
    m |= P([(8, 4), (9, -1), (12, 4)]) | P([(12, 5), (15, 0), (15, 7)])             # ears up
    m |= R(8, 19, 11, 30) | R(6, 29, 11, 30) | R(25, 21, 28, 30) | R(23, 29, 28, 30)   # near legs
    m |= L([(27, 15), (30, 11), (30, 5)], 2.4, 1.4, sm=1)                           # tail
    m &= R(1, 0, 30, 30)
    s.put(m, "f", o="0")
    # it has no features: only the lines of its body, faintly
    s.ln([(12, 12), (13, 20)], "c"); s.ln([(21, 15), (24, 21)], "c"); s.ln([(12, 22), (23, 22)], "d")
    s.ln([(4, 11), (8, 11)], "d")
    for x, y in edge(E(9, 7, 1.6, 1.6)):
        s.set(x, y, col("d"))                                         # where an eye should be
    s.ln([(2, 31), (29, 31)], "9")


@sprite("mon.pryce", 48)
def pryce(s):
    c = 23.5
    coat = P([(12, 18), (35, 18), (40, 46), (7, 46)])
    s.put(coat, "3", "6", "1", k=2)
    s.put(P([(20, 18), (27, 18), (29, 46), (18, 46)]), "8", "b", "5", o="1")    # brocade front
    for y in range(22, 46, 4):
        s.pxs([(23, y), (24, y)], "e"); s.pxs([(20, y + 2), (27, y + 2)], "5")
    s.ln([(10, 40), (16, 41)], "6"); s.ln([(31, 41), (37, 40)], "1")
    s.put(R(7, 45, 40, 46), "9", "c", "6")                            # fur hem
    # arms: left behind a blank mask held up, right on a cane
    s.put(L([(13, 21), (8, 28), (8, 34)], 5.5), "3", "6", "1")
    s.put(R(6, 34, 11, 35), "d", "f", "a"); s.put(E(8, 38, 2.5, 2.5), "d", "f", "a")
    s.put(L([(34, 21), (40, 26), (41, 20)], 5.5), "3", "6", "1")
    s.put(R(39, 18, 44, 19), "d", "f", "a")
    s.put(E(41.5, 10, 5, 6.5), "f", "f", "c")                        # the mask in his hand: blank
    s.ln([(39, 9), (40, 9)], "c"); s.ln([(43, 9), (44, 9)], "c")
    s.put(E(41.5, 16.5, 2.5, 2.2), "d", "f", "a")
    s.put(L([(8, 39), (8, 47)], 1.6), "0", o="0"); s.put(E(8, 38, 2, 2), "c", "f", "8")   # cane
    # fur collar
    col_ = E(c, 19, 13, 5.5) | E(13, 20, 5, 5) | E(34, 20, 5, 5)
    s.put(col_, "e", "f", "b", k=2)
    for x, y in ((13, 18), (17, 21), (21, 17), (25, 21), (29, 17), (33, 20), (11, 22), (36, 22), (19, 23), (28, 23)):
        s.px(x, y, "1"); s.px(x, y + 1, "1")
    s.put(E(c, 25, 2.5, 2.5), "c", "f", "8"); s.px(23, 25, "3"); s.ln([(18, 22), (22, 24)], "8"); s.ln([(29, 22), (25, 24)], "8")
    # head: smooth, smiling
    s.put(R(21, 12, 26, 15), "c", "e", "9")
    s.put(E(c, 8.5, 6, 6.8), "e", "f", "b", k=2)
    s.put((E(c, 6, 6.6, 5.5) - E(c + 1, 10, 6, 6.5)) | R(18, 2, 28, 3), "2", "5", "0")   # slick hair
    s.ln([(19, 8), (22, 8)], "0"); s.ln([(25, 8), (28, 8)], "0")      # narrow eyes
    s.pxs([(21, 9), (26, 9)], "0"); s.pxs([(23, 10), (23, 11)], "b")
    s.ln([(20, 12), (21, 13), (26, 13), (27, 12)], "0")               # smile
    s.put(P([(22, 14), (25, 14), (23.5, 17)]), "3", o="0")           # goatee
    s.pxs([(17, 9), (30, 9)], "c")


@sprite("mon.censor_engine", 48)
def censor_engine(s):
    for x in (9, 23.5, 38):                                          # wheels
        s.put(E(x, 42.5, 4.5, 4.5), "4", "7", "2"); s.put(E(x, 42.5, 1.5, 1.5), "c", o="0")
    s.put(R(5, 37, 42, 40), "5", "8", "3")
    s.put(R(31, 2, 36, 12), "5", "8", "3"); s.put(R(30, 1, 37, 2), "7", "a")   # stack
    s.put(E(40, 3, 3, 2.5), "c", "e", "9", o="7"); s.put(E(44, 1.5, 2, 1.5), "d", o="9")
    body = R(7, 14, 40, 36) | E(23.5, 14, 16.5, 5)
    s.put(body, "9", "d", "6", k=2)
    for x in range(9, 40, 5):                                        # rivets
        s.px(x, 16, "4"); s.px(x, 34, "4")
    s.ln([(8, 19), (39, 19)], "6")
    # the eye on its stalk
    s.put(L([(16, 12), (14, 6)], 3), "6", "9", "4")
    s.put(E(13.5, 6, 6, 5.5), "8", "c", "5", k=1)
    s.put(E(13.5, 6, 3.8, 3.5), "f", "f", "c"); s.put(E(14, 6.3, 1.6, 1.6), "0", o=None); s.px(13, 5, "f")
    # the inking roller, dripping
    s.put(R(3, 26, 22, 31), "1", "5", "0"); s.ln([(5, 27), (19, 27)], "8")
    s.put(R(1, 27, 2, 30), "8", "b"); s.put(R(23, 27, 24, 30), "8", "b")
    s.put(L([(24, 28), (28, 24)], 2), "5", o="0")
    for x, l in ((6, 3), (11, 5), (17, 2)):
        s.put(R(x, 32, x, 32 + l), "0", o="0"); s.px(x, 32 + l, "0")
    # the paper it has seen, lines blacked out
    pap = P([(26, 21), (38, 21), (38, 33), (36, 35), (26, 35)])
    s.put(pap, "f", "f", "d")
    for y, x1, blk in ((23, 36, 0), (25, 36, 1), (27, 34, 1), (29, 36, 0), (31, 35, 1), (33, 33, 1)):
        if blk:
            s.ln([(28, y), (x1, y)], "0")
        else:
            s.scr(28, x1, y, "7", y)
    # gauge, pipes
    s.put(E(32, 16, 2.2, 2.2), "f", o="0"); s.px(32, 16, "0"); s.px(33, 15, "0")
    s.ln([(9, 22), (9, 24), (24, 24)], "5"); s.ln([(9, 21), (24, 21)], "c")
    s.put(L([(41, 24), (45, 24), (45, 34), (42, 34)], 2), "6", "9", o="0")


@sprite("mon.eraser", 32)
def eraser(s):
    for a in (-1, 1):                                               # hands blazing white
        c = 15.5
        hx, hy = c + a * 11.5, 9
        for i in range(8):
            ang = i * math.pi / 4
            s.ln([(hx + math.cos(ang) * 4.6, hy + math.sin(ang) * 4.6), (hx + math.cos(ang) * 6.5, hy + math.sin(ang) * 6.5)], "3")
        s.put(E(hx, hy, 3.6, 3.6), "f", o="3")
    rb, h = robed(s, robe=("b", "e", "8"), hood=("b", "e", "8"), face=("f", "f", "d"), hy=9, hr=5.5, hem=9, sh=7)
    for a in (-1, 1):
        c = 15.5
        s.put(L([(c + a * 7, 16), (c + a * 11, 17), (c + a * 11.5, 12)], 3.6), "b", "e", "8")
    s.put(R(14, 15, 17, 30), "4", "6", "2", o=None)                   # dark stole down the front
    s.ln([(13, 15), (13, 30)], "0"); s.ln([(18, 15), (18, 30)], "0")
    s.put(E(15.5, 20, 1.6, 1.6), "f", o="0")
    s.put(P([(15.5, 0), (19, 4), (12, 4)]), "b", "e", "8")
    s.ln([(10, 24), (9, 29)], "7"); s.ln([(21, 24), (22, 29)], "7")
    s.ln([(13, 9), (18, 9)], "c")
    for a in (-1, 1):                                               # hand cores stay pure white
        s.put(E(15.5 + a * 11.5, 9, 2.6, 2.6), "f", o=None)


@sprite("mon.ghost_courtier", 32)
def ghost_courtier(s):
    O = "3"
    gown = P([(11, 15), (20, 15), (27, 29), (23, 31), (19, 29), (15.5, 31), (12, 29), (8, 31), (4, 29)])
    s.put(gown, "c", "e", "9", o=O, k=2)
    for x0, x1 in ((13, 9), (15.5, 15.5), (18, 22)):
        s.ln([(x0, 20), (x1, 28)], "9")
    s.ln([(8, 24), (23, 24)], "a"); s.pxs([(7, 26), (11, 27), (15, 27), (20, 27), (24, 26)], "f")
    s.put(P([(11, 15), (20, 15), (18, 20), (13, 20)]), "8", "b", "6", o=O)   # bodice
    s.pxs([(15, 16), (16, 18)], "f")
    s.put(L([(10, 16), (6, 20), (8, 24)], 3), "c", "e", "9", o=O)
    s.put(E(8.5, 25, 1.6, 1.6), "f", o=O)
    s.put(E(9.5, 7, 3, 3.4), "e", "f", "b", o=O, m2=True)            # piled white hair
    s.put(E(15.5, 4.5, 5.5, 4.5), "e", "f", "b", o=O)
    s.put(E(15.5, 1.5, 2.5, 2), "e", "f", "b", o=O)
    s.pxs([(13, 3), (17, 5), (11, 6), (19, 3)], "9")
    s.put(E(15.5, 10.5, 4.6, 4.8), "f", "f", "c", o=O)               # face
    s.ln([(12, 10), (14, 10)], "0"); s.ln([(17, 10), (19, 10)], "0")  # haughty shut eyes
    s.pxs([(12, 9), (19, 9)], "0"); s.px(18, 13, "0")                 # lashes, a beauty spot
    s.ln([(15, 13), (16, 13)], "5")
    s.put(L([(21, 16), (24, 19), (23, 22)], 3), "c", "e", "9", o=O)   # arm with the fan
    fan = P([(22, 22), (17, 15), (20, 11), (25, 10), (29, 12), (31, 17)])
    s.put(fan, "f", "f", "c", o="0")
    for tx, ty in ((18, 15), (21, 12), (25, 11), (28, 13), (30, 17)):
        s.ln([(22, 21), (tx, ty)], "6")
    s.px(22, 22, "0")
    s.dith(R(0, 26, 31, 31) & gown)


@sprite("mon.lost_name", 32)
def lost_name(s):
    # a name-strip adrift, its ends curling
    strip = P([(2, 6), (9, 4), (16, 5), (23, 4), (29, 6), (30, 25), (23, 23), (16, 24), (9, 23), (1, 25)])
    s.put(strip, "e", "f", "b", k=1)
    s.put(P([(1, 25), (4, 24), (3, 29)]), "b", "d", "8"); s.put(P([(30, 25), (27, 24), (28, 29)]), "9", "b", "7")
    # the word, in heavy letters nobody can read any more
    INK = "1"
    def word(y0, y1):
        h = y1 - y0
        s.ln([(4, y0), (4, y1)], INK, 2); s.ln([(4, y0), (7, y0 + h * .4), (5, y0 + h * .7)], INK)
        s.ln([(9, y0), (9, y1), (12, y1)], INK, 2); s.ln([(12, y0), (12, y0 + h * .5)], INK)
        s.ln([(15, y0), (15, y1)], INK, 2); s.ln([(14, y0), (18, y0)], INK); s.ln([(18, y0 + h * .4), (18, y1)], INK)
        s.ln([(20, y0), (23, y0), (20, y1), (23, y1)], INK, 1.6)
        s.ln([(26, y0), (26, y1)], INK, 2); s.ln([(26, y0 + h * .6), (28, y0 + h * .2)], INK)
    word(7, 12)
    for x0, x1 in ((4, 7), (9, 13), (15, 18), (20, 23), (26, 28)):  # only the feet of the letters below
        s.ln([(x0, 21), (x1, 21)], INK); s.ln([(x0, 19), (x0, 21)], INK)
    # it has split along its middle into a mouth
    for x in range(2, 30):
        ph = (x - 2) % 4
        up = 14 + (0, 1, 2, 1)[ph]
        dn = 18 - (2, 1, 0, 1)[ph]
        for y in range(up, dn + 1):
            s.set(x, y, 0)
        s.set(x, up - 1, 15); s.set(x, dn + 1, 15)
    s.ln([(2, 14), (2, 18)], "0"); s.ln([(29, 14), (29, 18)], "0")
    s.pxs([(8, 16), (16, 16), (24, 16)], "5")
    # the dots of two letters are its eyes
    s.put(E(7.5, 1.8, 2, 1.8), "f", o="0"); s.put(E(22.5, 1.8, 2, 1.8), "f", o="0"); s.pxs([(8, 2), (22, 2)], "0")
    # ink runs from it
    for x, l in ((6, 3), (13, 4), (19, 2), (25, 3)):
        y0 = max(y for xx, y in strip if xx == x) + 2
        s.ln([(x, y0), (x, y0 + l)], "1"); s.px(x, y0 + l + 1, "0")


@sprite("mon.erased_thing", 32)
def erased_thing(s):
    body = E(15.5, 16, 10, 11) | E(15.5, 24, 12, 6)
    s.put(body, "5", "8", "2", k=2)
    for a in (-1, 1):
        c = 15.5
        arm = L([(c + a * 9, 14), (c + a * 13, 18), (c + a * 12, 25)], 4.5, 3.5, sm=1)
        s.put(arm, "5", "8", "2")
        for d in (-2, 0, 2):
            s.put(P([(c + a * 12 + d - 1, 25), (c + a * 12 + d + 1, 25), (c + a * (12 - .5) + d * 1.4, 30)]), "f", "f", "c")
    s.put(P([(7, 7), (5, 1), (11, 5)]), "5", "8", "2"); s.put(P([(24, 7), (26, 1), (20, 5)]), "5", "8", "2")
    s.put(E(11, 12, 2.6, 2.6), "f", o="0"); s.px(11, 12, "0"); s.px(12, 12, "0")
    s.put(E(20.5, 12, 2.6, 2.6), "f", o="0"); s.px(20, 12, "0")
    s.put(P([(9, 18), (22, 18), (20, 23), (11, 23)]), "0", o="0")
    for x in (10, 13, 16, 19):
        s.put(P([(x, 18), (x + 2, 18), (x + 1, 21)]), "f", o=None)
    # rubbed out: broad diagonal strokes of the rubber take most of it away
    for k0, wd in ((14, 5), (27, 6), (41, 5)):
        for y in range(32):
            for x in range(32):
                d = x + y - k0
                if 0 <= d < wd and s.get(x, y) >= 0 and not (y > 24 and (x < 9 or x > 22)):
                    if d in (0, wd - 1):
                        s.set(x, y, 12 if (x - y) % 4 else 9)
                    else:
                        s.set(x, y, -1 if (x - y) % 5 else 13)
    # crumbs of rubber
    s.pxs([(3, 9), (27, 12), (29, 8), (2, 21), (16, 30), (19, 31), (13, 31)], "7")
    s.pxs([(4, 10), (28, 13), (17, 31)], "3")


@sprite("mon.footnote_fiend", 32)
def footnote_fiend(s):
    for a in (-1, 1):                                               # bat wings
        c = 15.5
        s.put(P([(c + a * 4, 18), (c + a * 14, 11), (c + a * 15, 20), (c + a * 12, 18), (c + a * 11, 22), (c + a * 8, 20), (c + a * 5, 23)]), "5", "8", "3")
        s.ln([(c + a * 5, 19), (c + a * 13, 13)], "2")
    s.put(L([(18, 26), (24, 28), (27, 24), (25, 21)], 1.6, sm=1), "3", o="0")   # tail
    s.put(P([(24, 22), (27, 19), (27, 23)]), "3", o="0")
    s.put(E(15.5, 22.5, 4.5, 5), "4", "7", "2")                      # little body
    s.put(E(15.5, 24, 2.3, 3), "9", o=None)
    for a in (-1, 1):
        c = 15.5
        s.put(L([(c + a * 2.5, 27), (c + a * 3, 30)], 2), "4", o="0"); s.put(R(c + a * 3.5 - 1.5, 30, c + a * 3.5 + 1.5, 30), "2", o="0")
    s.put(L([(11, 21), (7, 24), (6, 22)], 2), "4", "7", o="0")
    # the asterisk head
    star = set()
    for i in range(3):
        ang = math.pi / 2 + i * math.pi / 3
        dx, dy = math.cos(ang) * 8.5, math.sin(ang) * 8.5
        star |= L([(15.5 - dx, 9.5 - dy), (15.5 + dx, 9.5 + dy)], 4.2)
    star |= E(15.5, 9.5, 4.5, 4.5)
    star = {(x, y) for x, y in star if y >= 1}
    s.put(star, "2", "6", "0")
    s.put(E(13, 8.5, 1.7, 2), "f", o=None, m2=True)
    s.pxs([(13, 9)], "0", m2=True)
    s.ln([(12, 12), (14, 13), (17, 13), (19, 12)], "f")
    s.pxs([(13, 12), (18, 12)], "f")
    # a tiny fork
    s.ln([(6, 13), (6, 23)], "0"); s.pxs([(4, 12), (4, 13), (8, 12), (8, 13), (5, 14), (7, 14), (6, 12)], "0")
    s.pxs([(27, 29), (28, 30)], "5"); s.scr(21, 30, 31, "7", 2)


@sprite("mon.negative", 32)
def negative(s):
    c = 15.5
    s.put(E(c, 29.5, 11, 2), "f", o="0")                              # its shadow is white
    m = E(c, 7.5, 6.2, 6.5)                                           # a person, all of one piece
    m |= P([(9, 14), (22, 14), (23, 23), (8, 23)])
    m |= L([(9, 15), (5, 19), (5, 24)], 3.6) | L([(22, 15), (26, 19), (26, 24)], 3.6)
    m |= R(10, 23, 14, 29) | R(17, 23, 21, 29) | R(9, 28, 14, 29) | R(17, 28, 22, 29)
    s.put(m, "1", "0", "f", k=1)                                      # lit from the wrong side
    hair = (E(c, 6, 7, 6) - E(c, 10.5, 6, 6)) | P([(8, 4), (6, 1), (11, 2)]) | P([(15, 2), (17, -1), (19, 2)])
    s.put(hair, "f", "f", "c", o="0")                                 # white hair
    s.ln([(9, 19), (22, 19)], "f"); s.ln([(15, 14), (15, 18)], "9"); s.ln([(15, 23), (15, 27)], "f")
    s.pxs([(12, 9), (13, 9), (18, 9), (19, 9)], "6")                  # no face: two dull marks
    s.ln([(9, 23), (22, 23)], "6")


@sprite("mon.draft_horror", 48)
def draft_horror(s):
    r = random.Random(5)
    PEN = "3"
    def sk(mask, fill="f"):
        s.put(mask, fill, o=PEN)
    # limbs, too many, of several attempts
    limbs = [([(14, 28), (6, 34), (3, 44)], 4), ([(33, 28), (41, 33), (44, 44)], 4), ([(18, 34), (15, 41), (16, 46)], 4),
             ([(29, 34), (32, 41), (31, 46)], 4), ([(12, 20), (4, 16), (2, 8)], 3.4), ([(35, 20), (43, 15), (45, 6)], 3.4),
             ([(14, 14), (9, 6), (11, 1)], 3), ([(34, 25), (44, 25), (46, 30)], 3)]
    for pts, w in limbs:
        sk(L(pts, w, w - 1, sm=1))
    for hx, hy in ((2, 8), (45, 6), (11, 1)):                        # claws on some, a circle 'hand' on others
        for d in (-2, 0, 2):
            s.ln([(hx, hy), (hx + d, hy - 4)], "0")
    for hx, hy in ((3, 45), (44, 45), (16, 46), (31, 46)):
        sk(E(hx, hy, 3, 1.6))
    for x, y in edge(E(46, 31, 3, 3)):
        s.set(x, y, col("8"))
    body = E(23.5, 24, 12, 12) | E(23.5, 14, 9, 8)
    sk(body)
    for x, y in edge(E(24.5, 25, 12, 12)) | edge(E(22, 13, 9, 8)):   # second, wobbly line of the sketch
        if (x + y) % 4 != 0 and s.get(x, y) in (15, -1):
            s.set(x, y, col("9"))
    # three eyes, none alike; a mouth tried twice
    s.put(E(19, 12, 3, 3), "f", o="0"); s.put(E(19.5, 12.5, 1.2, 1.2), "0", o=None)
    s.put(E(27, 11, 2, 2.6), "f", o="0"); s.px(27, 11, "0")
    s.put(E(25, 18, 1.5, 1.5), "f", o="0"); s.px(25, 18, "0")
    s.put(P([(16, 23), (32, 22), (29, 29), (19, 29)]), "1", o="0")
    for x in range(17, 31, 3):
        s.put(P([(x, 23), (x + 2, 23), (x + 1, 26)]), "f", o=None)
    s.ln([(15, 31), (20, 33), (28, 33), (33, 30)], "8", sm=1)
    # hatching begun on one side
    for i in range(6):
        s.ln([(29 + i, 14 + i * 2), (33, 12 + i * 2 + 2)], "7")
    for x, y in list(body):
        if x > 28 and (x - y) % 3 == 0 and s.get(x, y) == 15 and y > 14 and y < 34:
            s.set(x, y, col("9"))
    # and then scribbled out
    pts = [(5, 12)]
    y = 12
    for i in range(5):
        y += 5
        pts.append((43 - (i % 2) * 36 + r.randint(-2, 2), y + r.randint(-2, 2)))
    s.ln(pts, "2")
    s.ln([(30, 2), (42, 12)], "1"); s.ln([(42, 2), (30, 12)], "1")    # a cross in the corner
    s.scr(2, 9, 47, "7", 4)


@sprite("mon.angel", 48)
def angel(s):
    c = 23.5
    W = ("e", "f", "b")
    # six wings, as the old books draw them: two raised, two spread, two folded over the feet
    up = P([(20, 17), (15, 4), (9, 0), (4, 5), (7, 13), (15, 20)])
    mid = P([(19, 18), (8, 15), (1, 19), (1, 26), (9, 29), (19, 25)])
    s.put(up, *W, m2=True, k=2)
    s.put(mid, *W, m2=True, k=2)
    for i in range(4):                                              # feathers
        s.ln([(6 + i * 2.6, 3 + i * 1.2), (9 + i * 2.4, 12 + i * 1.6)], "7", m2=True)
        s.ln([(3 + i * 4, 19 + i * .3), (4 + i * 4, 27 - i * .5)], "7", m2=True)
    for sx, sy in ((6, 6), (9, 3), (2, 22), (2, 25)):
        s.px(sx, sy, "0", m2=True)
    for ex, ey in ((10, 7), (9, 22)):                               # eyes in the wings
        s.put(E(ex, ey, 2.4, 1.8), "f", o="0", m2=True); s.put(R(ex, ey, ex, ey), "0", o=None, m2=True)
    robe = P([(18, 18), (29, 18), (31, 40), (16, 40)])
    s.put(robe, "8", "b", "5", k=2)
    s.ln([(23, 30), (23, 39)], "5"); s.ln([(24, 30), (24, 39)], "b")
    low = P([(19, 26), (12, 31), (13, 41), (22, 46), (23, 34)])
    s.put(low, *W, m2=True, k=2)
    for i in range(4):
        s.ln([(14 + i * 2.5, 32 + i * .4), (16 + i * 2, 42 + i)], "7", m2=True)
    s.put(R(20, 19, 27, 20), "3", "6", o="0"); s.pxs([(22, 19), (25, 19)], "f")     # collar
    # hands pressed together
    s.put(P([(22, 22), (25, 22), (25, 29), (22, 29)]), "e", "f", "b"); s.ln([(23, 23), (23, 28)], "7")
    s.put(L([(19, 21), (20, 27), (22, 28)], 2.4), "8", "b", "5"); s.put(L([(28, 21), (27, 27), (25, 28)], 2.4), "8", "b", "5")
    # halo, head
    halo = E(c, 9, 8.5, 8.5) - E(c, 9, 6.5, 6.5)
    s.put(halo, "f", "f", "c")
    for i in range(12):
        a = i * math.pi / 6
        s.px(int(round(c + math.cos(a) * 7.5)), int(round(9 + math.sin(a) * 7.5)), "6")
    s.put(E(c, 10.5, 5.2, 5.6), "e", "f", "b")
    s.put((E(c, 9, 5.8, 5.2) - E(c, 12.5, 5, 5.5)), "6", "9", "4")
    s.ln([(20, 11), (22, 11)], "0"); s.ln([(25, 11), (27, 11)], "0")      # serene shut eyes
    s.pxs([(20, 10), (27, 10)], "0"); s.pxs([(23, 14), (24, 14)], "5")
    # the margin it is drawn in: a ruled line and vine curls
    s.ln([(2, 46), (45, 46)], "0"); s.ln([(2, 47), (45, 47)], "9")
    s.ln([(3, 45), (1, 41), (3, 37), (6, 39), (5, 42)], "3", sm=1); s.ln([(44, 45), (46, 41), (44, 37), (41, 39), (42, 42)], "3", sm=1)
    s.pxs([(4, 36), (43, 36)], "0")


@sprite("mon.margin_warden", 64)
def margin_warden(s):
    c = 31.5
    robe = P([(10, 22), (18, 14), (45, 14), (53, 22), (60, 62), (3, 62)])
    s.put(robe, "5", "8", "2", k=3)
    # folds
    for x0, x1 in ((14, 9), (22, 19), (41, 44), (49, 54)):
        s.ln([(x0, 30), (x1, 61)], "2"); s.ln([(x0 + 1, 30), (x1 + 1, 61)], "7" if x0 < 30 else "3")
    # the page down his front: ruled margins and lines of writing
    page = P([(24, 22), (39, 22), (42, 62), (21, 62)])
    s.put(page, "e", "f", "b", o="1")
    s.ln([(26, 23), (24, 61)], "6"); s.ln([(27, 23), (25, 61)], "6")
    for y in range(27, 60, 4):
        s.scr(29, 38 + (y - 27) // 12, y, "5", y)
    s.put(R(29, 43, 36, 43), "0", o=None); s.put(R(29, 51, 39, 51), "0", o=None)
    # hood and the dark inside it
    hood = E(c, 13, 13, 12.5) | P([(18, 14), (45, 14), (49, 24), (14, 24)])
    s.put(hood, "5", "8", "2", k=3)
    s.put(P([(c, -1), (37, 4), (26, 4)]), "5", "8", "2")
    s.put(E(c, 14.5, 8.5, 9), "0", o="1")
    s.put(E(27.5, 13.5, 2.4, 1.6), "f", o=None); s.put(E(35.5, 13.5, 2.4, 1.6), "f", o=None)
    s.pxs([(28, 13), (36, 13)], "0")
    s.ln([(26, 19), (37, 19)], "4"); s.pxs([(28, 20), (31, 20), (34, 20)], "4")       # a grille of teeth, faint
    # iron collar and chain
    s.put(R(20, 24, 43, 26), "9", "c", "6")
    for x in range(22, 43, 4):
        s.px(x, 25, "2")
    # arms and great hands
    s.put(L([(11, 24), (6, 34), (10, 42)], 10, 8, sm=1), "5", "8", "2", k=2)
    s.put(L([(52, 24), (57, 32), (54, 40)], 10, 8, sm=1), "5", "8", "2", k=2)
    s.put(E(11, 44, 5, 4.5), "c", "f", "9", k=1); s.ln([(8, 44), (8, 47)], "6"); s.ln([(11, 45), (11, 48)], "6"); s.ln([(14, 44), (14, 47)], "6")
    s.put(E(53, 41, 5, 4.5), "c", "f", "9", k=1); s.ln([(50, 41), (50, 44)], "6"); s.ln([(53, 42), (53, 45)], "6"); s.ln([(56, 41), (56, 44)], "6")
    # staff with a locked lantern-cage in the right hand
    s.put(L([(55, 6), (53, 62)], 2), "3", "6", o="0")
    s.put(R(51, 2, 59, 10), "8", "b", "5"); s.put(R(53, 4, 57, 8), "f", o="0"); s.ln([(55, 3), (55, 9)], "0")
    s.put(E(53, 41, 5, 4.5) & R(48, 39, 58, 44), "c", "f", "9", o=None)
    # the ring of keys that are quills
    ring = E(11, 50, 5, 4.5) - E(11, 50, 3.2, 2.7)
    s.put(ring, "c", "f", "8")
    for bx, tx in ((8, 3), (11, 11), (14, 19)):
        q = P([(bx, 53), (tx - 2.5, 55), (tx - 2, 60), (tx, 61), (tx + 2, 60), (tx + 2.5, 55)])
        s.put(q, "f", "f", "c")
        s.ln([(bx, 54), (tx, 60)], "6")
        s.ln([(tx - 1, 57), (tx - 2, 58)], "9"); s.ln([(tx + 1, 57), (tx + 2, 58)], "9")
        s.put(P([(tx - 1, 61), (tx + 1, 61), (tx, 63)]), "0", o="0")
    s.put(E(11, 44, 5, 4.5) & R(5, 40, 17, 47), "c", "f", "9", o=None)
    s.ln([(8, 45), (8, 47)], "6"); s.ln([(11, 45), (11, 47)], "6"); s.ln([(14, 45), (14, 47)], "6")
