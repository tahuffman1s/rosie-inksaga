# The first time for everything: fire, a locked box, a fishing rod, a pot, a hammer, a
# notice board, a thief at work. Somebody is busy with it and wants a hand, or gets caught.
# Each scene sets a `taught_*` flag; each has a second one later, with somebody else, for
# who walked past the first (src/game/intro.rs sees to those who missed both).

# ================================================================ Hollowmere: fire

[script intro_kindle]
script:
  hlm_osric: Right. Before you go near a lamp. I've done the fire and you've done the wicks, ever since that business with the ladder. Today you do both.
  scene put tile.home.lamp_brass 24,7
  scene face hlm_osric 24,7
  scene face hero 24,7
  * He puts his lantern down under the oak and opens the shutter. Then he draws in the lamp-smoke with one finger. Up, and down, like a roof.
  * The lines hang there and flicker. When one end comes up bright, the other goes out.
  choice
    "What happened to your eyebrow?"
      hlm_osric: Kindle. I was talking to Marta at the time.
    "Is that all? Two lines?"
      hlm_osric: That's what I said. I was fourteen. Look at my eyebrow. No, the other one. That one's charcoal.
    "What if I get it wrong?"
      hlm_osric: It goes off in your face. Why do you think I'm standing over here?
  hlm_osric: It won't wait all morning, and it doesn't like being stabbed. Start at the ring. Up. And down.
  trace kindle
  if traced >= 85
    fx flash
    * The wick lights without a sound.
    hlm_osric: ...It took me a month to do it like that. Don't tell the Reeve. He thinks I'm good at this.
  elif traced >= 55
    fx flash
    * The wick lights. The flame leans to one side, the way your lines did.
    hlm_osric: It's crooked. It's also on fire. That'll do for Hollowmere.
  elif won
    * The wick smokes for a while. Then a small blue flame comes up.
    hlm_osric: It's alight. Don't breathe on it.
  else
    fx flash
    * There is a bang. The fire jumps off the wick, and you smell burnt hair.
    hlm_osric: Let me see. Two eyebrows. Well, one and a half. I've got charcoal at home.
    choice
      "Again."
        hlm_osric: Good. Slower.
        scene walk hlm_osric 24,4
        trace kindle
        if won
          fx flash
          * The wick lights. Osric looks round the tree.
          scene walk hlm_osric 23,8
        else
          fx flash
          * There is another bang. Osric looks round the tree. His hat has a hole in it.
          scene walk hlm_osric 23,8
          * He turns it round so that the hole is at the back.
          hlm_osric: It gets better. It did for me. Around forty.
      "You do it."
        * He does it without looking, while he puts your hair out with his other hand.
  scene take 24,7

[script intro_lamp]
script:
  trace kindle
  run lamp_catches
  fx flash
  if hlm_lamps == 0
    if traced >= 75
      * The lamp lights at once. A hen runs away from it.
    elif won
      * The flame is thin and yellow. You turn up the wick, and it gets better.
    else
      * The spark goes up your sleeve. You slap it out and do it again, slower. This time it goes where it should.
  elif hlm_lamps == 1
    if traced >= 75
      * It catches before your finger is off the last line.
    elif won
      * It spits twice, and then it burns.
    else
      * It goes off like a chestnut in the fire. You look round. Only the hen saw. You try again, and it lights.
  else
    if traced >= 75
      * It lights. You don't even blink.
    elif won
      * It lights at the second lick.
    else
      * You singe your thumb. You suck it, and draw with the other hand, and the lamp lights.

# Any other lamp, later on.
[script kindle_lamp]
script:
  trace kindle
  run lamp_catches
  fx flash
  if traced >= 75
    * The wick takes it at once.
  elif won
    * It smokes, and then it burns.
  else
    * It bangs, and there is soot on your nose. The second one lights.

