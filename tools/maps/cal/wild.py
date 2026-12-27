from lib import *
def abbey():
    c=C(34,30,'.'); rnd=scatter(c,51,0.06,0.05)
    c.frame(0,0,34,30,'t'); c.frame(3,2,28,24,'#'); c.rect(4,3,26,22,'.')
    scat=scatter(C(1,1),1)
    c.vl(16,12,29); c.g[25][16]='+'; c.hl(8,25,12); 
    # church
    c.house(11,4,11,6,5,'C'); c.vl(16,10,11); c.put(13,9,'|'); c.put(19,9,'|')
    # guest-house
    c.house(5,15,7,4,3,'H'); c.vl(8,19,20); c.hl(8,16,20)
    # herb garden
    c.frame(20,15,9,6,'f'); c.g[15][24]='.'; c.rect(21,16,7,4,'*'); c.put(21,17,'"""""""'); c.put(24,18,'1'); c.vl(24,13,14)
    # graves and the crypt
    c.put(5,5,'g.g.g'); c.put(5,7,'g.g.g'); c.put(5,9,'g.U.g'); c.put(24,4,'rrr'); c.put(24,5,'rrr'); c.put(24,6,'#D#'); c.vl(25,7,11); c.put(28,8,'i'); c.put(23,8,'2')
    c.put(14,14,'w'); c.put(18,15,'3'); c.put(13,22,'4'); c.put(18,23,'l'); c.put(14,23,'l'); c.put(27,23,'Z'); c.put(6,22,'tt'); c.put(5,23,'t')
    c.put(16,27,'A'); c.put(19,27,'5')
    ents=[('A','mark on :'),('C','warp cal_abbey_church B on +'),('H','warp cal_abbey_house B on +'),
      ('D','warp cal_crypt_1 < on d'),('1','npc cal_herbalist'),('2','npc cal_sexton'),('3','npc cal_novice'),('4','npc cal_gatekeeper'),
      ('5','npc cal_pilgrim'),('U','rub cal_rub_grave'),('Z','chest draught')]
    props=[('name',"Saint Aumra's Rest"),('theme','abbey'),('kind','town'),('world','aumras_rest'),('encounters','-'),('level','8')]
    return block('map','cal_abbey',props,c.rows(),ents)
def gate():
    rows=['^^^^^^^^^^^^^^^^^',
          '^^^^^rrrrrrr^^^^^',
          '^^^^^rrrrrrr^^^^^',
          '^^^^^#v#D#v#^^^^^',
          '^z..,...:....,.z^',
          '^..g.g..:..|....^',
          '^.......:.....R.^',
          '^..g.g..:..|....^',
          '^^^^^^..:..^^^^^^',
          'ttttt^^^+^^^ttttt',
          't.......:..,...tt',
          't..1h...:....t..t',
          't.,.2...:..Z....t',
          'tt......A...,..tt',
          'ttttttt.:.ttttttt']
    ents=[('A','mark on :'),('D','warp gry_keep_1 < on d'),('1','npc gry_wat'),('2','npc gry_wat_dog'),('R','rub gry_rub_wall'),('Z','chest tincture 3')]
    props=[('name','Greywatch Keep: The Gate'),('theme','keep'),('kind','town'),('world','greywatch'),('encounters','-'),('level','9')]
    return block('map','gry_gate',props,rows,ents)
DUNGEONS='''
[dungeon hlm_cellar]
name = The Mill Cellars
theme = cave
gen = rooms
floors = 2
size = 1 1
level = 1
encounters = enc_hlm_cellar
seed = 5
dark = 1
up = hlm_mill C
f1 = chest travel_bread 2
f2 = chest seed_life
f2 = rub hlm_rub_cellar
f2 = chest gold 35

[dungeon bar_barrows]
name = The Barrowdowns
theme = tomb
gen = rooms
floors = 3
size = 2 2
level = 7
encounters = enc_bar
seed = 11
dark = 1
world = barrowdowns
down = hcl_wards S
f1 = chest tincture 3
f1 = rub bar_rub_first
f1 = chest gold 90
f2 = chest sword_2
f2 = chest ink_vial 2
f2 = rub bar_rub_letter
f2 = npc bar_shade
f3 = trigger bar_guardian
f3 = chest seed_guard
f3 = chest light_2
f3 = rub bar_rub_verse
f3 = chest gold 200

[dungeon gry_keep]
name = Greywatch Keep
theme = keep
gen = rooms
floors = 4
size = 2 2
level = 10
encounters = enc_gry
seed = 29
dark = 1
up = gry_gate D
f1 = chest salve 2
f1 = npc gry_faded_sentry
f1 = rub gry_rub_orders
f2 = chest gry_roll
f2 = chest heavy_2
f2 = npc gry_faded_cook
f2 = chest gold 150
f3 = trigger gry_captain
f3 = chest sword_3
f3 = chest smelling_salts 2
f3 = rub gry_rub_names
f4 = trigger gry_top
f4 = chest ink_flask
f4 = chest seed_might

[dungeon cal_crypt]
name = The Crypt of Saint Aumra's Rest
theme = tomb
gen = rooms
floors = 3
size = 2 2
level = 9
encounters = enc_cal_crypt
seed = 47
dark = 2
up = cal_abbey D
f1 = chest tincture 3
f1 = chest gold 110
f2 = chest robe_2
f2 = rub cal_rub_crypt
f2 = chest ink_vial 3
f3 = trigger cal_crypt_end
f3 = chest ring_will
f3 = chest seed_will
'''
