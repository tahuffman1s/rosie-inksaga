from lib import *
out="# Ilvanwy, the Bough-City: platforms in the crowns of nine heart-oaks. Writer: thorn.\n\n"
c=Canvas(51,30,'t')
plats=[(2,18,13,10),(19,17,13,11),(36,17,13,11),(2,2,13,11),(19,1,13,12),(36,2,13,11)]
for x,y,w,h in plats: c.rect(x,y,w,h,'.')
# bridges
c.put(15,23,'====');c.put(32,23,'====');c.put(15,8,'====');c.put(32,8,'====')
c.vput(8,13,'=====');c.vput(25,13,'====');c.vput(42,13,'====')
# the way down
c.vput(7,27,':::');c.vput(8,27,':::')
c.put(4,26,',..::::');c.put(7,26,'::')
# landing: Lodge and inn
c.house(3,19,5,2,'L'); c.house(9,19,6,2,'N')
c.put(3,22,'..:...'); c.put(5,22,':');c.put(11,22,':')
c.put(5,23,':::::::::');c.put(8,24,':');c.put(8,25,':')
c.put(13,25,'||');c.put(13,26,'||'); c.put(3,25,'l');c.put(11,26,'l'); c.put(2,18,'|');c.put(14,18,'|')
# market
c.house(20,18,5,2,'O'); c.house(26,18,5,2,'P')
c.put(22,21,':');c.put(28,21,':');c.put(19,22,':::::::::::::');c.put(19,23,':::::::::::::')
c.put(25,25,'w');c.put(24,25,'*');c.put(26,25,'*');c.put(25,24,'*');c.put(25,26,'*')
c.put(20,25,'m.m');c.put(28,25,'m.m');c.put(19,27,'|');c.put(31,27,'|');c.put(19,17,'|');c.put(31,17,'|');c.put(25,17,':');c.put(25,18,':');c.put(25,19,':');c.put(25,20,':');c.put(25,21,':')
c.put(21,27,'l');c.put(29,27,'l')
# homes
c.house(37,18,5,2,'Q'); c.house(43,18,5,2,'R')
c.put(39,21,':');c.put(45,21,':');c.put(36,22,'::::::::::');c.put(36,23,':::::::');c.put(42,17,':');c.put(42,18,':');c.put(42,19,':');c.put(42,20,':');c.put(42,21,':')
c.put(44,25,'%%');c.put(44,26,'%%');c.put(37,25,'*,*');c.put(37,26,'y*y');c.put(47,23,'l');c.put(36,27,'|');c.put(48,27,'|');c.put(40,26,'q')
# warden post
c.house(4,3,7,3,'S')
c.put(7,6,':');c.put(7,7,':');c.put(7,8,'::::::::');c.put(8,9,':');c.put(8,10,':');c.put(8,11,':');c.put(8,12,':')
c.put(3,10,'|.|.|');c.put(11,10,'ff');c.put(11,11,'..');c.put(12,5,'x');c.put(13,5,'x');c.put(2,2,'|');c.put(14,2,'|');c.put(12,3,'l')
# the Reeve's Bough-Hall
c.put(21,2,'rrrrrrrrr');c.put(21,3,'rrrrrrrrr');c.put(21,4,'rrrrrrrrr');c.put(21,5,'#v#v+v#v#');c.ent('U',25,5)
c.put(25,6,':');c.put(25,7,':');c.put(19,8,':::::::::::::');c.put(25,9,':');c.put(25,10,':');c.put(25,11,':');c.put(25,12,':')
c.put(23,7,'i');c.put(27,7,'i');c.put(20,10,'*y*');c.put(28,10,'*y*');c.put(19,1,'|');c.put(31,1,'|');c.put(19,12,'|');c.put(31,12,'|');c.put(22,11,'l');c.put(28,11,'l')
# scribes' bough
c.house(37,3,5,2,'V'); c.house(43,3,5,2,'W')
c.put(39,6,':');c.put(45,6,':');c.put(39,7,':');c.put(45,7,':');c.put(36,8,'::::::::::');c.put(42,9,':');c.put(42,10,':');c.put(42,11,':');c.put(42,12,':')
c.put(37,10,'*.*.');c.put(37,11,'.*l*');c.put(44,10,'*.*.*');c.put(44,11,'.*.*.');c.put(36,2,'|');c.put(48,2,'|');c.put(47,9,'||')
# lone trunks in the canopy
c.put(17,15,'|');c.put(33,15,'|');c.put(34,5,'|')
E=c.ent
E('A',8,26)
E('B',6,24)   # Sorrel, landing warden
E('C',11,25)  # Ithil the moth-ward
E('D',22,24)  # Quill at the stall
E('E',29,24)  # Master Pell, stranded pedlar
E('F',27,26)  # the sisters
E('G',40,25)  # Miri
E('H',46,24)  # Bracken at the blank
E('I',24,6)   # hall guard
E('J',26,6)   # hall guard
E('K',4,9)    # Ash the trainee
E('M',38,9)   # Fennel the moth-gardener
E('X',46,9)   # Elder Rowan reading her arm
E('Y',19,24)  # bridge singer -> stands on bridge end
E('Z',44,12)  # crow
E('1',12,12)  # rub
E('2',30,2)   # rub
E('3',47,10)  # rub
E('4',13,3)   # chest
E('5',10,27)  # sign
E('6',23,9)   # sign at hall
E('7',20,26)  # Lodge runner
defs={'A':'mark','L':'warp gld_lodge_ilv A','N':'warp ilv_inn N','O':'warp ilv_bowyer O','P':'warp ilv_herbs P',
'Q':'warp ilv_ashbough Q','R':'warp ilv_choir R','S':'warp ilv_wardens S','U':'warp ilv_hall U','V':'warp ilv_scribe V','W':'warp ilv_orrin W',
'B':'npc ilv_sorrel','C':'npc ilv_ithil','D':'npc ilv_quill','E':'npc ilv_pell','F':'npc ilv_sisters','G':'npc ilv_miri',
'H':'npc ilv_bracken','I':'npc ilv_guard_a','J':'npc ilv_guard_b','K':'npc ilv_ash','M':'npc ilv_fennel','X':'npc ilv_rowan',
'Y':'npc ilv_singer','Z':'npc ilv_crow','7':'npc ilv_runner',
'1':'rub ilv_rub_vow','2':'rub ilv_rub_wedding','3':'rub ilv_rub_brother','4':'chest ink_flask',
'5':'sign "Ilvanwy, the Bough-City. Nine oaks, one roof. Guests are asked not to carve."',
'6':'sign "The Bough-Hall of the Reeve of Leaves. Audience at the Reeve\'s remembering."'}
d,rows=c.rows(defs)
out+=emit_map('ilv_city',{'name':'Ilvanwy','theme':'sylvar','kind':'town','world':'ilvanwy','encounters':'-','level':12,'enter':'ilv_arrive'},d,rows)
I=interior
out+=I('ilv_inn',"The Hanging Rest",'house','''
#############
#b.b.b#k.u.p#
#.....#..I..#
#..X..+.ccc.#
#######.....#
#h..m.q...m.#
#..S....T.q.#
#...........#
#####N#######
''',{'N':'warp ilv_city N on +','I':'npc ilv_innkeeper','S':'npc ilv_korrik','T':'npc ilv_old_warden','X':'chest salve 2'})
out+=I('ilv_bowyer',"Hazel's Bows",'house','''
###########
#kk.jj..kk#
#...W.....#
#.cccc....#
#.......n.#
#####O#####
''',{'O':'warp ilv_city O on +','W':'npc ilv_hazel'})
out+=I('ilv_herbs',"The Simple-House",'house','''
###########
#pp.jj.kkk#
#....H....#
#..ccc....#
#.*.....u.#
#####P#####
''',{'P':'warp ilv_city P on +','H':'npc ilv_yarrow'})
out+=I('ilv_ashbough',"The Ashbough Bower",'house','''
###########
#b..k.k..b#
#.........#
#..m.C.h..#
#..q......#
#.M.....X.#
#####Q#####
''',{'Q':'warp ilv_city Q on +','C':'npc ilv_caer','M':'npc ilv_maelis_home if jars_smashed','X':'chest strong_tea 2'})
out+=I('ilv_choir',"The Choir-House",'hall','''
###########
#i...a...i#
#.........#
#.q.q.q.q.#
#....Y....#
#.V.......#
#####R#####
''',{'R':'warp ilv_city R on +','Y':'npc ilv_ysane','V':'npc ilv_wenna'})
out+=I('ilv_wardens',"The Warden Post",'hall','''
#############
#k.k..i..x.x#
#...........#
#..m.F..m...#
#..q....q.T.#
#...........#
#.b.b...u.X.#
#####S#######
''',{'S':'warp ilv_city S on +','F':'npc ilv_faelar','T':'npc ilv_tamsel','X':'chest draught 2'})
out+=I('ilv_hall',"The Bough-Hall",'hall','''
#################
#i..k...a...k..i#
#......_R_......#
#.|...._:_....|.#
#......_:_......#
#.|..G._:_.H..|.#
#......_:_......#
#.|...._:_....|.#
#......_:_......#
#######TTT#######
#......_:_......#
#.q.C.._:_..E.q.#
#......_:_......#
#......_:_......#
########U########
''',{'U':'warp ilv_city U on +','R':'npc ilv_aelin','G':'npc ilv_hall_warden','H':'npc ilv_corriel','C':'npc ilv_petitioner','E':'npc ilv_elder_thorn','T':'trigger ilv_audience on : if q.mq02 == 20'})
out+=I('ilv_scribe',"Linnet's Bower",'house','''
###########
#kkk.m.kkk#
#....L....#
#.m.....m.#
#.q..*..q.#
#####V#####
''',{'V':'warp ilv_city V on +','L':'npc ilv_linnet'})
out+=I('ilv_orrin',"Orrin's Bower",'house','''
#########
#b.k.h..#
#.......#
#.O.m.q.#
#.......#
####W####
''',{'W':'warp ilv_city W on +','O':'npc ilv_orrin'})
open('/home/user/rosie-inksaga/data/maps/thorn_ilvanwy.map','w').write(out)
print('\n'.join(rows))