# Which lamp it is (`lamp_at`, set by who runs these two): it burns while one reads of it.
[script lamp_catches]
script:
  if lamp_at == 1
    set hlm_lamp1
  elif lamp_at == 2
    set hlm_lamp2
  elif lamp_at == 3
    set hlm_lamp3
  elif lamp_at == 4
    set hlm_again1
  elif lamp_at == 5
    set hlm_again2
  elif lamp_at == 6
    set hlm_again3
  elif lamp_at == 11
    set hcl_dark1
  elif lamp_at == 12
    set hcl_dark2
  elif lamp_at == 13
    set hcl_dark3
  elif lamp_at == 14
    set hcl_dark4
  set lamp_at 0

# ================================================================ Hollowmere: the box

[item intro_envelope]
name = Envelope for Marta
kind = key
price = 0
desc = It says MARTA, MIDSUMMER in Osric's writing. It is full of small coins and very heavy.

[script intro_box]
script:
  if !osric_taken
    * Osric's box. It is locked. When you ask him what is in it, he says "bills".
  elif intro_box_open
    * Osric's box. You left his list where it was.
  elif !taught_locks
    * Osric's box, with the bills in it. It is locked. He never said where the key was.
    * In the drawer above it there is a bundle of thin wire. One piece is bent at the end and worn shiny. There are scratches all round the keyhole.
    choice
      "Try the wire."
        give lockpick 4
        set taught_locks
        run intro_box_try
      "Leave it shut."
        * You put the wire back in the drawer.
  else
    * Osric's box is still locked.
    choice
      "Try the wire."
        run intro_box_try
      "Leave it shut."

[script intro_box_try]
script:
  if not has lockpick
    * There is more of the wire at the back of the drawer.
    give lockpick 2
  pick 1
  if won
    set intro_box_open
    * The lid comes up. There is one sheet of paper on top, in Osric's writing.
    "The paper": THINGS TO DO. Pay Marta. Mend the ladder. Tell {wren} about the cupboard. Pay Marta. Find the key to this box.
    * "Mend the ladder" is crossed out. Nothing else is.
    * Under the paper there is a fat envelope.
    give intro_envelope
  else
    * The box is still shut.

[script intro_marta_envelope]
script:
  * You put the envelope on the counter. Marta looks at her own name on it.
  hlm_marta: Whose writing is that?
  choice
    "The man who owed you for the oil."
      hlm_marta: Then he should have come in himself. I'd have given him a cup of tea.
    "His name was Osric Vane."
      hlm_marta: Osric. ...No. Say it again? No.
    "Just count it."
      hlm_marta: I will count it. I always count it.
  take intro_envelope
  * She counts it into piles, and then she counts it again.
  hlm_marta: Nineteen years of oil, and it's one can short.
  * The last can was the one you fetched for him, the morning the well went white.
  * Marta takes down the slate with the white patch on it. She writes PAID next to the patch, under it, and then across it. The chalk won't stay on the white.
  hlm_marta: Take a honey cake. Take two. I have to see to the cat.
  give honey_cake 2

# A second lock, for who left the first alone: at the pawnbroker's.
[script intro_silas_box]
script:
  * Silas Quill has a small iron cash-box on the counter. He is shaking it next to his ear.
  brf_silas: Pawned on Monday. "Family silver, very old." He forgot to mention the key. Would you say that was spoons?
  choice
    "It sounds like gravel."
      brf_silas: That's what I'm afraid of. I gave him six gold for it.
    "Can't you open it?"
      brf_silas: With these? I dropped my own teeth this morning.
    "I'm in a hurry."
      brf_silas: So was he.
      end
  * He puts a bundle of bent wire next to the box.
  brf_silas: You've got a lamplighter's fingers. Be gentle, that stuff snaps if you look at it.
  give lockpick 4
  set taught_locks
  pick 1
  if won
    * The lid comes up. The box is full of gravel. There is a potato on top.
    brf_silas: Well, he left me the potato. Keep the wire. I don't want to know what else is in this shop.
  else
    brf_silas: Leave it, leave it. I'll take a hammer to it. Keep the wire. I only cut myself on it.

