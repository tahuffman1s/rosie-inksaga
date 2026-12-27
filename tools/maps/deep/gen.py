#!/usr/bin/env python3
# Generates data/maps/deep_towns.map (Cinderfoot, Gravenhold and their interiors).
import sys
OUT = '/home/user/rosie-inksaga/data/maps/deep_towns.map'
out = []


class Canvas:
    def __init__(s, w, h, fill='.'):
        s.w, s.h = w, h
        s.g = [[fill] * w for _ in range(h)]

    def put(s, x, y, ch):
        assert 0 <= x < s.w and 0 <= y < s.h, (x, y)
        s.g[y][x] = ch

    def get(s, x, y):
        return s.g[y][x]

    def rect(s, x0, y0, x1, y1, ch):
        for y in range(y0, y1 + 1):
            for x in range(x0, x1 + 1):
                s.put(x, y, ch)

    def hl(s, x0, x1, y, ch=':'):
        s.rect(min(x0, x1), y, max(x0, x1), y, ch)

    def vl(s, x, y0, y1, ch=':'):
        s.rect(x, min(y0, y1), x, max(y0, y1), ch)

    def house(s, x, y, w, door_dx, sym, roof=2, wins=()):
        s.rect(x, y, x + w - 1, y + roof - 1, 'r')
        s.rect(x, y + roof, x + w - 1, y + roof, '#')
        for dx in wins:
            s.put(x + dx, y + roof, 'v')
        s.put(x + door_dx, y + roof, sym)

    def text(s, x, y, t):
        for i, ch in enumerate(t):
            if ch != ' ':
                s.put(x + i, y, ch)

    def rows(s):
        return [''.join(r) for r in s.g]


def emit(kind_id, props, ents, rows):
    w = len(rows[0])
    for r in rows:
        assert len(r) == w, (kind_id, r, len(r), w)
    used = set(''.join(rows))
    for sym in ents:
        assert sym in used, (kind_id, 'unused symbol', sym)
    for ch in used:
        if ch.isupper() or ch.isdigit():
            assert ch in ents, (kind_id, 'undefined symbol', ch)
    out.append('[map %s]' % kind_id)
    for k, v in props:
        out.append('%s = %s' % (k, v))
    for sym, v in ents.items():
        out.append('%s = %s' % (sym, v))
    out.append('grid:')
    out.extend(rows)
    out.append('')


def interior(mid, name, theme, room, ents, floor='.', extra=()):
    """room: list of equal strings; centred on a 17x15 page of solid wall (blank rows and
    trailing spaces would be trimmed by the reader, so the page is filled)."""
    w = len(room[0])
    for r in room:
        assert len(r) == w, (mid, r)
    h = len(room)
    assert w <= 17 and h <= 15, mid
    lx = (17 - w) // 2
    ty = (15 - h) // 2
    rows = ['#' * 17 for _ in range(ty)]
    for r in room:
        rows.append('#' * lx + r + '#' * (17 - w - lx))
    while len(rows) < 15:
        rows.append('#' * 17)
    props = [('name', name), ('theme', theme), ('kind', 'interior'), ('encounters', '-'), ('floor', floor)] + list(extra)
    emit(mid, props, ents, rows)


# ------------------------------------------------------------------ Cinderfoot
c = Canvas(34, 30, '.')
# scatter of detail
for (x, y) in [(3, 8), (12, 2), (15, 13), (22, 9), (31, 9), (6, 15), (14, 21), (18, 13), (23, 15), (27, 24), (11, 28), (20, 28), (30, 14), (2, 21), (15, 27), (19, 11)]:
    c.put(x, y, ',')
for (x, y) in [(2, 14), (13, 14), (3, 28), (12, 13), (15, 22)]:
    c.put(x, y, '*')
