from lib import *
import zah, towns
OUT='/home/user/rosie-inksaga/data/maps/'
def door(town,sym): return ('D','warp %s %s on +'%(town,sym))
def I(id,name,theme,rows,ents,town,sym,**kw):
    return mapblock(id,name,theme,'interior',interior(rows),[door(town,sym)]+ents,**kw)

# ============================ ZAHIRAT
z='# Zahirat, the City of Ten Thousand Scrolls: the city and its interiors.\n\n'
z+=mapblock('zah_city','Zahirat','desert_city','town',zah.build().rows(),[
 ('A','mark on :'),
 ('P','warp zah_palace D on + if has_writ'),('B','warp zah_bureau D on +'),('Q','warp zah_fines D on +'),
 ('R','warp zah_arena D on +'),('I','warp zah_inn D on +'),('L','warp gld_lodge_zah A on +'),
 ('S','warp zah_store D on +'),('W','warp zah_arms D on +'),('Y','warp zah_library D on +'),
 ('V','warp zah_scriv D on +'),('K','warp zah_mirza D on +'),('T','warp zah_temple D on +'),
 ('Z','warp zah_tent D on +'),('M','warp gld_den_zah A on +'),('H','warp zah_widow D on +'),('J','warp zah_poet D on +'),
 ('C','npc zah_captain'),('D','npc zah_palace_guard'),('E','npc zah_petitioner'),('F','npc zah_bookmaker'),
 ('G','npc zah_tout'),('N','npc zah_poet on _'),('O','npc zah_porter on _'),('U','npc zah_child on _'),
 ('X','npc zah_serrak_trader'),('0','npc zah_inkseller on _'),('1','npc zah_spicer on _'),('2','npc zah_curio on _'),
 ('3','npc zah_teaseller on _'),('4','npc zah_bookfence on _'),
 ('5','sign "THE GREAT LIBRARY OF ZAHIRAT. Open to all who can read this. Silence is requested; fines are certain."'),
 ('6','sign "THE FIRST CALLIGARCH. His maxim, cut beneath: FIRST THE LAMP. THEN THE EYE. THEN THE HAND. Light it, read it, and only then sign it."'),
 ('7','rub zah_rub_wall'),('8','chest seed_wit'),
 ('9','sign "THE NIGHT BAZAAR. Trading by licence of the Bureau of Seals. Haggling is permitted between the hours of dusk and dawn, and is practised at all others."'),
 ],world='zahirat',encounters='-',level=14,enter='zah_enter')

z+=I('zah_palace','The Hall of the Unblotted','hall',[
"########v########",
"#|_____:N:_____|#",
"#l___S_:::_____l#",
"#|_____:::_____|#",
"#......:::......#",
"#|.H...:::...G.|#",
"#......:::......#",
"#|.....:::.....|#",
"#..q...:::...q..#",
"#|.U...:::...C.|#",
"#####|#TTT#|#####",
"#l.....:::.....l#",
"#i.....:::.....i#",
"#......:::......#",
"########D########"],[
 ('N','npc zah_nasrin on : if q.mq04 < 70 or q.mq04 >= 80'),('S','npc zah_sallow on _ if q.mq04 < 40'),('H','npc zah_hashim'),('G','npc zah_throne_guard'),
 ('U','npc zah_underscribe'),('C','npc zah_courtier'),('T','trigger zah_throne_scene on : if q.mq04 == 20')],'zah_city','P')

z+=I('zah_library','The Great Library','library',[
"#################",
"#kkkk#kk.kk#kkkk#",
"#....#..Y..#....#",
"#.mq........qm.##"[:16]+"#",
"#....#.....#....#",
"#kk.kk.....kk.kk#",
"#...............#",
"#.C.....c.....O.#",
"#......cRc......#",
"#kk.kk.....kk.kk#",
"#.......:.......#",
"#S#.mq..:..qm.#E#",
"#.#G....:.....#.#",
"#.......:...M...#",
"########D########"],[
 ('Y','npc zah_yusra'),('C','npc zah_reader'),('O','npc zah_copyist'),('R','npc zah_registrar'),('G','npc zah_parviz'),
 ('M','npc zah_mirza'),('E','chest ink_flask 2'),('S','warp qas_stacks_1 < on > if q.mq04 >= 30')],'zah_city','Y',enter='zah_lib_enter')

