# Quire 7, The Candle Gutters: the summons, Highcalder in bunting, the vault.
# Owner: the fall writer. Prefixes fal_ vrs_ ast_.

[quest mq07]
name = The Candle Gutters
kind = main
region = Highcalder
level = 26
stage 10 = A royal courier brought a summons: the King is dying, and the Athenaeum will ward the Five Plumes. The royal coach waits on the high road beside Highcalder.
stage 20 = Highcalder is hung with bunting. Carry the Plumes to Archmagister Hesper in the vault under the Athenaeum. The King would see you first, if you care to climb to the Keep.
stage 40 = The Plumes are gone and the King's candle is out. Find Princess Rosalind at the gate of Calder Keep.
stage 50 = Bring Princess Rosalind out through the Low Wards (the alley past the east houses) to the cellar of the Gutter Lamp.
stage 60 = Go down from the cellar into the Under-Calder and follow the sewers to the Old Bridge.
stage 70 = Hesper Lune held the gate, and is gone. Her key opens the oldest well in the city, across the Old Bridge.
stage 80 = The bridge is open. Cross to Candlewick Green and the oldest well.

[item fal_well_key]
name = Key to the Oldest Well
kind = key
price = 0
desc = Iron, warm from a hand that is no longer anywhere. The bow is an open eye in a ring.

[item fal_second_candle]
name = The Second Candle
kind = key
price = 0
desc = A coronation candle, poured in secret, never lit. It smells of beeswax and nerve.

[shop fal_sutler_shop]
name = What Was Carried Down
items = tincture salve draught ink_vial ink_flask antidote smelling_salts phoenix_quill camp_kit sword_6 knife_6 staff_6 bow_6 maul_6 heavy_6 light_6 robe_6

# ---------------------------------------------------------------- the summons

[npc fal_courier]
name = Royal Courier
sprite = char.knight
face = face.folk.knight.1
script:
  fal_courier: The coach is on the high road beside Highcalder. I'm to wait for you, and I've been told not to be patient about it.

[script plume_check]
script:
  if plume_leaf and plume_stone and plume_dawn and plume_tides and plume_dusk and q.mq07 == 0
    * Hoofbeats, where no horse has any business being. A rider in the King's grey, mud to the collar, slides down before the horse has stopped.
    fal_courier: {wren} of Hollowmere? Don't tell me you're not. I've asked that question in four countries and I'm sick of the answer.
    fal_courier: By the hand of Her Highness the Princess Rosalind. "The King my father is failing. The physicians say days. He asks for the lamplighter."
    fal_courier: "The Archmagister has made ready the vault of the Athenaeum. Five Plumes on the road are five chances to lose them. Bring them home and let them be warded. Come quickly. R."
    if party corwin
      corwin: Aldric. He was never strong. He was only ever decent, and it wore him thin.
    if party saffi
      saffi: The vault under the Athenaeum. I've dusted the door of it. Students aren't let past the door. Three locks, two wards, one very judgmental cat.
    if party elowen
      elowen: Five in one place. The abbot warned us against exactly this.
    if party brakka
      brakka: A vault! Finally somebody talks sense. You don't carry a thing like this about in a sack. Uncle would have kittens.
    if party nib
      nib: Nib notes that when the big folk say "safe", they mean "where Nib cannot get at it". Nib is only noting.
    quest mq07 10
    set chapter 7
    fal_courier: The royal coach is waiting. Six horses and a driver who hates me. Shall I take you straight there?
    choice
      "Take us now."
        * The coach does not stop for tolls, weather, or the opinions of sheep. Highcalder comes up out of the downs at dusk, and every tower of it is hung with flags.
        warp fal_bunting A
      "Not yet. We'll come by road."
        fal_courier: Then come soon. The coach will wait on the high road beside the city; you'll see its lamps. Candles don't wait, as a rule.
  elif q.mq07 == 0
    set fal_plume_count 0
    if plume_leaf
      add fal_plume_count 1
    if plume_stone
      add fal_plume_count 1
    if plume_dawn
      add fal_plume_count 1
    if plume_tides
      add fal_plume_count 1
    if plume_dusk
      add fal_plume_count 1
    if fal_plume_count == 1
      * One Plume of the First Pen rides in the pack. It is very light. It is hard to stop thinking about.
    elif fal_plume_count == 2
      * Two Plumes now. Laid side by side they lean toward each other, as if the pack were tilted.
    elif fal_plume_count == 3
      * Three Plumes. At night there is a faint scratching from the pack, like a pen on a far-off desk.
    elif fal_plume_count == 4
      * Four Plumes of five. The scratching in the pack has become almost a sentence. One word is missing.