# ================================================================ Brindleford: fishing

[item intro_rod]
name = Wybert's Brother's Rod
kind = key
price = 0
desc = A fishing rod. It pulls to the left.

[script intro_fish]
script:
  * An old man sits on the bank with a fishing rod. His knees are pressed together. He keeps looking at the big willow.
  brf_angler: You. Can you stand still?
  choice
    "How long for?"
      brf_angler: I'm seventy-four. That's not up to me.
    "Why?"
      brf_angler: I've had four cups of tea.
    "I suppose so."
      brf_angler: Good. Good, good, good.
  * He pushes the rod into your hands.
  scene walk brf_angler 22,9
  scene hide brf_angler
  scene hero 22,13
  scene face hero 23,13
  * The float goes under. The line runs out across the river.
  choice
    "Pull!"
      * The line hums, and one strand of it breaks.
      "The willow": DON'T PULL! LET HIM RUN!
    "Let it run."
      * You let it run. After a while it goes slower.
    "Hold tight."
      * The rod bends until the tip is in the water.
      "The willow": LET HIM RUN! HE'LL TIRE!
  * The line stops. The float comes up and sits still.
  "The willow": IS HE RESTING? THEN PULL, FOR PITY'S SAKE!
  scene put icon.fish 23,14 0.7
  * You pull. A brown fish as long as your arm comes up on to the grass. It looks furious.
  scene stand brf_angler 22,9
  scene walk brf_angler 22,12
  * Old Wybert does up his belt. He looks at the fish, and then he looks at you.
  brf_angler: That's Gerald. I've been after Gerald for eleven years.
  choice
    "He's yours. You had him first."
      brf_angler: I had him first. Yes. That's how I'll tell it.
    "He'd feed four people."
      brf_angler: And then what would I do on Tuesdays?
  scene take 23,14
  * He puts Gerald back in the river, and you both watch the place for a while.
  brf_angler: Take my brother's rod. I only use it to hold the door. It pulls to the left, and so did he.
  give intro_rod
  set taught_fishing
  xp 10

# ================================================================ Brindleford: the pot

[script intro_cook]
script:
  * Bess Tanner has a ladle in one hand and a wet cloth tied round the other. Three pots are boiling, and one of them is boiling over.
  brf_cook: You. Clean hands? Never mind. Stir that one or it'll catch.
  choice
    "What is it?"
      brf_cook: Turnip. Don't tell the table by the window. They think it's parsnip.
    "What happened to your hand?"
      brf_cook: The one at the back spits.
    "I can't stay."
      brf_cook: No. Nobody can.
      end
  * You stir. She reaches past you, takes a pinch out of a jar, smells it, and puts it back.
  brf_cook: Now taste it. With the SPOON. What does it want?
  choice
    "Salt."
      brf_cook: Everybody says salt. ...It does want salt.
    "Another half hour."
      brf_cook: It can't have half an hour. I've got nine drovers out there with knives in their hands.
    "I burn porridge."
      brf_cook: So does Hobb, and he owns an inn.
  brf_cook: There's a clean pot. You do the next one. Have it off the fire when it smells right, and don't stand there talking to me.
  set taught_cooking
  give milk 1
  give flour 1
  give salt 1
  craft cooking
  if won
    brf_cook: Nobody will die of it.
  else
    brf_cook: Well, that's one less plate to wash.
  brf_cook: Come round the back whenever you like. Most cooks will let you, if you wash up.