z+=mapblock('zah_lib_fire','The Great Library, burning','library','interior',interior([
"#################",
"#kkzk#kk%kk#kzkk#",
"#..l.#..S..#.l..#",
"#.z...........z.#",
"#....#.....#....#",
"#%%.kk..l..kk.zk#",
"#...............#",
"#.l.....z.....l.#",
"#......z.z......#",
"#kz.kk.....kk.%%#",
"#.......:.......#",
"#.#.z...:...z.#.#",
"#.#.....:..l..#.#",
"#...l...A.......#",
"########D########"]),[('D','warp zah_city Y on +'),('S','npc zah_sallow_fire'),('A','mark on :')],dark=1)

z+=I('zah_inn','The Folded Page','house',[
"#######v#v#######",
"#b.b.#.....#h..E#",
"#....+..m..+..q.#",
"#b.b.#.qmq.#....#",
"######.....###+##",
"#u.......G......#",
"#ccc.c...mq.....#",
"#.I..c..........#",
"#....c...mq..F..#",
"#jj.............#",
"########D########"],[('I','npc zah_innkeeper'),('G','npc zah_merchant_guest'),('F','npc zah_old_fighter'),('E','chest salve 2')],'zah_city','I')

SHOP=["#####v#####","#kk.jj.kkk#","#.........#","#cccc.....#","#.K.c..x..#","#...c..u..#","#.........#","#####D#####"]
z+=I('zah_store',"Daoud's Necessaries",'house',SHOP,[('K','npc zah_storekeeper')],'zah_city','S')
z+=I('zah_arms','The Tempered Line','forge',[
"######v######",
"#n.h..#kk.kk#",
"#.....#.....#",
"#.S...+..A..#",
"#ccc..#cc.cc#",
"#.....#.....#",
"#..x.....u..#",
"######D######"],[('S','npc zah_smith'),('A','npc zah_armourer')],'zah_city','W')
z+=I('zah_scriv','Inks, Nibs and Sundry Authorities','house',[
"#####v#v#####",
"#kkk.....jjj#",
"#....V......#",
"#..ccccc....#",
"#...........#",
"#.......mq..#",
"#.p.....P...#",
"######D######"],[('V','npc zah_scrivener'),('P','npc zah_apprentice')],'zah_city','V')
z+=I('zah_bureau','The Bureau of Seals','hall',[
"###v###v###v###",
"#k.k.k.k.k.k.k#",
"#.............#",
"#.1...2...3...#",
"#ccc.ccc.ccc..#",
"#.............#",
"#..q.q.q......#",
"#.........P...#",
"#.Q...........#",
"#......X....E.#",
"#######D#######"],[('1','npc zah_clerk_seals'),('2','npc zah_clerk_req'),('3','rub zah_rub_desk'),('P','npc zah_auditor'),
 ('Q','npc zah_queuer'),('E','npc zah_queuer2'),
 ('X','sign "TAKE A NUMBER. Numbers are issued at Window Two. Window Two requires a number."')],'zah_city','B')