# the mountain to the north and east, trees west and south
c.rect(0, 0, 33, 1, '^')
c.rect(32, 0, 33, 29, '^')
c.rect(0, 2, 0, 29, 't')
c.rect(0, 29, 31, 29, 't')
c.text(1, 2, '^^^^')
c.text(14, 2, '^^^^^')
c.text(1, 3, 't')
c.text(1, 16, 't')
c.text(1, 22, 'tt')
c.text(1, 28, 'tt')
c.text(15, 28, 'ttt')
c.text(27, 28, 'ttttt')
c.text(31, 13, '^')
c.text(31, 14, '^')
c.text(31, 15, '^')
c.text(31, 16, '^')
# roads
c.rect(8, 9, 9, 29, ':')          # the south road (to Highcalder)
c.hl(5, 26, 9)                     # the upper street
c.rect(25, 0, 26, 22, ':')        # the gate road north
c.hl(4, 33, 22)                    # the lower street, east to the mines
c.hl(31, 33, 23)
# the inn
c.house(2, 3, 7, 3, 'I', roof=3, wins=(1, 5))
c.vl(5, 7, 8)
# the general store
c.house(11, 4, 5, 2, 'G', wins=(0, 4))
c.vl(13, 7, 8)
# the well square
c.put(12, 11, 'w')
c.put(7, 10, 'l')
c.put(14, 10, 'l')
c.text(11, 12, '*.*')
# the smithy
c.house(18, 4, 5, 2, 'S', wins=(4,))
c.vl(20, 7, 8)
c.put(23, 6, 'n')
c.put(22, 7, 'u')
# the catapult yard
c.text(27, 2, '.....')
c.text(28, 3, 'fff.')
c.text(28, 4, '.nn.')
c.text(28, 5, '....')
c.text(28, 6, '.oox')
c.text(28, 7, 'f.ff')
c.put(27, 3, 'P')      # sign
c.put(27, 5, 'B')      # Brakka
c.put(29, 5, 'C')      # the loader
c.put(31, 5, '3')      # chest in the yard corner
# Ricket's shack
c.house(28, 10, 4, 1, 'H', wins=(3,))
c.hl(27, 29, 13)
# the chapel of Thale
c.house(2, 10, 5, 2, 'T', wins=(0, 4))
c.hl(4, 7, 13)
c.put(2, 13, 'g')
c.put(2, 14, 'g')
c.put(3, 14, 'g')
c.put(5, 14, '%')
# the Company office
c.house(2, 17, 5, 2, 'O', wins=(0, 4))
c.vl(4, 20, 21)
c.put(6, 20, 's')
# Marrow's cottage
c.house(11, 17, 4, 1, 'M', wins=(3,))
c.vl(12, 20, 21)
c.text(14, 20, 'ff')
# the Tally House
c.house(2, 24, 6, 3, 'Y', wins=(1, 5))
c.hl(5, 7, 27)
# the sluice pond
c.text(11, 24, '-~~~-')
c.text(11, 25, '~~~~~')
c.text(12, 26, '-~~-')
c.text(11, 23, 'y')
c.text(16, 24, 'y')
# the curio shop
c.house(19, 17, 5, 2, 'K', wins=(0, 4))
c.vl(21, 20, 21)
# Gudrun's house
c.house(28, 17, 4, 1, 'N', wins=(3,))
c.vl(29, 20, 21)
# the headworks, south-east
c.text(19, 24, 'ooo..x')
c.text(19, 25, 'oo..ux')
c.text(26, 25, 'f===ff')
c.text(27, 26, 'o...o')
c.text(27, 27, 'oo.oo')
c.put(29, 27, '4')      # chest behind the spoil
c.put(24, 23, 'Q')      # sign to the mines
c.put(10, 27, 'R')      # sign south road
c.put(24, 21, 'l')
c.put(10, 21, 'l')
c.put(24, 8, 'l')
# arrival
c.put(9, 26, 'A')
# people
c.put(11, 10, 'D')     # at the well
c.put(15, 11, 'E')     # child
c.put(6, 8, 'F')       # drunk outside the inn
c.put(19, 10, 'J')     # Dvarrin carter
c.put(24, 13, 'L')     # gate-road watcher
c.put(7, 21, 'U')      # company clerk on a break
c.put(13, 21, 'V')     # Marrow
c.put(20, 23, 'W')     # Tam Ricket
c.put(27, 21, 'X')     # Gudrun
c.put(23, 26, 'Z')     # the claim stone (rub)
c.put(3, 15, '1')      # mourner by the graves
c.put(17, 20, '2')     # the letter girl
c.put(10, 14, '5')     # dog
c.put(16, 23, '6')     # miner
emit('cdf_town', [
    ('name', 'Cinderfoot'), ('theme', 'village'), ('kind', 'town'), ('world', 'cinderfoot'),
    ('encounters', '-'), ('level', '10'), ('enter', 'cdf_arrive'),
], {
    'A': 'mark',
    'I': 'warp cdf_inn A on +',
    'G': 'warp cdf_general A on +',
    'S': 'warp cdf_smithy A on +',
    'H': 'warp cdf_ricket A on +',
    'T': 'warp cdf_chapel A on +',
    'O': 'warp cdf_office A on +',
    'M': 'warp cdf_marrow A on +',
    'Y': 'warp cdf_tally A on +',
    'K': 'warp cdf_curio A on +',
    'N': 'warp cdf_gudrun A on +',
    'P': 'sign "THE GATE ROAD. Gravenhold: one mile, uphill, shut. Mind the catapult."',
    'Q': 'sign "CINDERFOOT MINES, east. The Company is not liable. The Company has checked."',
    'R': 'sign "South: the High Road and Highcalder. North: Cinderfoot. You are already here; our condolences."',
    'B': 'npc cdf_brakka if !brakka_joined',
    'C': 'npc cdf_loader',
    'D': 'npc cdf_wellwife',
    'E': 'npc cdf_child',
    'F': 'npc cdf_drunk',
    'J': 'npc cdf_carter',
    'L': 'npc cdf_watcher',
    'U': 'npc cdf_clerk',
    'V': 'npc cdf_marrow',
    'W': 'npc cdf_ricket',
    'X': 'npc cdf_gudrun',
    'Z': 'rub cdf_claim_stone on o',
    '1': 'npc cdf_mourner',
    '2': 'npc cdf_letter_girl',
    '3': 'chest spark_stone 3',
    '4': 'chest seed_guard',
    '5': 'npc cdf_dog',
    '6': 'npc cdf_miner',
}, c.rows())