# The same trouble in Highcalder.
[script intro_cook_potboy]
script:
  * There is smoke behind the counter. Wilkin is standing on a stool and looking down into a pot.
  hcl_potboy: Is it meant to be black? Dame Orla went for eggs. She said not to touch it, and I DIDN'T. I didn't touch it for an hour!
  choice
    "Take it off the fire!"
      * He takes it off the fire. He looks for somewhere to put it. He puts it on the stool, and the stool starts to smoke.
    "Tell her the truth."
      hcl_potboy: I told her the truth last week. I'm still scrubbing the stairs.
    "It's not my pot."
      hcl_potboy: No. It's not mine either, that's the trouble.
      end
  * You scrape the pot out of the back door. A dog comes to look at it and goes away again.
  hcl_potboy: You do it! I'll cut things up, and you say when it's done. How do you know when it's done?
  set taught_cooking
  give milk 1
  give flour 1
  give salt 1
  craft cooking
  if won
    hcl_potboy: It looks like stew! I'll say I made it. ...If she's cross, I'll say you did.
  else
    hcl_potboy: I'll tell her it was like that when I got here. ...It WAS like that.

# ================================================================ Brindleford: the forge

[npc intro_col]
name = Col
sprite = char.child_m
face = face.folk.child_m.0
script:
  * A boy with burnt thumbs and a leather apron is sitting next to the piper. He has a tin whistle in his hand.
  if intro_saw_col
    intro_col: I'm still buying nails.
  else
    intro_col: Shh! This is the good verse. ...I'm not here. I'm out buying nails.
  set intro_saw_col

[script intro_smith]
script:
  * Aldith Brand has a red-hot bar in her tongs. She is looking at the door. Nobody is at the bellows.
  brf_smith: Have you seen a boy? So high, burnt thumbs. He went for nails at breakfast.
  choice
    "He's at the Speckled Hen, by the piper." if intro_saw_col
      brf_smith: The PIPER. I'll give him piper.
      set intro_told_col
    "No. Can I help?"
      brf_smith: Can you hit things?
    "I only want to buy something."
      brf_smith: Then buy it, and let me swear in peace.
      end
  brf_smith: This is going cold. Take the hammer, I'll hold. Not there. THERE, where it's yellow. When it goes red you're only making a noise.
  * You hit it. Sparks go down your boot.
  brf_smith: Everybody does that once. Here, there's some good metal left in this. Do a piece from the start.
  set taught_smithing
  give iron_ingot 2
  craft smithing
  brf_smith: Hm. Col's been here for two years, and he still shuts his eyes when he hits it.
  brf_smith: If you're passing and the fire's lit, use it. Bring your own iron. I'm not a charity.

# At Hale and Daughters, with one daughter too few.
[script intro_smith_joan]
script:
  * Joan Hale is trying to hold a hot blade and hit it at the same time. She has one foot up on the anvil.
  hcl_armour_girl: Don't laugh. My sister's being measured for her wedding dress. She's been gone since NINE. How much of her is there to measure?
  choice
    "Give me the hammer."
      hcl_armour_girl: Do you know how? You hit the yellow part. That's all I was ever told.
    "Give me the tongs."
      hcl_armour_girl: No. I drop things. That's why I do the hitting. ...Fine, we'll swap. You hit.
    "I'll come back later."
      hcl_armour_girl: She'll still be gone.
      end
  * You take turns, and nobody loses a finger.
  hcl_armour_girl: You do one. I'll pump. If Mother asks, you're a cousin.
  set taught_smithing
  give iron_ingot 2
  craft smithing
  if won
    hcl_armour_girl: That's not bad, for a cousin.
  else
    hcl_armour_girl: Well. If Mother asks, nobody was here.

# ================================================================ Brindleford: the board

[script intro_board]
script:
  * Wenna is jumping up and down with a piece of paper in one hand and a hammer in the other.
  brf_piper: Can you reach the top of the board? There's no room at the bottom. It's all rats.
  * She gives you the paper. It says: LOST. ONE HEN. ANSERS TO MABEL. BIG REWORD.
  choice
    "It's spelled 'reward'."
      brf_piper: That's what I put.
    "What's the big reward?"
      brf_piper: A ribbon. Any colour except white.
    "Isn't the sergeant called Mabel?"
      brf_piper: Yes. That's why nobody will shout for her.
  scene hero 3,7
  scene face hero 3,6
  * You nail it up at the top.
  scene come brf_fairgoer 4,7
  * A man with a shovel reaches past you, takes down the notice next to it, and puts it in his hat.
  scene leave brf_fairgoer
  brf_piper: That was the drains. That's two gold, the drains! I'd do it, but Mam says not in these shoes.
  * She reads the rest out loud with her finger on the paper. Rats. Rats. A wolf. Rats, but the writing is nicer.
  set taught_board
  board read