z+=I('zah_fines','The Office of Overdue Accounts','house',[
"#####v#####",
"#kkkkkkkkk#",
"#.........#",
"#.cccccc..#",
"#...F.....#",
"#.........#",
"#x.x....E.#",
"#####D#####"],[('F','npc zah_fines_clerk'),('E','chest old_coin 3')],'zah_city','Q')
z+=I('zah_arena','The Arena of the Ledger','keep',[
"#################",
"#qqqqq.....qqqqq#",
"#q.|_______|..q.#",
"#q.|___K___|..q.#",
"#..|_______|....#",
"#..|_______|.S..#",
"#..|_______|....#",
"#..||__+__||....#",
"#.......M.......#",
"#..B.........x..#",
"########D########"],[('K','npc zah_khalid on _'),('M','npc zah_arena_master'),('S','npc zah_spectator'),('B','npc zah_arena_healer')],'zah_city','R')
z+=I('zah_temple',"The House of the Open Eye",'abbey',[
"#######v#######",
"#l....iai....l#",
"#.............#",
"#.....:P:.....#",
"#.qq..:::..qq.#",
"#.....:::.....#",
"#.qq..:::..qM.#",
"#.....:::.....#",
"#.Fq..:::..qq.#",
"#l....:::....l#",
"#######D#######"],[('P','npc zah_priest on :'),('M','npc zah_mourner'),('F','npc zah_cured')],'zah_city','T')
z+=I('zah_tent',"Madam Shirin's Tent",'tent',[
"###########",
"#jj.....pp#",
"#....m....#",
"#...qZq...#",
"#.........#",
"#.l.....l.#",
"#####D#####"],[('Z','npc zah_shirin')],'zah_city','Z')
z+=I('zah_widow',"Marjan's House",'house',[
"#####v#####",
"#b.b..h.kk#",
"#.........#",
"#..mq..W..#",
"#..q......#",
"#.S.....p.#",
"#####D#####"],[('W','npc zah_marjan'),('S','npc zah_marjan_son')],'zah_city','H')
z+=I('zah_poet',"The Poet's House",'house',[
"#####v#####",
"#kk.b...kk#",
"#.........#",
"#.qmq...E.#",
"#.........#",
"#.V.....p.#",
"#####D#####"],[('V','npc zah_poet_servant'),('E','rub zah_rub_chair')],'zah_city','J')
z+=I('zah_mirza',"The Cistern-Keeper's House",'house',[
"#####v#####",
"#b..h..kkk#",
"#.........#",
"#.L..mq...#",
"#.........#",
"#.p.....u.#",
"#####D#####"],[('L','npc zah_laleh')],'zah_city','K')
open(OUT+'qas_zah.map','w').write(z)

# ============================ TAMAR
t='# The Oasis of Tamar.\n\n'
t+=mapblock('tmr_oasis','The Oasis of Tamar','desert_city','town',towns.tamar().rows(),[
 ('A','mark on :'),('I','warp tmr_inn D on +'),('W','warp tmr_warden D on +'),('T','warp tmr_shrine D on +'),
 ('S','warp tmr_store D on +'),('H','warp tmr_samira D on +'),('C','warp tmr_tent D on +'),
 ('K','npc tmr_clerk'),('G','npc tmr_guard'),('N','npc tmr_ostler'),('P','npc tmr_waterboy'),('E','npc tmr_washer'),
 ('F','npc tmr_serrak'),('O','npc tmr_dog'),('M','npc tmr_samira'),('B','npc tmr_idris'),('U','npc tmr_mule'),
 ('X','npc tmr_drover'),('J','npc tmr_girl'),
 ('1','sign "OASIS OF TAMAR. Customs of the Sunscript Dominion. Have your Form of Entry ready. Forms of Entry are obtainable in Zahirat."'),
 ('2','sign "THE THIRD CUP. Caravanserai. The first cup is for thirst, the second for pleasure, the third is on the slate."'),
 ('3','rub tmr_rub_well'),('4','chest antidote 3'),('5','trigger tmr_well_scene if q.tmr_wells == 10'),
 ],world='tamar',encounters='-',level=10,enter='tmr_enter')
t+=I('tmr_inn','The Third Cup','house',[
"######v#v######",
"#b.b.#...#.b.b#",
"#....+...+....#",
"######...######",
"#u...........p#",
"#cccc...mq....#",
"#.I.c.........#",
"#...c...mq..S.#",
"#.........G...#",
"#######D#######"],[('I','npc tmr_innkeeper'),('S','npc tmr_scholar'),('G','npc tmr_merchant')],'tmr_oasis','I')
t+=I('tmr_store',"Farouk's Exact Change",'house',SHOP,[('K','npc tmr_storekeeper')],'tmr_oasis','S')
t+=I('tmr_warden',"The Water-Warden's House",'house',[
"#####v#v#####",
"#kkk..h..b.b#",
"#...........#",
"#.mq....#+###",
"#.W.....#.E.#",
"#.......#...#",
"#..p....#####",
"######D######"],[('W','npc tmr_halima'),('E','rub tmr_rub_ledger')],'tmr_oasis','W')
t+=I('tmr_samira',"Samira's House",'house',[
"#####v#####",
"#b.b..h..k#",
"#.........#",
"#.mq......#",
"#.q....E..#",
"#.........#",
"#####D#####"],[('E','rub tmr_rub_chair')],'tmr_oasis','H')
t+=I('tmr_shrine',"Wayside Shrine of Aumra",'abbey',[
"#########",
"#l.iai.l#",
"#.......#",
"#..:P:..#",
"#.q:::q.#",
"#.q:::q.#",
"####D####"],[('P','npc tmr_priest on :')],'tmr_oasis','T')
t+=I('tmr_tent',"Idris Bey's Tent",'tent',[
"###########",
"#xx.....uu#",
"#....m....#",
"#.b......b#",
"#...R.....#",
"#.........#",
"#####D#####"],[('R','npc tmr_rafiq')],'tmr_oasis','C')
open(OUT+'qas_tmr.map','w').write(t)