[npc fal_coachman]
name = Coachman Gedge
sprite = char.farmer
face = face.folk.farmer.3
script:
  if q.mq07 >= 20
    fal_coachman: Six horses, four countries, one courier who sings. I'm not moving this coach again until somebody dies or gets crowned.
    fal_coachman: ... That came out worse than I meant it. Bless the King. Mind the bunting, it's lower than it looks.
  else
    fal_coachman: Whoa. Here we are. Highcalder, and in her best dress.

[script fal_bunting_enter]
script:
  if !fal_arrived
    set fal_arrived
    title "Chapter Seven" "The Candle Gutters"
    set chapter 7
    * Highcalder. Every lamp-post wears a ribbon. Paper feathers hang across the Keep road in fives: green, grey, gold, blue, and a violet nobody could quite get right.
    * It is Candle Week. The city has heard that the Five Plumes are coming home, and has decided, as cities do, that this means everything will be all right.
    if party corwin
      corwin: Bunting. Last time they hung bunting on this road I was riding at the front of it. I preferred it from there. You can't see it.
    if party saffi
      saffi: They've spelled "Athenaeum" three different ways on the banners. One of them is new to scholarship.
    if party elowen
      elowen: Paper leaves. They have cut ten thousand paper leaves to welcome a real one. I do not know whether to be touched or to count it as a small massacre.
    if party brakka
      brakka: Flags! You could have told me. I'd have polished the maul.
    if party nib
      nib: So many pockets, all looking up at the pretty flags. Nib will be good. Nib is saying this out loud so that Nib hears it.
    quest mq07 20

# ---------------------------------------------------------------- the streets, in bunting

[npc fal_gate_guard]
name = Keep Guard
sprite = char.guard
face = face.folk.guard.1
script:
  fal_gate_guard: Gate's open, by the King's grace. First time in my service. He said, "Let them come and look, Dunstan, I shan't be a spectacle much longer."
  fal_gate_guard: Go up if you're going. Wipe your feet. He notices.

[npc fal_maud]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if q.fal_candle >= 10
    fal_maud: Carrying something for Odile, are you? No, don't tell me. A flower-seller hears quite enough without being told things.
  fal_maud: Violets, love? Violet for Dusk. Everyone wants the set of five and nobody grows grey flowers, so the Stone one's a thistle and we don't discuss it.
  choice
    "Five, then. One of each." if gold >= 5
      gold -5
      fal_maud: There. Wear the thistle on the left. That's not a custom, I just think it sits better.
      fal_maud: And lamplighter? A city this pleased with itself has stopped looking over its shoulder. Somebody ought to. I can't, I've a stall to mind.
    "You hear a lot, standing here."
      fal_maud: I hear the Chancellor's old clerks have all found new work and none of them will say where. I hear the Athenaeum's burning its lamps all night. I hear the price of pumice has gone up, and who buys pumice?
      fal_maud: But I only sell flowers. Ask anyone.
    "No, thank you."
      fal_maud: Suit yourself. They'll only wilt. Everything does. That's what makes it a flower and not a brooch.

[npc fal_flag_child]
name = Robin and Wat
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  fal_flag_child: I'm the Plume of Tides and he's the Plume of Stone and he has to stand still because stone STAYS. That's the game.
  "Wat": I don't like this game.
  fal_flag_child: You were Leaf yesterday and you cried.
  "Wat": A dog ate me.

[npc fal_crier]
name = Town Crier
sprite = char.bard
face = face.folk.bard.1
script:
  fal_crier: OYEZ! By grace of Aldric, Ninth of the Name, called the Candle King: the Five Plumes of the First Pen return this week to Highcalder!
  fal_crier: The Lamplit Order will ward them in the Athenaeum vault, that no hand of malice may ... may ...
  fal_crier: (Hang on.) ... "may come at them". Who writes these? "Come at them." OYEZ.
  if pryce_exposed
    fal_crier: Further: any person having knowledge of the whereabouts of Edmund Pryce, late Chancellor, is to tell the Watch and not, I am asked to stress, to "have a go".

[npc fal_bard]
name = Lute-player
sprite = char.bard
face = face.folk.bard.0
script:
  fal_bard: "Five to write and one to mend, crown the hand that holds the pen."
  fal_bard: Everybody knows the first verse. I've been all week trying to find the second. My gran sang one. I can hear the tune of it and there's nothing on the tune. Like a line of washing with no clothes.
  if party nib
    nib: Nib knows this trouble. Nib's advice: make the verse silly. A silly verse sticks like a burr. The grand ones slide off.
    fal_bard: ... That's the best advice I've had from a frog.
    nib: It is the only advice you have had from a frog. Nib has seen your face. You'd remember.

