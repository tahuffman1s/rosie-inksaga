from lib import *
out="# The Weeping Glade, Mother Lacuna's cottage, and the dungeons of the Thornwald. Writer: thorn.\n\n"
c=Canvas(34,30,'t')
c.rect(4,16,26,12,'.'); c.rect(3,3,28,11,'.')
c.rect(11,14,4,2,'.')
# ragged edges
for x,y in [(4,16),(5,16),(29,16),(28,16),(4,27),(29,27),(4,26),(3,3),(4,3),(30,3),(3,13),(30,13),(3,12),(29,27),(28,27),(5,27)]: c.g[y][x]='t'
c.vput(12,7,':::::::::::::::::::::::');c.vput(13,16,':::::::::::::');c.vput(13,28,':');c.vput(12,28,'::')
c.vput(13,29,':')
# the cottage
c.house(9,4,7,3,'C')
c.put(8,7,'j.j.:.j.p');c.put(12,7,':')
c.put(17,5,'fffffff');c.put(17,9,'fff.fff');c.vput(17,6,'f.f');c.vput(23,6,'fff');c.put(18,6,'*q*q*');c.put(18,7,'.....');c.put(18,8,'q*.*q')
c.put(5,5,'w');c.put(4,9,'y');c.put(6,11,'*');c.put(7,10,',');c.put(25,11,'*,*')
# briar nook
c.put(25,3,'yyyyyy');c.put(25,4,'y....y'.replace('y','.',1));c.put(25,5,'yy.yyy');c.put(26,3,'t');
# mourning stones
for x,y in [(7,19),(9,18),(11,19),(7,22),(9,23),(11,22),(6,20),(6,21)]: c.g[y][x]='g'
c.put(9,20,'*');c.put(8,21,'*i*');c.put(9,22,'*')
# pool
c.rect(19,19,7,5,'~');c.rect(18,20,9,3,'-');c.rect(20,20,5,3,'~');c.put(21,18,'--');c.put(22,24,'-')
c.put(16,25,'q');c.put(27,25,'q');c.put(5,24,'"""');c.put(5,25,'""');c.put(26,17,'*,');c.put(15,18,'l');c.put(10,26,'%')
E=c.ent
E('A',13,27)
E('B',28,4)   # briar nest
E('D',20,7)   # patient in garden
E('F',22,7)   # patient
E('G',16,26)  # patient by pool
E('H',27,26)  # patient
E('I',10,21)  # Elder Yew, the keeper of stones
E('J',14,9)   # jar-sorter? Lacuna's girl
E('K',5,6)    # sign at well -> rub
E('M',9,25)   # mourner at blank
E('S',15,24)  # sign
E('X',29,10)  # chest
E('Y',4,22)   # chest in grass corner
defs={'A':'mark','C':'warp thw_cottage D','B':'npc thw_briar_nest if thw_patrol_known and !thw_briar_done',
'D':'npc thw_patient_dara','F':'npc thw_patient_ivo','G':'npc thw_patient_hesk','H':'npc thw_patient_lune',
'I':'npc thw_yew','J':'npc thw_dilly','K':'rub thw_well_rub','M':'npc thw_mourner',
'S':'sign "The Weeping Glade. Say the name. If you have forgotten the name, say that."',
'X':'chest seed_will','Y':'chest draught 2'}
d,rows=c.rows(defs)
print('\n'.join(rows))
out+=emit_map('thw_glade',{'name':'The Weeping Glade','theme':'forest','kind':'town','world':'weeping_glade','encounters':'-','level':14,'enter':'thw_glade_enter'},d,rows)
out+=interior('thw_cottage',"Mother Lacuna's Cottage",'house','''
###############
#jjjj.h.jjjjjj#
#.............#
#b.M......m.q.#
#.......L.....#
#b.P..........#
#.............#
#b....j...j.K.#
#....TTT......#
######D########
''',{'D':'warp thw_glade C on +','M':'npc thw_maelis','L':'npc thw_lacuna_home if q.mq02 < 60','P':'npc thw_patient_bed',
'K':'warp thw_larder_1 < on > if q.mq02 >= 60','T':'trigger thw_cottage_scene if q.mq02 == 50'})
out+='''
[dungeon thw_paths]
name = The Moving Paths
theme = forest
gen = maze
floors = 4
size = 3 2
level = 11
encounters = enc_thw_paths
seed = 2207
dark = 0
world = moving_paths
down = thw_glade A
f1 = chest tincture 3
f1 = chest thw_cocoon
f1 = rub thw_paths_rub_1
f2 = trigger thw_paths_faded once
f2 = chest thw_cocoon
f2 = chest antidote 2
f2 = chest gold 180
f3 = chest thw_cocoon
f3 = chest bow_4
f3 = chest ink_vial 2
f3 = rub thw_paths_rub_2
f4 = trigger thw_paths_stag once
f4 = chest seed_haste
f4 = chest salve 3

[dungeon thw_larder]
name = Mother Lacuna's Larder
theme = house
gen = rooms
floors = 3
size = 2 2
level = 14
encounters = enc_thw_larder
seed = 4413
dark = 1
up = thw_cottage K
f1 = chest thw_jar_ferry
f1 = chest draught 2
f1 = chest gold 240
f1 = rub thw_larder_rub
f2 = chest thw_jar_debt
f2 = chest thw_jar_patrol
f2 = chest robe_4
f2 = chest ink_flask
f3 = npc thw_lacuna if q.mq02 < 70
f3 = chest thw_jar_verse
f3 = chest smelling_salts 2

[dungeon thw_root]
name = The Hollow King's Root
theme = cave
gen = cave
floors = 5
size = 3 2
level = 15
encounters = enc_thw_root
seed = 919
dark = 1
world = hollow_root
f1 = chest draught 3
f1 = chest gold 300
f1 = rub thw_root_rub_1
f2 = chest light_4
f2 = chest ink_flask
f2 = trigger thw_root_wardens once
f3 = chest seed_might
f3 = chest phoenix_quill
f3 = rub thw_root_rub_2
f4 = chest sword_5
f4 = chest sovereign_remedy
f4 = chest gold 420
f4 = trigger thw_root_knight once
f5 = npc thw_hollow_king
f5 = chest seed_ink

[encounters enc_thw_paths]
rate = 75
group = 4 hollow_squirrel thornling
group = 4 thornling thornling thornling
group = 3 path_wisp path_wisp
group = 3 great_moth hollow_squirrel
group = 2 briar_stag
group = 2 dryad thornling thornling
group = 1 briar_stag path_wisp path_wisp

[encounters enc_thw_larder]
rate = 80
group = 4 jar_thing jar_thing
group = 3 jar_thing great_moth
group = 3 memory_eater
group = 2 jar_thing jar_thing jar_thing
group = 2 memory_eater jar_thing
group = 1 root_serpent root_serpent

[encounters enc_thw_root]
rate = 85
group = 4 root_serpent root_serpent
group = 3 moss_troll
group = 3 faded_warden faded_warden
group = 3 forgetful_bear
group = 2 thorn_knight root_serpent
group = 2 memory_eater faded_warden
group = 2 moss_troll thornling thornling
group = 1 thorn_knight thorn_knight
group = 1 briar_mother
'''
open('/home/user/rosie-inksaga/data/maps/thorn_glade.map','w').write(out)
open('/home/user/rosie-inksaga/data/world/thorn.db','w').write('''# The Thornwald: places on the atlas. Writer: thorn.

[place mosswater]
name = Mosswater
world = recto
page = 3 3
at = 11 9
map = msw_hamlet
entry = A
icon = village
road = highcalder

[place ilvanwy]
name = Ilvanwy, the Bough-City
world = recto
page = 2 2
at = 9 8
map = ilv_city
entry = A
icon = city
road = mosswater
if = thw_path_open

[place moving_paths]
name = The Moving Paths
world = recto
page = 1 3
at = 11 5
map = thw_paths_1
entry = <
icon = forest
road = ilvanwy
if = elowen_joined

[place weeping_glade]
name = The Weeping Glade
world = recto
page = 2 3
at = 5 8
map = thw_glade
entry = A
icon = forest
road = ilvanwy
if = thw_glade_found

[place hollow_root]
name = The Hollow King's Root
world = recto
page = 1 1
at = 9 6
map = thw_root_1
entry = <
icon = cave
road = ilvanwy
if = thw_root_known
''')