interior('cdf_inn', 'The Slag and Lantern', 'hall', [
    '#############',
    '#kk.h..ccc.u#',
    '#......_D_.u#',
    '#.m.q.._._..#',
    '#.E....___..#',
    '#.m.q......b#',
    '#....F..q..b#',
    '#.q.m.q.m..b#',
    '#.....G.....#',
    '######A######',
], {
    'A': 'warp cdf_town I on +',
    'D': 'npc cdf_innkeeper',
    'E': 'npc cdf_inn_miner',
    'F': 'npc cdf_inn_teamster',
    'G': 'npc cdf_inn_singer',
})
interior('cdf_general', "Odd's Sundries", 'house', [
    '###########',
    '#kkk.jj.pp#',
    '#.........#',
    '#.cccc..x.#',
    '#..D....x.#',
    '#.........#',
    '#.u.....E.#',
    '#####A#####',
], {
    'A': 'warp cdf_town G on +',
    'D': 'npc cdf_shopkeep',
    'E': 'npc cdf_shop_customer',
})
interior('cdf_smithy', 'Halloran and Daughter, Smiths', 'house', [
    '###########',
    '#h.n..kk.x#',
    '#.........#',
    '#.D..ccc..#',
    '#.....E...#',
    '#.n.......#',
    '#.....u.F.#',
    '#####A#####',
], {
    'A': 'warp cdf_town S on +',
    'D': 'npc cdf_smith',
    'E': 'npc cdf_smith_daughter',
    'F': 'chest fire_flask 2',
})
interior('cdf_ricket', "Ricket's Shack", 'house', [
    '#########',
    '#b..x.pp#',
    '#.......#',
    '#.m.q.D.#',
    '#.......#',
    '#u....E.#',
    '###A#####',
], {
    'A': 'warp cdf_town H on +',
    'D': 'npc cdf_ricket_wife',
    'E': 'chest tincture 2',
})
interior('cdf_chapel', 'Chapel of the Binder', 'hall', [
    '###########',
    '#l..i.i..l#',
    '#....a....#',
    '#....D....#',
    '#.q.q.q.q.#',
    '#.q.q.q.q.#',
    '#.E.....F.#',
    '#.........#',
    '#####A#####',
], {
    'A': 'warp cdf_town T on +',
    'D': 'npc cdf_priest',
    'E': 'npc cdf_chapel_widow',
    'F': 'rub cdf_chapel_rub on _',
}, extra=())
interior('cdf_office', 'The Cinderfoot Company, Assay and Accounts', 'house', [
    '###########',
    '#kkk..kk.x#',
    '#.........#',
    '#.cccc....#',
    '#..D...m.q#',
    '#......E..#',
    '#.u.......#',
    '#####A#####',
], {
    'A': 'warp cdf_town O on +',
    'D': 'npc cdf_factor',
    'E': 'npc cdf_assayer',
})
interior('cdf_marrow', "Marrow's Cottage", 'house', [
    '#########',
    '#b.h..kp#',
    '#.......#',
    '#.m.q...#',
    '#.D...E.#',
    '#.......#',
    '####A####',
], {
    'A': 'warp cdf_town M on +',
    'D': 'npc cdf_canary',
    'E': 'npc cdf_marrow_wife',
})
interior('cdf_tally', 'The Tally House', 'hall', [
    '#############',
    '#k.k.sss.k.k#',
    '#...........#',
    '#.mm.q.D.mm.#',
    '#.q.........#',
    '#.....E...F.#',
    '#.mm.....mm.#',
    '#.q...G...q.#',
    '#...........#',
    '######A######',
], {
    'A': 'warp cdf_town Y on +',
    'D': 'npc cdf_steward',
    'E': 'npc cdf_tally_widow',
    'F': 'npc cdf_tally_old',
    'G': 'npc cdf_tally_young',
})
interior('cdf_curio', 'Vesper Quill, Curiosities Bought', 'house', [
    '###########',
    '#jj.kk.ijj#',
    '#.........#',
    '#.ccccc...#',
    '#...D...x.#',
    '#.........#',
    '#.p.....E.#',
    '#####A#####',
], {
    'A': 'warp cdf_town K on +',
    'D': 'npc cdf_curio_dealer',
    'E': 'chest old_coin 2',
})
interior('cdf_gudrun', "Halfshare's House", 'house', [
    '#########',
    '#b.k.n.x#',
    '#.......#',
    '#.m.q.q.#',
    '#....q..#',
    '#.D...E.#',
    '####A####',
], {
    'A': 'warp cdf_town N on +',
    'D': 'npc cdf_gudrun_nephew',
    'E': 'rub cdf_third_chair on q',
})

