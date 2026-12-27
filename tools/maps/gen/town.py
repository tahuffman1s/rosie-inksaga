from lib import *
T = M('lst_town', 51, 30, name='Lastlight', theme='snow', kind='town', world='lastlight', encounters='-', level=38, dark=0, enter='lst_arrive')
T.border('t')
for x in range(28, 51): T.put(x, 0, '%')
for x in range(36, 50): T.put(x, 1, '%')
for y in range(1, 5): T.put(50, y, '%')
T.put(49, 2, '%')
# streets
T.hline(1, 50, 7, ':'); T.hline(3, 48, 13, ':'); T.vline(20, 7, 29, ':'); T.vline(2, 7, 13, ':'); T.vline(48, 7, 13, ':')
T.hline(2, 20, 21, ':')
# band one
T.house(4, 2, 9, 3, 4, 'E', 'warp lst_hall A on +')
T.house(20, 2, 5, 3, 2, 'F', 'warp lst_lamp A on +')
T.house(27, 2, 5, 3, 2, 'H', 'warp lst_chapel A on +')
T.house(37, 2, 7, 3, 3, 'L', 'warp gld_lodge_lst A on +')
T.house(45, 2, 4, 3, 1, 'I', 'warp lst_half A on +')
for (x, y) in [(48, 2), (48, 3), (47, 2), (48, 4), (48, 5)]: T.put(x, y, '%')
for (x, d) in [(8, 6), (22, 6), (29, 6), (40, 6), (46, 6)]: T.put(x, d, ':')
# band two
T.house(3, 9, 7, 3, 3, 'B', 'warp lst_inn A on +')
T.house(11, 9, 5, 3, 2, 'C', 'warp lst_store A on +')
T.house(36, 9, 6, 3, 2, 'D', 'warp lst_forge A on +')
T.house(43, 9, 5, 3, 2, 'J', 'warp lst_ines A on +')
# the square
T.put(27, 10, 'w'); T.put(23, 9, 'l'); T.put(31, 9, 'l'); T.put(23, 12, 'l'); T.put(31, 12, 'l')
T.put(25, 5, 'l')   # the Lamp
T.put(24, 6, 'f'); T.put(26, 6, 'f')
# scatter
for (x, y) in [(2, 3), (14, 3), (15, 5), (18, 3), (33, 3), (35, 5), (18, 10), (33, 11), (1, 15), (3, 28), (12, 28), (30, 27), (33, 24), (47, 22), (49, 15), (24, 23), (27, 26)]: T.put(x, y, 't')
for (x, y) in [(10, 15), (28, 15), (40, 21), (15, 24), (5, 14), (44, 15), (23, 18), (31, 22), (45, 27)]: T.put(x, y, ',')
# Dvarrin camp
for (x, y) in [(6, 17), (9, 17)]: T.put(x, y, 'n')
T.put(11, 17, 'l'); T.put(4, 18, 'x'); T.put(4, 17, 'x'); T.put(12, 19, 'u')
T.rect(5, 15, 7, 15, 'r'); T.put(5, 16, '#'); T.put(6, 16, 'v'); T.put(7, 16, '#')
# Sylvar camp
for (x, y) in [(5, 24), (9, 23), (12, 26), (4, 26), (8, 27), (13, 23)]: T.put(x, y, 't')
T.put(7, 25, 'l')
# Qasrethi camp
for x in (38, 40, 42): T.put(x, 17, 'm')
T.rect(44, 16, 46, 16, 'r'); T.put(44, 17, '#'); T.put(45, 17, 'v'); T.put(46, 17, '#')
T.put(37, 19, 'k'); T.put(43, 19, 'l')
# corsairs
for (x, y) in [(38, 24), (39, 24), (44, 26)]: T.put(x, y, 'u')
for (x, y) in [(42, 24), (37, 26)]: T.put(x, y, 'x')
T.hline(40, 43, 27, '='); T.put(46, 24, 'l')
# white patch where a kennel was
T.rect(30, 19, 31, 20, '%')
# the camp path
T.put(1, 21, 'f'); T.put(2, 20, 'f'); T.put(2, 22, 'f')
# exits
T.put(20, 29, ':'); T.put(50, 7, ':')
e = T.ent
e('A', 20, 26, 'mark')
e('K', 2, 21, 'warp lst_camp A')
e('G', 22, 27, 'npc lst_capt')
e('1', 46, 8, 'npc lst_sledge')
e('3', 49, 6, 'sign "East: the White Road. It is on no map. Neither, lately, is a great deal else."')
e('5', 19, 27, 'sign "LASTLIGHT. Pop. (see clerk). No hawkers, no prophets, no despair before noon."')
e('6', 3, 20, 'sign "The Company\'s Fire. Friends of the lamplighter only. This means you, Jory."')
e('M', 8, 25, 'npc lst_ithiel if pal_ally_sylvar')
e('N', 7, 18, 'npc lst_thurn if pal_ally_dvarrin')
e('O', 40, 18, 'npc lst_layla if pal_ally_qasreth')
e('P', 41, 25, 'npc lst_jory if pal_ally_flag')
e('Q', 24, 17, 'npc lst_bede')
e('R', 44, 4, 'rub lst_rub_halfhouse')
e('S', 29, 20, 'npc lst_dog')
e('T', 47, 6, 'npc lst_odile')
e('U', 31, 17, 'npc lst_garrick')
e('V', 26, 12, 'npc lst_pell')
e('W', 2, 2, 'chest seed_luck')
e('X', 26, 5, 'npc lst_faded_man')
e('Z', 48, 27, 'chest gold 400')
e('2', 29, 11, 'npc lst_pip')
e('4', 10, 19, 'npc lst_hammer2 if pal_ally_dvarrin')
e('7', 39, 26, 'npc lst_bosun if pal_ally_flag')
e('8', 11, 25, 'npc lst_warden2 if pal_ally_sylvar')
e('9', 42, 19, 'npc lst_copyist if pal_ally_qasreth')
e('0', 14, 22, 'npc lst_refugee')
out = T.out()

