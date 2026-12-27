# The Gloamfen: items, shops and quests. (Quire 6.)

[item plume_dusk_item]
name = The Plume of Dusk
kind = key
price = 0
desc = A grey feather of the First Pen, worn smooth where ten centuries of monks have held it. The ink on its tip never dries.

[item pdw_lily_token]
name = Lily-Token
kind = key
price = 0
desc = A disc of bog-oak carved with a lily and a great many small frogs. The Mayor of Puddlewick's leave to walk the lily-road.

[item pdw_hat_names]
name = The Names in the Hat
kind = key
price = 0
desc = Twenty-nine names in Glub's square hand, on eel-skin, much folded. Beside each one he has written: WHO?

[item pdw_chain]
name = Mayoral Chain of Puddlewick
kind = key
price = 0
desc = Forty links of green bronze, each stamped with a lily. A heron has been sitting on it.

[item pdw_ode_book]
name = Odes, Mostly Damp
kind = tome
price = 30
use = read pdw_ode_read
desc = The collected verse of Ode-to-Mud, Poet of Puddlewick. Water has got at it. The water was being kind.

[item pdw_reed_whistle]
name = Reed Whistle
kind = charm
price = 300
spd = 3
lck = 2
desc = It makes a noise like a kettle with a grievance. Herons cannot bear it.

[item pdw_galoshes]
name = Mayoral Galoshes
kind = charm
price = 0
spd = 5
lck = 4
resist = rime
desc = The boots of office of the Mayor of Puddlewick. Made for a frog. They fit anybody who has earned them.

[item pdw_fly_pie]
name = Fly Pie
kind = use
price = 90
use = heal 260
desc = Mother Gullet's. Best not looked at closely, like most good things.

[item pdw_smoked_eel]
name = Smoked Eel
kind = use
price = 45
use = heal 120
desc = A span of Gloamfen eel, smoked over reed. Keeps for a year, or until someone finds it.

[item mab_grey_candle]
name = Grey Candle
kind = use
price = 110
use = mp 70
desc = A reading-candle of the Ashen Monks. Burn a thumb's length and the words come easier.

[item fen_ticket]
name = Borrower's Ticket
kind = key
price = 0
desc = A slip of something that is not quite vellum, stamped in a hand two thousand years out of fashion. One book. Fourteen days.

[item fen_wisp_wax]
name = Wisp-Wax
kind = key
price = 0
desc = What a bog wisp leaves on the reeds: pale, cold, faintly lit from inside. It smells of rain on someone else's roof.

[item fen_overdue]
name = On the Keeping of Small Frogs
kind = loot
price = 900
desc = An Asteranean natural history, illustrated, due back two thousand years ago. The frogs are drawn with great affection.

[shop pdw_general]
name = Dab's Dry Goods (Mostly)
items = travel_bread tincture salve draught ink_vial ink_flask antidote eyewash lozenge smelling_salts strong_tea camp_kit

[shop pdw_weapons]
name = Hook and Scale: Hook's Side
items = sword_5 sword_6 knife_5 knife_6 staff_5 staff_6 bow_5 bow_6 maul_5 maul_6

[shop pdw_armour]
name = Hook and Scale: Scale's Side
items = heavy_5 heavy_6 light_5 light_6 robe_5 robe_6 dusk_ward leaf_ward rime_ward

[shop pdw_pies]
name = Mother Gullet's Pie-House
items = pdw_fly_pie pdw_smoked_eel travel_bread strong_tea

[shop pdw_moth]
name = The Moth Market
items = phoenix_quill well_water smoke_bomb frost_flask fire_flask spark_stone wakeful_pin clear_lens lucky_coin

[shop mab_almonry]
name = The Almonry
items = salve draught ink_flask mab_grey_candle panacea smelling_salts burn_balm dusk_ward dawn_ward

