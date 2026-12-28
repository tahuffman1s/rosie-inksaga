# Quire 7, The Candle Gutters: the summons, Highcalder in bunting, the vault.
# Owner: the fall writer. Prefixes fal_ vrs_ ast_.

[quest mq07]
name = The Candle Gutters
past = It was a trap. Vael took all five Plumes, and the King died. Hesper Lune held the gate so that you could escape, and was erased.
kind = main
region = Highcalder
level = 26
stage 10 = A royal courier brought a letter: the King is dying, and the Athenaeum will lock the Five Plumes away safely. The royal coach waits on the high road beside Highcalder.
stage 20 = Highcalder is decorated for the festival. Carry the Plumes to Archmagister Hesper in the vault under the Athenaeum. You can also visit the King in the Keep first.
stage 40 = The Plumes are gone and the King is dead. Find Princess Rosalind at the gate of Calder Keep.
stage 50 = Bring Princess Rosalind through the Low Wards (the alley past the east houses) to the cellar of the Gutter Lamp.
stage 60 = Go down from the cellar into the Under-Calder and follow the sewers to the Old Bridge.
stage 70 = Hesper Lune held the gate for you, and was erased. Her key opens the oldest well in the city, across the Old Bridge.
stage 80 = The bridge is open. Cross to Candlewick Green and the oldest well.

[item fal_well_key]
name = Key to the Oldest Well
kind = key
price = 0
desc = An iron key, still warm from Hesper's hand. The handle is shaped like an open eye in a ring.

[item fal_second_candle]
name = The Second Candle
kind = key
price = 0
desc = A coronation candle, made in secret and never lit. It smells of beeswax.

[shop fal_sutler_shop]
name = What Was Carried Down
items = tincture salve draught ink_vial ink_flask antidote smelling_salts phoenix_quill camp_kit sword_6 knife_6 staff_6 bow_6 maul_6 heavy_6 light_6 robe_6

# ---------------------------------------------------------------- the summons

[npc fal_courier]
name = Royal Courier
sprite = char.knight
face = face.folk.knight.1
script:
  fal_courier: The coach is on the high road beside Highcalder. I'm to wait for you there. Please don't be long.

[script plume_check]
script:
  if plume_leaf and plume_stone and plume_dawn and plume_tides and plume_dusk and q.mq07 == 0
    scene come fal_courier near
    * A rider in the King's grey, covered in mud. He has run the last part.
    fal_courier: {wren} of Hollowmere? Please say yes. I've looked for you in four countries.
    fal_courier: I have a letter from Her Highness the Princess Rosalind. "My father the King is dying. The physicians say he has days. He is asking for the lamplighter."
    fal_courier: "The Archmagister has prepared the vault of the Athenaeum. The Five Plumes are not safe on the road. Bring them home and we will lock them away. Come quickly. R."
    if party corwin
      corwin: Poor Aldric. Is he in pain? Does it say?
    if party saffi
      saffi: The vault under the Athenaeum! I've only ever dusted the door. Students aren't allowed in. It has three locks, two magic seals and a cat.
    if party elowen
      elowen: All five in one place. The abbot warned us against exactly this.
    if party brakka
      brakka: A vault! Finally somebody talks sense. You don't carry a thing like this about in a sack.
    if party nib
      nib: When big folk say "safe", they mean "where Nib cannot reach it". Nib is only saying.
    quest mq07 10
    set chapter 7
    fal_courier: The royal coach is waiting, with six horses. Shall I take you straight there?
    choice
      "Take us now."
        time until 18
        * The coach does not stop once.
        warp fal_bunting A
      "Not yet. We'll come by road."
        fal_courier: Then come soon. The coach will wait on the high road beside the city. Look for its lamps. The King doesn't have long.
        scene leave fal_courier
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
      * You have one Plume of the First Pen in your pack. It weighs almost nothing.
    elif fal_plume_count == 2
      * You have two Plumes now. When you lay them side by side, they lean toward each other.
    elif fal_plume_count == 3
      * You have three Plumes. At night you hear a faint scratching from the pack, like a pen writing.
    elif fal_plume_count == 4
      * You have four Plumes of the five. The scratching in your pack is louder now. Only one is missing.

