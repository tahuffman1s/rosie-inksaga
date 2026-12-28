# Qasreth (Quire 4): items, shops and quests.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

# ---------------------------------------------------------------- items

[item plume_dawn_item]
name = The Plume of Dawn
kind = key
price = 0
desc = A feather of the First Pen, the colour of early morning. Nothing written with it can be a lie.

[item qas_censer]
name = Bleaching Censer
kind = key
price = 0
desc = An incense burner on a chain, still giving off thin white smoke. Paper held in the smoke goes blank. Somebody has filed off the maker's mark.

[item tmr_overdue_book]
name = On the Proper Margins of Rivers
kind = key
price = 0
desc = A library book from Stack Nine, Bay Four. It was due back forty years ago last spring. A pressed date-flower marks the page.

[item zah_form_9b]
name = Form Nine-B (Small Pensions)
kind = key
price = 0
desc = A widow's claim for her husband's pension. It needs three seals.

[item zah_requisition_form]
name = Requisition: One Valve-Wheel, Bronze
kind = key
price = 0
desc = "For the Founder's Cistern above the Stacks. URGENT." Someone has written over the word URGENT again every year for eleven years.

[item slt_tags]
name = Three Tally-Tags
kind = key
price = 0
desc = Brass tags from the Lower Galleries, each stamped with a miner's name. Nobody in Saltreach remembers these men.

[item slt_sand_clear]
name = Unwritten Sand
kind = key
price = 0
desc = A sack of pale sand from the windward side of the dunes, where the wind has written nothing yet. The Serrak gave it to you.

[item slt_sand_torn]
name = Night-Scraped Sand
kind = key
price = 0
desc = A sack of sand scraped from a dune after dark. The Serrak read their history in these dunes, and this was part of it.

[item qas_cairn_glass]
name = Cairn-Glass
kind = loot
price = 900
desc = A lump of clear glass with a thread of light inside. To the Serrak it is a page of their history. A shop would pay well for it.

[item zah_unblotted_blade]
name = The Unblotted
kind = weapon
class = sword
atk = 31
spd = 2
price = 0
desc = Khalid's left-hand scimitar. He fought with it in the Arena for forty years, and there is not a notch on it.

[item zah_darius_pen]
name = Darius's Copying Pen
kind = charm
mag = 4
res = 4
price = 0
desc = Darius copied books with this reed pen for forty years, and never made a blot. Magic +4, Resistance +4.

[item qas_wind_token]
name = Wind-Reader's Knot
kind = charm
spd = 4
lck = 3
price = 0
desc = A cord knotted by an old Serrak sand-reader. Each knot is for something she has read and never told anyone. Speed +4, Luck +3.

[item tmr_water_token]
name = Warden's Measure
kind = charm
res = 5
resist = ember
price = 0
desc = A brass token of the Water-Wardens of Tamar. Whoever carries it may have one free cup at any well in the Dominion. Protects against fire.

# ---------------------------------------------------------------- shops

[shop tmr_general]
name = Farouk's Exact Change
items = travel_bread tincture salve antidote eyewash well_water camp_kit spark_stone knife_3 light_3 robe_3

[shop zah_general]
name = Daoud's Necessaries
items = travel_bread tincture salve draught antidote eyewash lozenge strong_tea burn_balm smelling_salts well_water camp_kit

[shop zah_weapons]
name = The Tempered Line: Arms
items = sword_3 sword_4 knife_3 knife_4 staff_3 staff_4 bow_3 bow_4 maul_3 maul_4

[shop zah_armour]
name = The Tempered Line: Harness
items = heavy_3 heavy_4 light_3 light_4 robe_3 robe_4

[shop zah_scriv_shop]
name = Inks, Nibs and Sundry Authorities
items = ink_vial ink_flask lozenge eyewash ember_ward storm_ward dawn_ward clear_lens

[shop zah_spice_shop]
name = Soraya's Spices (Some Explosive)
items = fire_flask frost_flask smoke_bomb spark_stone burn_balm strong_tea panacea