# ------------------------------------------------------------------ Gravenhold
g = Canvas(51, 45, '#')
F = '.'
# the main avenue
g.rect(24, 6, 26, 44, F)
g.vl(25, 6, 44, ':')
# the gate hall
g.rect(19, 33, 31, 40, F)
g.rect(24, 41, 26, 44, F)
g.vl(25, 33, 44, ':')
for (x, y) in [(21, 34), (29, 34), (21, 39), (29, 39)]:
    g.put(x, y, '|')
for (x, y) in [(23, 40), (27, 40)]:
    g.put(x, y, 'i')
for (x, y) in [(20, 33), (30, 33)]:
    g.put(x, y, 'l')
# the lower street
g.rect(2, 36, 48, 37, F)
g.hl(3, 48, 36, ':')
g.put(1, 36, 'B')
g.put(2, 36, ',')
g.put(2, 37, 'o')
# doors of the lower street (north wall, row 35)
g.text(7, 35, 'vIv')
g.text(12, 35, 'vGv')
g.text(37, 35, 'vLv')
g.text(43, 35, 'vWv')
for x in (5, 10, 15, 35, 41, 46):
    g.put(x, 38, 'l') if False else None
g.put(4, 37, 'l')
g.put(16, 37, 'l')
g.put(34, 37, 'l')
g.put(47, 37, 'l')
g.rect(47, 38, 48, 39, F)      # a nook at the street's east end
g.put(48, 39, 'Z')
# the middle avenue
g.rect(2, 21, 48, 23, F)
g.hl(2, 48, 22, ':')
# the Wall of Law gallery
g.rect(2, 21, 15, 26, F)
g.text(2, 20, '#P#%#R##Q#%#X#')
for (x, y) in [(4, 25), (8, 25), (12, 25)]:
    g.put(x, y, '|')
g.put(2, 26, 'l')
g.put(15, 26, 'l')
g.text(6, 26, 'qqq')
# the Thousand Anvils
g.rect(35, 16, 48, 28, F)
for y in (17, 19, 25, 27):
    for x in range(36, 48, 2):
        g.put(x, y, 'n')
