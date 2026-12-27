from cv import *
import psb
out='# Port Sable, the free city, and its rooms. Generated from a drawing; edit by hand from here on.\n\n'
out+=block('psb_city','Port Sable','port','town',psb.c.rows(),[
"A = mark",
"B = trigger psb_nib_scene on : if q.mq05 == 20",
"E = sign \"PORT SABLE. A free city. No king's writ is needed here, and none will help you.\"",
"G = npc psb_watch_gate",
"J = npc psb_redactor_asker if q.mq05 >= 30 and !plume_tides and !psb_askers_gone",
"K = npc psb_fishwife",
"P = npc psb_child_pip",
"Q = npc psb_old_salt on =",
"R = npc psb_porter",
"U = npc psb_quarter_watch",
"V = npc psb_nix_crier",
"X = chest old_coin 3",
"Y = rub psb_rub_headland",
"Z = npc psb_flag_bard",
"0 = npc psb_cat",
"7 = npc psb_pier_second on =",
"8 = npc psb_spice_merchant",
"9 = npc psb_town_crier",
"L = warp gld_lodge_psb A on +",
"M = warp gld_den_psb A on +",
"I = warp psb_inn A on +",
"H = warp psb_moot A on +",
"N = warp psb_nix A on +",
"S = warp psb_general A on +",
"W = warp psb_armoury A on +",
"C = warp psb_chart A on +",
"O = warp psb_office A on +",
"1 = warp psb_h1 A on +",
"2 = warp psb_h2 A on +",
"3 = warp psb_h3 A on +",
"4 = warp psb_h4 A on +",
"5 = warp psb_h5 A on +",
"6 = warp psb_h6 A on +",
"F = warp psb_fish A on +",
"T = warp psb_flag A on +",
"D = warp psb_drowned_1 < on d",
],"world = port_sable\nencounters = -\nlevel = 18\nenter = psb_enter")

out+=interior('psb_inn','The Tarred Gull','house',[
"#############",
"#b.b.b#k.kk.#",
"#.....#..B..#",
"#E....+.ccc.#",
"#b.b..#.....#",
"#######.q.q.#",
"#C.m.....m.D#",
"#..q........#",
"######A######"],[
"A = warp psb_city I on +","B = npc psb_innkeeper","C = npc psb_guest_dvarrin","D = npc psb_guest_poet","E = chest salve 2"])

out+=interior('psb_general','Whelk & Daughter, Sundries','house',[
"###########",
"#kkk.jjj.u#",
"#....B...x#",
"#.cccc....#",
"#.........#",
"#p..C...xx#",
"#####A#####"],[
"A = warp psb_city S on +","B = npc psb_shop_general","C = npc psb_shop_customer"])

out+=interior('psb_armoury','The Careened Anvil','forge',[
"###########",
"#h.n.k.kk.#",
"#....B....#",
"#.ccc.....#",
"#.......C.#",
"#x.u......#",
"#####A#####"],[
"A = warp psb_city W on +","B = npc psb_shop_smith","C = npc psb_smith_prentice"])

out+=interior('psb_chart','Marrin, Charts & Soundings','library',[
"###########",
"#kkkk.kkkk#",
"#.........#",
"#.mm..B...#",
"#.mm......#",
"#C......j.#",
"#####A#####"],[
"A = warp psb_city C on +","B = npc psb_cartographer","C = npc psb_chart_clerk"])

out+=interior('psb_moot','The Harbourmoot','hall',[
"###############",
"#i.....a.....i#",
"#......B......#",
"#.q.q.mmm.q.q.#",
"#C...........D#",
"#.q.q.....q.q.#",
"#......_......#",
"#|..E.._....F|#",
"#......_......#",
"#l....._.....l#",
"#######A#######"],[
"A = warp psb_city H on +","B = npc psb_harbourmistress","C = npc psb_moot_fenwick","D = npc psb_moot_sabra","E = npc psb_moot_clerk","F = npc psb_petitioner"],"encounters = -")