[script intro_board_eggs]
script:
  * Goodwife Tansy has a basket on each arm, six eggs in her apron and a piece of paper in her teeth. She is trying to get to the notice board.
  hcl_goodwife: Hol' 'ese.
  * You hold the eggs. She pins the paper up. It says: WANTED, SOMEBODY HONEST TO CARRY EGGS.
  choice
    "What happened to the last one?"
      hcl_goodwife: Oh, he was honest. He fell down the steps of King's Hill.
    "How much does it pay?"
      hcl_goodwife: Not enough. Look at that one, though. Eleven gold for a wolf! I'm in the wrong business.
  * She runs her finger down the other notices.
  scene come hcl_potboy 37,7
  * A boy ducks under her arm and pulls one off.
  scene leave hcl_potboy
  hcl_goodwife: That was the wolf. You have to be quick. Give me my eggs. ...There were six.
  * There are six. She counts them twice.
  set taught_board
  board read

# ================================================================ Brindleford: a hand of Blot

[script intro_blot]
script:
  brf_hobb: Wat's over there. He's just taking Jem's egg money.
  run intro_blot_hand

[script intro_blot_hand]
script:
  scene face brf_drinker 6,8
  scene face brf_wat 4,8
  * Wat the Drover and Jem Ruddock have three cards each, and a heap of pennies between them. Jem puts two of his back and takes two new ones.
  * Wat pushes five more pennies in. Jem looks at his cards for a long time. Then he pushes in five of his own.
  brf_drinker: Ha! Three anchors! That's a fleet!
  brf_wat: Two lamps, and the Drowned King. He goes with anybody, the King. So that's three lamps, and lamps beat anchors.
  brf_drinker: But you scratched your neck! You only do that when you've got nothing!
  brf_wat: I've got fleas, Jem.
  * Jem goes back to his beer. Wat pushes the empty stool out with his foot and looks at you.
  set intro_blot_seen
  choice
    "Sit down."
      cards drover
    "Keep your money in your pocket."

# ================================================================ Brindleford: the law

[script intro_law]
script:
  scene stand brf_horse 11,10
  scene stand brf_sergeant 12,10
  scene stand brf_coper 10,10
  scene stand brf_carter 11,11
  scene stand brf_fairgoer 9,11
  scene stand brf_tout 13,11
  scene face brf_sergeant 10,10
  scene face brf_coper 12,10
  scene face brf_carter 11,10
  scene face brf_fairgoer 9,10
  scene face brf_tout 13,10
  scene look 11,10
  * There is a crowd on the square. Sergeant Oxley has a wet rag in her hand. The rag is grey. So was Sly Jocelyn's best horse, this morning. Now its nose is brown.
  brf_sergeant: This is Ned Carter's horse, Jocelyn.
  brf_coper: Is it? I thought I knew the face.
  brf_sergeant: Ned gets his horse back, and you owe thirty gold for stealing it. Have you got thirty gold?
  brf_coper: Would I be painting horses if I had thirty gold?
  brf_sergeant: Then it's two nights in the cells. Or you can run for it. Then it's sixty, and I'll be hot and out of breath when I catch you.
  * Sly Jocelyn looks at the road, and the bridge, and the sergeant's stick. Then he sits down and takes off his left boot. There is thirty gold in it.
  if party corwin
    corwin: It's always the left boot.
  scene walk brf_sergeant 16,12
  scene home brf_sergeant
  set intro_law_seen