g.put(42, 25, 'V')
g.text(36, 15, 'h#h#h#h#h#h')
g.put(35, 28, 'l')
g.put(48, 28, 'l')
g.put(35, 16, 'l')
g.put(48, 16, 'l')
g.put(34, 22, F)
g.put(33, 22, ':')
# the upper street
g.rect(3, 9, 47, 10, F)
g.hl(3, 47, 9, ':')
g.text(4, 8, 'vTv')
g.text(9, 8, 'vEv')
g.text(13, 8, 'vHv')
g.put(18, 8, 'Y')
g.put(32, 8, 'C')
g.put(19, 8, 'v')
g.put(31, 8, 'v')
g.put(7, 10, 'l')
g.put(12, 10, 'l')
# the Moot forecourt and door
g.rect(21, 6, 29, 8, F)
g.vl(25, 6, 8, ':')
g.text(24, 5, 'DDD')
g.put(22, 6, 'i')
g.put(28, 6, 'i')
g.put(21, 8, 'l')
g.put(29, 8, 'l')
# the Underway gate
g.rect(39, 4, 45, 8, F)
g.vl(42, 4, 9, ':')
g.put(42, 3, '1')
g.put(42, 2, 'U')
g.put(40, 4, 'l')
g.put(44, 4, 'l')
g.put(39, 8, '|')
g.put(45, 8, '|')
# the spring grotto (the hold's inkwell)
g.rect(39, 11, 47, 13, F)
g.text(42, 12, '~~')
g.text(42, 13, '~~')
g.text(41, 11, 'f..f')
# side lanes
g.vl(4, 11, 20, F)
g.vl(46, 11, 15, F)
g.vl(4, 27, 35, F)
g.vl(46, 29, 35, F)
g.put(46, 13, F)
# mark and people
g.put(25, 42, 'A')
g.put(27, 41, '2')     # gatewarden
g.put(14, 22, '3')     # Ivar under his patch
g.put(6, 21, '4')      # the wall carver
g.put(10, 23, '5')     # the advocate
g.put(37, 18, '6')     # Hild
g.put(43, 26, '7')     # apprentice at the blank
g.put(40, 12, '8')     # charm seller at the spring
g.put(22, 23, '9')     # child
g.put(27, 21, '0')     # crier
g.put(20, 36, 'F')     # Deepener
g.put(30, 37, 'J')     # Open Hand
g.put(11, 37, 'M')     # stranded human
g.put(7, 24, 'N')      # old one on the bench
g.put(28, 10, 'O')     # lamp-keeper
g.put(36, 10, 'K')     # surveyor's porter
g.put(40, 21, 'S')     # smith
emit('grv_city', [
    ('name', 'Gravenhold'), ('theme', 'dvarrin'), ('kind', 'town'), ('world', 'gravenhold'),
    ('encounters', '-'), ('level', '12'), ('enter', 'grv_arrive'),
], {
    'A': 'mark',
    'B': 'warp dph_mines_4 > on d',
    'U': 'warp dph_underway_1 < on >',
    'L': 'warp gld_lodge_grv A on +',
    'D': 'warp grv_moot A on +',
    'I': 'warp grv_inn A on +',
    'G': 'warp grv_general A on +',
    'W': 'warp grv_arms A on +',
    'T': 'warp grv_tally A on +',
    'E': 'warp grv_echo A on +',
    'H': 'warp grv_hearth A on +',
    'Y': 'warp grv_tagsmith A on +',
    'C': 'warp grv_carto A on +',
    'P': 'sign "THE WALL OF LAW. First Statute: What is carved is so. Second Statute: What is not carved may still be so, but good luck proving it." on s',
    'Q': 'sign "Statute of Gates, clause nine: the Great Gate shall open or shut by vote of the Seven Hammers, four to carry. (A later hand has added, smaller: A WICKET IS NOT A GATE.)" on s',
    'R': 'rub grv_rub_debt on %',
    'X': 'rub grv_rub_oath on %',
    'V': 'rub grv_rub_anvil on %',
    'Z': 'chest seed_might',
    '1': 'npc grv_seal_guard if q.mq03 < 60',
    '2': 'npc grv_gatewarden',
    '3': 'npc grv_ivar',
    '4': 'npc grv_carver',
    '5': 'npc grv_advocate',
    '6': 'npc grv_hild',
    '7': 'npc grv_apprentice',
    '8': 'npc grv_charmer',
    '9': 'npc grv_child',
    '0': 'npc grv_crier',
    'F': 'npc grv_deepener',
    'J': 'npc grv_openhand',
    'M': 'npc grv_stranded',
    'N': 'npc grv_bench_elder',
    'O': 'npc grv_lampkeeper',
    'K': 'npc grv_porter',
    'S': 'npc grv_smith',
}, g.rows())