# ============================ SALTREACH
s='# Saltreach, in the pans.\n\n'
s+=mapblock('slt_town','Saltreach','desert_city','town',towns.salt().rows(),[
 ('A','mark on :'),('M','warp slt_mine_1 < on d'),('F','warp slt_office D on +'),('I','warp slt_inn D on +'),
 ('S','warp slt_store D on +'),('G','warp slt_glass D on +'),('H','warp slt_house D on +'),('J','warp slt_house2 D on +'),
 ('B','npc slt_foreman'),('C','npc slt_striker'),('E','npc slt_waterwoman'),('K','npc slt_boy'),('N','npc slt_carter'),
 ('O','npc slt_gossip'),('P','npc slt_peddler'),('Q','npc slt_widow'),('R','npc slt_raker on -'),('U','npc slt_gravedigger'),
 ('T','npc slt_serrak'),
 ('1','sign "SALTREACH WORKS. Property of the Calligarchy. Every block weighed, every weight recorded, every record weighed."'),
 ('2','sign "OVERSEER\'S OFFICE. Wages on the ninth. Grievances in writing. Writing materials not provided."'),
 ('3','rub slt_rub_grave'),('4','chest gemstone'),('5','chest fire_flask 2'),
 ],world='saltreach',encounters='-',level=12,floor='_')
s+=I('slt_office',"The Overseer's Office",'house',[
"#####v#v#####",
"#kkk.....kkk#",
"#...........#",
"#..cccccc...#",
"#....V......#",
"#...........#",
"#.x......C..#",
"######D######"],[('V','npc slt_overseer'),('C','npc slt_paymaster')],'slt_town','F')
s+=I('slt_inn','The Brine Cup','house',[
"######v#v######",
"#b.b.#...#.b.b#",
"#....+...+....#",
"######...######",
"#u...........p#",
"#cccc...mq....#",
"#.I.c.........#",
"#...c...mq..S.#",
"#.....G.......#",
"#######D#######"],[('I','npc slt_innkeeper'),('S','npc slt_drunk'),('G','npc slt_auditor')],'slt_town','I')
s+=I('slt_store','The Company Store','house',SHOP,[('K','npc slt_storekeeper')],'slt_town','S')
s+=I('slt_glass',"Anoush's Glassworks",'forge',[
"#####v#####",
"#h.n...jjj#",
"#.........#",
"#.G..cc...#",
"#.........#",
"#.p.p...A.#",
"#####D#####"],[('G','npc slt_glassblower'),('A','npc slt_apprentice')],'slt_town','G')
s+=I('slt_house',"A Miner's House",'house',[
"#####v#####",
"#b.b..h..k#",
"#.........#",
"#.mq...W..#",
"#.q.......#",
"#.....C...#",
"#####D#####"],[('W','npc slt_parisa'),('C','npc slt_kid')],'slt_town','H')
s+=I('slt_house2',"Old Behrouz's House",'house',[
"#####v#####",
"#b....h.kk#",
"#.........#",
"#..mq.....#",
"#.....O...#",
"#.E.......#",
"#####D#####"],[('O','npc slt_behrouz'),('E','chest salve 2')],'slt_town','J')
open(OUT+'qas_slt.map','w').write(s)