[npc fal_coachman]
name = Coachman Gedge
sprite = char.farmer
face = face.folk.farmer.3
script:
  if q.mq07 >= 20
    fal_coachman: We've been through four countries, and the courier sang the whole way. I'm not moving this coach again until somebody dies or gets crowned.
    fal_coachman: ... Sorry. That came out wrong. Bless the King. Mind the flags, they hang low.
  else
    fal_coachman: Whoa. Here we are. Highcalder, all dressed up.

[script fal_bunting_enter]
script:
  if !fal_arrived
    set fal_arrived
    title "Chapter Seven" "The Candle Gutters"
    set chapter 7
    * Highcalder. Every lamp-post has a ribbon. The paper feathers hang in fives: green, grey, gold, blue and violet.
    * It is Candle Week, and people have heard that the Five Plumes are coming home. Strangers are buying each other drinks.
    if party corwin
      corwin: Flags. The last time they hung flags on this road, I was riding at the front of the parade.
    if party saffi
      saffi: They've spelled "Athenaeum" three different ways on the banners. All three are wrong.
    if party elowen
      elowen: They have cut ten thousand paper leaves to welcome a real one. It is kind of them. I hope they did not kill a tree for it.
    if party brakka
      brakka: Flags! You could have told me. I'd have polished the maul.
    if party nib
      nib: So many pockets, and everyone is looking up at the flags. Nib will be good. Nib promises.
    quest mq07 20

# ---------------------------------------------------------------- the streets, in bunting

[npc fal_gate_guard]
name = Keep Guard
sprite = char.guard
face = face.folk.guard.1
script:
  fal_gate_guard: The gate's open, by the King's grace. That's never happened in my time. He said, "Let them come and look, Dunstan. I won't be here much longer."
  fal_gate_guard: Go up if you're going. And wipe your feet.

[npc fal_maud]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if q.fal_candle >= 10
    fal_maud: Carrying something for Odile, are you? No, don't tell me. I'd rather not know.
  fal_maud: Flowers, love? Violets for Dusk. Everyone wants all five colours. Nobody grows grey flowers, so the Stone one's a thistle.
  choice
    "Five, please. One of each." if gold >= 5
      gold -5
      fal_maud: There you are. Wear the thistle on the left. It looks better there.
      fal_maud: And be careful, lamplighter.
    "You must hear a lot, standing here."
      fal_maud: The Chancellor's old clerks have all found new work, and none of them will say where. The Athenaeum has its lamps lit all night. And somebody's buying up pumice. What for?
      fal_maud: But I only sell flowers.
    "No, thank you."
      fal_maud: Suit yourself, love. Enjoy the festival.

[npc fal_flag_child]
name = Robin and Wat
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  fal_flag_child: I'm the Plume of Tides and he's the Plume of Stone. He has to stand still because stone STAYS. That's the game.
  "Wat": I don't like this game.
  fal_flag_child: You were Leaf yesterday and you cried.
  "Wat": A dog ate me.

[npc fal_crier]
name = Town Crier
sprite = char.bard
face = face.folk.bard.1
script:
  fal_crier: OYEZ! By grace of Aldric the Ninth, called the Candle King: the Five Plumes of the First Pen return this week to Highcalder!
  fal_crier: The Lamplit Order will lock them in the Athenaeum vault, that no hand of malice may ... may ...
  fal_crier: Hang on, I've lost my place. ... "may come at them". OYEZ!
  if pryce_exposed
    fal_crier: Also: if you know where Edmund Pryce is, who was Chancellor, tell the Watch. Do not try to catch him yourself.

[npc fal_bard]
name = Lute-player
sprite = char.bard
face = face.folk.bard.0
script:
  fal_bard: "Five to write and one to mend, crown the hand that holds the pen."
  fal_bard: Everybody knows the first verse. I've tried all week to remember the second. My gran used to sing one. I still have the tune, but the words are gone.
  if party nib
    nib: Nib knows this trouble. Nib's advice: make up a silly verse. Silly ones are easy to remember.
    fal_bard: ... That's the best advice I've ever had from a frog.
    nib: It is the only advice you have had from a frog.