[npc fal_old_soldier]
name = Serjeant Marrable
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if party corwin
    fal_old_soldier: Commander Hale. Sir. I'd salute but the shoulder's gone and you'd tell me not to.
    corwin: I'd tell you not to. How's the leg, Marrable?
    fal_old_soldier: Still at Greywatch, sir. Rest of me's here. ... They're saying it was Pryce gave the order that day. Not you.
    corwin: Pryce wrote it. I carried it out. Don't let them tidy that up for me, serjeant. I need it untidy.
  else
    fal_old_soldier: Twenty-six years in the King's grey. He came down the infirmary after Greywatch and sat on my cot and apologised. A king. To me. For a leg.
    fal_old_soldier: They can hang what flags they like. I'm here for him.

[npc fal_student]
name = Lamplit Student
sprite = char.scholar
face = face.folk.scholar.2
script:
  fal_student: The Archmagister hasn't slept since the letter went out. She's warding the vault herself. Every glyph, by hand. She sent the senior magisters home.
  fal_student: I offered to hold the lamp. She said, "No, dear, I'd rather not be watched." Isn't that odd? She's the finest hand in the Order. You'd think she'd want it seen.
  if party saffi
    saffi: She sent the magisters HOME? During a five-fold warding? That's ... no. That's not procedure. Three things. No. One thing. That's not procedure.

[npc fal_candle_monk]
name = Brother Ansel
sprite = char.monk
face = face.folk.monk.3
script:
  fal_candle_monk: I am sent from the Moon Abbey to keep the candle-watch. When a king of Caldermark is failing, one of us sits by and reads the wick.
  fal_candle_monk: It is a thumbnail high. He asked me this morning whether it hurt, going out. I said the candle has never complained.
  fal_candle_monk: He laughed. He said, "No. It's very well brought up."

[npc fal_noble]
name = Lady Farrow
sprite = char.noble_f
face = face.folk.noble_f.2
script:
  fal_noble: One doesn't like to say so in Candle Week, but the Princess has been running the kingdom since the spring, and running it well, and half the court has not forgiven her for either.
  if pryce_exposed
    fal_noble: Pryce! We had him to dinner. He complimented the fish. One feels the fish was complicit.

[npc fal_lamplighter]
name = Lamplighter Coll
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  fal_lamplighter: That's a lamplighter's coat. Country cut. Where from?
  choice
    "Hollowmere. Three lamps and a green."
      fal_lamplighter: Three! I've two hundred and eleven and a boy who's afraid of ladders. Still. A lamp's a lamp. You trim it, you light it, you go home.
    "Lately? Everywhere."
      fal_lamplighter: Ha. Well, wherever it is, somebody's doing your round for you tonight, or nobody is. That's the trade. The dark doesn't take a week off for flags.
  fal_lamplighter: Funny thing. Up by the Lanternmarket there's a post I light every dusk. Number ninety. Last night I couldn't find ninety-one. I've walked that street eleven years. Eighty-nine, ninety, ninety-two.
  fal_lamplighter: I expect I miscounted. You do, in the trade. You don't, though. That's the thing. You don't.

[npc fal_dog]
name = A dog in a ribbon
sprite = char.dog
face = face.folk.dog.1
script:
  * Somebody has tied a violet ribbon round its neck. It bears this with the dignity of a magistrate.

[npc fal_baker]
name = Baker Tully
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_baker: Plume loaves! Feather-shaped. They come out looking like fish, so we tell the coast folk they're for Tides and everyone's content.
  choice
    "Two, please." if gold >= 6
      gold -6
      give travel_bread 2
      fal_baker: There. Eat the tail first. Feather. Eat the feather end first.
    "Not today."
      fal_baker: They'll be half price tomorrow. Everything's half price the day after a festival. Even the people.

[npc fal_sweep]
name = Crossing-sweeper
sprite = char.child_f
face = face.folk.child_f.2
script:
  fal_sweep: I sweep from the pump to the corner. That's my bit. Old Mother Garrity had the corner to the arch, only there isn't an arch. There's a wall.
  fal_sweep: I said, where's the arch gone, and Mam said what arch. I'm not stupid. I've swept up to it every day since I was six. You can't sweep up to a wall and call it an arch for two years by mistake.
  choice
    "I believe you."
      fal_sweep: ... Nobody says that. Don't say it if you don't mean it.
    "What happened to Mother Garrity?"
      fal_sweep: Who? ... No. Wait. I just said her, didn't I. I said a name. It's gone. It was right there and it's gone like a sneeze.

