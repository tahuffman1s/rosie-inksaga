from cv import *
import rest, merrow
out="# The Sable Isles: Corsair's Rest, Merrowdeep, the Wrecker's Teeth, and decks at sea.\n\n"
out+=block('isl_rest',"Corsair's Rest",'port','town',rest.c.rows(),[
"A = mark",
"B = sign \"THE LONG DROP. Beds, rum, and a short walk to both. NO DUELLING INDOORS (the furniture has feelings).\"",
"C = npc isl_dockmaster","D = npc isl_angler","E = npc isl_bounty_board","F = npc isl_ring_champion","G = npc isl_ring_bookie",
"H = npc isl_pilot_kid","J = npc isl_teeth_sentry","K = npc isl_parrot","M = npc isl_marooned","P = npc isl_pedlar",
"Q = npc isl_gate_left","R = npc isl_gate_right","T = npc isl_ship_dog","X = chest gemstone 1",
"I = warp isl_rest_inn A on +","S = warp isl_rest_store A on +","N = warp isl_rest_nix A on +",
"1 = warp isl_rest_h1 A on +","2 = warp isl_rest_h2 A on +","3 = warp isl_rest_h3 A on +",
],"world = corsairs_rest\nencounters = -\nlevel = 21\nenter = isl_rest_enter")
out+=interior('isl_rest_inn','The Long Drop','hall',[
"###############",
"#b.b.b#uu.kkk.#",
"#.....+...B...#",
"#b.b.F#.cccc..#",
"#######.......#",
"#C.m.q...q.m.D#",
"#..q.......q..#",
"#.....E.......#",
"#######A#######"],[
"A = warp isl_rest I on +","B = npc isl_innkeeper","C = npc isl_inn_gunner","D = npc isl_inn_navigator","E = npc isl_inn_singer","F = chest draught 1"])
out+=interior('isl_rest_store','Fenced & Found','house',[
"###########",
"#xx.kk.jju#",
"#....B....#",
"#.cccc..C.#",
"#.........#",
"#####A#####"],[
"A = warp isl_rest S on +","B = npc isl_shop_fence","C = npc isl_shop_armourer"])
out+=interior('isl_rest_h1','Needle Nan\'s','house',[
"#########",
"#k.j.h.b#",
"#.......#",
"#.B.m.C.#",
"#...q...#",
"####A####"],[
"A = warp isl_rest 1 on +","B = npc isl_needle_nan","C = npc isl_nan_customer"])
out+=interior('isl_rest_nix','The Shrine of the Spilled Drop','abbey',[
"#########",
"#l..a..l#",
"#...B...#",
"#.......#",
"#q.q.q.q#",
"#C.....D#",
"####A####"],[
"A = warp isl_rest N on +","B = npc isl_aunt_sixes","C = npc isl_shrine_loser","D = rub isl_rub_shrine"])
out+=interior('isl_rest_h2','Old Reckon\'s house','house',[
"#########",
"#kk.h..b#",
"#.......#",
"#.B.m..C#",
"#...q...#",
"####A####"],[
"A = warp isl_rest 2 on +","B = npc isl_old_reckon","C = chest ink_flask 2"])
out+=interior('isl_rest_h3','Surgeon Hacke','house',[
"#########",
"#b.b.jjk#",
"#.......#",
"#.B.m..C#",
"#.......#",
"####A####"],[
"A = warp isl_rest 3 on +","B = npc isl_surgeon","C = npc isl_patient"])
out+=block('isl_merrow','Merrowdeep','seacave','town',merrow.c.rows(),[
"A = mark","W = warp @world merrowdeep on =",
"B = npc isl_merrow_ullo","C = npc isl_merrow_pearler","D = npc isl_merrow_bather","E = npc isl_merrow_child",
"F = npc isl_merrow_shells","G = npc isl_merrow_warmer","H = npc isl_merrow_philosopher","J = npc isl_tide_singer",
"K = npc isl_choir_alto","M = npc isl_choir_bass","N = npc isl_merrow_nurse","P = npc isl_merrow_dicer",
"Q = npc isl_merrow_guard","R = rub isl_rub_pool","S = npc isl_castaway","T = npc isl_merrow_coralsmith",
"U = sign \"A pillar worn smooth at the height of a hand. No writing. The Merrow touch it as they pass and hum one note, and the note is its name.\"",
"X = chest seed_ink 1","Z = warp isl_undersong_1 < on d",
],"encounters = -\nlevel = 22\ndark = 1\nenter = isl_merrow_enter")
out+=block('isl_teeth_landing',"The Wrecker's Teeth: the Gullet",'keep','town',[
"......:..........",
"..o...A....o.....",
"......:......z...",
".z....:..........",
"..x...:....u.....",
"......:..........",
"^^^^^^:^^^^^^^^^^",
"^^####G####^^^^^^",
"^^#...:...#^^^^^^",
"^^#.l.:.l.#^^^^^^",
"^^#...:...#####^^",
"^^#.H.:.......#^^",
"^^#...:..u.x..#^^",
"^^#...:.......#^^",
"^^#...:.......#^^",
"^^#.E.:.....F.#^^",
"^^#...:.......#^^",
"^^#...:::::...#^^",
"^^#.l.....:.l.#^^",
"^^#.......:...#^^",
"^^####C###+####^^",
"^^^^^#.###.#^^^^^",
"^^^^^#.###.#^^^^^",
"^^^^^#B###.#^^^^^",
"^^^^^#####.#^^^^^",
"^^^^^^^^^#.#^^^^^",
"^^^^^^^^^#.#^^^^^",
"^^^^^^^^^#Z#^^^^^",
"^^^^^^^^^###^^^^^",
"^^^^^^^^^^^^^^^^^"],[
"A = mark",
"G = npc isl_gate_boatswain if !isl_sung_in",
"H = npc isl_yard_powder","E = npc isl_yard_cook","F = npc isl_yard_lookout",
"C = npc isl_stair_guard on + if !isl_court_seen",
"B = warp isl_teeth_court A on <",
"Z = warp isl_teeth_1 < on d",
],"world = wreckers_teeth\nencounters = -\nlevel = 23\nenter = isl_teeth_enter")
out+=block('isl_teeth_court',"The Admiral's Court",'ship','interior',pad([
"###############",
"#x.i.......i.u#",
"#......B......#",
"#.....mmm.....#",
"#.C.........D.#",
"#.............#",
"#l.q.q._.q.q.l#",
"#......_......#",
"#.E...._....F.#",
"#......_......#",
"#l....._.....l#",
"###Z###A#######"]),[
"A = mark",
"Z = warp isl_teeth_landing B on <",
"B = npc isl_vance","C = npc isl_court_mate","D = npc isl_court_nix_dicer","E = npc isl_court_gunner","F = npc isl_court_cabin_boy",
],"encounters = -\nlevel = 25")
out+=block('isl_deck','The Unpaid Debt, burning','ship','interior',[
"~~~~~~~~~~~~~~~~~",
"~~~~~#######~~~~~",
"~~~##___z___##~~~",
"~~#____|B|____#~~",
"~~#___________#~~",
"~~#_z_______u_#~~",
"~~#___________#~~",
"~~#_____|_____#~~",
"~~#___________#~~",
"~~#_x_______z_#~~",
"~~#___________#~~",
"~~#___________#~~",
"~~~##___A___##~~~",
"~~~~~#######~~~~~",
"~~~~~~~~~~~~~~~~~"],[
"A = mark","B = npc isl_dele_deck"],"encounters = -\nlevel = 26\nfloor = _\ndark = 1")
out+=block('isl_maw_deck','The Maw','ship','interior',[
"~~~~~~~~~~~~~~~~~",
"~~~~~~~~~~~~~~~~~",
"~~~~~~~z~~~~~~~~~",
"~~~~~~~~~~~z~~~~~",
"~~~~~~#####~~~~~~",
"~~~~##__K__##~~~~",
"~~~#_________#~~~",
"~~~#____|____#~~~",
"~~~#_________#~~~",
"~~~#_u_____x_#~~~",
"~~~#____A____#~~~",
"~~~~##__W__##~~~~",
"~~~~~~#####~~~~~~",
"~~~~~~~~~~~~~~~~~",
"~~~~~~~~~~~~~~~~~"],[
"A = mark","W = warp @world isl_maw","K = trigger isl_kraken_scene if !isl_kraken_dead"],"encounters = -\nlevel = 28\nfloor = _")
open('/home/user/rosie-inksaga/data/maps/coast_isl.map','w').write(out)