[shop zah_curio_shop]
name = Curiosities, Guaranteed Curious
items = lucky_coin wakeful_pin iron_tongue ring_wit ring_will phoenix_quill

[shop zah_tea_shop]
name = The Tea Stall
items = strong_tea travel_bread well_water lozenge

[shop slt_general]
name = The Company Store
items = travel_bread tincture salve draught antidote burn_balm smelling_salts camp_kit maul_4 heavy_4

[shop qas_serrak_shop]
name = What the Serrak Will Part With
items = well_water draught sovereign_remedy antidote eyewash knife_4 bow_4 light_4 stone_ward

# ---------------------------------------------------------------- the main quest

[quest mq04]
name = The City of Ten Thousand Scrolls
past = In Zahirat Brother Sallow set fire to the Great Library. Saffi, the Calligarch's niece, opened the old tomb, and you won the Plume of Dawn.
kind = main
region = Qasreth
level = 10
stage 10 = The Plume of Dawn is somewhere in the Sunscript Dominion. Take the caravan road south from the Oasis of Tamar to Zahirat, the City of Ten Thousand Scrolls.
stage 20 = Zahirat. Show the Royal Writ at the Calligarch's palace, at the top of the city above the Great Library. The guard at the door wants to see the seal.
stage 30 = The Calligarch has ordered the Library's "infected" books to be burned, on the advice of her physician, Brother Sallow. Go down the stair in the south-west corner of the Great Library into the Blank Stacks, and find out what is really making the books go blank.
stage 40 = There is no sickness. Someone has been turning the books blank with smoke. Take the bleaching censer up to Calligarch Nasrin in the palace.
stage 50 = The Tomb of the First Calligarch lies beyond the Singing Dunes, and only the Serrak know the way. Go to their camp, a day south of Zahirat, and ask the Elder for a guide.
stage 60 = Elder Hesht will give you a guide if you walk the Unkept Track. Go through the stone gate at the east end of the camp, cross the three dunes, and take nothing.
stage 65 = You have walked the Track. Return to Elder Hesht in the tent at the west end of the camp.
stage 70 = There is smoke in the north. The Great Library of Zahirat is burning. Go back, quickly!
stage 75 = Brother Sallow is in the burning hall of the Great Library. Stop him.
stage 80 = The Calligarch is letting Saffi open the Tomb. Ssevrik will show the way. The Tomb of the First Calligarch is now on your map, south-east of Zahirat, east of the dunes.
stage 90 = The door of the tomb opened for Saffi. Go down through the Tomb of the First Calligarch to the Plume of Dawn. Remember the Calligarch's saying: first the lamp, then the eye, then the hand.

# ---------------------------------------------------------------- side quests

[quest tmr_wells]
name = The Third Well
kind = side
region = Qasreth
level = 10
stage 10 = Idris Bey's caravan is stuck at Tamar. The Water-Warden will not give him his water, and says the old well is fouled. Look at the old well in the south-east corner of the oasis.
stage 20 = The old well is not fouled. It is dry, and white at the bottom. Go to Water-Warden Halima, in the house north-east of the pool, and ask her about her ledger.

[quest tmr_overdue]
name = Forty Years Overdue
kind = side
region = Qasreth
level = 10
stage 10 = Bahram of Tamar borrowed a book from the Great Library forty years ago, and has been too afraid of the fine to take it back. Take it to the Office of Overdue Accounts in Zahirat (north-west quarter, beside the Bureau of Seals).
stage 20 = The fine is enormous, but this book is the last one left from a stack that went blank. The Office does not know what to do. Take it to Keeper Yusra in the Great Library.
stage 30 = Bahram does not have to pay the fine. Tell him, at the Third Cup in Tamar, what the Library wants him to do instead.

