# Qasreth (Quire 4): items, shops and quests.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

# ---------------------------------------------------------------- items

[item plume_dawn_item]
name = The Plume of Dawn
kind = key
price = 0
desc = A feather of the First Pen, the colour of the first minute of morning. Nothing written by its light can be a lie, which makes it unpopular at court.

[item qas_censer]
name = Bleaching Censer
kind = key
price = 0
desc = A thurible on a chain, still breathing a thin white smoke. Paper held over it goes blank. The maker's mark has been filed off, carefully, by someone with clean hands.

[item tmr_overdue_book]
name = On the Proper Margins of Rivers
kind = key
price = 0
desc = Shelf-mark: Stack Nine, Bay Four. Due back forty years ago last spring. Somebody has kept their place in it with a pressed date-flower.

[item zah_form_9b]
name = Form Nine-B (Small Pensions)
kind = key
price = 0
desc = A widow's claim upon the Treasury, in triplicate. It wants three seals. It has room for a fourth, in case.

[item zah_requisition_form]
name = Requisition: One Valve-Wheel, Bronze
kind = key
price = 0
desc = "For the Founder's Cistern above the Stacks. URGENT." The word URGENT has been gone over in fresh ink eleven times, once a year.

[item slt_tags]
name = Three Tally-Tags
kind = key
price = 0
desc = Brass shift-tags from the Lower Galleries, each stamped with a name. Nobody in Saltreach can tell you whose.

[item slt_sand_clear]
name = Unwritten Sand
kind = key
price = 0
desc = A sack of pale sand from the windward side, where the dunes have not yet said anything. Given, not taken.

[item slt_sand_torn]
name = Night-Scraped Sand
kind = key
price = 0
desc = A sack of sand taken from the face of a dune after dark. If you listen, it is still trying to finish a sentence.

[item qas_cairn_glass]
name = Cairn-Glass
kind = loot
price = 900
desc = A fist of clear glass with a thread of light shut inside it. A page of somebody's history, if you are a Serrak. A very good price, if you are not.

[item zah_unblotted_blade]
name = The Unblotted
kind = weapon
class = sword
atk = 31
spd = 2
price = 0
desc = Khalid's left-hand scimitar. Forty years in the Arena and not a notch on it, which he says is a comment on the opposition.

[item zah_darius_pen]
name = Darius's Copying Pen
kind = charm
mag = 4
res = 4
price = 0
desc = A reed pen worn to the shape of one man's hand. Forty years of other people's words went through it without a blot. Magic +4, Resistance +4.

[item qas_wind_token]
name = Wind-Reader's Knot
kind = charm
spd = 4
lck = 3
price = 0
desc = A cord knotted in the Serrak fashion: one knot for each thing its maker has read and not repeated. Speed +4, Luck +3.

[item tmr_water_token]
name = Warden's Measure
kind = charm
res = 5
resist = ember
price = 0
desc = A brass dipper-token of the Water-Wardens of Tamar. Those who carry it are owed one cup at any well in the Dominion, and feel cooler for knowing it.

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
kind = main
region = Qasreth
level = 10
stage 10 = The Plume of Dawn is kept somewhere in the Sunscript Dominion. Take the caravan road south from the Oasis of Tamar to Zahirat, the City of Ten Thousand Scrolls.
stage 20 = Zahirat. Present the Royal Writ at the Calligarch's palace, at the top of the city above the Great Library. The guard at the door wants to see the seal.
stage 30 = The Calligarch has signed an order to burn the Library's "infected" stacks, on the advice of her physician, Brother Sallow. Go down the stair in the south-west corner of the Great Library into the Blank Stacks, and find out what is truly blanking the books.
stage 40 = It is no sickness. Someone has been smoking the books white. Carry the bleaching censer up to Calligarch Nasrin in the palace.
stage 50 = The Tomb of the First Calligarch lies beyond the Singing Dunes, and only the Serrak can read the way. Go to their camp, a day south of Zahirat, and ask the Elder for a guide.
stage 60 = Elder Hesht will give a guide to one who walks the Unkept Track. Pass the stone gate at the east end of the camp, cross the three dunes, and take nothing.
stage 65 = The Track is walked. Return to Elder Hesht in the tent at the west end of the camp.
stage 70 = Smoke in the north. The Great Library of Zahirat is burning. Go back, quickly.
stage 75 = Brother Sallow is in the burning hall of the Great Library. Stop him.
stage 80 = The Calligarch has given the Tomb to Saffi to open. Ssevrik will show the way: the Tomb of the First Calligarch now stands on your map, south-east of Zahirat, east of the dunes.
stage 90 = The door knew its own blood. Go down through the Tomb of the First Calligarch to the Plume of Dawn. The Calligarch's maxim may be of use: first the lamp, then the eye, then the hand.

# ---------------------------------------------------------------- side quests

