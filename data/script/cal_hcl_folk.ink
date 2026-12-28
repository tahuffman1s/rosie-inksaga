# Highcalder's people, and the side quests of the city.

[quest hcl_overdue]
name = Overdue
kind = side
region = Caldermark
level = 6
stage 10 = Mistress Quarto of the Athenaeum Stacks wants three overdue books back. A fishmonger in the Lanternmarket has "Tables of the Tides". The Tamsins, in the Low Wards, have "A Child's Bestiary". Lady Ottoline Marsh, on King's Hill, has "On the Seating of Dukes".
stage 20 = You have settled the matter of all three books. Report to Mistress Quarto in the Stacks.

[quest hcl_candle]
name = A Thumb of Wax
kind = side
region = Caldermark
level = 6
stage 20 = You have a copy of the King's candle, a finger shorter than the real one. Under-clerk Sprote in the Long Hall will pay for it. Princess Rosalind would want to see it. Or ask Father Ansel, at the temple on King's Hill, what to do with it.

[quest hcl_darkrow]
name = The Dark Row
kind = side
region = Caldermark
level = 5
stage 10 = The four lamps of Dark Row have been out since winter. It is the walled lane south of the canal, in the Low Wards. Old Jory's knees are too bad for the ladder. Go to each lamp and light it.
stage 20 = Dark Row is lit. Tell old Jory in the Wards. Or ask Warden Holt at the Lamplighters' Hall to pay you for the work. Then the Hall will have to light the Row every night.

[quest hcl_posy]
name = Violets and Rue
kind = side
region = Caldermark
level = 6
stage 10 = Maud the flower-seller wants you to take a posy to Under-clerk Sprote, in the Long Hall of Calder Keep. There is a folded note among the stems. She did not mention it.
stage 20 = You delivered the posy. Tell Maud, in the Lanternmarket.
stage 30 = The Chancellor's people have fled, and Sprote with them. Take the posy back to Maud.

# ------------------------------------------------------------------ the Lanternmarket

[npc hcl_crier]
name = The City Crier
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  if aldric_dead
    hcl_crier: Oyez. Oyez. The King is dead. There is no more news. I don't know what else to say.
  elif plume_leaf and plume_stone and plume_dawn and plume_tides and plume_dusk
    hcl_crier: Oyez! By the King's command, hang flags on every house! The Lamplighter of Hollowmere is coming home with the Five Plumes! Oyez! ...Is it you? It IS you! I saw you first!
  elif plume_leaf and plume_stone and plume_dawn
    hcl_crier: Oyez! Three of the Five Plumes are safe! The army is four thousand strong! Report all white patches to the Watch, and do NOT poke them with sticks!
  elif pryce_exposed
    hcl_crier: Oyez! Edmund Pryce, who was Chancellor, is a traitor and a Redactor! All his orders are void! The Brindle bridge is open! Princess Rosalind sits in council! God save King Aldric, whose candle still burns!
  else
    hcl_crier: Oyez! The west road is closed by order of the Chancellor! Cheese is very expensive! The Chancellor's office says all is well in the north, and will answer no questions!

[npc hcl_stall_fish]
name = Barnaby Gudgeon
sprite = char.merchant
face = face.folk.merchant.2
script:
  if q.hcl_overdue == 10 and !hcl_bk_tides
    hcl_stall_fish: "Tables of the Tides"? But I'm USING it! It tells me when the boats come up the river from Port Sable. I can't do without it.
    choice
      "The Athenaeum wants it back."
        hcl_stall_fish: Oh, all right. Let me copy out this month and next month, and then it's yours. Hold these whelks.
      "It's six months overdue. There'll be a fine."
        hcl_stall_fish: A FINE? For reading? Here, take it. It smells of mackerel now.
      "Keep it a while. I'll say I couldn't find you."
        hcl_stall_fish: Would you? That's kind. But no, take it. I want to borrow the one about eels next.
    give hcl_book_tides
    set hcl_bk_tides
    run hcl_overdue_check
  elif plume_tides
    hcl_stall_fish: The Port Sable boatmen say there's a lamplighter down there with a ship! That's not you, is it?
  elif aldric_dead
    hcl_stall_fish: Nobody's buying. They're all too scared to leave the house.
  else
    hcl_stall_fish: Fresh fish from Port Sable! Three days fresh! Well, it was fresh three days ago.
    hcl_stall_fish: They say there's a pirate admiral down on that coast. She has a feather on the front of her ship, and it calms the sea. I don't know if I believe it.

[npc hcl_stall_books]
name = Mistress Folio
sprite = char.scholar
face = face.folk.scholar.4
script:
  if has bar_letter and q.bar_letter == 10
    hcl_stall_books: What have you... oh. Oh, my. That's a ghost letter, from a barrow. It must be four hundred years old, and nobody has opened it. I know a collector in Zahirat who wants one. I'll give you two hundred and fifty for it.
    choice
      "It's addressed to someone. I'll deliver it."
        hcl_stall_books: To a woman who died four hundred years ago? ...It says "in the Wards". Well, there's still a Fane family in the Low Wards. Go and ask them.
      "Two hundred and fifty? Done."
        take bar_letter
        gold 250
        hcl_stall_books: A pleasure. My collector will keep it safe in a glass case.
        * The letter is sold. Now the Fanes will never read it.
        set bar_letter_end 2
        quest bar_letter 100
        xp 80
      "Not today."
  else
    hcl_stall_books: Second-hand books, ink and lenses. I also have a charm that stops you from getting tongue-tied. It's handy if you have to talk to magisters.
    shop hcl_books

[npc hcl_stall_spice]
name = Farid of Tamar
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.0
script:
  if library_burned
    hcl_stall_spice: I heard you were in Zahirat when the Library burned. Please don't tell me about it. I have a cousin who worked there. Buy something, or go.
  elif plume_dawn
    hcl_stall_spice: A caravan came in from Tamar, and everyone was talking about you! They say the Calligarch herself stood up to greet you. She never does that.
  elif has_writ
    hcl_stall_spice: You're going south, to Qasreth? Take the caravan road through the dry hills to the oasis of Tamar. Don't go any further without water and a guide. People die in that desert.
    shop hcl_spice
  else
    hcl_stall_spice: Tea from Tamar, balm for burns, fire in a flask! And spices, of course. Your food here needs them.
    shop hcl_spice

[npc hcl_stall_tinker]
name = Hod Flintpot
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.1
script:
  if plume_stone
    hcl_stall_tinker: HA! You went under Brannoch and came out again! My cousin carved your picture on a tankard. You're taller on the tankard.
    shop hcl_tinker
  elif has_writ
    hcl_stall_tinker: The Deepholds? Go north-east, to Cinderfoot at the foot of the mountain. But the gates of Gravenhold are shut. My people voted on it, and they won't open them for just anyone.
    shop hcl_tinker
  else
    hcl_stall_tinker: Pots mended, pins sold, charms against falling rocks! I came down here for the spring trade, and then the Moot, our council, shut the gates behind me. Now I can't get home.
    shop hcl_tinker

[npc hcl_sylvar_herbwife]
name = Saelith
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  if jars_smashed
    hcl_sylvar_herbwife: One morning I remembered my sister's funeral. I had not known that I had forgotten it. I wept all day. But I am glad to have it back. They say I have you to thank.
    shop hcl_herbs
  elif plume_leaf
    hcl_sylvar_herbwife: The forest folk have sent word of you. I did not think the Hollow King would give the Plume to a human. But you are not like other humans, I think. Forgive me. That was rude.
    shop hcl_herbs
  else
    hcl_sylvar_herbwife: Leaves and roots from the edge of the Thornwald. I have sold them here for sixty of your years.
    hcl_sylvar_herbwife: You are looking at my arm. ...Yes, the writing on it is fading. When a line fades, I forget what it said. I have already lost most of my years in this city.
    if has_writ
      hcl_sylvar_herbwife: You are going to the forest? Go by Mosswater, north and west of here, and wait for someone to meet you. Do not leave the path. The paths have moved, and you would get lost.
    shop hcl_herbs