# ============================ THE DUNES AND THE TOMB
d='# The Singing Dunes camp, the Tomb gate, and the dungeons of Qasreth.\n\n'
d+=mapblock('qas_dunes_camp','The Camp at the Singing Dunes','dunes','town',towns.camp().rows(),[
 ('A','mark on :'),('E','warp qas_tent_elder D on +'),('R','warp qas_tent_reader D on +'),('V','warp qas_tent_guest D on +'),
 ('X','warp qas_trial_1 < on + if q.mq04 >= 60'),('S','npc qas_sentinel'),
 ('G','npc qas_ssevrik if q.mq04 < 80'),('H','npc qas_hatchling'),('K','npc qas_firekeeper'),('T','npc qas_trader'),
 ('N','npc qas_exile'),('B','npc qas_dunescholar'),
 ('1','sign "A cairn of fused glass. Claw-cut on its face, in the Serrak hand: WALK. READ. TAKE NOTHING. THE WIND IS THE LIBRARIAN."'),
 ('2','chest well_water 2'),
 ],world='singing_dunes',encounters='-',level=15)
d+=I('qas_tent_elder',"The Elder's Tent",'tent',[
"#############",
"#p..l...l..p#",
"#...........#",
"#.....H.....#",
"#..q.....q..#",
"#...........#",
"#.j.......x.#",
"######D######"],[('H','npc qas_hesht')],'qas_dunes_camp','E')
d+=I('qas_tent_reader',"The Sand-Reader's Tent",'tent',[
"###########",
"#jj.....pp#",
"#.........#",
"#..b.R....#",
"#.........#",
"#.l.....l.#",
"#####D#####"],[('R','npc qas_izzra')],'qas_dunes_camp','R')
d+=I('qas_tent_guest',"The Guest Tent",'tent',[
"###########",
"#b.b.b.b.x#",
"#.........#",
"#....l....#",
"#.K.......#",
"#.........#",
"#####D#####"],[('K','npc qas_tentkeeper')],'qas_dunes_camp','V')
d+=mapblock('qas_tomb_gate','The Door of the First Calligarch','dunes','town',[
"^^^^^^^^^^^^^^^^^",
"^^^^^^^^^^^^^^^^^",
"^^^^^i^^D^^i^^^^^",
"^^^^^|.GGG.|^^^^^",
"^^^^...:::...^^^^",
"^^^..l.:::.l..^^^",
"^^.....:::.....^^",
"^....S.:::.K....^",
"^......:::...z..^",
"^..o...:::......^",
"^......:::....o.^",
"^.z....:::......^",
"^......:::..R...^",
"^......:A:......^",
"^^^^^^^.:.^^^^^^^"],[
 ('A','mark on :'),('D','warp qas_tomb_1 < on d if q.mq04 >= 90'),('G','trigger qas_tomb_open on : if q.mq04 == 80'),
 ('S','sign "HERE THE FIRST CALLIGARCH SET DOWN HIS PEN. Let none of another blood trouble the door. Let none of his own trouble it lightly."'),
 ('K','npc qas_ssevrik_tomb'),('R','rub qas_rub_stele')],world='first_tomb',encounters='-',level=17)