[npc fal_old_soldier]
name = Serjeant Marrable
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if party corwin
    fal_old_soldier: Commander Hale. Sir. I'd salute, but my shoulder's no good.
    corwin: No need. How's the leg, Marrable?
    fal_old_soldier: Still at Greywatch, sir. The rest of me's here. ... They're saying it was Pryce who gave the order that day. Not you.
    corwin: Pryce wrote it, but I carried it out. Don't make excuses for me, serjeant. I did it.
  else
    fal_old_soldier: I served the King for twenty-six years. I lost my leg at Greywatch. After that he came to the infirmary, sat on my bed and said he was sorry. The King himself.
    fal_old_soldier: I don't care about the flags. I'm here for him.

[npc fal_student]
name = Lamplit Student
sprite = char.scholar
face = face.folk.scholar.2
script:
  fal_student: The Archmagister hasn't slept since the letter went out. She's sealing the vault herself, every symbol by hand. She sent the senior magisters home.
  fal_student: I offered to hold the lamp. She said, "No, dear, I'd rather not be watched." Isn't that odd? She's the best mage in the Order.
  if party saffi
    saffi: She sent the magisters HOME? For a seal with five parts? That's ... no. That's against all the rules. Nobody does that alone.

[npc fal_candle_monk]
name = Brother Ansel
sprite = char.monk
face = face.folk.monk.3
script:
  fal_candle_monk: The Moon Abbey sent me to watch the King's candle. When a king of Caldermark is dying, one of us sits with it.
  fal_candle_monk: There is only a thumbnail of it left. This morning he asked me if it hurts a candle to go out. I said no candle has ever complained.
  fal_candle_monk: He laughed. Then he wanted soup.

[npc fal_noble]
name = Lady Farrow
sprite = char.noble_f
face = face.folk.noble_f.2
script:
  fal_noble: One doesn't like to say so in Candle Week, but the Princess has run the kingdom since the spring. She does it very well. Half the court hates her for it.
  if pryce_exposed
    fal_noble: And Pryce! We had him to dinner. I feel quite ill about it.

[npc fal_lamplighter]
name = Lamplighter Coll
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  fal_lamplighter: That's a lamplighter's coat, isn't it? A country one. Where are you from?
  choice
    "Hollowmere. We have three lamps."
      fal_lamplighter: Three! I've got two hundred and eleven, and a boy who's afraid of ladders. Still, the work's the same.
    "Lately? Everywhere."
      fal_lamplighter: Ha. Well, I hope somebody's lighting your lamps at home while you're away.
  fal_lamplighter: Here's a funny thing. Up by the Lanternmarket I light post number ninety every dusk. Last night I couldn't find ninety-one. I've walked that street eleven years. It went eighty-nine, ninety, ninety-two.
  fal_lamplighter: I expect I miscounted. ... But I never miscount.

[npc fal_dog]
name = A dog in a ribbon
sprite = char.dog
face = face.folk.dog.1
script:
  * Somebody has tied a violet ribbon round its neck. It wags its tail.

[npc fal_baker]
name = Baker Tully
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_baker: Plume loaves! They're meant to look like feathers. They came out like fish, so we tell the coast folk they're for Tides.
  choice
    "Two, please." if gold >= 6
      gold -6
      give travel_bread 2
      fal_baker: There you go. Start with the tail. The feather end, I mean.
    "Not today."
      fal_baker: Come back tomorrow, then. They'll be half price.

[npc fal_sweep]
name = Crossing-sweeper
sprite = char.child_f
face = face.folk.child_f.2
script:
  fal_sweep: I sweep from the pump to the corner. That's my bit. Old Mother Garrity swept from the corner to the arch. Only there isn't an arch now. There's a wall.
  fal_sweep: I asked where the arch went, and Mam said, "What arch?" I'm not stupid. I've seen that arch every day since I was six.
  choice
    "I believe you."
      fal_sweep: ... Really? Nobody else does.
    "What happened to Mother Garrity?"
      fal_sweep: Who? ... No. Wait. I just said her name, didn't I? I had it a moment ago, and now it's gone.