[npc hcl_maud]
name = Maud
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.hcl_posy == 20
    if hcl_posy_read
      hcl_maud: You delivered it. And you read it on the way. Don't deny it, dear, that's not how I tie my knots.
      hcl_maud: Never mind. I can use someone who's curious. Here's your money.
      gold 60
      hcl_maud: And some free advice. If you ever need to find something that somebody has hidden, there's a shabby door in the south-east corner, by the rubbish. Knock on it.
      rep marginals 1
    else
      hcl_maud: You delivered it, and you didn't read the note. I can tell by the knot. An honest messenger! I don't meet many.
      gold 90
      give smoke_bomb 2
      hcl_maud: Violets mean you can be trusted. That's the old language of flowers.
      rep marginals 3
    quest hcl_posy 100
    xp 120
  elif q.hcl_posy == 30 or q.hcl_posy == 10 and pryce_exposed
    hcl_maud: So he's gone, and his little clerk too. I'd heard. I hear most things. People talk in front of a flower-seller as if I were deaf.
    hcl_maud: You can keep the posy, dear. The note inside doesn't matter now.
    if has hcl_maud_posy
      take hcl_maud_posy
    gold 40
    quest hcl_posy 100
    xp 60
  elif q.hcl_posy == 10
    hcl_maud: Take it to Under-clerk Sprote, in the Long Hall. He's thin, with a long neck. Give it to him yourself and say it's "from an admirer". Then watch his face.
  elif q.mq01 >= 70 and !pryce_exposed and !aldric_dead
    hcl_maud: You've been up at the Keep, haven't you? You've got dust from King's Hill on your boots.
    hcl_maud: Would you help an old woman? I have a posy for a gentleman in the Long Hall, and my knees can't manage the hill. His name is Under-clerk Sprote. He's expecting it, though he won't be pleased.
    choice
      "Glad to."
        give hcl_maud_posy
        quest hcl_posy 10
        hcl_maud: Thank you, dear. Violets and rue. Don't shake it about.
      "What's in it?"
        hcl_maud: Violets and rue, dear. Will you carry it, or shall I ask the boy?
        choice
          "I'll carry it."
            give hcl_maud_posy
            quest hcl_posy 10
            hcl_maud: Good. Don't shake it about.
          "Ask the boy."
            hcl_maud: The boy always stops at the pie-stall. Well, come back if you change your mind.
      "I don't run errands."
        hcl_maud: That's a pity, dear. Come back if you change your mind.
  elif aldric_dead
    hcl_maud: I only have white flowers today. No charge. Take one, dear, for the King.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_maud: I hear you have three of those feathers now. Be careful who you show them to, dear. Even in a great house.
  else
    hcl_maud: Violets, stocks, sweet william! A flower for your coat? It's free for lamplighters. You get up as early as I do.
    hcl_maud: I've sold flowers on this corner for forty years. You learn a lot about people. So many of them buy white this spring, for funerals.

[npc hcl_goodwife]
name = Goodwife Tansy
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if !taught_board
    run intro_board_eggs
  elif pryce_exposed
    hcl_goodwife: My husband was one of Pryce's clerks. The night the news came out, he burned his good coat in the yard. He said Pryce had once patted him on the shoulder in it.
  else
    hcl_goodwife: Three farthings for one egg! It's because of the bridge. I asked the Chancellor's man why it's shut. He said it was "for our protection". Then he wrote down my name!

[npc hcl_urchin]
name = Nim
sprite = char.child_f
face = face.folk.child_f.4
move = wander
script:
  if intro_purse_seen and !taught_sneak
    run intro_sneak
  elif q.hcl_darkrow == 100
    hcl_urchin: Dark Row's lit! We play there now. It was better when it was haunted, though.
  else
    hcl_urchin: Give me a penny and I'll tell you a secret. ...No? I'll tell you anyway. The flower lady never sleeps. I stayed up to watch her. Then I fell asleep.

[npc hcl_bard]
name = Jongleur
sprite = char.bard
face = face.folk.bard.0
script:
  if plume_leaf and plume_stone and plume_dawn
    hcl_bard: I have a new song! "The Lamplighter's Round." It has a verse for each Plume. I've left the last two empty until you find them. Please hurry. I have to eat.
  elif saffi_joined
    hcl_bard: "Five to write and one to mend, crown the hand that holds the pen." They want that one at every wedding. There should be a second verse, I'm sure of it. But nobody knows it.
  else
    hcl_bard: Would you like a ballad? I know "The Candle King", "Black Marisol's Wager" and "Old Tom Nobody". That last one frightens the children.

[npc hcl_beggar]
name = Blind Peter
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  hcl_beggar: Alms for a blind man! It's strange, though. I can see parts of this street now. Just the white parts. Nothing else, only the white.
  choice
    "Here." if gold >= 5
      gold -5
      hcl_beggar: May the gods keep your name safe. ...There's something odd about you. I can always tell where people are going to walk next. With you I can't.
    "Not today."
      hcl_beggar: Maybe tomorrow, then.

[npc hcl_watchman]
name = Watchman Dodd
sprite = char.guard
face = face.folk.guard.2
script:
  if aldric_dead
    hcl_watchman: Stay off the streets. It isn't safe.
  elif pryce_exposed
    hcl_watchman: The Princess wants to know about every white patch. There are eleven in the city. I visit them all every night and count the houses next to them. None are missing yet.
  else
    hcl_watchman: Mind your purse near the south-east corner. There's a door by the rubbish heap, and thieves use it. I'm not supposed to know about it.

[npc hcl_lookout]
name = Idle Fellow
sprite = char.thief
face = face.folk.thief.3
script:
  if rep.marginals >= 5
    hcl_lookout: Evening. The door's open for friends.
  else
    hcl_lookout: There's nothing down here but rubbish and a wall. I'm just leaning on it. Go away.

[npc hcl_horse]
name = Dray Horse
sprite = char.horse
face = face.folk.horse.1
script:
  * A huge grey cart-horse. It sniffs you and breathes warm air on your face.

[npc hcl_student_a]
name = Ambrose
sprite = char.scholar
face = face.folk.scholar.2
script:
  if plume_dawn
    hcl_student_a: Is it true about Saffi? Her aunt is the CALLIGARCH? She used to borrow my notes! And she said my handwriting was terrible!
  elif saffi_joined
    hcl_student_a: Saffi's gone with you? Then I'm top of the Ember class at last. It's not as much fun as I thought.
  else
    hcl_student_a: In the first year we write Kindle five hundred times before they let us try anything else. It's just a little roof. Up, then down. I even dream about it.
    hcl_student_a: There's a story about a lamplighter who only knew that one symbol. He could write it so fast that he made a wall of fire. The masters say it's only a story.

[npc hcl_student_b]
name = Clemence
sprite = char.mage
face = face.folk.mage.7
script:
  if !taught_enchanting
    run intro_enchant
    end
  * One of Clemence's sleeves is burnt off at the elbow.
  hcl_student_b: I drew it perfectly in class. Then a barrow wight twice my size looked at me, and I had about half the time I thought I had. It went off in my SLEEVE.
  hcl_student_b: And I failed the moon test. I did a Dawn spell under a full moon, and it hardly lit the room. I should have waited for the new moon. Leaf and Dusk are the other way round.

[npc hcl_gardener]
name = Old Bartlemy
sprite = char.farmer
face = face.folk.farmer.2
script:
  hcl_gardener: I've looked after this garden for forty years. There are two statues. That one is the Founder. I don't know who the other one is. The name-plate is empty. I still polish it every Friday.