d+='''[dungeon qas_stacks]
name = The Blank Stacks
theme = library
gen = maze
floors = 4
size = 2 2
level = 13
encounters = enc_qas_stacks
seed = 404
dark = 1
up = zah_library S
f1 = npc zah_cat if !library_burned
f1 = chest draught 2
f1 = rub qas_rub_stacks1
f1 = chest gold 120
f2 = rub zah_rub_verse
f2 = chest ink_flask 2
f2 = chest knife_4
f3 = rub qas_rub_cistern
f3 = chest robe_4
f3 = chest seed_wit
f3 = chest gold 200
f4 = trigger qas_stacks_heart if q.mq04 == 30
f4 = chest staff_5
f4 = chest sovereign_remedy

[encounters enc_qas_stacks]
rate = 75
group = 4 scroll_mimic scroll_mimic
group = 3 paper_golem scroll_mimic
group = 3 bookwyrm
group = 2 ink_elemental scroll_mimic
group = 2 paper_golem paper_golem
group = 1 bookwyrm scroll_mimic scroll_mimic
group = 1 censer_priest paper_golem

[dungeon qas_trial]
name = The Unkept Track
theme = dunes
gen = grove
floors = 3
size = 2 2
level = 15
encounters = enc_qas_dunes
seed = 77
dark = 0
up = qas_dunes_camp X
f1 = rub qas_rub_dune1
f1 = chest sovereign_remedy
f1 = chest gold 150
f2 = npc qas_cairn
f2 = rub qas_rub_dune2
f2 = chest bow_4
f3 = npc qas_trialkeeper
f3 = chest seed_haste
f3 = chest light_5

[encounters enc_qas_dunes]
rate = 70
group = 4 dune_scorpion dust_devil
group = 3 glass_serpent glass_serpent
group = 3 jackal_raider jackal_raider dust_devil
group = 2 sand_wraith dune_scorpion
group = 2 serrak_exile jackal_raider
group = 1 serrak_exile serrak_exile sand_wraith
group = 1 dune_scorpion dune_scorpion dune_scorpion

[dungeon qas_tomb]
name = The Tomb of the First Calligarch
theme = tomb
gen = rooms
floors = 5
size = 2 2
level = 17
encounters = enc_qas_tomb
seed = 1
dark = 1
up = qas_tomb_gate D
f1 = trigger qas_tomb_r1 if !qas_r1
f1 = chest draught 3
f1 = rub qas_rub_tomb1
f1 = chest gold 250
f2 = trigger qas_tomb_r2 if !qas_r2
f2 = chest sword_5
f2 = chest ink_flask 3
f3 = trigger qas_tomb_r3 if !qas_r3
f3 = chest robe_5
f3 = rub qas_rub_tomb2
f3 = chest seed_will
f4 = trigger qas_tomb_guard if !qas_r4
f4 = chest heavy_5
f4 = chest phoenix_quill
f4 = chest gold 400
f5 = npc qas_djinn
f5 = chest dawn_ward
f5 = chest seed_life

[encounters enc_qas_tomb]
rate = 80
group = 4 tomb_scarab tomb_scarab tomb_scarab
group = 3 mirror_guardian
group = 3 sand_wraith tomb_scarab tomb_scarab
group = 2 scroll_mimic paper_golem
group = 2 mirror_guardian sand_wraith
group = 2 glass_serpent glass_serpent tomb_scarab
group = 1 mirror_guardian mirror_guardian
group = 1 ink_elemental sand_wraith sand_wraith

[dungeon slt_mine]
name = The Lower Galleries
theme = mine
gen = cave
floors = 3
size = 2 2
level = 12
encounters = enc_slt_mine
seed = 9
dark = 1
up = slt_town M
f1 = chest tincture 3
f1 = chest gold 100
f1 = rub slt_rub_tally
f2 = chest maul_4
f2 = chest antidote 2
f2 = chest silver_ingot
f3 = trigger slt_mine_deep if q.slt_strike == 10
f3 = chest heavy_4
f3 = chest seed_guard

[encounters enc_slt_mine]
rate = 70
group = 4 tomb_scarab tomb_scarab
group = 3 dune_scorpion tomb_scarab
group = 3 glass_serpent
group = 2 dust_devil dust_devil
group = 2 glass_serpent tomb_scarab tomb_scarab
group = 1 ink_elemental
group = 1 dune_scorpion dune_scorpion
'''
open(OUT+'qas_dun.map','w').write(d)
open('/home/user/rosie-inksaga/data/world/qas.db','w').write('''# Qasreth: the places of Quire 4.

[place tamar]
name = Oasis of Tamar
world = recto
page = 5 7
map = tmr_oasis
entry = A
icon = village
road = brindleford zahirat

[place zahirat]
name = Zahirat
world = recto
page = 6 8
map = zah_city
entry = A
icon = city
road = saltreach singing_dunes

[place saltreach]
name = Saltreach
world = recto
page = 8 8
map = slt_town
entry = A
icon = town

[place singing_dunes]
name = The Singing Dunes
world = recto
page = 6 9
map = qas_dunes_camp
entry = A
icon = camp

[place first_tomb]
name = Tomb of the First Calligarch
world = recto
page = 7 9
map = qas_tomb_gate
entry = A
icon = ruin
if = qas_guide
''')