[quest zah_arena]
name = The Sand and the Ledger
kind = side
region = Qasreth
level = 12
stage 10 = Anyone may fight in the Arena of the Ledger. You must win five bouts before you can face the champion. Speak to the Arena Master when you are ready for the next one.
stage 20 = Only Khalid the Unblotted is left. He has not lost in forty years. He asked you to fight your best. The bookmaker outside will pay you five hundred gold to lose.

[quest zah_forms]
name = Form Nine-B
kind = side
region = Qasreth
level = 11
stage 10 = Marjan's husband copied for the Calligarchy for forty years. To get his pension, she needs three seals on a form. Start at Window One of the Bureau of Seals, in the north-west of Zahirat.
stage 20 = You have the first seal. The second is a Certificate of Service from the Registrar, at the round desk in the middle of the Great Library.
stage 30 = You have two seals. The third comes from the Clerk of Small Pensions, at Window Three of the Bureau of Seals. That is the empty desk at the east end of the counter. Look at it closely (rub the counter).
stage 40 = Window Three is empty, and nobody remembers that a clerk ever worked there. The seal is in the drawer. Stamp the form yourself, or tell Auditor Golnar across the room.
stage 50 = The form is settled. Tell Marjan, in the house south of the fountain square.

[quest zah_verse]
name = The Missing Verse
kind = side
region = Qasreth
level = 13
stage 10 = Omid's Ode to Zahirat has seven verses, but he can only remember six. As a student he cut the whole poem into a wall somewhere in the lower stacks. Find it, and make a rubbing of the fourth verse.
stage 20 = You have the fourth verse. It is about someone called Laila. Omid is at the Scribes' Fountain.

[quest zah_cat]
name = Ibid
kind = side
region = Qasreth
level = 13
stage 10 = Parviz the under-librarian has lost the Library's cat, Ibid, somewhere below. Look for her on the first floor of the Blank Stacks.
stage 20 = Ibid will not leave her shelf, and the books she sleeps on have not gone blank. Tell Parviz.

[quest zah_requisition]
name = Pending
kind = side
region = Qasreth
level = 12
stage 10 = Mirza the cistern-keeper has waited eleven years for a bronze valve-wheel. Take his requisition to Window Two at the Bureau of Seals and get it approved, one way or another.
stage 20 = The requisition is approved. Tell Mirza, by the door of the Great Library.

[quest zah_hand]
name = The Calligarch's Hand
kind = side
region = Qasreth
level = 14
stage 10 = Kourosh the under-scribe has been signing small pardons in the Calligarch's name for six years, and the books are being checked this week. Go to Auditor Golnar, at the Bureau of Seals, and find out how much she knows.
stage 20 = The Calligarch knew. She signed every one of Kourosh's false pardons herself, afterwards. Go back to him in the throne hall.

[quest slt_strike]
name = Salt and Signature
kind = side
region = Qasreth
level = 12
stage 10 = The miners of Saltreach will not go into the Lower Galleries. The foreman says three men went down and did not come back. The Overseer says there were never three men. Go down through the mine mouth, to the third level.
stage 20 = You found three lamps, three tally-tags and a white patch in the salt, but no men. Show the tags to Foreman Rostam at the mine mouth.
stage 30 = Nobody remembers the names on the tags, but they are in the pay-book. There are eleven names like that, and the Overseer has been taking their wages. Confront Overseer Jahangir in his office, or tell the quiet stranger at the Brine Cup.

[quest slt_glass]
name = Clear Sand
kind = side
region = Qasreth
level = 14
stage 10 = Anoush the glassblower makes reading-lenses for the Library's old copyists, and needs pale sand from the Singing Dunes. Ask the Serrak trader at the dunes camp.
stage 20 = You have a sack of dune sand. Take it to Anoush at the glassworks in Saltreach.

[quest qas_wind]
name = What the Wind Reads
kind = side
region = Qasreth
level = 15
stage 10 = Izzra, the old sand-reader of the Serrak, is blind now. There is one dune face she never read, on the second dune of the Unkept Track. Rub it, and bring back what it says.
stage 20 = You have read the last dune. Tell Izzra, in the small tent at the camp.