# ------------------------------------------------------------------ the Athenaeum Stacks

[npc hcl_librarian]
name = Mistress Quarto
sprite = char.scholar
face = face.folk.scholar.5
script:
  if q.hcl_overdue == 20
    hcl_librarian: Have you got my books?
    if hcl_bk_tides
      take hcl_book_tides
    if hcl_bk_dukes
      take hcl_book_etiquette
    hcl_librarian: "Tables of the Tides". It smells of fish. "On the Seating of Dukes". She kept it for eleven years and never even opened it.
    if hcl_bk_best == 1
      take hcl_book_bestiary
      hcl_librarian: And the Bestiary. Somebody has written the names of the animals in it, in pencil. "Wulf." "Bare." ..."Quillboar", spelled right, on the last page. Somebody was learning to read.
      hcl_librarian: And you took it away from them. Well, I did tell you to. Now I wish I hadn't.
      gold 150
      rep lamplit 2
    else
      hcl_librarian: And the Bestiary?
      choice
        "A child in the Wards is learning to read from it. I left it with her."
          hcl_librarian: That book is two years overdue.
          hcl_librarian: ...Is she doing well?
          hcl_librarian: Then she can keep it for now. I shall write it down as a long loan. If anyone complains, they can talk to me.
          hcl_librarian: Here, take this. I used it when I was a student.
          gold 120
          give clear_lens
          rep lamplit 4
        "Lost. I'll pay the fine." if gold >= 20
          gold -20
          hcl_librarian: Lost. I see. You are not a good liar. But I expect you had a good reason. Thank you for the fine.
          gold 120
          rep lamplit 2
        "Lost."
          hcl_librarian: Lost. Then you found two out of three, and I will pay you for two.
          gold 80
    quest hcl_overdue 100
    xp 150
  elif q.hcl_overdue == 10
    hcl_librarian: The fishmonger has "Tables of the Tides". Lady Marsh has "On the Seating of Dukes". The Tamsins in the Low Wards have the Bestiary. Please bring them all back.
  elif q.hcl_overdue == 100
    hcl_librarian: We have sixty thousand books here, and I know where each one belongs. This spring I found gaps on the shelves. There must have been books there. I cannot remember which.
  else
    hcl_librarian: Quiet in the Stacks, please. ...You are the Archmagister's witness. You look like someone I could trust with an errand.
    hcl_librarian: Three books are overdue. I would send the porter, but Safiya has gone off with you. Will you fetch them? The Order will pay you.
    choice
      "I'll fetch them."
        hcl_librarian: Gudgeon, the fishmonger in the Lanternmarket, has "Tables of the Tides". Lady Ottoline Marsh, on King's Hill, has "On the Seating of Dukes". A family called Tamsin has "A Child's Bestiary". They live in the Low Wards, through the west arch.
        quest hcl_overdue 10
      "I'm too busy."
        hcl_librarian: A pity. Come back if you find the time.

[script hcl_overdue_check]
script:
  if q.hcl_overdue == 10 and hcl_bk_tides and hcl_bk_dukes and hcl_bk_best
    * That was the last of the three books.
    quest hcl_overdue 20

[npc hcl_ath_reader]
name = Magister Thessaly
sprite = char.mage
face = face.folk.mage.6
script:
  if saffi_joined
    hcl_ath_reader: Unwritten people cannot exist. I proved it in a book. Now they tell me there is one in this building. I refuse to look.
  else
    hcl_ath_reader: Do not disturb me. I am working on my Fourth Proof. It is almost perfect.

[npc hcl_ath_sleeper]
name = Sleeping Student
sprite = char.scholar
face = face.folk.scholar.1
move = asleep
script:
  * He has fallen asleep on "A Concordance of Storm Glyphs", volume nine. There is drool on the page.

[npc hcl_ath_dvarrin]
name = Runewright Halla
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if !taught_enchanting and q.mq01 >= 70
    run intro_enchant_halla
    end
  hcl_ath_dvarrin: I'm from Gravenhold. I've studied your ink here for twenty years, and I'll tell you what's wrong with it. It RUNS. And you people write your laws in it!
  if plume_stone
    hcl_ath_dvarrin: They say the Wall of Law at home has blank patches now. I didn't believe it. Then one of the tags in my own beard went blank. It had my oath on it. I haven't slept well since.
  else
    hcl_ath_dvarrin: At home we carve things. We carve a child's first word on a pebble and keep it for life. Mine was "no".

[npc hcl_ath_lector]
name = Lector Brome
sprite = char.scholar
face = face.folk.scholar.3
script:
  hcl_ath_lector: I teach about the Scrivener Wars. Nine hundred years ago, Qasreth and Caldermark burned each other's fields with magic. After that, this Order was founded, to keep magic out of the hands of kings.
  hcl_ath_lector: It has worked for three hundred years. I hope it will go on working.

[npc hcl_ath_cat]
name = The Stacks Cat
sprite = char.cat
face = face.folk.cat.0
script:
  * A black cat is asleep on the returns desk. It is lying on a note that says DO NOT PUT THINGS ON THE RETURNS DESK.

# ------------------------------------------------------------------ trade

[npc hcl_orla]
name = Dame Orla Finch
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  hcl_orla: Welcome to the Inkwell Arms. Clean sheets and hot water. No magisters on the top floor, though. Not since the accident.
  choice
    "A room."
      inn 25
    "Does anyone play cards?"
      hcl_orla: There's a student by the window who plays Blot when he should be reading.
      cards student
    "What's the talk?"
      if aldric_dead
        hcl_orla: There isn't any. The whole room is full, and nobody is talking. I've kept this inn for thirty years, and I've never seen that before.
      elif plume_tides or plume_dusk
        hcl_orla: Everyone's talking about you! I told them you stay here. It's very good for business.
      elif pryce_exposed
        hcl_orla: Pryce used to eat here every Tuesday, at the corner table. He once praised the way I kept my accounts, and I was PROUD of it. I've thrown that table out.
      else
        hcl_orla: The King's candle, the price of bread, and Greywatch. Nobody has heard from Greywatch Keep in two months.
    "What accident?"
      hcl_orla: A student cast a Storm spell in bed. We're still finding feathers.
    "Nothing."

[npc hcl_potboy]
name = Wilkin
sprite = char.child_m
face = face.folk.child_m.1
script:
  if !taught_cooking
    run intro_cook_potboy
    end
  hcl_potboy: What'll it be? The stew? I'm not allowed to say what's in it.

[npc hcl_inn_dvarrin]
name = Borin Coldchisel
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if moot_swayed
    hcl_inn_dvarrin: The gates are OPEN! The Moot voted for it, four to three! And the fourth vote was my own cousin! I'm going home!
  elif plume_stone
    hcl_inn_dvarrin: You've been under the mountain! I was born there, and I can't get back in. Sit down. Tell me about the Thousand Anvils. I miss the sound of them.
  else
    hcl_inn_dvarrin: I sell rune-iron for the Graven Guild. I came out with a load, and then the Moot voted to shut the gates. Some of them want to seal up the mountain for good.
    hcl_inn_dvarrin: The High Graver's own niece is camped at the gate at Cinderfoot. She throws her complaints over it with a catapult. HA! That's a proper Dvarrin!

[npc hcl_inn_caravan]
name = Caravan-master Yusra
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  if library_saved
    hcl_inn_caravan: The Library is safe! I heard it at Tamar, and I bought everyone there a drink. Thank you, from all of Qasreth.
  elif saffi_revealed
    hcl_inn_caravan: That little scholar is the Calligarch's NIECE? I brought her here from Zahirat two years ago! She corrected the spelling on all my papers!
  else
    hcl_inn_caravan: I have forty camels in the city stable, and your city prices are terrible.
    hcl_inn_caravan: There is trouble in the Great Library at Zahirat. The books are going blank on the shelves. The Calligarch has hired a doctor to stop it. He has a soft voice and very clean hands. I did not like him.