[quest mq06]
name = The Moon Reads You
kind = main
region = Gloamfen
level = 18
stage 10 = The Plume of Dusk is kept by the Ashen Monks at the Moon Abbey, on an island in the mere south-west of Puddlewick. Ask in Puddlewick how one gets across.
stage 20 = The lily-road to the Abbey opens only to the Mayor's token, and Puddlewick has no Mayor until the Jump is jumped. See Glub at the Jumping Green, in the north-east of the town.
stage 30 = You carry the lily-token. Take the lily-road to the Moon Abbey of Morrow, south-west of Puddlewick, and show the token at the gate.
stage 40 = The gate is open. Abbot Ferrun has been expecting you: he is in the Reading Hall, on the north side of the Abbey.
stage 50 = The Reading. Go to the Sunken Library, a day south of Puddlewick where the marsh has swallowed an Asteranean ruin, and walk down through it until it has read you.
stage 60 = The Library is reading the Second Writing aloud, a floor at a time. Go down.
stage 70 = You are under the Library now, in the part that was written first. Go down to the last page.
stage 80 = The Unfinished is laid to rest, and you know the first half of the truth: the gods erased Asterane. Return to Abbot Ferrun in the Reading Hall of the Moon Abbey.

[quest pdw_hat]
name = The Names in the Hat
kind = side
region = Gloamfen
level = 19
stage 10 = Glub keeps twenty-nine names in his hat and cannot put a face to one of them. Ask the keeper of the lists at the Moon Abbey whether they are among the dead.
stage 20 = Sister Vesper has looked. The names are in no list: where they should be there are blank lines. Bring Glub his answer.

[quest pdw_toad]
name = The Vow of Ser Bulwarp
kind = side
region = Gloamfen
level = 20
stage 10 = A toad knight holds the east pier of Puddlewick against all comers, and has for six years. Beat him, or find another way to end his vow.

[quest pdw_heron]
name = Stiltshanks
kind = side
region = Gloamfen
level = 21
stage 10 = A giant heron is emptying Brolly's eel-pens and has flown off with the Mayor's chain. The boat to the Heronry leaves from the east pier of Puddlewick. The nest is at the far eastern end.
stage 20 = The business at the nest is settled. Tell Brolly, by the eel-pens in the south-west of Puddlewick.

[quest pdw_poem]
name = An Ode, Urgently
kind = side
region = Gloamfen
level = 18
stage 10 = Ode-to-Mud, Poet of Puddlewick, is three rhymes short of an Investiture Ode. He will take suggestions. He should not.

[quest pdw_dice]
name = Nix's Share
kind = side
region = Gloamfen
level = 18
stage 10 = Fennick throws Blot outside the Wayfarers' Lodge at fifty gold a throw. Win three throws off him.
stage 20 = A third win owes Nix his share, says Fennick: a hundred gold into the well in the square. Granny Sump minds the well. Pay it, or tell her you will not.

[quest mab_candle]
name = A Colder Light
kind = side
region = Gloamfen
level = 20
stage 10 = Brother Tallow wants wisp-wax for the reading-candles: three lumps. Bog wisps leave it on the reeds. The Lantern-Minder of Puddlewick knows where they gather.
stage 20 = You have the wisp-wax. Take it to Brother Tallow in the Chandlery of the Moon Abbey. (You might also think about what a wisp is.)

[quest mab_kind]
name = A Kinder Hand
kind = side
region = Gloamfen
level = 20
stage 10 = The novice Orrin says someone is changing the lists of the dead in the Hall of Lists. Find out who, and why.
stage 20 = It is Sister Inkle. She writes the dead a better last page than they had. Tell Abbot Ferrun, or tell Orrin he was mistaken.

[quest mab_harrow]
name = The Reading of Tam Harrow
kind = side
region = Gloamfen
level = 20
stage 10 = Agnes Harrow walked from Caldermark to hear her husband read. He was a pikeman at Greywatch. Ask Sister Vesper in the Hall of Lists why his Reading has not been called.
stage 20 = Tam Harrow is in no list. There is a blank line where he should be. Agnes is waiting in the Guesthouse.

[quest fen_overdue_q]
name = Overdue
kind = side
region = Gloamfen
level = 22
stage 10 = On the third floor of the Sunken Library an Asteranean door-keeper will open the Reserve to anyone holding a Borrower's Ticket. There may be one somewhere on the floors above.

[quest fen_rubbings]
name = What the Walls Kept
kind = side
region = Gloamfen
level = 21
stage 10 = Brother Emeric reads ghost-text, slowly. Bring him word of the three rubbings in the Sunken Library and the Undertext, and he will tell you what they say.