# ---------------------------------------------------------------- the inn and the chandler

[npc fal_innkeeper]
name = Mistress Kettleby
sprite = char.innkeeper
face = face.folk.innkeeper.4
script:
  fal_innkeeper: Welcome to the Thumb of Wax. My grandfather named it when the King's candle was a yard high. It was funny then.
  choice
    "A room for the night."
      inn 40
    "I'd like to change who walks with me."
      party
    "How's trade?"
      fal_innkeeper: Full up. Half of Caldermark has come for the five feathers and the King. I've got a Dvarrin sleeping in the bath.
    "Nothing."

[npc fal_patron_a]
name = Wool-factor
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_patron_a: I came up from Brindleford for the festival. They say that once all five are locked in one vault, the Fading stops. Nothing else will be erased.
  fal_patron_a: ... That is how it works, isn't it? You look like you'd know. If I'm wrong, don't tell me.

[npc fal_patron_b]
name = Qasrethi envoy
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if library_burned
    fal_patron_b: The Calligarch sent me to watch the Plumes locked away. We lost the lower stacks of our Library this year. I would like to see something kept safe.
  else
    fal_patron_b: The Calligarch sent me to watch the Plumes locked away, and to count the locks.
  fal_patron_b: Your Archmagister gave me one cup of tea. She did not drink hers. She seemed very worried.

[npc fal_patron_c]
name = Old Annis
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  fal_patron_c: I was at his crowning, forty-one years ago. They lit the candle and it stood as tall as he did. He looked at it and said, "Well. That's told me."
  fal_patron_c: He's a good king. I'll miss him.

[npc fal_odile]
name = Odile Wickham
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if q.fal_candle == 0
    fal_odile: Shut the door. Is it shut? Push it. It sticks.
    fal_odile: You're the lamplighter they sent for. Good. I need your help.
    fal_odile: My mother made the King's candle. I was eleven, and I held the mould. It's burned for forty-one years, and this week it will go out. When it does, he dies. The law says a king gets one candle. Making a second is treason.
    fal_odile: I made a second.
    choice
      "Why?"
        fal_odile: I helped make the first one, and I've watched it burn down from that window ever since. I couldn't just sit here. I know it probably won't work. But I want him to have the choice.
      "That was brave."
        fal_odile: It was daft. I'm scared to death.
      "You said that's treason."
        fal_odile: It is. I've been sick twice.
    fal_odile: I can't take it up there. The guards know me, and they'd guess what's in the box. But they'll let you into the Keep. Take it to him. If he doesn't want it, let him say so himself.
    choice
      "I'll carry it."
        give fal_second_candle
        quest fal_candle 10
        fal_odile: Don't light it, whatever happens. Only he can decide that.
      "I can't be part of this."
        fal_odile: No. I understand. I'll keep it here, in case you change your mind.
  elif q.fal_candle == 10
    fal_odile: Has he seen it? No, don't tell me yet. I'm too nervous. Take it to him first.
  else
    fal_odile: He said that? "Give it to my daughter." ... Oh, that's just like him.
    fal_odile: Keep it safe for her, lamplighter. You'll know when it's time.

[npc fal_apprentice]
name = Apprentice Bram
sprite = char.child_m
face = face.folk.child_m.0
script:
  fal_apprentice: She's been strange all week. She made something at night with the shutters closed, and now there's a box I'm not allowed to dust.
  fal_apprentice: I dusted it. It's heavy. Don't tell her.

[quest fal_candle]
name = A Thumb of Wax
kind = side
region = Highcalder
level = 26
stage 10 = Odile the chandler has made a second coronation candle, which is treason. Take it to King Aldric in the Keep and let him decide.
stage 20 = The King does not want the candle lit. "Give it to my daughter, when it's time." Keep it safe.
stage 30 = You kept the candle for the people under the Gutter Lamp. Take it to Hob in the cellar.

# ---------------------------------------------------------------- the Keep