[npc hcl_inn_gossip]
name = Mistress Pym
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if pryce_exposed
    hcl_inn_gossip: I always knew there was something wrong with Pryce. My sister says I never said so. But she liked him.
  else
    hcl_inn_gossip: They say the King's candle is down to a thumb. They say the Princess rides out alone at night to count the villages. And they say the Chancellor never sleeps!

[npc hcl_inn_minstrel]
name = Harper Lowen
sprite = char.bard
face = face.folk.bard.3
script:
  hcl_inn_minstrel: "The Candle King" has eleven verses, one for each king. But the tune sounds as if there should be twelve. I leave a gap there now when I play it.

[npc hcl_inn_sailor]
name = Bosun Tolly
sprite = char.sailor
face = face.folk.sailor.0
script:
  if has_ship
    hcl_inn_sailor: You've got a ship! The Marginal Gains! I know her. She leaks a bit, but she's lucky. Don't ever paint her.
  else
    hcl_inn_sailor: I came up from Port Sable with a cargo. There's no law down there, only pirates. They fly a flag with a black blot on it. They say their admiral owes money to a god.
    hcl_inn_sailor: It's true! I'm not clever enough to make it up.

[npc hcl_armourer]
name = Marian Hale
sprite = char.smith
face = face.folk.smith.7
script:
  if party corwin
    hcl_armourer: Corwin Hale! My husband's own brother. You vanish for nine years, and then you walk in here wearing THAT mail.
    corwin: Marian. You look well. The girls?
    hcl_armourer: They're grown up now. They're both smiths. They think you're dead, or a legend. Take that rusty shirt off! No? Then at least buy something decent to go with it.
  else
    hcl_armourer: Welcome to Hale and Daughters. It's my husband's name, but my daughters do the work. We have some very good blades in, if you're strong enough for them.
  shop hcl_arms

[npc hcl_armour_girl]
name = Joan Hale
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if !taught_smithing
    run intro_smith_joan
  elif party corwin
    hcl_armour_girl: Mother, is that HIM? You said he was seven feet tall!
  else
    hcl_armour_girl: Be careful near that rack. Everything on it is sharp.

[npc hcl_sorrel]
name = Fenwick Sorrel
sprite = char.scholar
face = face.folk.scholar.0
script:
  hcl_sorrel: Sorrel's Remedies. Salve is for wounds. A vial is for when you run out of Ink. And a phoenix quill can bring back someone who has fallen in battle. It usually works.
  if !pryce_exposed
    hcl_sorrel: A lot of people come in here because they feel they've lost something, and they don't know what. I have no cure for that. I give them tea and listen to them.
  shop hcl_apoth

[npc hcl_cougher]
name = Thin Clerk
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  hcl_cougher: I'm a clerk for the Chancellor's office. Lately my own handwriting looks strange to me. I think someone is copying it.

[npc hcl_marlow]
name = Dick Marlow
sprite = char.merchant
face = face.folk.merchant.0
script:
  hcl_marlow: This is Marlow's. I have bread that keeps, tea that wakes you up, and camp-kits. One kit is good for three nights. Are you going far?
  if has_writ
    hcl_marlow: Is that the ROYAL WRIT? Then you're going very far. Take two of everything. When you camp, you can rest and change who travels with you.
  shop hcl_general

[npc hcl_cook_shopper]
name = Keep's Cook
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if aldric_dead
    hcl_cook_shopper: I made his broth for forty years. I made it again this morning. I had the bowl out before I remembered.
  else
    hcl_cook_shopper: This is broth for His Majesty. It's all he eats now. I put a marrow-bone in it and tell him it's only barley. He pretends to believe me.

[npc hcl_wicke]
name = Mistress Wicke
sprite = char.merchant
face = face.folk.merchant.7
script:
  if aldric_dead
    hcl_wicke: My grandmother made that candle. It burned for forty years. That's very long for a candle. I still wish it had been longer.
  else
    hcl_wicke: Wicke and Wax. We've made the crowning candle for every king since Aldric the Fourth. It burns for as long as he lives. It's the work I'm most proud of.
    hcl_wicke: Don't mind my apprentice. He's been dropping things all week. I think he's in love.

[npc hcl_tam]
name = Tam
sprite = char.child_m
face = face.folk.child_m.0
script:
  if q.hcl_candle == 100
    if hcl_candle_end == 2
      hcl_tam: You sold it to him. I saw the purse. ...I made it, so I can't say anything. But I'll think about it every time I look up at that window.
    else
      hcl_tam: It's really gone? Then I can sleep. I'll never make another candle in secret. Not for any money.
  elif q.hcl_candle == 20
    hcl_tam: Do you still have it? Don't show me! Take it to somebody important. Somebody who'll know what to do.
  elif aldric_dead
    hcl_tam: Mistress Wicke is crying in the back. I have to mind the shop, and I don't know what anything costs.
  else
    hcl_tam: You... you know the Archmagister, don't you? You're not from the Keep? Swear you're not from the Keep.
    choice
      "I'm a lamplighter. From the Vale."
        hcl_tam: A lamplighter. That's nearly the same as candles. All right, I'll tell you.
      "What's the matter, Tam?"
        hcl_tam: Shh! Not so loud. She'll hear.
      "I'm in a hurry."
        hcl_tam: Please. It'll only take a minute. I've got nobody else to ask.
        end
    hcl_tam: A thin clerk came from the Keep. He gave me ten gold to make a candle, just like the King's. The same wax and wick, and the same seal on the bottom.
    hcl_tam: But he wanted it a finger shorter than the real one is NOW. He'd measured the real one with a bit of string.
    hcl_tam: So I made it. It was ten gold! I didn't think. But if he swaps the candles, everyone will believe the King is nearly dead. Why would he want that?
    if pryce_exposed
      hcl_tam: He never came back for it. Mistress Wicke dusts that shelf on Saturday. I can't keep it here. Please take it. You'll know what to do.
    else
      hcl_tam: He's coming for it tonight. I can't give it to him, and I can't keep it here. Please take it. You'll know what to do.
    give hcl_false_candle
    quest hcl_candle 20

[script hcl_candle_rosalind]
script:
  * You give the short candle to the Princess and tell her where it came from. She understands at once.
  take hcl_false_candle
  hcl_rosalind: It is a finger shorter. The court would see it one morning and think my father was about to die. Then the lords would all start choosing sides.
  hcl_rosalind: I have said for a year that somebody was plotting. They told me I imagined it. Now I have proof.
  if pryce_exposed
    hcl_rosalind: Pryce ordered this, and then his clerk was too scared to fetch it. Good.
  else
    hcl_rosalind: Sprote works for Pryce. I cannot arrest the Chancellor over a candle. But three knights can measure the real one every morning and evening. And I will let everyone know about it.
  hcl_rosalind: What about the boy who made it? Should he be punished?
  choice
    "No. He was frightened, and he gave it up himself."
      hcl_rosalind: Then he is an honest boy. He shall make my own candle, when I am crowned. I hope that is a long time from now.
    "That's for you to say."
      hcl_rosalind: Then I say no. He is only a boy.
  gold 150
  rep crown 4
  set hcl_candle_end 1
  quest hcl_candle 100
  xp 180