# ---------------------------------------------------------------- the inn and the chandler

[npc fal_innkeeper]
name = Mistress Kettleby
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  fal_innkeeper: The Thumb of Wax. And before you say anything: my grandfather named it, in a year when the King had a candle a yard high, and it was FUNNY then.
  choice
    "A room for the night."
      inn 40
    "Change who's walking with me."
      party
    "How's trade?"
      fal_innkeeper: Full to the rafters. Half Caldermark's come to see five feathers and one old man. I've got a Dvarrin sleeping in the bath. He says it's the only thing in the house that's level.
    "Nothing."

[npc fal_patron_a]
name = Wool-factor
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_patron_a: I came up from Brindleford for the warding. They say that once the five are sealed in one vault the Fading stops. Stands to reason. You put the pen away, nobody can rub out.
  fal_patron_a: ... That is how it works? You'd know. You look like you'd know. Don't tell me if it isn't.

[npc fal_patron_b]
name = Qasrethi envoy
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if library_burned
    fal_patron_b: I am here for the Calligarch, to witness. We lost the lower stacks this year. One would like to see something kept.
  else
    fal_patron_b: I am here for the Calligarch, to witness the warding and to count the locks. We are a people who count locks.
  fal_patron_b: Your Archmagister received me for the length of one cup of tea. She did not drink hers. She looked at the leaves in it as if she had asked them a question and disliked the answer.

[npc fal_patron_c]
name = Old Annis
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  fal_patron_c: I was at his crowning. Forty-one years. They lit the candle and it stood as tall as he did, and he looked at it and said, loud enough for the back, "Well. That's told me."
  fal_patron_c: You don't get that now. Kings that'll make a joke at their own candle.

[npc fal_odile]
name = Odile Wickham
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if q.fal_candle == 0
    fal_odile: Shut the door. Is it shut? Push it. It sticks.
    fal_odile: You're the one they sent for. The lamplighter. Good. A lamplighter will understand a wick.
    fal_odile: My mother poured the King's candle. I was eleven; I held the mould. Forty-one years it's burned, and this week it'll go out, and every chandler in the kingdom knows the law: a king lights one. One. You don't pour a second. It's treason and it's bad luck and it's bad manners.
    fal_odile: I poured a second.
    choice
      "Why?"
        fal_odile: Because I held the mould! Because I've watched it go down a thumb a year from that window and I can't sit and watch a thing end that I helped begin. I know it won't work. I'm a chandler, not a fool. I want him to have the choice.
      "That was brave."
        fal_odile: It was daft. Brave is for people with a plan.
      "That's treason, you said."
        fal_odile: It is. I've been sick twice.
    fal_odile: I can't take it up there. They know my face; they'd know what was in the box. But the Keep is open to you. Carry it to him. Let him say no to it himself.
    choice
      "I'll carry it."
        give fal_second_candle
        quest fal_candle 10
        fal_odile: Don't light it. Whatever happens. It isn't ours to light.
      "I can't be part of this."
        fal_odile: No. Well. It'll keep. Wax does.
  elif q.fal_candle == 10
    fal_odile: Has he seen it? No. Don't tell me in the shop. Tell me after. Tell me slowly.
  else
    fal_odile: He said that? "Give it to my daughter." ... Oh, that's like him. That's just like him. He's turned my treason into a christening present.
    fal_odile: Keep it safe, lamplighter. You'll know when.

[npc fal_apprentice]
name = Apprentice Bram
sprite = char.child_m
face = face.folk.child_m.0
script:
  fal_apprentice: She's been funny all week. She poured something at night with the shutters closed and now there's a box I'm not to dust.
  fal_apprentice: I dusted it. It's heavy. Don't say.

[quest fal_candle]
name = A Thumb of Wax
kind = side
region = Highcalder
level = 26
stage 10 = Odile the chandler has poured a second coronation candle, which is treason. Carry it up to King Aldric in the Keep and let him refuse it himself.
stage 20 = The King would not have the candle lit. "Give it to my daughter, when it's time." Keep it safe.
stage 30 = You kept the candle for the people under the Gutter Lamp. Take it to Hob in the cellar.

# ---------------------------------------------------------------- the Keep