out+=interior('psb_nix','The Chapel of the Blot','abbey',[
"#########",
"#l..a..l#",
"#...B...#",
"#.......#",
"#q.q.q.q#",
"#.......#",
"#q.qCq.D#",
"#.......#",
"####A####"],[
"A = warp psb_city N on +","B = npc psb_nix_priest","C = npc psb_nix_gambler","D = rub psb_rub_chapel"])

out+=interior('psb_office','The Harbour Office','house',[
"###########",
"#kk.k.u.xx#",
"#.........#",
"#.ccccc.C.#",
"#...B.....#",
"#j......D.#",
"#####A#####"],[
"A = warp psb_city O on +","B = npc psb_tally_clerk","C = npc psb_pilot_retired","D = sign \"NOTICE. The light on Lantern Rock is OUT. Ships enter by day or by prayer. Masters with complaints may address them to the hag.\""])

out+=interior('psb_h1','A narrow house','house',[
"#########",
"#b.k.h..#",
"#.......#",
"#..m.B..#",
"#p..q...#",
"####A####"],[
"A = warp psb_city 1 on +","B = npc psb_widow_anstice"])

out+=interior('psb_h2','Captain Orrery\'s house','house',[
"###########",
"#k.h..b..x#",
"#.........#",
"#.B.m...C.#",
"#...q.....#",
"#####A#####"],[
"A = warp psb_city 2 on +","B = npc psb_captain_orrery","C = chest ink_flask 1"])

out+=interior('psb_h3','The Lily-Lodging','house',[
"###########",
"#p.b.b.jj.#",
"#.....B...#",
"#.C.m.....#",
"#...q..D..#",
"#####A#####"],[
"A = warp psb_city 3 on +","B = npc psb_murkin_ma","C = npc psb_murkin_kid","D = npc psb_murkin_gran"])

out+=interior('psb_fish','The Fish Hall','hall',[
"#############",
"#u.x.u.x.u.x#",
"#...........#",
"#.mmm.B.mmm.#",
"#...........#",
"#.C.mmm...D.#",
"#...........#",
"######A######"],[
"A = warp psb_city F on +","B = npc psb_fishmonger","C = npc psb_merrow_trader","D = npc psb_fish_buyer"])

out+=interior('psb_h4','Doctor Pell\'s study','library',[
"###########",
"#kkk.h.kkk#",
"#.........#",
"#.m.B...j.#",
"#.q.....C.#",
"#####A#####"],[
"A = warp psb_city 4 on +","B = npc psb_doctor_pell","C = sign \"A cabinet of wax cylinders, each labelled in a tiny hand: 'Tide-song, 3rd verse, NOT IT.' 'Tide-song, 3rd verse, NEARLY.' 'Gull.'\""])

out+=interior('psb_h5','An empty house','house',[
"#########",
"#%%.k...#",
"#%......#",
"#..m.B..#",
"#C..q...#",
"####A####"],[
"A = warp psb_city 5 on +","B = rub psb_rub_emptyhouse","C = chest tincture 3"])

out+=interior('psb_h6','Cook Barnaby\'s kitchen','house',[
"###########",
"#h.pp.jj.u#",
"#.........#",
"#.ccc.B...#",
"#......m.C#",
"#####A#####"],[
"A = warp psb_city 6 on +","B = npc psb_cook_barnaby","C = npc psb_cook_niece"])

out+=block('psb_flag','The Blotted Flag','hall','interior',[
"#################",
"#uu.kkkk.B.kk.xx#",
"#u..ccccc.cc...x#",
"#...............#",
"#.m.q...C..q.m..#",
"#.E.....m....F..#",
"#.m.q...q..q.m..#",
"#...............#",
"#.q.........q.G.#",
"#Hm.q..._...m...#",
"#.q....._...q...#",
"#......._.....I.#",
"#l.J...._...K..l#",
"#......._.......#",
"########A########"],[
"A = warp psb_city T on +","B = npc psb_mother_careen","C = npc psb_captain_fenn","E = npc psb_captain_brannigan","F = npc psb_flag_quartermaster",
"G = npc psb_flag_drunk","H = npc psb_card_sharp","I = npc psb_flag_corsair_a","J = npc psb_flag_corsair_b","K = npc psb_flag_mute"],"encounters = -")
open('/home/user/rosie-inksaga/data/maps/coast_psb.map','w').write(out)