[script hcl_candle_clerk]
script:
  hcl_pryce_clerk: You have... is that from the candle shop? The boy sent YOU? Not so loud! Give it to me.
  choice
    "You can have it for two hundred gold."
      take hcl_false_candle
      hcl_pryce_clerk: Two hund... yes. Yes, very well. The Chancellor will pay. You were never here, and you never saw me.
      gold 200
      * The clerk hides the candle inside his gown. Through the open door at the end of the hall you can see the real one, still burning.
      rep crown -4
      rep marginals 1
      set hcl_candle_end 2
      quest hcl_candle 100
      xp 100
    "No. I only wanted to see who had ordered it."
      hcl_pryce_clerk: I... I don't know what you mean! Good day!
      * He turns pale and backs away. You keep the candle.

[npc hcl_holt]
name = Warden Holt
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if q.hcl_darkrow == 20
    hcl_holt: Dark Row? Who lit it? ...You did? A country lamplighter, working in our city without asking?
    hcl_holt: Well, it's done now. Our charter says that once a lamp is lit, the Hall must keep it lit. I'll have to send a man there every night. We'll lose money on it.
    choice
      "Then pay me for lighting it, Warden. It's in the charter."
        hcl_holt: Four lamps at thirty gold each. There. You're right, that's the rule.
        gold 120
        hcl_holt: ...Thank you. I've been walking round by the canal for a year, so as not to see it.
        rep lamplit 1
        set hcl_darkrow_end 1
        quest hcl_darkrow 100
        xp 140
      "Never mind the money. I'll tell the Wards."
        hcl_holt: Do that. They'll be glad to hear it.
  elif osric_taken and !hcl_holt_talked
    hcl_holt: A lamplighter! From the Vale, by your coat. Welcome to the Hall! We have every lamplighter in Caldermark in our books. Where do you work?
    choice
      "Hollowmere. My master was Osric Vane."
        hcl_holt: Hollowmere... here it is. "Three lamps and the mill bridge." Kept by... hm. There's no name. It just says "and apprentice".
        hcl_holt: There are twenty years of entries, and the name is missing in every one. That's not like old Simm. He was a very careful clerk.
      "Hollowmere. I work there alone."
        hcl_holt: Alone? The book says "and apprentice", for twenty years. Then who was the master? There's no name.
    hcl_holt: The book is on the stand over there, if you want to look. I don't understand it.
    set hcl_holt_talked
  else
    hcl_holt: We have four hundred lamps in Highcalder, and only thirty men to light them. We had to stop lighting the poor streets. I feel bad about it.

[script hcl_ledger]
script:
  * The record book of the Lamplighters' Hall lies open on its stand. You find the page. HOLLOWMERE, in the Tamsin Vale: three lamps and the mill bridge.
  * There are twenty years of entries, and they all say the same: "Kept by ________ and apprentice. Oil drawn. Wicks sound."
  * The gap is always the same width. Two short words would fit in it.
  if has cal_osric_letter
    * You hold Osric's letter next to it. His signature is exactly as wide as the gap.
  choice
    "Write his name in."
      * You take the Hall's pen and write OSRIC VANE in the last gap. The ink dries black and stays there.
      if !hcl_ledger_done
        set hcl_ledger_done
        xp 60
        rep lamplit 1
    "Leave it."
      * You leave the gap as it is.

[npc hcl_lamper_a]
name = Lamplighter Gil
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.hcl_darkrow == 100
    hcl_lamper_a: I do Dark Row on my round now. Some country lamplighter lit it and shamed the Warden into keeping it up. It's a nasty walk, but I'm glad it's done.
  else
    hcl_lamper_a: City lamps are tricky. They run on the magic ink under the street, and sometimes the wick spits at you. You're lucky in the country.

[npc hcl_lamper_b]
name = Lamplighter Sukey
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  hcl_lamper_b: You carry your own lantern? It's dented. You should get that mended. ...Or does it mean something to you? Then keep it as it is.

[npc hcl_vellacott]
name = Mistress Vellacott
sprite = char.scholar
face = face.folk.scholar.7
script:
  hcl_vellacott: I sell maps. I walked every road in Caldermark to draw them, before my hip got bad.
  choice
    "Where does the road go from here?"
      hcl_vellacott: The High Road goes west, to Brindleford and the Tamsin Vale. The north road goes to Greywatch. A short way south-east is the hill of Saint Aumra's Rest.
      hcl_vellacott: Outside the kingdom, north-west is Mosswater and the Thornwald. North-east is Cinderfoot and the Deepholds of Brannoch. South, over the dry hills, is Tamar and all of Qasreth. The coast road goes east to Port Sable. South-west is the Gloamfen. Wear boots there.
      if !has_writ
        hcl_vellacott: But you can't cross any border this year without a writ.
    "Your maps have white patches."
      hcl_vellacott: Yes, and I did not leave them there. I drew this map twenty years ago. Now there is a blank patch on it as big as a village. My own lines stop at the edge.
      hcl_vellacott: I never leave things out. I am afraid those places are really gone.
    "I'd like to buy."
      shop hcl_maps
    "Good day."

[npc hcl_carto_boy]
name = Inky Ned
sprite = char.child_m
face = face.folk.child_m.4
script:
  hcl_carto_boy: I draw the sea. It's all wavy lines. When I'm good enough at the sea, I can draw a hill.

# ------------------------------------------------------------------ King's Hill

[npc hcl_royal_gardener]
name = Gardener Moss
sprite = char.farmer
face = face.folk.farmer.2
script:
  if aldric_dead
    hcl_royal_gardener: He liked these flowers. I'll keep them going.
  else
    hcl_royal_gardener: His Majesty used to walk here. Now I cut the best flowers every morning and send them up to him. He still knows all their names.

[npc hcl_knight_drill]
name = Dame Brenna
sprite = char.knight
face = face.folk.knight.7
script:
  if party corwin
    hcl_knight_drill: Shields UP, you... Commander! Ser! I heard you'd drunk yourself to death.
    corwin: Not quite. You're dropping your left arm, Brenna. You did that at Ashford too.
    hcl_knight_drill: ...You're right. I still do. Squire! Watch this man! He was the best shield in the kingdom.
  elif aldric_dead
    hcl_knight_drill: We're training. The King is gone, but I won't let them stop.
  else
    hcl_knight_drill: The fighter in the front row takes the hits for the ones behind. That's what a knight is for.

[npc hcl_squire]
name = Squire Tib
sprite = char.child_m
face = face.folk.child_m.0
script:
  hcl_squire: I've been hitting this post since spring. Dame Brenna says the post is winning.

[npc hcl_acolyte_sun]
name = Acolyte
sprite = char.priest
face = face.folk.priest.2
script:
  hcl_acolyte_sun: This is the Temple of the First Hand. The goddess Aumra wrote the first word in the world, and it was a name. Go in. Father Ansel will talk to anyone.

[npc hcl_pryce_footman]
name = Footman
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  hcl_pryce_footman: The Chancellor is not at home. He is never at home. I have worked here for six years, and I have never once seen him eat.

[npc hcl_seal_guard]
name = Crown Serjeant
sprite = char.guard
face = face.folk.guard.0
script:
  hcl_seal_guard: This is Pryce's house. The Princess had it sealed. You're the witness? Then you can go in. She said so. Touch what you like.

[npc hcl_lady_stroll]
name = Lady Amabel
sprite = char.noble_f
face = face.folk.noble_f.1
script:
  if pryce_exposed
    hcl_lady_stroll: I had dinner with that man! I laughed at his jokes! I have burned the chair he sat on.
  else
    hcl_lady_stroll: The Princess wears riding clothes to council, under her gown. Her grandmother did the same, and she ruled very well for thirty years.