[npc fal_aldric]
name = King Aldric
sprite = char.aldric
face = face.aldric
script:
  if !fal_met_king
    set fal_met_king
    fal_aldric: Is that the lamplighter? Come where I can see you. No, nearer. I've only the one candle and it isn't doing its share.
    fal_aldric: You went out of my hall in the spring with a writ and a knight nobody wanted. They tell me you have been to four countries and been rude to an empress.
    if party saffi
      saffi: That was me, Your Majesty. And she's a Calligarch. And she's my aunt. Three things.
      fal_aldric: Ha! Rosalind, I like this one. Have her made something.
    fal_aldric: I wanted to see the person the world could not read. I have been read all my life, you understand. They lit a candle and everyone knew to the week. It is restful, meeting somebody with no wick.
    choice
      "You don't have to carry that alone." 
        fal_aldric: I haven't. That's been the secret of the reign. I have carried almost nothing, and thanked people very sincerely.
      "I light lamps, sir. I've never been sure about candles."
        fal_aldric: Nor I. Forty-one years and I still think it a morbid custom. But the people like to know where they are.
      "Is there anything you want done?"
        fal_aldric: Yes. Don't let them be kind to my daughter. They'll want to be. It will take the form of deciding things for her.
    if party elowen
      elowen: Among my people a life writes itself up the arm, and one may read how much is written. Your candle is the same custom turned upside down, Majesty. You read how much is left.
      fal_aldric: And which is kinder, Thornwarden?
      elowen: Ours. I think. I am no longer certain, and I find I do not mind that as I once would have.
    fal_aldric: Take your feathers to Hesper. She was the cleverest of us, you know. When we were young she could make a glyph sit up and beg. Tell her Aldric says she works too late. She'll say she knows.
  elif has fal_second_candle and q.fal_candle == 10
    * The King looks at the box for a long moment before he opens it. The second candle is as tall as a child.
    fal_aldric: Oh. Oh, Odile Wickham. I remember a small girl holding a mould and scowling at an archbishop.
    fal_aldric: No. Bless her. No. I've had my candle. A man who lights a second is only afraid of the dark, and I'm not; I've had a lamplighter in to see me.
    fal_aldric: Give it to my daughter, when it's time. Not before. You'll know, and so will she. Tell Odile it's the handsomest treason I was ever offered.
    quest fal_candle 20
    xp 300
  else
    fal_aldric: Go on. Feathers. Vault. I'll be here. I'm told I have nearly a thumbnail left, and I mean to be extravagant with it.

[npc fal_physician]
name = Physician Royal
sprite = char.scholar
face = face.folk.scholar.0
script:
  fal_physician: There is nothing wrong with him that I can treat. I have said so in Latin, at length, for the court's comfort.
  fal_physician: He is simply being read to the end. One does not prescribe for a last page.

[npc fal_steward]
name = Steward Penhallow
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  fal_steward: Her Highness has not left this room in three days except to govern. She governs from the stair. The council has learned to stand on the landing.
  if pryce_exposed
    fal_steward: Since the Chancellor's ... departure ... I find I check the seals on everything twice. One had no idea how much of a kingdom is simply believing the wax.

[npc fal_rosalind]
name = Princess Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  if q.mq07 < 40
    fal_rosalind: {wren}. You came. I wrote that letter four times. The first three sounded like a princess.
    fal_rosalind: He's been asking for you. Not for the Plumes. For you. He says you're the only one in the kingdom who came into his hall wanting nothing.
    choice
      "How are you bearing it?"
        fal_rosalind: Badly, and in private, and on a schedule. Between the grain reports and the northern dispatches there is a quarter hour. I use it.
      "The city thinks the warding will fix everything."
        fal_rosalind: I know. I let them hang the flags. People who are hanging flags are not buying up the flour. Is that cynical? Father says it's only arithmetic with ribbon on.
      "What happens after?"
        fal_rosalind: After, I am Queen of a country with a hole in the north of it that grows a mile a month. I'd like to have five Plumes behind a locked door when that begins. So. Go and lock the door for me.
    fal_rosalind: Hesper is waiting below the Athenaeum. And {wren}: thank you. I say that a great deal now. I mean it this time.
  elif q.mq07 == 40
    run fal_rosalind_scene
  elif q.mq07 < 70
    fal_rosalind: I can carry a lamp and I can count heads. Do not ask me to wait at the back; I have done my waiting. Which way?
  elif q.mq07 < 100
    run fal_farewell
  else
    fal_rosalind: Go. The well won't stay patient, and neither shall I.