interior('grv_moot', 'The Moot Hall of Seven Hammers', 'dvarrin', [
    '###############',
    '#l..i..a..i..l#',
    '#...1..D..2...#',
    '#.3.........4.#',
    '#....:::::....#',
    '#.5..:___:..6.#',
    '#....:___:....#',
    '#.|..:::::..|.#',
    '#......:......#',
    '#.q.q..:..q.q.#',
    '#..7...:...8..#',
    '#.|....:....|.#',
    '######AAA######',
], {
    'A': 'warp grv_city D on +',
    'D': 'npc grv_dorrin',
    '1': 'npc grv_hroda_seat if q.mq03 >= 50',
    '2': 'npc grv_thrain_seat if q.mq03 >= 50',
    '3': 'npc grv_skaldi',
    '4': 'npc grv_ulf',
    '5': 'npc grv_kettil',
    '6': 'npc grv_bryndis_seat if q.mq03 >= 50',
    '7': 'npc grv_moot_clerk',
    '8': 'npc grv_moot_usher',
})
interior('grv_inn', 'The Sworn Cup', 'dvarrin', [
    '#############',
    '#uu.h..ccc.k#',
    '#......_D_..#',
    '#.m.q.._._.b#',
    '#.E....___.b#',
    '#.m.q......b#',
    '#.....F..G..#',
    '#.q.m.q.m.q.#',
    '#...........#',
    '######A######',
], {
    'A': 'warp grv_city I on +',
    'D': 'npc grv_innkeeper',
    'E': 'npc grv_inn_plaintiff',
    'F': 'npc grv_inn_witness',
    'G': 'npc grv_inn_bard',
})
interior('grv_general', 'Flint and Daughters, Necessaries', 'dvarrin', [
    '###########',
    '#kk.jj.ppx#',
    '#.........#',
    '#.cccc....#',
    '#..D....u.#',
    '#.........#',
    '#.x...E...#',
    '#####A#####',
], {
    'A': 'warp grv_city G on +',
    'D': 'npc grv_shopkeep',
    'E': 'npc grv_shop_gossip',
})
interior('grv_arms', 'The Proving Hall', 'dvarrin', [
    '###########',
    '#h.n.kk.n.#',
    '#.........#',
    '#.ccccc...#',
    '#...D...E.#',
    '#.........#',
    '#.x.i...F.#',
    '#####A#####',
], {
    'A': 'warp grv_city W on +',
    'D': 'npc grv_armourer',
    'E': 'npc grv_arms_prover',
    'F': 'chest stone_ward',
})
interior('grv_tally', 'The Tally-Hall of the Hammer of Tallies', 'dvarrin', [
    '###########',
    '#kkk.i.kkk#',
    '#.........#',
    '#..cccc...#',
    '#....D....#',
    '#.........#',
    '#.E.....x.#',
    '#####A#####',
], {
    'A': 'warp grv_city T on +',
    'D': 'npc grv_hroda if q.mq03 < 50',
    'E': 'npc grv_tally_clerk',
})
interior('grv_echo', 'The Echo Hall', 'dvarrin', [
    '###########',
    '#kk|...|kk#',
    '#.........#',
    '#k...D...k#',
    '#....m....#',
    '#k..q.q..k#',
    '#.E.......#',
    '#.......F.#',
    '#####A#####',
], {
    'A': 'warp grv_city E on +',
    'D': 'npc grv_thrain if q.mq03 < 50',
    'E': 'npc grv_echo_pupil',
    'F': 'rub grv_echo_rub on _',
})
interior('grv_hearth', 'Coalbraid Hearth', 'dvarrin', [
    '###########',
    '#b.b.h.kpp#',
    '#.........#',
    '#.m.q.....#',
    '#.q..D....#',
    '#.......E.#',
    '#.F.......#',
    '#####A#####',
], {
    'A': 'warp grv_city H on +',
    'D': 'npc grv_bryndis if q.mq03 < 50',
    'E': 'npc grv_grandson',
    'F': 'npc grv_hearth_cat',
})
interior('grv_tagsmith', 'Oddny Stampwell, Tagsmith', 'dvarrin', [
    '#########',
    '#n.k.h.n#',
    '#.......#',
    '#.ccc...#',
    '#..D..E.#',
    '#.......#',
    '####A####',
], {
    'A': 'warp grv_city Y on +',
    'D': 'npc grv_tagsmith',
    'E': 'npc grv_tag_customer',
})
interior('grv_carto', 'Survey of the Deep Roads', 'dvarrin', [
    '#########',
    '#kk.m.kk#',
    '#.......#',
    '#.m.D...#',
    '#.....E.#',
    '#.x.....#',
    '####A####',
], {
    'A': 'warp grv_city C on +',
    'D': 'npc grv_surveyor',
    'E': 'chest camp_kit',
})

open(OUT, 'w').write('# Cinderfoot and Gravenhold: the towns and their rooms. Written by tools of the deep writer;\n# edit freely by hand.\n\n' + '\n'.join(out))
print('wrote', OUT, len(out), 'lines')