[npc hcl_old_soldier]
name = Pensioner Rook
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if party corwin
    hcl_old_soldier: Commander Hale! I was at the Greywatch retreat, ser. I've never told anyone this, but I KNOW we left something behind on that road. I can't remember what. I've been ashamed of it for nine years.
    corwin: It was a village, Rook. Harrow's Ford. Forty-one households.
    hcl_old_soldier: ...Harrow's Ford. Yes. There was a bell. Thank you, ser. It's better to know.
  else
    hcl_old_soldier: I like to sit here by the kings' graves. There are eleven stones. But I always feel there should be twelve.

[npc hcl_ansel]
name = Father Ansel
sprite = char.priest
face = face.folk.priest.3
script:
  if q.hcl_candle == 20 and has hcl_false_candle and aldric_dead
    hcl_ansel: That is the King's candle. No. It cannot be. I saw it go out.
    * You tell him about Tam, and about the clerk with the bit of string. Father Ansel turns the candle over and looks at the seal.
    hcl_ansel: It is good work. Leave it with me. People come here in the dark now, and we are short of candles.
    take hcl_false_candle
    scene put tile.home.candle 7,4
    * He lights it. A woman in the last pew looks up.
    rep monks 2
    set hcl_candle_end 3
    quest hcl_candle 100
    xp 160
  elif q.hcl_candle == 20 and has hcl_false_candle
    hcl_ansel: What are you carrying so carefully? ...Ah. I bless the King's real candle every winter. This is a copy.
    hcl_ansel: Somebody wanted to fool people with this. They would have thought the King was dying. Would you like to know what I would do with it?
    choice
      "Tell me."
        hcl_ansel: I would burn it here on the altar, and pray for the King's health. The doors would be open. Then everyone could see how long such a short candle really burns.
        take hcl_false_candle
        scene put tile.home.candle 7,4
        * Father Ansel lights the short candle from the altar lamp. It burns, and it goes on burning.
        if hour < 18
          time until 18
        scene come hcl_lady_stroll 6,6
        scene come hcl_old_soldier 10,6
        * By evening half of King's Hill has come to see it and to pray for the King.
        give well_water 2
        rep monks 2
        rep crown 2
        set hcl_candle_end 3
        quest hcl_candle 100
        xp 160
      "I'll keep it for now."
        hcl_ansel: As you wish. But do not keep it for long. It could do a lot of harm.
  elif aldric_dead
    hcl_ansel: Aldric. Aldric. Aldric. Say it with me. We must not forget him.
  else
    hcl_ansel: Welcome. You have lost someone, I think. I am sorry.
    choice
      "Please say a name for me. Osric Vane."
        hcl_ansel: Osric Vane. Osric Vane. Osric Vane. There. I did not know him, but now I know his name.
        heal
      "Do the gods hear?"
        hcl_ansel: Not often. Sometimes I think they are ashamed of something. Please do not tell anyone I said that.
      "I only came in to get out of the wind."
        hcl_ansel: You are welcome to stay as long as you like.

[npc hcl_temple_widow]
name = A Widow
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  hcl_temple_widow: I light a candle for my husband every Thursday. Last week I couldn't remember his face. It was only for a moment, but it frightened me so much.

[npc hcl_temple_novice]
name = Novice Piers
sprite = char.monk
face = face.folk.monk.0
script:
  hcl_temple_novice: I'm supposed to be thinking about the gods. I keep thinking about lunch.

[npc hcl_ottoline]
name = Lady Ottoline Marsh
sprite = char.noble_f
face = face.folk.noble_f.4
script:
  if q.hcl_overdue == 10 and !hcl_bk_dukes
    hcl_ottoline: A LIBRARY book? In this house? I do not borrow books. People give them to me.
    choice
      "It's called 'On the Seating of Dukes'. You've had it eleven years."
        hcl_ottoline: Eleven years... Oh. That was after my dinner for the Qasrethi. I gave the Duke of Ashford the wrong seat, and he has not spoken to me since. I sent for the book the NEXT morning. It was too late by then.
        hcl_ottoline: I never opened it. I was too embarrassed. Hodge! Bring the book, and give it to this person.
      "I can see it from here. It's holding up the fire-screen."
        hcl_ottoline: Hodge, is that a book? I thought it was a brick. Give it to this person.
    scene walk hcl_butler 9,6
    hcl_butler: Here is the book, my lady. I dust it every year.
    give hcl_book_etiquette
    set hcl_bk_dukes
    run hcl_overdue_check
  elif aldric_dead
    hcl_ottoline: The King is dead, and there is no book that tells me what to do about it. I have looked.
  else
    hcl_ottoline: You have mud on your boots, and that is my good carpet. No, do stay. I get so few visitors. Is it true that the Princess wants to call up the army?

[npc hcl_butler]
name = Hodge
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  hcl_butler: Her ladyship does not see many visitors. I like it that way.

[npc hcl_pryce_maid]
name = Hester
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  hcl_pryce_maid: I kept this house for six years, and I don't know a thing about him. He got no letters from family. There was no picture of anyone. He didn't even have a favourite meal.
  hcl_pryce_maid: I used to think he just worked hard. Now I think he was erasing his own life, a bit at a time.

[script hcl_pryce_desk]
script:
  * The Chancellor's desk. Every drawer has a label in small, neat writing.
  if !hcl_pryce_desk_done
    * The last drawer has a false bottom. Under it you find a list of villages in the north. Each name is crossed out with a straight line, and there is a date next to it.
    * You try to read the names under the lines, but you cannot. You can only count them. There are thirty-one.
    * Three names at the bottom are not crossed out yet: BRINDLEFORD. HOLLOWMERE. HIGHCALDER.
    set hcl_pryce_desk_done
    xp 120
    give ink_flask
    if party corwin
      corwin: Thirty-one. I thought Harrow's Ford was the only one.
    if party saffi
      saffi: He kept a LIST. He used a ruler. One: that's horrible. Two: it's proof, so we're taking it. Three: I want to go now, please.
  else
    * Thirty-one names crossed out, and three still to go.

# ------------------------------------------------------------------ the Low Wards

[npc hcl_w_ratcatcher]
name = Ratcatcher Sim
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  hcl_w_ratcatcher: There are fewer rats this year. You'd think I'd be happy. But I haven't found any dead ones. I find the nests, still warm, and there's nothing in them.

[npc hcl_w_girl]
name = Jenny Wren
sprite = char.child_f
face = face.folk.child_f.4
move = wander
script:
  hcl_w_girl: Wren? That's MY name! I'm Jenny Wren. You can't have it. ...You can share it. But I had it first.

[npc hcl_w_docker]
name = Canal-man Abel
sprite = char.sailor
face = face.folk.sailor.0
script:
  if aldric_dead
    hcl_w_docker: I've got a barge. If things get bad, I can take twenty people down the canal and out through the water-gate. Tell people. But quietly.
  else
    hcl_w_docker: They don't light our lamps or mend our bridges, but they still take our taxes. Dark Row's been dark since winter. Something has moved in there. I can hear it drip.

[npc hcl_w_cat]
name = Wards Cat
sprite = char.cat
face = face.folk.cat.1
script:
  * A one-eared tomcat sits on a wall. Part of the wall has turned white. The cat keeps away from that part.

[npc hcl_w_wellwife]
name = Mother Dunk
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  hcl_w_wellwife: This is the oldest well in Highcalder. It's older than the Keep and older than the walls. My gran said they built the city round it.
  hcl_w_wellwife: Don't look down it at night. You can see stars in the water, and they're the wrong stars.

[script hcl_oldwell]
script:
  * The oldest well in the city. There were letters carved round the edge once, but they have worn away. You look down.
  * Far below there is water. It shows a sky, but not the one above you. It is dark, even though it is day here. There are tall, faint towers in it.
  * The knife on your belt feels warm. Then the bucket-chain creaks, and it is only a well again.

