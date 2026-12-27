from lib import *
out="# Mosswater: the trading hamlet at the eaves of the Thornwald. Writer: thorn.\n\n"
grid='''
tttttttttttttt::tttttttttttttttttt
tttttttttttttt::tttttttttttttttttt
tttt,,ttttt..,::,...ttttttt,,.tttt
ttt..*..tt...,::,......ttt..*..ttt
tt..rrrr.....,::,..........i...ttt
tt..rrrr..y..,::,...y.....*a*...tt
tt..#+v#....l.::.l..........,...tt
tt...:........::...........:....tt
t....::::::::::::::::::::::::....t
t..y.....m..m.::..m..m.......y...t
t.......,.....::........,........t
t"".....*..f..::..f.........*..""t
~~~~~~~--~~~~~==~~~~~~~~~~~-~~~~~~
~~~~~~~~~~~~~~==~~~~~~~~~~~~~~~~~~
t..,.......f..::..f..........,...t
t..rrrrrr.....::........rrrrr....t
t..rrrrrr...l.::.l......rrrrr....t
t..#v+#v#.....::........#+#v#....t
t....:........::.........:.......t
t....:::::::::::::::::::::.......t
t..y......,...::......,.......y..t
t.rrrrr...*...::.....rrrrr.......t
t.rrrrr..*w*..::.....rrrrr..fff..t
t.#+#v#...*...::.....#v#+#..f.f..t
t..:..........::........:...f"f..t
t..:::::::::::::::::::::::..f+f..t
t...,.........::...%%........,...t
tt.....--.....::..l...........y.tt
ttt.y..--.....::.........,....tttt
tttttttttttttt::tttttttttttttttttt
'''.strip('\n').split('\n')
c=Canvas(34,30)
for y,r in enumerate(grid):
    assert len(r)==34,(y,len(r))
    c.put(0,y,r)
E=c.ent
E('A',14,27)
E('T',14,1);E('T',15,1)
E('B',5,6);E('C',5,17);E('D',25,17);E('E',3,23);E('F',24,23)
E('G',13,6)   # Dunstan the hayward
E('H',9,10)   # Thessaly, stranded Sylvar trader
E('I',18,10)  # Orla, stallholder
E('J',5,11)   # Tansy
E('K',12,23)  # Nell at the well
E('M',25,6)   # Ambrose at the shrine
E('N',20,27)  # dog at the blank
E('O',9,20)   # Gammer Twill
E('P',10,20)  # chicken
E('Q',19,14)  # Kestrel, wayfarer
E('R',9,27)   # Odo fishing
E('S',17,28)  # sign south
E('U',21,10)  # Jory the carter
E('V',12,3)   # sign at the forest path
E('W',28,4)   # rub at the shrine
E('X',29,23)  # chest in the garden
E('Y',30,10)  # woodcutter's wife Maud? -> Sylvar-watcher
E('Z',22,26)
E('3',28,2)   # the bear  # Wick, who stares at the blank
defs={
'A':'mark',
'T':'trigger msw_arrow_scene if !thw_path_open',
'B':'warp msw_shed B','C':'warp msw_inn C','D':'warp msw_store D','E':'warp msw_sedge E','F':'warp msw_marsh F',
'G':'npc msw_dunstan','H':'npc msw_thessaly','I':'npc msw_orla','J':'npc msw_tansy','K':'npc msw_nell',
'M':'npc msw_ambrose','N':'npc msw_dog','O':'npc msw_twill','P':'npc msw_chicken','Q':'npc msw_kestrel',
'R':'npc msw_odo','U':'npc msw_jory','Y':'npc msw_hale_wife','Z':'npc msw_wick',
'S':'sign "Mosswater. South: the High Road and Highcalder. North: the Thornwald, by leave of the Leaves."',
'V':'sign "The Greenway to Ilvanwy. Keep to the path. The path will not always keep to you."',
'3':'npc msw_bear if q.msw_bear == 10','W':'rub msw_shrine_rub','X':'chest seed_life',
}
d,rows=c.rows(defs)
out+=emit_map('msw_hamlet',{'name':'Mosswater','theme':'village','kind':'town','world':'mosswater','encounters':'-','level':10,'enter':'msw_arrive'},d,rows)

out+=interior('msw_shed',"The Moth Shed",'house','''
#########
#j.l.l.j#
#.......#
#.P...x.#
#.....u.#
####B####
''',{'B':'warp msw_hamlet B on +','P':'npc msw_pim'})
out+=interior('msw_inn',"The Wet Boot",'house','''
#############
#u..I...#b.b#
#cccc...#...#
#.......+...#
#.m.q.m.#b.X#
#.q...q.#####
#..S..T....h#
#.......q..q#
######C######
''',{'C':'warp msw_hamlet C on +','I':'npc msw_innkeeper','S':'npc msw_bard','T':'npc msw_woodcutter','X':'chest tincture 2'})
out+=interior('msw_store',"Alder's Trade Post",'house','''
###########
#kkk.jj.kk#
#..K......#
#cccc.....#
#.....x.u.#
#.....x...#
#####D#####
''',{'D':'warp msw_hamlet D on +','K':'npc msw_bryn'})
out+=interior('msw_sedge',"The Ferryman's House",'house','''
#########
#b.h..k.#
#.......#
#.m.H...#
#.q.....#
###E#####
''',{'E':'warp msw_hamlet E on +','H':'npc msw_hob'})
out+=interior('msw_marsh',"Widow Marsh's House",'house','''
#########
#k.h.b.p#
#.......#
#..M.m..#
#....q.Z#
#####F###
''',{'F':'warp msw_hamlet F on +','M':'npc msw_marsh','Z':'npc msw_cat'})
open('/home/user/rosie-inksaga/data/maps/thorn_mosswater.map','w').write(out)