[npc fal_aldric]
name = King Aldric
sprite = char.aldric
face = face.aldric
script:
  if !fal_met_king
    set fal_met_king
    fal_aldric: Is that the lamplighter? Come closer, where I can see you. I've only the one candle, and it's nearly out.
    fal_aldric: You left my hall in the spring with a writ and a knight nobody wanted. Since then you have been to four countries, and I hear you were rude to an empress.
    if party saffi
      saffi: That was me, Your Majesty. And she's a Calligarch, not an empress. And she's my aunt.
      fal_aldric: Ha! Rosalind, I like this one. Give her a title.
    fal_aldric: I wanted to meet you. They tell me nobody can read your name, not even by magic. My whole life has been read. They lit a candle, and everyone knew when I would die.
    choice
      "You don't have to face this alone."
        fal_aldric: I don't. Rosalind reads me the grain reports. I have not told her how dull they are.
      "I light lamps, sir. I'm not sure I like these candles."
        fal_aldric: Nor do I. After forty-one years I still think it's a grim custom. But the people like it.
      "Is there anything you want done?"
        fal_aldric: Yes. Look out for my daughter. People will want to be kind to her, and they'll do it by deciding things for her. Don't let them.
    if party elowen
      elowen: Among my people, a life is written up the arm. You can see how much has been lived. Your candle shows how much is left, Majesty.
      fal_aldric: And which is kinder, Thornwarden?
      elowen: Ours, I think. I am no longer certain.
    fal_aldric: Take your Plumes to Hesper. We were young together. She was the cleverest of us all. Tell her Aldric says she works too late.
  elif has fal_second_candle and q.fal_candle == 10
    * The King waits a moment, then opens the box. The second candle is as tall as a child.
    fal_aldric: Oh, Odile Wickham. I remember her. She was a small girl holding a mould, and she scowled at the archbishop.
    fal_aldric: Bless her. But no. I've had my candle.
    fal_aldric: Give it to my daughter, when it's time. Not before. You'll know when. And tell Odile thank you, from me.
    quest fal_candle 20
    xp 300
  else
    fal_aldric: Go on. Take the Plumes to the vault. I'll be here. I still have nearly a thumbnail left.

[script fal_king_candle]
script:
  * The coronation candle of Aldric IX. Forty-one years ago it was as tall as he was. Now it is shorter than a thumbnail. The flame is steady.

[npc fal_physician]
name = Physician Royal
sprite = char.scholar
face = face.folk.scholar.0
script:
  fal_physician: I can't treat this. He isn't ill. His candle is burning out, and that is all.
  fal_physician: I can only sit with him and keep him comfortable.

[npc fal_steward]
name = Steward Penhallow
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  fal_steward: Her Highness has hardly left this room in three days. When the council needs her, she talks to them on the stairs.
  if pryce_exposed
    fal_steward: Since the Chancellor ran off, I check every seal twice. He fooled us for years.

[npc fal_rosalind]
name = Princess Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  if q.mq07 < 40
    fal_rosalind: {wren}. You came. I wrote that letter four times before I sent it.
    fal_rosalind: He's been asking for you. Not for the Plumes, for you. He says you're the only one who ever came into his hall and didn't want anything.
    choice
      "How are you coping?"
        fal_rosalind: Badly. I have a quarter of an hour to myself each day, between the grain reports and the letters from the north. That's when I cry.
      "The city thinks the vault will fix everything."
        fal_rosalind: I know. I let them hang the flags. If they're hanging flags, they aren't panicking and buying up all the flour.
      "What happens after?"
        fal_rosalind: Then I'll be Queen of a country that is being erased from the north, a mile every month. I want the five Plumes behind a locked door before that starts. So please, go and lock them up for me.
    fal_rosalind: Hesper is waiting below the Athenaeum. Thank you, {wren}.
  elif q.mq07 == 40
    run fal_rosalind_scene
  elif q.mq07 < 70
    fal_rosalind: I can carry a lamp and I can count heads. Don't ask me to wait at the back. Which way?
  elif q.mq07 < 100
    run fal_farewell
  else
    fal_rosalind: Go. The well won't stay open for ever.