[npc hcl_w_drunk]
name = Soused Tom
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  hcl_w_drunk: I'm not Old Tom Nobody. People keep asking me. I'm Tom Pargeter, and I've got a wife to prove it.
  hcl_w_drunk: I did meet HIM, though. It was on the High Road, by the barrows. A grey old man, very polite. He asked me what his name was. I said, how should I know? He said everybody says that. He looked so tired.

[npc hcl_tamsin_ma]
name = Bet Tamsin
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if hcl_bk_best == 2
    hcl_tamsin_ma: She's reading about bookwyrms now, with her finger under the words. Her father couldn't even read his own name. Whatever you told them at the big library, thank you.
  elif hcl_bk_best == 1
    hcl_tamsin_ma: I know the book was theirs. She practises her letters in the ashes now, with a stick. Mind, you're standing on the Q.
  elif q.hcl_overdue == 10
    hcl_tamsin_ma: The library book. I knew they'd send someone. My husband borrowed it for Posy before he went to work on the barges. He never came back. I couldn't bear to return it.
    hcl_tamsin_ma: It's Posy's book, so ask her. She can decide.
  else
    hcl_tamsin_ma: Mind the step. Posy! We've got a visitor! Put the book down and say hello.

[npc hcl_posy]
name = Posy
sprite = char.child_f
face = face.folk.child_f.1
script:
  if hcl_bk_best == 2
    hcl_posy: "The book-wyrm is a lar-val dragon that eats li-braries." What's larval?
  elif hcl_bk_best == 1
    hcl_posy: I can still remember most of them. Wolf, bear, boar, bat. I forgot how you spell "wyrm".
  elif q.hcl_overdue == 10
    * A girl of about seven sits on the floor with a big book on her knees. She moves her finger along the words. Someone has written the name under every picture in pencil. The writing gets better from page to page.
    hcl_posy: This is the quillboar. Q, U, I, L, L. It has feathers, but it's a pig. Are you taking my book?
    choice
      "It belongs to the library, Posy. They want it back."
        hcl_posy: Oh.
        * She closes the book very carefully and holds it out to you with both hands.
        hcl_posy: I didn't tear any pages. I wrote in it, but only in pencil. Dad said pencil doesn't count.
        give hcl_book_bestiary
        set hcl_bk_best 1
      "No. You keep it. I'll talk to the library."
        hcl_posy: For ever?
        * Until she has read every page, you tell her. Then she must take it back herself and ask for another one.
        hcl_posy: I'm on "bookwyrm". There are eleven more after that.
        set hcl_bk_best 2
      "I've met a quillboar. It sat on me."
        hcl_posy: It SAT on you? It doesn't say that in the book! Can I write it in?
        * She writes it in with her pencil: "sits on lamp liters."
        * You decide to let her keep the book.
        set hcl_bk_best 2
    run hcl_overdue_check
  else
    hcl_posy: I'm reading. This is the bat. B, A, T. It's made of paper, and it has writing on its wings. You can't read it because it won't keep still.

[npc hcl_goody_kerr]
name = Goody Kerr
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if party corwin and !hcl_kerr_met
    * The old woman looks up from her mending. She puts the needle down and looks at Corwin.
    hcl_goody_kerr: I know you, ser, don't I? You sat at that table once. You ate a lot of my pastry.
    corwin: Mistress Kerr. I... yes. I came with... I was a friend of your...
    hcl_goody_kerr: Your what, ser?
    * Corwin looks at the second bed. It is made up, but nobody sleeps in it. A pair of small boots stands by the door, old but clean.
    corwin: ...Of the house, mistress. A friend of the house.
    hcl_goody_kerr: Well, you're always welcome here. I never had any children, you know. But I keep the other bed ready all the same. I don't know why.
    set hcl_kerr_met
  else
    hcl_goody_kerr: I never had any children. People ask me because of the second bed. I keep it ready, and I couldn't tell you who for. It just feels wrong not to.
    if isolde_spared
      hcl_goody_kerr: A woman came by the other evening. She was tall and grey, and she walked like a soldier. She didn't say a word, so I gave her supper. I cried the whole time, and I don't know why. She's coming back on Sundays.

[script hcl_kerr_sampler]
script:
  * A child's needlework hangs on the wall in a frame. It shows an alphabet, a house and a crooked dog. There was a name at the bottom, but someone has pulled out the thread.
  * You can still count the needle-holes. The name had six letters. The first might have been an I.
  if party corwin
    corwin: Isolde made that when she was nine. She told me the dog was meant to be a horse. Don't say her name here, lamplighter. Her mother doesn't remember her.

[npc hcl_washer_a]
name = Doll Lather
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  hcl_washer_a: We do the washing for King's Hill. The Chancellor's things never had a stain on them. No ink, no wine, no sweat. Six years of that. It isn't natural.

[npc hcl_washer_b]
name = Young Sal
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if q.hcl_darkrow == 100
    hcl_washer_b: I walk home down Dark Row now! I had to go the long way round all winter, with the wet washing. It's so much better with the lamps lit.
  else
    hcl_washer_b: I go the long way home, by the canal. I don't use Dark Row. Nobody lights the lamps there, and there's something in the dark.

[npc hcl_odalys]
name = Odalys Fane
sprite = char.elder_f
face = face.folk.elder_f.5
script:
  if q.bar_letter == 100
    if bar_letter_end == 1
      hcl_odalys: I read his letter to my granddaughter every night. She's called Odalys too. She says he sounds nice. I think so too.
    else
      hcl_odalys: Good day. I'm Odalys. Yes, like my mother. We're waiting for something in this family, and nobody knows what. We just go on waiting.
  elif has bar_letter
    hcl_odalys: I'm Odalys Fane. The eldest girl in our family is always called Odalys. My mother was, and her mother, as far back as anyone knows. "In case he writes," they used to say. Nobody remembers who he was.
    * You hold out the letter. It says: "To my Odalys, in the Wards, if I am not back by lambing."
    * She does not take it at once. She wipes her hands on her apron.
    hcl_odalys: Four hundred years. We kept the name for four hundred years, so that his letter would find us.
    take bar_letter
    * She breaks the seal. The writing inside is pale and ghostly, but she can read it.
    "The letter": Odalys. The King has called us to fight on the Downs, and I do not think we can win. If I am not back by lambing, everything I have is yours. I love you. I should have told you before. Wait for me a little. Not too long.
    hcl_odalys: "Not too long." Oh, you silly man. We waited four hundred years.
    hcl_odalys: This ring was hers. It has always gone to the eldest girl, with the name. I want you to have it. You brought us his letter.
    give ring_will
    set bar_letter_end 1
    rep monks 2
    quest bar_letter 100
    xp 200
  else
    hcl_odalys: I'm Odalys Fane, like my mother and her mother. Our family has always lived in this room. They say we're waiting for something, but nobody remembers what.