out += room('lst_camp', '''
ttttttttttttttttt
t...t.......t...t
t..rrr.....rrr..t
t..#v#..5..#v#..t
t.....1...2.....t
t....q.....q....t
t...3...l...4...t
t....q.....q....t
t.....6...7.....t
t..x............t
t..u....8.....9.t
t...............t
t.......A.......t
ttttttttBtttttttt
ttttttttttttttttt
''', {
 'A': 'mark', 'B': 'warp lst_town K on :',
 '1': 'npc lst_cf_corwin if corwin_joined and q.mq09 >= 90',
 '2': 'npc lst_cf_saffi if saffi_joined and q.mq09 >= 90',
 '3': 'npc lst_cf_elowen if elowen_joined and q.mq09 >= 90',
 '4': 'npc lst_cf_brakka if brakka_joined and q.mq09 >= 90',
 '5': 'npc lst_cf_isolde if isolde_spared and q.mq09 >= 90',
 '6': 'npc lst_cf_nib if nib_joined and q.mq09 >= 90',
 '7': 'npc lst_cf_mari if mari_joined and q.mq09 >= 90',
 '8': 'npc lst_tibb', '9': 'chest camp_kit 2',
}, name="The Company's Fire", theme='snow', kind='town', encounters='-', level=38, dark=0)

out += room('lst_inn', '''
###########
#b.b#k.h.k#
#...#.5.6.#
#b.2+.mq..#
#...#..3..#
#####.....#
#uu.c..mq.#
#.1.c.....#
#...c..4.7#
#.........#
#####A#####
''', {'A': 'warp lst_town B on +', '1': 'npc lst_berta', '2': 'chest strong_tea 2', '3': 'npc lst_tansy',
      '4': 'npc lst_oldsoldier', '5': 'npc lst_cook', '6': 'rub lst_rub_recipe', '7': 'rub lst_rub_chair3'},
 name='The Last Lamp', theme='house', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_store', '''
###########
#kkk.kkk.u#
#.1....2..#
#ccc..cccc#
#.........#
#x..m..3..#
#x........#
#.........#
#####A#####
''', {'A': 'warp lst_town C on +', '1': 'npc lst_wilmot', '2': 'npc lst_dorcas', '3': 'npc lst_tolley'},
 name="Ash's Necessaries and the Post", theme='house', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_forge', '''
###########
#h.n...kkk#
#.1....2..#
#ccc..cccc#
#.........#
#n..x...u.#
#.....3...#
#.........#
#####A#####
''', {'A': 'warp lst_town D on +', '1': 'npc lst_hroda', '2': 'npc lst_hrolf', '3': 'npc lst_kit'},
 name='Vann and Vann, Arms', theme='forge', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_hall', '''
#################
#h.....kkk.....h#
#...............#
#..2....1....3..#
#...............#
#|....mmmmm....|#
#..4..mmmmm..5..#
#|....mmmmm....|#
#...............#
#..6.........7..#
#...............#
#|.............|#
#.8.............#
#...............#
########A########
''', {'A': 'warp lst_town E on +', '1': 'npc lst_rosalind', '2': 'npc lst_vesper',
      '3': 'npc lst_faelar if pal_ally_sylvar', '4': 'npc lst_dorrin if pal_ally_dvarrin',
      '5': 'npc lst_idris if pal_ally_qasreth', '6': 'npc lst_marisol if pal_ally_flag',
      '7': 'npc lst_herald', '8': 'chest draught 3'},
 name='The Long Hearth', theme='hall', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_lamp', '''
#########
#k..l..b#
#.......#
#..1....#
#.......#
#u..m.q.#
#.......#
#.......#
####A####
''', {'A': 'warp lst_town F on +', '1': 'npc lst_henna'},
 name='The Lamp-house', theme='house', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_chapel', '''
###########
#i...a...i#
#.........#
#b.1....b.#
#.........#
#b.2..3.b.#
#.........#
#b......b4#
#....5....#
#.........#
#####A#####
''', {'A': 'warp lst_town H on +', '1': 'npc lst_amity', '2': 'npc lst_patient', '3': 'npc lst_greyman',
      '4': 'npc lst_edda if q.lst_mask >= 10 and !lst_edda_gone', '5': 'rub lst_rub_chair1'},
 name="Morrow's Rest", theme='abbey', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_half', '''
#######%%
#b..k.%%%
#.....%%%
#..1...%%
#m.q..%%%
#......%%
#...2.%%%
###A###%%
''', {'A': 'warp lst_town I on +', '1': 'npc lst_coombe', '2': 'rub lst_rub_chair2'},
 name='The Coombe House', theme='house', kind='interior', encounters='-', level=38, dark=0)

out += room('lst_ines', '''
#########
#kk.m.kk#
#...1...#
#.m...m.#
#.......#
#b....2.#
#.......#
####A####
''', {'A': 'warp lst_town J on +', '1': 'npc lst_ines', '2': 'chest clear_lens'},
 name='Quill, Cartographer', theme='house', kind='interior', encounters='-', level=38, dark=0)

open('/home/user/rosie-inksaga/data/maps/pale_town.map', 'w').write('# Lastlight and its rooms. Generated by the pale writer; edit by hand freely.\n\n' + out.replace('\n[map', '\n\n[map'))