# ================================================================ Highcalder: a purse, and quiet feet

[script intro_purse]
script:
  scene stand hcl_goodwife 23,12
  scene stand hcl_fur 24,12
  scene stand hcl_urchin 25,12
  scene stand hcl_watchman 22,14
  scene face hcl_goodwife 24,12
  scene face hcl_fur 23,12
  scene face hcl_urchin 24,12
  scene face hcl_watchman 21,14
  scene look 24,12
  * The Lanternmarket is packed. A gentleman with a fur collar is telling an egg-seller what is wrong with her eggs. A small girl stands right behind him.
  scene walk hcl_fur 24,13
  scene walk hcl_urchin 25,13
  scene face hcl_fur 23,13
  scene face hcl_urchin 24,13
  * When he moves his feet, she moves hers. Then he waves his arm, and her hand goes into his coat.
  * It comes out with a purse. He is still talking about eggs.
  if party saffi
    saffi: Did you SEE that? She just... she's looking at us. Why is she looking at us?
  scene face hcl_urchin 25,14
  * The girl puts a finger to her lips.
  scene walk hcl_watchman 23,14
  scene walk hcl_urchin 27,12
  scene face hcl_urchin 28,12
  * She is suddenly very interested in a cabbage.
  hcl_watchman: Something the matter?
  choice
    "No."
      hcl_watchman: Good. My feet hurt.
    "That man's purse is gone."
      hcl_watchman: Is it? Did you see who took it?
      scene hide hcl_urchin
      * You look round. There is only the cabbage.
      hcl_watchman: I'll put down "persons", then. If I'd had my hand on them, it'd be a fine or a cell. I never have my hand on them.
  scene home
  set intro_purse_seen

[script intro_sneak]
script:
  hcl_urchin: You SAW me. Nobody sees me! What did I do wrong?
  choice
    "Nothing. I wasn't looking at the eggs."
      hcl_urchin: Everybody looks at the eggs! That's why I do it there!
    "They'll catch you one day."
      hcl_urchin: They did. I had to sweep out the watch-house for a week. They've got a cat.
    "Give it back."
      hcl_urchin: I always do! I drop it round the corner, and he thinks he's an idiot. ...I keep a bit.
  scene stand hcl_watchman 22,14
  scene face hcl_watchman 21,14
  if party corwin
    scene stand brf_corwin 20,12
    scene face brf_corwin 20,11
  hcl_urchin: I'm doing Dodd now. Just following, for fun. I got as far as the bridge once. He HUMS. You go last.
  scene walk hcl_urchin 24,14
  scene hero 26,14
  * She goes on the sides of her feet. When he stops, she stops. You do the same.
  scene walk hcl_watchman 19,14
  scene walk hcl_urchin 21,14
  scene hero 23,14
  scene face hcl_watchman 19,13
  * You step on a cabbage leaf. Dodd lifts his head. Nim stands still, so you stand still too. He scratches his ear.
  scene walk hcl_watchman 17,14
  hcl_urchin: You walk like a wardrobe! But he didn't turn round. Stay out of the front of them, that's the bit with the eyes.
  if party corwin
    * Ser Corwin has been standing by the fish stall with his back to you the whole time.
  scene home hcl_watchman
  set taught_sneak

# Nib can do it too.
[script intro_sneak_nib]
script:
  * Nib is looking at {wren}'s boots.
  "Nib": Nib heard those boots from the harbour wall. Clop. Clop. Here comes the lamp-person, hide the silver.
  scene stand intro_crabber near
  * He slips in behind a man with a crab-pot and walks ten steps in the man's shadow. The man does not turn round. Nib comes back with a crab.
  "Nib": Now the lamp-person.
  * You walk ten steps behind the man with the crab-pot. You roll your feet, and you stop when he stops. He does not turn round.
  "Nib": Better! Clop, but a small clop. Nib will give the crab back now.
  scene leave intro_crabber
  * Nib does not give the crab back.
  set taught_sneak

