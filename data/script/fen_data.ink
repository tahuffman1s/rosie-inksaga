# The Gloamfen: items, shops and quests. (Quire 6.)

[item plume_dusk_item]
name = The Plume of Dusk
kind = key
price = 0
desc = One of the five Plumes, the feathers of the pen the gods wrote the world with. The monks of the Moon Abbey have kept it for a thousand years. The ink on its tip never dries.

[item pdw_lily_token]
name = Lily-Token
kind = key
price = 0
desc = A disc of bog-oak carved with a lily and small frogs. It is the Mayor of Puddlewick's permission to walk the lily-road.

[item pdw_hat_names]
name = The Names in the Hat
kind = key
price = 0
desc = Twenty-nine names in Glub's square handwriting, on a folded piece of eel-skin. Beside each one he has written: WHO?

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
desc = The collected poems of Ode-to-Mud, Poet of Puddlewick. Water has got in and some pages can't be read.

[item pdw_reed_whistle]
name = Reed Whistle
kind = charm
price = 300
spd = 3
lck = 2
desc = It sounds like a boiling kettle. Herons hate it.

[item pdw_galoshes]
name = Mayoral Galoshes
kind = charm
price = 0
spd = 5
lck = 4
resist = rime
desc = The official boots of the Mayor of Puddlewick. They were made for a frog, but they fit you.

[item pdw_fly_pie]
name = Fly Pie
kind = use
price = 90
use = heal 260
desc = Made by Mother Gullet. It tastes good if you don't look inside.

[item pdw_smoked_eel]
name = Smoked Eel
kind = use
price = 45
use = heal 120
desc = A piece of Gloamfen eel, smoked over reeds. It keeps for a year.

[item mab_grey_candle]
name = Grey Candle
kind = use
price = 110
use = mp 70
desc = A reading-candle of the Ashen Monks. Its light makes it easier to remember your spells.

[item fen_ticket]
name = Borrower's Ticket
kind = key
price = 0
desc = An old library ticket from Asterane, two thousand years old. It is good for one book, for fourteen days.

[item fen_wisp_wax]
name = Wisp-Wax
kind = key
price = 0
desc = Wax that bog wisps leave on the reeds. It is pale and cold and glows a little. It smells of rain.

[item fen_overdue]
name = On the Keeping of Small Frogs
kind = loot
price = 900
desc = A picture book about frogs from Asterane. It was due back at the library two thousand years ago.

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
past = In Gloamfen you passed the monks' Reading and won the Plume of Dusk. You learned that the gods erased a whole world called Asterane.
kind = main
region = Gloamfen
level = 18
stage 10 = The Plume of Dusk is kept by the Ashen Monks at the Moon Abbey, on an island in the lake south-west of Puddlewick. Ask in Puddlewick how to get across.
stage 20 = You need the Mayor's token to walk the lily-road to the Abbey, and Puddlewick has no Mayor until someone wins the Jump. See Glub at the Jumping Green, in the north-east of the town.
stage 30 = You have the lily-token. Take the lily-road to the Moon Abbey of Morrow, south-west of Puddlewick, and show the token at the gate.
stage 40 = The gate is open. Abbot Ferrun is expecting you in the Reading Hall, on the north side of the Abbey.
stage 50 = To earn the Plume you must pass the Reading. Go to the Sunken Library, an Asteranean ruin in the marsh a day south of Puddlewick, and walk down through all its floors.
stage 60 = The Library is showing you the second world, the lost world of Asterane, one floor at a time. Keep going down.
stage 70 = You are now in the Undertext, the oldest part, below the Library. Go down to the last room.
stage 80 = The Unfinished is at rest, and you know the first half of the truth: the gods erased Asterane. Return to Abbot Ferrun in the Reading Hall of the Moon Abbey.

[quest pdw_hat]
name = The Names in the Hat
kind = side
region = Gloamfen
level = 19
stage 10 = Glub keeps twenty-nine names in his hat and can't remember who any of them are. Ask the keeper of the lists at the Moon Abbey whether they are among the dead.
stage 20 = Sister Vesper has looked. The names are in none of her lists. There are only blank lines where they should be. Tell Glub.

[quest pdw_toad]
name = The Vow of Ser Bulwarp
kind = side
region = Gloamfen
level = 20
stage 10 = A toad knight has guarded the east pier of Puddlewick for six years and lets nobody pass. Beat him, or find another way to end his vow.

[quest pdw_heron]
name = Stiltshanks
kind = side
region = Gloamfen
level = 21
stage 10 = A giant heron is eating the eels in Brolly's pens and has flown off with the Mayor's chain. The boat to the Heronry leaves from the east pier of Puddlewick. The nest is at the far eastern end.
stage 20 = The heron will be no more trouble. Tell Brolly, by the eel-pens in the south-west of Puddlewick.

[quest pdw_poem]
name = An Ode, Urgently
kind = side
region = Gloamfen
level = 18
stage 10 = Ode-to-Mud, Poet of Puddlewick, needs three more rhymes for his ode to the new Mayor. Help him finish it.

[quest pdw_dice]
name = Nix's Share
kind = side
region = Gloamfen
level = 18
stage 10 = Fennick plays Blot, a dice game, outside the Wayfarers' Lodge for fifty gold a throw. Win three throws against him.
stage 20 = Fennick says that after a third win you owe Nix a share: a hundred gold into the well in the square. Granny Sump looks after the well. Pay it, or tell her you will not.

[quest mab_candle]
name = A Colder Light
kind = side
region = Gloamfen
level = 20
stage 10 = Brother Tallow needs three lumps of wisp-wax for the reading-candles. Bog wisps leave it on the reeds. The Lantern-Minder of Puddlewick knows where they gather.
stage 20 = You have the wisp-wax. Take it to Brother Tallow in the Chandlery of the Moon Abbey. You might also find out what the wisps are.

[quest mab_kind]
name = A Kinder Hand
kind = side
region = Gloamfen
level = 20
stage 10 = The novice Orrin says someone is changing the lists of the dead in the Hall of Lists. Find out who, and why.
stage 20 = It is Sister Inkle. She writes kinder endings for the dead than the ones they had. Tell Abbot Ferrun, or tell Orrin he was mistaken.

[quest mab_harrow]
name = The Reading of Tam Harrow
kind = side
region = Gloamfen
level = 20
stage 10 = Agnes Harrow walked from Caldermark to hear the monks read the life of her husband Tam, a pikeman at Greywatch. Ask Sister Vesper in the Hall of Lists why his Reading has not been called.
stage 20 = Tam Harrow is in no list. There is a blank line where he should be. Agnes is waiting in the Guesthouse.

[quest fen_overdue_q]
name = Overdue
kind = side
region = Gloamfen
level = 22
stage 10 = On the third floor of the Sunken Library, a door-keeper from Asterane will open the Reserve to anyone with a Borrower's Ticket. There may be one on the floors above.

[quest fen_rubbings]
name = What the Walls Kept
kind = side
region = Gloamfen
level = 21
stage 10 = Brother Emeric can slowly read ghost-text, the writing of the lost second world. Find the three inscriptions in the Sunken Library and the Undertext, make rubbings, and he will tell you what they say.
