from cv import *
import gul
out='# Gullsworth, a fishing town under a dark lighthouse.\n\n'
out+=block('gul_town','Gullsworth','coastfield','town',gul.c.rows(),[
"A = mark",
"B = npc gul_net_mender",
"C = npc gul_dog on : if !gul_dog_home",
"D = npc gul_fisher_hob on =",
"E = npc gul_goodwife",
"F = npc gul_child_tansy",
"G = npc gul_prentice",
"H = npc gul_wreck_watch on =",
"J = npc gul_stranger",
"K = npc gul_old_marget",
"M = npc gul_gardener",
"P = sign \"GULLSWORTH. Catch landed here pays the Sable tithe. The light is OUT. Mind the Rock.\"",
"Q = npc gul_chicken",
"R = sign \"OKORO & NO SONS, Shipwrights. Hulls mended, masts stepped, opinions free.\"",
"T = npc gul_fisher_wyn on =",
"X = chest seed_luck 1",
"1 = warp gul_h1 A on +","2 = warp gul_h2 A on +","3 = warp gul_h3 A on +","4 = warp gul_h4 A on +",
"I = warp gul_inn A on +","N = warp gul_chapel A on +","S = warp gul_store A on +","W = warp gul_yard A on +",
],"world = gullsworth\nencounters = -\nlevel = 18")
out+=interior('gul_inn','The Net & Needle','house',[
"#############",
"#b.b.b#k.kk.#",
"#.....+..B..#",
"#b.b.E#.ccc.#",
"#######.....#",
"#C.m.....m.D#",
"#..q.....q..#",
"######A######"],[
"A = warp gul_town I on +","B = npc gul_innkeeper","C = npc gul_inn_keeper_light","D = npc gul_inn_fisher","E = chest antidote 2"])
out+=interior('gul_store','Pask\'s Chandlery','house',[
"###########",
"#kk.uu.jjx#",
"#....B....#",
"#.cccc....#",
"#.D.....C.#",
"#####A#####"],[
"A = warp gul_town S on +","B = npc gul_shop_pask","C = npc gul_pask_son","D = npc gul_dog_home_npc if gul_dog_home == 1"])
out+=interior('gul_chapel','The Net-Loft Chapel','abbey',[
"#########",
"#l..a..l#",
"#...B...#",
"#q.q.q.q#",
"#.......#",
"#C.....D#",
"####A####"],[
"A = warp gul_town N on +","B = npc gul_sister_ebb","C = npc gul_mourner","D = rub gul_rub_drowned_list"])
out+=interior('gul_h1','The keeper\'s cottage','house',[
"#########",
"#b.b.h.k#",
"#.......#",
"#.B.m..C#",
"#...q...#",
"####A####"],[
"A = warp gul_town 1 on +","B = npc gul_keeper_wife","C = npc gul_keeper_boy"])
out+=interior('gul_h2','A fisher\'s house','house',[
"#########",
"#b..h..u#",
"#.......#",
"#.m.B...#",
"#.q....p#",
"####A####"],[
"A = warp gul_town 2 on +","B = npc gul_granfer_tull"])
out+=interior('gul_h3','A tidy house','house',[
"#########",
"#k.h..bb#",
"#.......#",
"#.B..m.C#",
"#....q..#",
"####A####"],[
"A = warp gul_town 3 on +","B = npc gul_twin_ada","C = npc gul_twin_ida"])
out+=interior('gul_h4','A shuttered house','house',[
"#########",
"#x.x.k.u#",
"#.......#",
"#B..m..C#",
"#...q...#",
"####A####"],[
"A = warp gul_town 4 on +","B = npc gul_tallow_man","C = chest smoke_bomb 2"])
out+=interior('gul_yard','Okoro\'s Yard','forge',[
"#############",
"#n.x.u.k.xx.#",
"#...........#",
"#.zzz.B..n..#",
"#.zzz.......#",
"#.......C.D.#",
"#h..........#",
"######A######"],[
"A = warp gul_town W on +","B = npc gul_okoro","C = npc gul_yard_caulker","D = sign \"A half-model of a sloop, the name painted very small on the stern: MARGINAL GAINS. Somebody loved this boat. Somebody also hit a rock with it.\""])
open('/home/user/rosie-inksaga/data/maps/coast_gul.map','w').write(out)