[npc hcl_jory]
name = Old Jory
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  if q.hcl_darkrow == 100
    if hcl_darkrow_end == 2
      hcl_jory: I sat at the window last night and watched those four lamps burn. I never thought I'd see that again. I cried like a baby.
    else
      hcl_jory: The Hall sends young Gil down the Row every evening now. He complains all the way. I like to hear it.
  elif q.hcl_darkrow == 20
    hcl_jory: You lit them? All four? So that's the glow I can see. I thought it was my eyes.
    choice
      "It's done. You don't owe me anything."
        hcl_jory: That's good of you. There was a lamplighter from the Vale who used to help out like that, when I was young. He had such quick hands. What was his name...
        hcl_jory: I can't remember. But here, take this ward. It kept me safe from the flames for fifty years. I don't need it now.
        give ember_ward
        * You tell him someone will have to light the Row again tomorrow. "The neighbours will do it," Jory says. "They've seen how much better it is now."
        rep marginals 2
        set hcl_darkrow_end 2
        quest hcl_darkrow 100
        xp 160
      "I'm going to make the Hall pay for it."
        hcl_jory: Ha! Holt won't like that. But do it! Then the Hall will have to keep it lit, by their own rules. That's clever.
  elif q.hcl_darkrow == 10
    hcl_jory: There are four lamps: the west end, the middle of the wall, the sharp bend, and the far corner. Be careful at the bend. That's where I'd hide, if I were a monster.
  else
    hcl_jory: That's a lamplighter's coat! Sit down. I looked after the lamps in the Wards for fifty years, until my knees got too bad.
    hcl_jory: You passed a long wall on the way here, on this side of the canal. That's Dark Row. It has four lamps. The Hall stopped lighting them last winter, because nobody there pays rates. Now people go the long way round. And something has moved in there. It drips.
    hcl_jory: I'd do it myself, but my legs only get me as far as the door.
    choice
      "I'll light them."
        hcl_jory: Good! Take the short ladder. It's behind the door.
        quest hcl_darkrow 10
      "What drips?"
        hcl_jory: Ink, I think. Spilt magic ink. It turns into nasty things if it's left in the dark. It doesn't like a lit lamp, though.
        quest hcl_darkrow 10
      "It's not my round."
        hcl_jory: No. It's nobody's.

[script hcl_dark1]
script:
  if q.hcl_darkrow == 10 and !hcl_dark1
    * The west lamp of Dark Row. It is dry and covered in soot. You clean it and fill it.
    set lamp_at 11
    run kindle_lamp
    * It is the first light in here since the winter.
    add hcl_darklamps 1
    run hcl_dark_count
  elif hcl_dark1
    * The lamp is burning well.
  else
    * A street-lamp, unlit and covered in soot.

[script hcl_dark2]
script:
  if q.hcl_darkrow == 10 and !hcl_dark2
    * The lamp in the middle of the wall. Somebody has hung a dead rat on it. You take the rat away and fill the lamp.
    set lamp_at 12
    run kindle_lamp
    * That makes two.
    add hcl_darklamps 1
    run hcl_dark_count
  elif hcl_dark2
    * The lamp is burning well.
  else
    * An unlit street-lamp, with a dead rat on it.

[script hcl_dark3]
script:
  if q.hcl_darkrow == 10 and !hcl_dark3
    * The sharp bend. The lamp here is wet and slimy. Something moves in the dark under it.
    scene stand hcl_blot_a 24,24
    scene wait 5
    scene stand hcl_blot_b 23,25
    scene wait 5
    scene stand hcl_row_hound 22,24
    * It is made of ink, all of it, and it drips.
    battle blot blot inkhound
    if won
      scene hide hcl_row_hound
      scene hide hcl_blot_a
      scene hide hcl_blot_b
      * There is a puddle between the cobbles, and then there isn't. You wipe the lamp with your sleeve and fill it. Your hand shakes a little.
      set lamp_at 13
      run kindle_lamp
      * That makes three.
      add hcl_darklamps 1
      run hcl_dark_count
    else
      scene hero 25,24
      scene back
      * You run. When you look back, there is nothing under the lamp. Something drips.
  elif hcl_dark3
    * The lamp is burning well. There is a stain on the cobbles under it, shaped like a dog.
  else
    * An unlit street-lamp at a bend in the lane. It is very dark under it.

[script hcl_dark4]
script:
  if q.hcl_darkrow == 10 and !hcl_dark4
    * The far corner. This is the last lamp of Dark Row. You fill it.
    set lamp_at 14
    run kindle_lamp
    * That makes four. Somewhere behind the wall a shutter opens, and a woman says, "Well, I never!"
    add hcl_darklamps 1
    run hcl_dark_count
  elif hcl_dark4
    * The lamp is burning well.
  else
    * An unlit street-lamp in a dead end.

[script hcl_dark_count]
script:
  if hcl_darklamps >= 4
    * Dark Row is lit from end to end.
    quest hcl_darkrow 20

[script hcl_posy_clerk]
script:
  hcl_pryce_clerk: For me? From... an admirer? I don't have any admirers.
  choice
    "Hand it over."
      take hcl_maud_posy
      * He finds the note at once and reads it. He goes pale.
      hcl_pryce_clerk: "The Footnote sees the candle. The Margin has a price, and your master has not met it." Who gave you this? No, don't tell me. I don't want to know.
      hcl_pryce_clerk: Take this, and keep quiet about it. And tell... tell the admirer that we will pay.
      gold 60
      quest hcl_posy 20
    "Turn away and read the note first."
      * You turn away and pull the note out from the stems. It is in small, neat writing:
      "The note": The Footnote sees the candle. The Margin has a price, and your master has not met it.
      * You put it back and tie the thread again as well as you can.
      set hcl_posy_read
      take hcl_maud_posy
      hcl_pryce_clerk: Somebody has opened this. ...It doesn't matter now. Go away. Here, take this and go away.
      gold 60
      quest hcl_posy 20
    "Not yet."

# ------------------------------------------------------------------ rubbings

[script hcl_rub_stacks]
script:
  * The end of a shelf in the Stacks. A brass label has been removed. You rub the place with charcoal, and the words show up:
  "The label": V. E. VAEL, ROYAL ARCHIVIST. HIS GIFT. FOR LIESEL, WHEN SHE IS OLD ENOUGH.
  * The shelf is empty. Nine books would fit on it. There is no dust.
  if !hcl_rub_stacks_done
    xp 50
    set hcl_rub_stacks_done
    if party saffi
      saffi: Vael. He was the best student they ever had here. Then he just disappears from the records. I asked the Archmagister who Liesel was. She said "who?" Then she went white, and gave me porter duty.

[script hcl_rub_hall]
script:
  * A pillar in the Long Hall. You rub it with charcoal, and some scratched words show up. They are at about the height of a child's shoulder:
  "The pillar": ROSALIND WAS HERE AND WAS BORED. AGED 8.
  * Below it a grown-up has carved a reply: "Noted. A. Rex."
  if !hcl_rub_hall_done
    xp 30
    set hcl_rub_hall_done

[script hcl_rub_temple]
script:
  * The wall beside the last pew. The plaster is newer here. Under it is a line of the temple's prayer, in old square letters. Nobody says this line now:
  "The wall": AND THE SIXTH, WHO READ WHAT WE WROTE AND TOLD US TRUE.
  * Someone has plastered over it at least three times.
  if !hcl_rub_temple_done
    xp 50
    set hcl_rub_temple_done

[script hcl_rub_kings]
script:
  * The kings' graves. There is a gap between the eleventh stone and the wall, just wide enough for one more grave. You rub the bottom of the wall behind it.
  "The wall": ...DRIC THE SEVENTH. HE WAS KIND TO HIS ENEMIES AND IT WAS HELD AGAINST HIM.
  * The history books go straight from Aldric the Sixth to Aldric the Eighth. Nobody has noticed.
  if !hcl_rub_kings_done
    xp 50
    set hcl_rub_kings_done

[script hcl_rub_pryce]
script:
  * The bare wall behind the Chancellor's bed. You rub it with charcoal, and marks show up. He wrote on paper against this wall, every night, in the same place.
  "The wall": her name was her name was her name was
  * It does not say what the name was. He had forgotten it.
  if !hcl_rub_pryce_done
    xp 60
    set hcl_rub_pryce_done

[script hcl_rub_row]
script:
  * The dead end of Dark Row. You rub away the soot and find a children's hopscotch grid, drawn on the wall in chalk. Beside it is a rhyme:
  "The wall": FIVE TO WRITE AND ONE TO MEND. CROWN THE HAND THAT HOLDS THE PEN. SIX TO...
  * Someone has scrubbed the rest away.
  if !hcl_rub_row_done
    xp 40
    set hcl_rub_row_done