[quest tmr_wells]
name = The Third Well
kind = side
region = Qasreth
level = 10
stage 10 = Idris Bey's caravan is stuck at Tamar: the Water-Warden will not release his allotment, and says the old well is fouled. Look at the old well in the south-east corner of the oasis.
stage 20 = The old well is not fouled. It is dry, and white at the bottom. Ask Water-Warden Halima, in the house north-east of the pool, what she has been writing in her ledger.

[quest tmr_overdue]
name = Forty Years Overdue
kind = side
region = Qasreth
level = 10
stage 10 = Bahram of Tamar borrowed a book from the Great Library forty years ago and has been too afraid of the fine to take it back. Carry it to the Office of Overdue Accounts in Zahirat (north-west quarter, beside the Bureau of Seals).
stage 20 = The fine is the price of a small town, and the book is the last survivor of a blanked stack. There is no form for this. Take it to Keeper Yusra in the Great Library.
stage 30 = The fine is commuted. Tell Bahram, at the Third Cup in Tamar, what the Library wants of him instead.

[quest zah_arena]
name = The Sand and the Ledger
kind = side
region = Qasreth
level = 12
stage 10 = The Arena of the Ledger takes all comers. Five bouts stand between you and the champion. Speak to the Arena Master whenever you are ready for the next.
stage 20 = Only Khalid the Unblotted remains: forty years, no defeats. He has asked you not to hold back. The bookmaker outside has asked you, for five hundred in gold, to do exactly that.

[quest zah_forms]
name = Form Nine-B
kind = side
region = Qasreth
level = 11
stage 10 = Marjan's husband copied for the Calligarchy for forty years. His pension wants three seals. Begin at Window One of the Bureau of Seals, in the north-west of Zahirat.
stage 20 = First seal given. The second is a Certificate of Service from the Registrar, at the round desk in the middle of the Great Library.
stage 30 = Two seals. The third belongs to the Clerk of Small Pensions, at Window Three of the Bureau of Seals: the empty desk at the east end of the counter. Look at it closely (rub the counter).
stage 40 = Window Three is empty, and nobody remembers that it was ever otherwise. The seal is in the drawer. Stamp the form yourself, or lay the matter before Auditor Golnar across the room.
stage 50 = The form is settled, one way or another. Take word to Marjan, in the house south of the fountain square.

[quest zah_verse]
name = The Missing Verse
kind = side
region = Qasreth
level = 13
stage 10 = Omid's Ode to Zahirat has seven verses and he can recite six. As a student he cut the whole poem into a wall somewhere in the lower stacks. Find it, and rub out the fourth verse.
stage 20 = You have the fourth verse. It is about someone called Laila. Omid is at the Scribes' Fountain.

[quest zah_cat]
name = Ibid
kind = side
region = Qasreth
level = 13
stage 10 = Parviz the under-librarian has lost the Library's cat, Ibid, somewhere below. Look for her on the first floor of the Blank Stacks.
stage 20 = Ibid will not leave her shelf, and the books she sleeps on have kept their ink. Tell Parviz.

[quest zah_requisition]
name = Pending
kind = side
region = Qasreth
level = 12
stage 10 = Mirza the cistern-keeper has waited eleven years for a bronze valve-wheel. Take his requisition to Window Two at the Bureau of Seals and get it approved by any lawful means, or the usual ones.
stage 20 = Approved. Tell Mirza, by the door of the Great Library.

[quest zah_hand]
name = The Calligarch's Hand
kind = side
region = Qasreth
level = 14
stage 10 = Kourosh the under-scribe has been signing small pardons in the Calligarch's hand for six years, and the registers are being audited this week. Find out from Auditor Golnar, at the Bureau of Seals, how much she knows.
stage 20 = Every one of Kourosh's forgeries has been countersigned, afterwards, in the Calligarch's own ink. Go back to him in the throne hall.

[quest slt_strike]
name = Salt and Signature
kind = side
region = Qasreth
level = 12
stage 10 = The miners of Saltreach will not go into the Lower Galleries. The foreman says three men walked down and did not walk up; the Overseer says there were never three men. Go down through the mine mouth, to the third level.
stage 20 = Three lamps, three tally-tags, a white patch in the salt, and no men. Show the tags to Foreman Rostam at the mine mouth.
stage 30 = Nobody remembers the names on the tags, but the pay-book does: eleven such names, and the Overseer has been drawing their wages. Confront Overseer Jahangir in his office, or take it to the stranger with the neat hands at the Brine Cup.

[quest slt_glass]
name = Clear Sand
kind = side
region = Qasreth
level = 14
stage 10 = Anoush the glassblower grinds reading-lenses for the Library's old copyists, and needs the pale sand of the Singing Dunes. Ask the Serrak trader at the dunes camp.
stage 20 = You have a sack of dune sand. Take it to Anoush at the glassworks in Saltreach.

[quest qas_wind]
name = What the Wind Reads
kind = side
region = Qasreth
level = 15
stage 10 = Izzra, the old sand-reader of the Serrak, is blind now. On the second dune of the Unkept Track there is a slip-face she never finished reading. Rub it, and bring back what it says.
stage 20 = You have read the last dune. Tell Izzra, in the small tent at the camp.