# ================================================================ Highcalder: a bread knife

[script intro_enchant]
script:
  scene put icon.bucket 13,11 0.7
  * Clemence is kneeling on the path with a bread knife, a candle and a bucket of water. The knife has a crack down the middle. There are four more like it in the bucket.
  hcl_student_b: Don't talk to me. If I don't hand in a knife that glows by noon, I fail. The kitchen's run out of knives. They're tearing the bread.
  choice
    "Where does it go wrong?"
      hcl_student_b: The last bend. I get there, and I think, "This is the last bend!" And then it cracks.
    "I light lamps. I've got steady hands."
      hcl_student_b: Have you? Hold one out. ...Oh, I hate you. Sit down.
    "Good luck."
      hcl_student_b: I SAID don't talk to me.
      end
  * She picks a coal out of her bag with two fingers. It is red, and there is no fire anywhere near.
  hcl_student_b: The coal wants to go into the metal. You draw it in. It's the same as casting, only it's in your lap, and it's sharp.
  set taught_enchanting
  give ember_coal 2
  give ink_vial 2
  craft enchanting
  if won and party saffi
    saffi: You held your breath. Everybody does. It doesn't help.
  if won
    hcl_student_b: Right. I think I saw how you did the end.
  else
    hcl_student_b: No? Mine go like that, too.
  hcl_student_b: Keep the coals. They've burned two holes in my bag.

[script intro_enchant_halla]
script:
  * Runewright Halla is cutting a rune into the head of a hammer. Her nose is almost touching it, and her eyes are watering.
  hcl_ath_dvarrin: You. Young eyes. Come here. I do this one every year for my brother's name-day, and this year there are two of it.
  choice
    "Where do I cut?"
      hcl_ath_dvarrin: On the line. There are two lines. Take the one on the left.
    "What if I spoil it?"
      hcl_ath_dvarrin: He never looks at them. He says thank you and hits things.
    "I have to go."
      hcl_ath_dvarrin: Then go. Mind the table. Tables.
      end
  * She puts half a rune-stone on the hammer and holds it there with her thumb.
  hcl_ath_dvarrin: That has to end up inside. Don't press. If it goes in crooked, it comes out again, and I like this thumb.
  set taught_enchanting
  give rune_chip 2
  give ink_vial 2
  craft enchanting
  if won
    hcl_ath_dvarrin: Hm. It's straighter than mine. Repeat that, and I'll take you to court.
  else
    hcl_ath_dvarrin: Leave it. He never looks at them anyway.

# ================================================================ said in passing

# They stop when somebody comes near.
[bark intro_hush_hlm]
who = hlm_ames hlm_reeve hlm_fenner_field hlm_miller
with = grown child
where = hlm
how = near
when = q.mq00 >= 70 and q.mq01 < 100
script:
  ...shouting at an empty field, they say, poor thing... / Shh! Behind you!
  ...always was a bit odd. It's the lamp oil... / Morning, {wren}! Lovely morning!

[bark intro_hush_brf]
who = brf_cheesewife brf_washer brf_carter brf_pedlar brf_maid brf_drinker
with = folk
where = brf
how = near
when = q.mq01 < 100
script:
  ...and she's not his sister at all... / Shh! There's somebody there.
  ...forty gold, in his BOOT... / Not so loud! They can hear you.
  ...so I told him where to put his... / Hello! Can we help you?

[bark intro_hush_hcl]
who = hcl_goodwife hcl_crier hcl_stall_fish hcl_beggar hcl_lookout
with = folk child rogue
where = hcl_city
how = near
when = !aldric_dead
script:
  ...they never found the other half of it... / Shh. We've got company.
  ...and that's when the Chancellor's man came round... / Fish! Lovely fish! Buy a fish, stranger?

[bark intro_still]
who = brf_angler
where = brf
how = near
script:
  Stand here a while and they forget you. I hear more from this bank than the priest does.
