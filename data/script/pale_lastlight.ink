# Lastlight: the last town. Quire 9 begins here.

[script lst_arrive]
script:
  if crown_taken and !lst_arrived
    set lst_arrived
    set allies 1
    if jars_smashed
      add allies 1
      set pal_ally_sylvar
    if moot_swayed
      add allies 1
      set pal_ally_dvarrin
    if library_saved
      add allies 1
      set pal_ally_qasreth
    if isl_vance_fair
      add allies 1
      set pal_ally_flag
    set chapter 9
    title "Chapter Nine" "Lastlight"
    * Snow, and then a town in it: forty roofs, a palisade, and one great lamp burning in daylight as if somebody had made a point of it.
    * North of the last roof there is no north. The sky and the ground are the same white, and the join does not show.
    if party mari
      mari: So that is what it looks like from above. From beneath it is only a sound. Like a page being turned by someone who is not reading.
      * She holds her hand up against the white. You can see the white through it. Not much. More than yesterday.
      mari: Do not look at me so. I knew the price of the Recto. I should like to see one more ordinary thing before I pay it. A dog, perhaps. Or weather.
    if party corwin
      corwin: Banners. Count the banners, lamplighter. That is how you know what you have before anyone lies to you about it.
    if party saffi
      saffi: Three things. One: that lamp is lit at noon, which is either waste or a ward. Two: it is a ward. Three: I did not think anyone north of Highcalder could still draw one that size.
    if party nib
      nib: Nib has stolen from many towns. Nib has never seen one that looked like it had already been stolen.
    * A gate-captain with frost in her eyebrows looks you over, counts you, and writes the number down.
    quest mq09 10
  elif !crown_taken and !lst_early
    set lst_early
    * Snow, and a town in it: forty roofs and one great lamp burning in daylight. North of the last roof the world is the colour of nothing.
    * Nobody here has time for a stranger yet. Whatever Lastlight is waiting for, it has not come.

# ----------------------------------------------------------------- the gate

[npc lst_capt]
name = Captain Maud Brask
sprite = char.guard
face = face.folk.guard.7
script:
  if q.asm_ahead == 10
    run asm_ahead_brask
    end
  if q.lst_mask == 20
    run lst_mask_brask
    end
  if !crown_taken
    lst_capt: Lastlight. You may come in. You may not go north. Nobody may go north; it's less a rule than an observation.
    lst_capt: If you've come to help, come back when there's something to help with. If you've come to look at the white, it's free. Don't touch it.
  elif q.mq09 < 20
    lst_capt: You're the lamplighter. Don't look surprised. The Queen described you, and then a monk described you, and neither description was any use, and here you are anyway.
    lst_capt: The Long Hearth. North street, biggest roof, smoke coming out of it. She's been waiting, and she is not good at it.
  elif q.mq09 < 90
    lst_capt: East gate's open to you. The White Road starts where the palisade stops. Keep the lamp-post line on your left hand going out and your right coming home.
    lst_capt: If you can't see a lamp-post, stand still and shout. If you can't remember what a lamp-post is, sit down, and we'll come and get what's left.
    if party corwin
      corwin: You were at Greywatch. Second company. You had more hair.
      lst_capt: You had a command, Ser. We've both been economising.
  elif q.mq09 < 100
    lst_capt: It's dead, then. The big one. I felt it go: every dog in town stopped barking at the north at once. First quiet night in nine years.
    lst_capt: Your people are at the fire, west along the fence. Go on. I'll keep the gate. It's what I'm for.
  else
    lst_capt: I've a hundred and eleven on the wall and the mountain's a morning's march. When you go up, we go up behind you as far as the first shoulder and hold it.
    lst_capt: I won't make a speech. I counted you in, {wren}. I intend to count you out again.

[npc lst_sledge]
name = Orrin Six-Dogs
sprite = char.farmer
face = face.folk.farmer.2
script:
  lst_sledge: Sledge. Six dogs. Used to be seven. Don't ask which one's missing, they don't know either and it upsets them.
  if !pal_road_walked
    lst_sledge: I run to the monastery once the road's been walked by whoever's riding. Monks' rule, not mine. "Nobody is carried past what they haven't looked at." Walk it once and I'll spare you the second time.
  else
    choice
      "To the Ashen Monastery."
        lst_sledge: Hold the rail. Keep your eyes on the dogs. The dogs know what's there.
        time 120
        warp asm_monastery A
      "To the first camp on Colophon." if col_camp1_reached
        lst_sledge: I go as far as the shoulder. After that it's steps, and the steps are somebody's opinion.
        time 180
        warp col_camp1 A
      "To the second camp." if col_camp2_reached
        lst_sledge: The dogs won't like it. Nor will I. Get on.
        time 240
        warp col_camp2 A
      "Not now."
        lst_sledge: Suit yourself. They want feeding either way.

# ------------------------------------------------------------- the street

[npc lst_bede]
name = Brother Bede
sprite = char.monk
face = face.folk.monk.1
script:
  if q.mq09 < 20
    lst_bede: The Order came north with the first blank, friend. Nine years. We are the ally nobody has to count, because nobody remembers inviting us.
    lst_bede: We keep the lamp-posts on the White Road. One lamp, one name read under it each night. It holds. Mostly.
  elif q.mq09 < 60
    lst_bede: You will want to know what the Road is like. It is like a sentence with the nouns taken out. You keep walking and you keep nearly knowing where.
    lst_bede: Carry a light. Say the names of the people with you, aloud, once a league. I am not being devout. It is navigation.
  elif !knows_origin
    lst_bede: The Abbot has been at the mother house since the thaw that did not come. He said: when the blank sheet arrives, send it up warm.
  else
    lst_bede: You have read it, then. One can tell. People come back from the true list walking as if they had been given something heavy and were pleased with the weight.

[npc lst_ithiel]
name = Warden Ithiel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  if q.mq09 < 90
    lst_ithiel: Two hundred bows of the Thornwald, lamplighter, and every one of us remembers why we are angry. You did that. You gave us back the sore places.
    lst_ithiel: I had forgotten my sister's death. Sixty years of peace, and I had not earned a day of it. Now I wake at night with it. I would not trade.
    lst_ithiel: We have staked the first leagues of the White Road. The white stalkers that kept the ditch there are feathered and still. Walk it without looking over your shoulder.
    if party elowen
      elowen: Ithiel. You are wearing your sleeves rolled.
      lst_ithiel: We all are, Ashbough. Let the white see what it would have to read through.
  else
    lst_ithiel: We will hold the tree-line of the mountain, where there are trees. Where there are none we will hold the idea of one. It has worked before.

[npc lst_warden2]
name = Warden Corin Farleaf
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  lst_warden2: Three hundred and forty years I have walked under a roof of leaves. There is no roof here. The sky simply continues.
  lst_warden2: I am told humans are born under this and think nothing of it. I begin to understand why you are all in such a hurry.

[npc lst_thurn]
name = Thurn Emberjaw
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if q.mq09 < 90
    lst_thurn: Three hundred hammers and a siege-train, and the Moot's vote carved on a slab so nobody can say later we weren't asked.
    lst_thurn: There's a glacier north-east. The monks call it a sentence. I call it ice with pretensions. My sappers have cut its door, so that's one thing you'll not have to fight your way through.
    if party brakka
      brakka: You CUT it? With what charge? Tell me you braced the lintel, Thurn.
      lst_thurn: Braced, pinned and signed, Ironvow. Go and look. Bring a level. I know you will.
  else
    lst_thurn: Snow's poor footing for a shield-wall. So we've brought the footing. Forty sledges of gravel. Stone stays, even when you have to carry it there yourself.

[npc lst_hammer2]
name = Sapper Hild
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  lst_hammer2: Do you know what I miss? An echo. You shout in a proper hall and the mountain tells you you're there. Shout out here and it just takes it.
  if knows_origin
    lst_hammer2: They say you've no True Name. No tag in the Margin. Can't fathom it. Still: no tag, no debt. You're the only solvent person I've ever met.

[npc lst_layla]
name = Scribe-Sergeant Layla
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.5
script:
  if q.mq09 < 90
    lst_layla: The Calligarch sends four hundred pens and the swords that guard them. We are writing the town, lamplighter. Every roof, every name, every morning, in triplicate.
    lst_layla: A thing with three fair copies is harder to strike than a thing with none. It is not magic. It is filing. The enemy has always underestimated filing.
    lst_layla: The Bleach is somewhere east, they say. Good. We have his hand from the Library. We have written against it. When he calls his helpers they will find their own names are counter-signed.
    if party saffi
      saffi: You're using the long-form attestation. With the double witness. That's slow.
      lst_layla: It is correct, Highness.
      saffi: Don't. ... It is correct. Carry on.
  else
    lst_layla: Four hundred scribes will write your company's names from the moment you set foot on the mountain until the moment you come down. I have asked for the good ink.

[npc lst_copyist]
name = Copyist Yusuf
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.0
script:
  lst_copyist: Cold. I had read about cold. The accounts did not convey that it is personal.
  lst_copyist: My ink freezes in the well. I keep the bottle inside my shirt, and now I am writing the defence of the world in something at the temperature of my armpit. Put that in your saga.

[npc lst_jory]
name = Jory Half-a-Crown
sprite = char.pirate
face = face.folk.pirate.1
script:
  if q.mq09 < 90
    lst_jory: Don't mind the smell, it's the harpoons. Whale-irons. The Admiral reckoned anything that big and that white, you don't duel. You fish.
    lst_jory: There's a brood of the little ones keeps company with the big one, up at the ice. We'll be on the ridge when you go in. Anything that breaks cover gets a line through it.
    if party nib
      nib: Jory! Jory owes Nib four crowns and a hat.
      lst_jory: Jory owes everyone four crowns and a hat, frog. Get in the queue. It's a long queue. It's the only reason I'm still alive: too many people need me solvent.
  else
    lst_jory: Never thought I'd march uphill for a cause. Feels like being sober. Don't like it. Doing it anyway.

[npc lst_bosun]
name = Bosun Aggie Tarr
sprite = char.sailor
face = face.folk.sailor.6
script:
  lst_bosun: We dragged two longboats up here on runners. Don't ask why. The Admiral said "you never know", and with her you never do.
  lst_bosun: I've sailed off the edge of charts before. This is the first time the edge came to meet me.

[npc lst_refugee]
name = Marguerite of Farrowdean
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  lst_refugee: I'm from Farrowdean. No, you won't have heard of it. Nobody has. That's rather the trouble.
  lst_refugee: I walked out to buy thread. When I walked back there was a field of white and a road that stopped. I stood there with the thread.
  if lst_letter_read
    * You tell her about the letter: the fair, the green, the hand that wrote "tell them".
    lst_refugee: There was a fair. There WAS. Oh, you kind creature. I've been saying so for six years and people nod at me like I'm weather.
  else
    lst_refugee: Somebody in this town believes me, I think. I don't know who. But somebody leaves thread on my step.

[npc lst_pip]
name = Pip
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  if lst_lamp_bright
    lst_pip: The Lamp's bigger! You can see it from the privy now. I checked.
  else
    lst_pip: I'm not allowed past the well after dark and I'm not allowed past the fence ever. I've been past the fence. It's just more of it.
  lst_pip: That's Biscuit over there. He won't come off that white bit. Mam says there was never a kennel. Biscuit says there was.

[npc lst_dog]
name = Biscuit
sprite = char.dog
face = face.folk.dog.2
script:
  if q.pal_hunt >= 10 and not has lst_collar and !pal_dog_done
    * Biscuit is lying on the edge of the white square with his chin on something. He looks at you for a while, and then he moves his chin.
    * A collar. Old leather, a brass tag rubbed nearly smooth. Too big for Biscuit by half.
    give lst_collar
    * The tag says MERIT. Biscuit puts his chin back down on the snow where it was.
  elif pal_dog_saved
    * Biscuit is not on the white square. He is asleep against the palisade, back to back with a large grey dog that is only mostly there.
  else
    * A small brown dog, lying exactly at the edge of a square of white ground. He is not waiting for you. He is waiting.
    if party mari
      mari: There it is. A dog. ... He is so sure. I have read two thousand years of philosophy and none of it was that sure of anything.

[npc lst_odile]
name = Gran Odile
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  lst_odile: I sweep this step every morning. It's the Coombes' step. Half a step. I sweep the half.
  lst_odile: He'll tell you it was always that size, the house. Don't you argue with him. I did, and he cried, and he didn't know what about. That's the cruellest part. The crying stays and the reason goes.
  if knows_origin
    lst_odile: You've a look on you today like someone who's found their own front door. Good. Wipe your feet.

[npc lst_garrick]
name = Garrick Fenn
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if q.pal_hunt == 0
    lst_garrick: Hunter. I was. Now I mostly keep the picket fed. You going east?
    lst_garrick: There's a pack of white stalkers on the third league of the Road, and one that leads them. Big. Grey round the edges, which the others aren't. The men call it Old Nothing.
    lst_garrick: It comes to the palisade some nights. Just stands. Doesn't hunt. Stands looking at my door, as it happens. I don't care for it.
    choice
      "I'll deal with it."
        lst_garrick: Fifteen hundred from the picket fund if you bring word it's done. Third league. You'll know it. It's the one that looks at you like it's trying to place you.
        quest pal_hunt 10
      "Why your door?"
        lst_garrick: If I knew that I'd sleep. I've never kept a dog. Never wanted one. I've a hook by the door at dog-lead height and I couldn't tell you why I put it there.
        lst_garrick: Fifteen hundred if you end it. Third league.
        quest pal_hunt 10
      "Not my business."
        lst_garrick: No. Nor mine, I keep telling myself.
  elif q.pal_hunt == 10
    lst_garrick: Third league of the White Road. Grey round the edges. If it looks at you oddly, don't take it personally. I do.
  elif q.pal_hunt == 20
    if pal_dog_saved
      * You tell him the name on the tag. You do not get to the end of telling him.
      lst_garrick: Merit.
      lst_garrick: I had a dog. I had a DOG. Nine years I've had a hook by the door and a whistle in my coat and a patch of white where I never built anything.
      lst_garrick: He's at the fence? He came in? ... No. Don't tell me he's faded. I can see a faded dog. I couldn't see no dog at all, and I've been doing that for nine years without knowing it.
      lst_garrick: Here. It's his whistle. He doesn't need calling any more. Somebody ought to have it who goes far.
      give lst_merit_whistle
      xp 4000
      quest pal_hunt 100
    else
      lst_garrick: Done? ... Aye. I can tell. The door feels like a door again.
      lst_garrick: Here's the fifteen hundred. Funny. I thought I'd feel I'd won something. I feel like I've put down something I was carrying, and I'd like to know what it was.
      gold 1500
      xp 3000
      quest pal_hunt 100
  elif pal_dog_saved
    lst_garrick: He sleeps by the fence with the little brown one. Won't come in. I've put the bowl out there. I talk to him. He remembers more of it than I do.
  else
    lst_garrick: Quiet nights, now. I've taken the hook down. I don't know why I'd have a hook.

[npc lst_pell]
name = Ambrose Pell
sprite = char.scholar
face = face.folk.scholar.0
move = wander
script:
  if q.lst_census == 0
    lst_pell: One moment. Forty... one. You are forty-one for the purposes of this morning. Thank you.
    lst_pell: I am the clerk of Lastlight. I count the town at sunrise. I have counted it every sunrise for nine years, and every sunrise the book comes out one more than the heads.
    lst_pell: One. Always one. I have counted the heads three ways. I have counted the book with a ruler. I am a careful man and I am being made a fool of by a single digit.
    choice
      "Maybe someone is missing."
        lst_pell: That is the obvious answer and I have considered it every morning. Missing from where? I cannot go looking for a person I cannot remember. But they say you can.
        run lst_census_begin
      "Have you tried counting yourself?"
        lst_pell: Very droll. Yes. I am in the book once and in the street once. I checked.
        lst_pell: ... They say you remember what the rest of us lose. Is that so? Then you are the first instrument I have had that might be accurate.
        run lst_census_begin
      "I've no head for figures."
        lst_pell: No. Few have. It is a lonely profession.
  elif q.lst_census == 10
    if lst_chair1 and lst_chair2 and lst_chair3
      run lst_census_end
    else
      lst_pell: Empty chairs, lamplighter. A town keeps a place for people after it has lost the people. Somebody goes on laying the spoon.
      lst_pell: There is one in Morrow's Rest that nobody will sit in. One at the Coombes' half a house. One in the Last Lamp, by the hearth wall. Go over them with your hand, the way you do. Tell me who sat.
  elif lst_pell_knows
    lst_pell: Forty years' clerking and I never once thought to rule a column for "present in the count, absent in the street". Petra would have thought of it. Petra thought of the columns. I only filled them.
    lst_pell: The book balances now. It is the saddest sum I have ever got right.
  else
    lst_pell: Two found, and the third chair only a chair. Well. A book that is out by one is a human document. I shall stop minding. I notice I have not stopped counting.

[script lst_census_begin]
script:
  lst_pell: Then here is a commission. There are three chairs in this town that nobody uses and nobody moves. Morrow's Rest. The Coombe house. The Last Lamp.
  lst_pell: Put your hand to them. If a name comes up through the wood, bring it to me, and I will write it where it belongs.
  quest lst_census 10

[script lst_rub_chair1]
script:
  * A plain chair at the foot of the beds. Under your hand the grain shows letters, the way a coin shows through paper.
  "The chair": ABEL MARSH, SEXTON. HE SAT UP WITH THEM SO THEY SHOULD NOT GO ALONE.
  if q.lst_census == 10
    set lst_chair1
    * You say the name over, once, so that it has been said.
  else
    * Nobody in the room looks at the chair. Nobody in the room ever does.

[script lst_rub_chair2]
script:
  * A chair pushed up to the wall where the wall turns white. A second chair's worth of scuffing on the boards beside it.
  "The chair": NELL COOMBE. SHE SAT HERE TO DO THE MENDING BECAUSE THE LIGHT WAS BETTER ON HER SIDE.
  if q.lst_census == 10
    set lst_chair2
  * Her side. The house had a her side.

[script lst_rub_chair3]
script:
  * A tall clerk's stool in the corner of the inn, with a ledge worn into the rung by years of one particular heel.
  "The stool": P. PELL. PETRA. SHE DID THE EAST SIDE OF TOWN AND HE DID THE WEST, AND THEY MET AT THE WELL TO ADD.
  if q.lst_census == 10
    set lst_chair3
    * One more than the heads, every morning. He has been adding her half of the town from memory, without the memory.
  else
    * A clerk's stool. Somebody has kept it dusted.

[script lst_census_end]
script:
  lst_pell: You have the look of a result. Go on. I have the book open.
  * You tell him the sexton's name. He writes it. You tell him Nell Coombe. He writes that, and underlines it, and looks towards the half house for some time.
  lst_pell: Two. And the third chair? The one at the Lamp?
  choice
    "Petra Pell. Clerk. She counted the east side."
      * He does not write anything. He holds the pen quite still, as you would hold a full cup.
      lst_pell: I have a sister.
      lst_pell: I had a sister. No. I have the first one back, at least. I have "I have a sister." That is a column, and there was nothing in it this morning.
      lst_pell: One more than the heads. I've been adding her half. Nine years. I never once got her figures wrong. I'd like you to know that. She would have checked.
      set lst_pell_knows
      give lucky_coin
      gold 800
    "The third was only a chair."
      lst_pell: Only a chair.
      * He looks at you over his spectacles for a moment longer than the answer needs.
      lst_pell: Then the book will stay out by one, and I shall call it a margin of error and be content. Two names is two more than I had. Thank you. I think you have been kind to me in some way I am not equipped to audit.
      give iron_tongue
      gold 800
  xp 3500
  quest lst_census 100

[npc lst_faded_man]
name = A Faded Man
sprite = char.faded
face = face.folk.faded.1
script:
  * A grey man standing just inside the circle of the Lamp, facing it, hands held out a little as if to a stove.
  if q.lst_lamp >= 10
    * Josse. The lamp-keeper's husband. He does not turn round. His lips move with the flame.
  else
    "Faded man": ... trim it at dusk ... trim it at dusk and fill it at ... at ...
    * He loses the end of it, and starts again from the beginning, patiently.

[script lst_rub_halfhouse]
script:
  * The gable wall of the half house. You run your palm along it and the whitewash gives up a faint drawing: the rest of the roof, a second chimney, a window with a pot of something in it.
  "The wall": COOMBE. TWO ROOMS AND A LOFT. BUILT FOR A WEDDING.
  if !lst_rubbed_half
    set lst_rubbed_half
    xp 600
    * The stain begins exactly where the drawing ends. It did not take half a house. It took one person, and everything that only she used.

# ---------------------------------------------------------- the Long Hearth

[npc lst_rosalind]
name = Queen Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  if !crown_taken
    lst_rosalind: I don't know you, and I have no time to. If you have swords, see Captain Brask. If you have news from the south, tell the herald. If you have advice, write it down and burn it.
  elif q.mq09 == 10
    run lst_council
  elif q.mq09 < 40
    lst_rosalind: East gate, the White Road, the monastery. I'd come with you. I am informed by everyone in this room, separately, that I may not.
    lst_rosalind: Bring me back that list, {wren}. I want to know how many of my people I've already lost before I spend the rest.
  elif q.mq09 < 70
    if knows_origin
      lst_rosalind: Vesper says you've read your own page. She wouldn't tell me what was on it. She said it was yours.
      lst_rosalind: It is. I won't ask. But if it's the kind of thing that makes a person want to walk up a mountain alone: don't. That is an order, and I have very few people left I can give them to.
    else
      lst_rosalind: Sallow is finished? Good. I'd like to say something queenly about mercy. He stood in my father's sickroom with those clean hands. I find I've nothing queenly to say.
  elif q.mq09 < 90
    lst_rosalind: The glacier, and the thing in it. Then the mountain's open and we have run out of reasons to wait. I've been afraid of that sentence for a month.
  elif q.mq09 < 100
    lst_rosalind: It's dead. I heard the dogs stop. Go to your fire, {wren}. I've had it laid for a week and forbidden anyone to light it, and I have been called sentimental by a quartermaster.
    lst_rosalind: Tonight you belong to your friends. Tomorrow I am going to ask the world of you, quite literally, and I'd like you to have slept.
  else
    lst_rosalind: I was nineteen when this started. I'm nineteen now. I checked; it felt as if it must have been longer.
    lst_rosalind: Whatever you decide up there, I will not second-guess it. I've seen what happens when the clever and the grieving decide for everyone. But you never once decided for me. You only ever told me what you'd seen.
    lst_rosalind: That is why it fits you and nobody else. Go on up. Caldermark holds the shoulder.

[script lst_council]
script:
  * The Long Hearth: a mead-hall with a map-table where the benches were. The girl at the head of it wears riding leathers, a sword she has clearly used, and no crown.
  lst_rosalind: {wren}. You're late, you're thin, and you've been under the world. Sit down before you fall down. That's the first royal command of my reign that anyone is likely to obey.
  lst_rosalind: Father's candle is out. I haven't lit mine. There hasn't been time, and I am not sure there is a Caldermark to be crowned queen of. So: "Rosalind". Or "you there". I answer to both this month.
  if party mari
    * She looks at Mari. To her great credit she looks only once, and then bows, properly, the bow from one royal house to another.
    lst_rosalind: Princess. I'm told your city is under mine. I'm sorry about the noise.
    mari: You are forgiven. We could hear the bells. We liked the bells. You ring the hour a quarter-tone flat, but one grows fond of it in two thousand years.
  lst_rosalind: Here is what I have. I sent riders to everyone you ever did a kindness to and everyone you ever fought beside. I told them the lamplighter was going north and asked who was coming.
  lst_vesper: The Order was here already. We do not count ourselves; we came with the first blank and we have read the dead of this town since. But we are yours, child, and we have the Road.
  if pal_ally_sylvar
    lst_faelar: The Thornwald is here. Two hundred bows. You broke the jars and gave us back our griefs, and a Sylvar who remembers her griefs remembers who owes her for them.
    if party elowen
      elowen: Warden-Captain. I had thought the Reeve would forbid it.
      lst_faelar: The Reeve remembered my name on the first asking, Ashbough, and then she remembered her own daughter's, and then she said: go. It was the longest sentence she has finished in a year.
  else
    lst_rosalind: The Thornwald does not answer. My rider says they met her kindly, gave her tea, and asked her three times what she'd come about. They are at peace there. I can't even be angry.
    if party elowen
      elowen: They chose to forget, and we let them. I said then that I understood it. I understand it less each league north.
  if pal_ally_dvarrin
    lst_dorrin: Gravenhold is here. Under protest. The Moot voted to march, and I am bound by the vote, and I have had my dissent carved and brought it with me. It is outside. It weighs a ton and a quarter.
    if party brakka
      brakka: UNCLE! You came! You hauled a dissent up a glacier!
      lst_dorrin: Stone stays, girl. So do I, apparently. Stop grinning. It's unbecoming in a litigant.
  else
    lst_rosalind: Gravenhold has sealed its gates. They sent a slab. It says "WE ARE STILL HERE" and nothing else. I've had it put by the door. People touch it going out.
    if party brakka
      brakka: He did it. He actually bricked up the mountain. ... Fine. FINE. Then I'm the whole Dvarrin host. I've been told I'm loud enough.
  if pal_ally_qasreth
    lst_idris: The Sunscript Dominion is here: four hundred scribes, a thousand lances, and the personal seal of the Calligarch, who signs every law herself and has signed this one. The Library stands. Qasreth pays what it owes.
    if party saffi
      saffi: Idris. She sent YOU. She only sends you when she wants a thing done without her name near it failing.
      lst_idris: She sent me with a letter for you, Highness, which I am to give you only if we win. I have been asked to tell you that it is long.
  else
    lst_rosalind: Qasreth sends regrets, beautifully written. The Library burned; the Calligarch is rebuilding it and will not spare a pen. I understand her. I'd like not to.
    if party saffi
      saffi: We weren't fast enough. I wasn't. I know the count of what burned, to the scroll, and I am going to keep knowing it. ... I'm here. That's one Qasrethi. I'm very good.
  if pal_ally_flag
    lst_marisol: And the Blotted Flag, my loves! Eleven ships' companies and every whaling-iron on the coast. I owed Nix money and this one squared it, so I reckon I owe this one a war. That's how it works. I've a ledger.
    if party nib
      nib: Admiral! Nib did not steal the thing Nib is thinking you are thinking of.
      lst_marisol: Nib, my duck, if it turns up after the war I'll assume it walked. Come here. You look like a frog who's been somewhere.
  else
    lst_rosalind: The corsairs took my rider's horse, sold it back to her, and sent their best wishes. I'm told that's a no.
  if allies >= 4
    lst_rosalind: I asked five peoples for an army and I have very nearly got five. That has never happened. There's no word for what's standing in this town. Somebody should make one, afterwards.
  elif allies >= 2
    lst_rosalind: It's not everyone. It's enough to try with. I've read enough history to know that's what "enough" has always meant.
  else
    lst_rosalind: So: monks, my household guard, and you. Don't look like that. It's what I'd have chosen, if I could only have a little.
  lst_rosalind: Now the trouble. Nobody can march on that mountain. Captain Brask sent forty up in the autumn. Twelve came back and couldn't tell me the other twenty-eight had ever been in the company. You can't hold a line when the line is being un-happened behind you.
  lst_vesper: That is where the Order comes in, and you. The mother house keeps the true list: not the dead, child. The erased. Every name struck since the first blank, kept in ash-ink that the knife does not see.
  lst_vesper: A name that is being read aloud is very hard to strike. If we have the list, we can read this army up the mountain, name by name, and it will stay an army.
  lst_vesper: But the mother house stopped answering a fortnight ago. And the Abbot went up there in the spring and left one instruction: "When the blank sheet comes, send it. There is a page here I may only give by hand."
  choice
    "Then I'll go and get it."
      lst_rosalind: I knew you'd say it kindly. I had a speech ready in case you didn't. I'll keep it for Parliament, if there's ever a Parliament.
    "A page. For me. Of course there is."
      lst_rosalind: You've noticed the pattern too. Somebody's always got a thing they can only tell you at the far end of a dungeon. I'd have it stopped by statute.
    "Where?"
      lst_rosalind: Good. Brask talks like that. I've come to find it restful.
  lst_rosalind: East gate. The White Road: four leagues of what used to be the March of Farrow. The monks keep lamp-posts along it. Past the fourth league is the monastery.
  lst_vesper: Take this. It is one of ours: a wick of read lists. The white keeps off from it a little. Not far. A little is what there is.
  give asm_ash_lamp
  if pal_ally_sylvar
    lst_faelar: My wardens have cleared the ditch on the second league. What hunted there hunts nothing now. That much of the Road, at least, is only a road.
  lst_rosalind: Rest first, if you need it. The inn is the one with the lamp over the door. They're all the one with the lamp over the door; it's that sort of town. Berta's is the one that's open.
  quest mq09 20

[npc lst_vesper]
name = Sister Vesper
sprite = char.monk
face = face.folk.monk.5
script:
  if q.mq09 < 20
    lst_vesper: Speak to the Queen first, child. It is her hall. I only read in it.
  elif !knows_origin
    lst_vesper: I held the southern lists under Abbot Ferrun for thirty years. I never saw the page he means. He kept it under his own pillow, I think. He said it was the only one in the house that was warm.
  elif q.mq10 == 0
    lst_vesper: You have it with you. I can tell; the room is a little warmer on your side.
    lst_vesper: I will tell you what Morrow's people believe, since nobody ever asks us. A life is a story that is read once, to the end, by someone who is paying attention. That is all the afterlife we promise. It has always seemed to me a great deal.
    lst_vesper: You have no Reader. Nobody holds your story. I used to think that was the saddest thing I had ever heard. I have come round to thinking it means you are the only one of us who gets to say what it was about.
  else
    lst_vesper: I shall be at the second camp, as high as an old woman can be carried. When you come down I will have water hot. If you do not come down I shall read you anyway. Blank sheets take a long time. I am patient.

[npc lst_faelar]
name = Warden-Captain Faelar
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.3
script:
  lst_faelar: I have stood in councils of the Sylvar that lasted a season. This one has lasted a morning and decided more. I begin to see how your kind built so much so badly, so quickly.
  if q.mq09 >= 90
    lst_faelar: The great white one is dead? Then the wind will change. It was holding the weather still around itself. You will have snow tomorrow, real snow. I think you will find you have missed it.
  elif q.mq09 >= 20
    lst_faelar: The second league is clean. I would have cleaned all four, but the Road does not hold still for arrows past the third lamp. It holds still for you, I am told. Walk heavily.

[npc lst_dorrin]
name = High Graver Dorrin Flintlaw
sprite = char.dorrin
face = face.dorrin
script:
  lst_dorrin: I said seal the gates. I was outvoted, four hammers to three, and here I stand in the snow at my age. Do you know what I've learned? Nothing. I was right. It's cold and we may all die.
  lst_dorrin: But I'll tell you what I saw on the road north. A village with one wall left, and on the wall in chalk: "we were here." Chalk. Ink runs and chalk washes and some fool wrote it anyway.
  lst_dorrin: I had my masons cut it in properly. Took an hour. If that's what marching is for, I'll march.
  if party brakka
    brakka: You old fraud. You cut a stranger's wall for nothing.
    lst_dorrin: I billed the Moot. Don't make it sentimental.

[npc lst_idris]
name = Scribe-General Idris al-Katib
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.3
script:
  lst_idris: I have commanded the Calligarch's pens for twenty years. I have never before been asked to deploy them as artillery. One adapts.
  if q.mq09 >= 60
    lst_idris: The Bleach is dead. I am instructed to feel nothing about that in an official capacity. Unofficially: he recommended burning a library to a woman who loved it, and she nearly listened, and I was in the room. I am having a small glass of something tonight.
  else
    lst_idris: Our physician-priest is abroad in this country, I am told. If you meet him, lamplighter, be aware that his servants will find themselves unsigned. We have seen to it. It is the least the Library owes.

[npc lst_marisol]
name = Admiral Marisol Vance
sprite = char.marisol
face = face.marisol
script:
  lst_marisol: Look at them all being solemn. A Dvarrin, a Sylvar, a scribe and a nun. It's the start of a joke and I'm the end of it.
  lst_marisol: I'll tell you why I came, lamplighter, since you'll not ask. I've run from every law there is. Thought there was nothing I'd stand still for. Then some grey-faced clerk decides he'll rub out the sea because it made his little girl sad.
  lst_marisol: You don't get to tidy the sea, love. Not on my watch. It's the only thing I ever met that was more trouble than me.
  if q.mq09 >= 70 and q.mq09 < 90
    lst_marisol: My irons are on the ridge over that glacier. When you go in after the big one, don't fret about what's behind you. What's behind you will be busy being a pincushion.

[npc lst_herald]
name = Fenwick, Herald
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  lst_herald: I am the herald of the court of Caldermark. The court of Caldermark is that table. I announce people to it. Most of them are already standing at it. I announce them anyway.
  if q.mq09 >= 100
    lst_herald: I have been composing how to announce you when you come back down. I have three versions. I am told one of them I shall not be able to remember composing. I've written them all out, just in case.
  else
    lst_herald: The late King used to say a kingdom is the things people do without being told. I have had a great deal of time to think about that. I polish the door-handle every morning. Nobody told me.

# ------------------------------------------------------------------- the inn

[npc lst_berta]
name = Berta Holloway
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if q.mq10 >= 10 and q.col_cairn == 0
    lst_berta: You're going up. Don't deny it, the whole town knows, there's been a collection.
    lst_berta: Not money. What'd you do with money up there? Things. The monks say there's a cairn below the top where folk leave what they want the mountain to know about. So we're each sending something. You're the cart.
    lst_berta: Here's mine. That spoon's fed everyone who ever sat in this room. Henna at the Lamp-house has something. So's Ines the map-maker. And the old soldier in my corner's been turning a bit of tin over in his fingers all week. Ask them.
    give col_token_spoon
    quest col_cairn 10
    end
  lst_berta: The Last Lamp. Everything in this town is the Last something. We've a Last Baker. He's not a good baker. He's the last one.
  if q.mq09 >= 90 and q.mq09 < 100
    lst_berta: You'll not want a bed tonight, you've your own fire to go to. I sent a ham over. Don't thank me, thank the pig, he was very brave.
  choice
    "A room."
      inn 60
    "What's the talk?"
      if q.mq09 < 20
        lst_berta: The talk is you. Before that it was whether the well tastes whiter than it did. I preferred the well. Less riding on it.
      elif q.mq09 < 60
        lst_berta: They say the monastery bell hasn't rung in a fortnight. It rings for the dead, that bell. Either nobody's dying or nobody's ringing. I know which I'd bet.
      elif q.mq09 < 90
        lst_berta: They say there's a thing in the ice north-east that's so big it's got its own weather. Captain Brask won't let the pickets look at it for more than a count of ten. After ten, you start agreeing with it.
      else
        lst_berta: The talk is tomorrow. Nobody says it. They talk about the day after instead. I've had four separate people book my good room for the day after.
    "Nothing."

[npc lst_tansy]
name = Tansy Rue
sprite = char.bard
face = face.folk.bard.4
script:
  lst_tansy: I'm a ballad-singer. I came north because every song I know has started dropping verses, and I wanted to see where they were going.
  lst_tansy: "The Miller's Three Daughters". There are two daughters in it now. It still scans. That's what frightens me: it still scans.
  if party nib
    nib: Nib knows a song with forty houses in it. Nobody can take a verse out, because Nib made every verse the same verse. It is a very stupid song. It is unkillable.
    lst_tansy: ... That's the cleverest thing I've heard about my trade in ten years, and a frog said it.
  if q.mq09 >= 100
    lst_tansy: I've started one about you. I'm keeping it short and I'm writing it on four different things. If you'd oblige me by living, it'd save me the hard rhyme.

[npc lst_oldsoldier]
name = Serjeant Dunmore
sprite = char.knight
face = face.folk.knight.3
script:
  if q.col_cairn == 10 and not has col_token_tag and !col_tokens_laid
    lst_oldsoldier: Berta's told you. Aye. Here.
    lst_oldsoldier: It's a beard-tag. Dvarrin. A sapper called... no, it's gone. He died beside me on the Greywatch road, in the retreat, and he gave me this and said: put it on something that'll stay put.
    lst_oldsoldier: I turned it over after. It's blank. Whatever oath it was, the law got rubbed off the wall, and the tag went with it. He was carrying an empty promise and he still wanted it kept. Put it on the mountain.
    give col_token_tag
    end
  lst_oldsoldier: I was at Greywatch. The first time. The retreat. I'll not talk about it, and then I'll talk about nothing else, so sit down or keep walking.
  if party corwin
    * The old serjeant looks at Corwin. Corwin looks at the table.
    lst_oldsoldier: Commander.
    corwin: Dunmore. I'm not that. I resigned it.
    lst_oldsoldier: You can resign the rank. I was there. You carried the rear all the way to the bridge with your shield-arm broken, and you gave the order because it was the order. I've had nine years to decide who I blame. It isn't the man who came last out.
    corwin: ... I've had worse said to me. I'm not certain I've had better.
  else
    lst_oldsoldier: We left a village. We were told to. There was a knight who gave the order with a face like a shut door, and I hated him for a year, and then I worked out he was the only one of us who'd never be able to stop hearing it.

[npc lst_cook]
name = Fonz Marrow
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  if q.lst_stew == 0
    lst_cook: Don't touch that. Don't touch that either. You're the lamplighter? Then you've an appetite and no opinions, which is my favourite customer.
    lst_cook: The Queen wants a supper for the whole town before the march. One pot. I have my mother's recipe on that board by the hearth, the one for when everybody's coming.
    lst_cook: Only the last line's gone. Clean gone. White. I've made it six times from what's left and it's food, but it's not IT. I don't remember my mother's face, which I'm told is why, and I do not have time to be sad about that, I have forty pounds of turnip.
    choice
      "Let me look at the board."
        lst_cook: Look all you like. Rub it with your sleeve, I've tried spit and vinegar. If the line's in there you're the one it'll come up for.
        quest lst_stew 10
      "Turnip can't be that hard."
        lst_cook: Out.
        lst_cook: ... No. Stay. Look at the board by the hearth. If you can read what's not there, you can insult my turnip all you like.
        quest lst_stew 10
  elif q.lst_stew == 10
    lst_cook: The board. By the hearth. Put your hand on it. I'll be here, failing.
  elif q.lst_stew == 20
    lst_cook: "And one thing a stranger brings, whatever it is, and you don't complain."
    lst_cook: That's it? That's the LINE? I've been hunting a spice for nine years and it was manners.
    lst_cook: Well, you're as strange as they come. What've you got?
    choice
      "Travel bread." if has travel_bread
        take travel_bread
        lst_cook: Road bread. Hard as a creed. It'll thicken. ... Oh. Oh, that IS it. It's the taste of somebody having come a long way to sit down.
      "Strong tea." if has strong_tea
        take strong_tea
        lst_cook: Tea. In a stew. I'm not complaining, it says not to. ... Huh. Bitter at the back. That's what was missing. She'd never have told me that. She'd have said "you'll know".
      "Water from a well that flows upward." if has well_water
        take well_water
        lst_cook: I'm not asking. It says don't complain and I take that to cover questions. ... It tastes like remembering something. Not anything. Just the act of it.
      "Only where I've been."
        * You tell him, while he stirs: Hollowmere, the bridge, the forest, the desert, the sea, the back of the page. He does not interrupt. He salts it once, at the Verso.
        lst_cook: That'll do. That was it all along, I'd wager. It's not a thing. It's that somebody new's at the table.
    if party brakka
      brakka: Is there meat in that? I can't smell meat. A stew without meat is a hot salad.
      lst_cook: It says "you don't complain".
      brakka: I'm not complaining. I'm entering an objection. They're different. Ask anyone I've sued.
    lst_cook: Sit. First bowl's yours. It was always meant to be.
    heal
    give seed_life
    xp 2500
    quest lst_stew 100
  else
    lst_cook: I've carved the line back into the board. Carved. A Dvarrin showed me how to hold the chisel. "Ink runs," she said. I said so does gravy, madam, and it's done more good in the world.

[script lst_rub_recipe]
script:
  * A recipe board, burnt into pine with a poker. FOR WHEN EVERYBODY IS COMING. Turnip, barley, the hock, the long list. The last line is a strip of bare pale wood.
  * You rub it with the heel of your hand. The grain darkens where a hot poker once went.
  "The board": AND ONE THING A STRANGER BRINGS, WHATEVER IT IS, AND YOU DON'T COMPLAIN.
  if q.lst_stew == 10
    quest lst_stew 20
    * Below it, smaller, as if added later for one reader only: "that means you, Alphonse."

# ----------------------------------------------------------------- the shops

[npc lst_wilmot]
name = Wilmot Ash
sprite = char.merchant
face = face.folk.merchant.3
script:
  lst_wilmot: Ash's Necessaries. I had a sign that said "and Luxuries". I took it down. It was upsetting people.
  if q.mq10 >= 10
    lst_wilmot: My nephew Tam's taken a mule up the mountain behind your lot. If you see him, he's to charge you cost. If he doesn't, tell him I said, and watch his face.
  choice
    "Let's see the necessaries."
      shop lst_general
    "How do goods get here at all?"
      lst_wilmot: One road south, as long as there's a south. Every carter who comes in tells me a village on the way that isn't there now. I write them down. I've got a list of places I've never heard of that I've apparently been selling candles to for years.
    "Nothing."

[npc lst_dorcas]
name = Dorcas Penn
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if q.lst_letters == 0
    lst_dorcas: Post. Yes, there's post. This is a town, not a snowdrift.
    lst_dorcas: Though I'll say this. I've a drawer of letters I can't deliver, and it's not the usual reason. The names on the front are fine. It's the names on the BACK. Where they're from. They've gone white, and nobody the letters are for will take a thing from nobody.
    lst_dorcas: They say you can't forget. Then you can't be made to disbelieve, either. Take three. Put them into the hands they're for, and stand there till they're read. That's all the service asks.
    give lst_letter_amity
    give lst_letter_hroda
    give lst_letter_whoever
    lst_dorcas: Sister Amity at Morrow's Rest. Hroda Vann at the forge. And that last one's got no name at all on it, only "To Whoever Remembers". I've carried it six years. I rather think it's been waiting for the town to get one of you.
    quest lst_letters 10
  elif q.lst_letters == 10
    if lst_letter_a and lst_letter_h and lst_letter_read
      lst_dorcas: All three? In hand, and read? Sit down. Tell me. No, don't tell me what was in them. That's theirs. Tell me they were opened.
      * You tell her they were opened.
      lst_dorcas: Forty years a postmistress. Do you know what a dead letter is, in the trade? It's one that can't be delivered and can't be sent back. I've a drawer of them. I've never once before had one come back to life.
      lst_dorcas: Here. It's the franking money on six years of undeliverable post. I've been keeping it separate. It's yours; you carried it the last mile.
      gold 1200
      give seed_wit
      xp 3500
      quest lst_letters 100
    else
      lst_dorcas: Amity at the chapel. Hroda at the forge. And the one with no name's for you, I think, if you've the nerve. Open it. A letter wants to be read; it's the only thing it wants.
      if has lst_letter_whoever
        choice
          "Open the third letter."
            run lst_letter_open
          "Not yet."
  else
    lst_dorcas: I've sorted the rest of the drawer by hand. After tomorrow, one way or another, I reckon some of those addresses might be good again. I'm keeping the stamps dry.

[script lst_letter_open]
script:
  take lst_letter_whoever
  * The seal is plain candle-wax. The paper inside has been folded small by someone who had not much paper.
  "The letter": To whoever remembers. I do not know if there is such a person. The monk says there may be, one day, and to write as if.
  "The letter": We are Farrowdean, in the March. Eighty-one of us. The white came up the east field on Tuesday and the Hallets' farm is gone and my husband says there were never Hallets. I have their butter-dish in my hand.
  "The letter": I think by Thursday I shall not know what I have written here. So. We had a fair at midsummer with a greased pole. The green had a pear tree nobody could remember planting. My name is Annis Voss and I made the best plum cheese in the March and I was not modest about it.
  "The letter": Tell them we were here. That is all. You need not be sad. Only tell them, and get the bit about the plum cheese right.
  set lst_letter_read
  if party mari
    mari: That is how we did it, at the end. Wrote small, and gave it to anyone going out. I did not think the custom had survived. I think perhaps it was simply invented again. People do.
  * There is a woman from Farrowdean in this town. She stands near the Dvarrin fires, most days, holding nothing.

[npc lst_tolley]
name = Mrs Tolley
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  lst_tolley: Candles. I'm buying candles. I buy a dozen a week and I couldn't tell you what for, I've a perfectly good lamp.
  lst_tolley: I put one in the back window every night. I've no notion who it's for. But I'll tell you this, young person: the one night I didn't, I couldn't sleep for the feeling I'd left someone out in the dark.

[npc lst_hroda]
name = Hroda Vann
sprite = char.smith
face = face.folk.smith.4
script:
  if has lst_letter_hroda
    * She takes the letter with the tongs, out of habit, and then with her hand.
    lst_hroda: No sender. Heavy. ... It's a medal. Greywatch garrison, long service. And a note: "Mam. I've put Kit with the carter. He's three. He likes the bellows. Don't tell him I was a soldier, tell him I was tall."
    lst_hroda: I don't have a daughter.
    lst_hroda: I've a foundling apprentice the carter left on my step nine years back who walked straight to the bellows like he'd been promised them. I've a second cup I wash every night. I've got her nose on that boy's face and I've been looking at it for nine years thinking: where've I seen that.
    lst_hroda: ... Tall. Aye. She would be. Kit! Come here. No, you're not in trouble. Come here and stand up straight a minute.
    take lst_letter_hroda
    set lst_letter_h
    end
  lst_hroda: Vann and Vann. I do edges. My brother does everything that stops an edge. We don't discuss which matters more. We did once. That's why there's a counter down the middle.
  choice
    "Show me the edges."
      shop lst_arms
    "Can you make anything better than this?"
      lst_hroda: Better than what's on that wall? No. Nobody can, any more. The best work's found, not forged: up the mountain, in the ice, down under the monks. Things from before, or from underneath. If you turn one up, I'd like to hold it. Just hold it.
    "Nothing."

[npc lst_hrolf]
name = Hrolf Vann
sprite = char.smith
face = face.folk.smith.3
script:
  lst_hrolf: She'll have told you she does edges. Edges are an opinion. Plate is a fact.
  if party corwin
    corwin: That's Caldermark pattern. The old gorget. I haven't seen that curve since they changed the regulation.
    lst_hrolf: Since they changed it to save tin, Ser. I never changed. A throat's a throat.
  choice
    "Show me the facts."
      shop lst_armour
    "Any advice for the white?"
      lst_hrolf: Wards. A Blank Ward if you can stand the price. Steel stops teeth. It does nothing for being forgotten. I had a customer walk out of here in my best harness and I've his measurements in the book and no face to go with them.
    "Nothing."

[npc lst_kit]
name = Kit
sprite = char.child_m
face = face.folk.child_m.3
script:
  if lst_letter_h
    lst_kit: Gran says I'm to stand up straight. She says I come from tall. I'm not tall YET. She says that's the good part, that I've got it still to come.
  else
    lst_kit: I do the bellows. I've always done the bellows. I think I was born doing the bellows. Mistress Vann says nobody's born doing anything, but she doesn't know, she wasn't there.
  if party brakka
    brakka: Elbows IN, boy. You're pumping, not flapping. There. Hear that? That's a fire that respects you.

# ------------------------------------------------------------- the Lamp-house

[npc lst_henna]
name = Henna Lightbody
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  if q.col_cairn == 10 and not has col_token_wick and !col_tokens_laid
    lst_henna: For the cairn? Then take this. It's the end of the old wick. An inch of every night this town got through. I'd like the mountain to know we were stubborn.
    give col_token_wick
    end
  if q.lst_lamp == 0
    lst_henna: You're a lamplighter. No, don't tell me, I can see how you looked at the bracket before you looked at me. Whose apprentice?
    choice
      "Osric Vane's. Of Hollowmere."
        lst_henna: Vane. The magister who walked off to trim wicks in a village? We heard of him even here. In the trade they said he'd wasted himself. I said: on lamps? You can't.
      "It's a long story."
        lst_henna: They always are. Lamps are the short part of the day.
    lst_henna: This is the Lamp of Lastlight. It was here before the town; the town grew up round it like moss round a stone. The white stops forty yards past where the light does. I've paced it.
    lst_henna: But the wick's dying. It's the old kind, braided of ash from the monks' read lists. I've turned it and turned it. There's a waystone lamp on the second league of the White Road with a spare coiled in its base, if the white's not had it.
    lst_henna: Bring me that wick, and I can give this town another forty yards.
    quest lst_lamp 10
  elif q.lst_lamp == 10
    if has pal_ash_wick
      run lst_lamp_choice
    else
      lst_henna: Second league of the White Road. A coil of white braid in a waystone. Mind your fingers, it's sharper than it looks. So was everyone on that list, I expect.
  elif lst_lamp_bright
    lst_henna: Eighty yards. I've paced it. Pip can go as far as the old kennel-patch now and his mother can still see him.
    lst_henna: Josse isn't at the bracket. I look for him every dusk and then I remember he's somewhere with lamps. You said so. A man called Vane keeps them. I've decided to be content with that until I see for myself.
  else
    lst_henna: Forty yards. Same as ever. And him at the edge of it, same as ever, warming his hands. I know what you think. You're wrong, mind. I'm not keeping him. I'm keeping him company.

[script lst_lamp_choice]
script:
  * Henna takes the coil of white wick and weighs it in her hand. She does not go to the Lamp. She goes to the window.
  lst_henna: I ought to tell you what that'll do, before I thank you for it.
  lst_henna: There's a man stands by my lamp every night. Grey. Says half a sentence. That's Josse. My husband. He kept this lamp thirty years and the white took him off the wall-walk and left... that. The part that knows when dusk is.
  lst_henna: The old wick's dim enough he can bear it. This one burns white. The Faded can't stand in a light like that. It finishes them. He'll go wherever it is they go.
  if crown_taken
    * You have been where they go. A dark sky, pale ground, and a man in a lamplighter's coat walking the streets of the erased at dusk with a taper.
  choice
    "Fit it. He'll go to a place with lamps. I've seen it."
      lst_henna: You've SEEN it. ... You're not a liar. Lamplighters can't be; the lamp's either lit or it isn't.
      lst_henna: Thirty years he said "trim it at dusk and fill it at dawn" every night as he went up. I'll say it tonight. Then I'll fit your wick.
      * At dusk the Lamp of Lastlight burns white. The grey man at the bracket lifts his face to it, and finishes his sentence, and is not there.
      take pal_ash_wick
      set lst_lamp_bright
      give dawn_ward
      gold 1500
      rep monks 5
    "Keep the old wick. Forty yards has done so far."
      lst_henna: I was hoping you'd be the sensible kind and overrule me. Seems you're the other kind.
      lst_henna: Then keep the wick yourself. If I have it in the house I'll fit it at three in the morning out of duty and never forgive either of us.
      lst_henna: And take this. Josse grew them on the sill. I've no use for a thing that grows.
      take pal_ash_wick
      give seed_life
      give seed_guard
  xp 3500
  quest lst_lamp 100

# ---------------------------------------------------------------- the chapel

[npc lst_amity]
name = Sister Amity
sprite = char.priest
face = face.folk.priest.5
script:
  if has lst_letter_amity
    * Sister Amity reads standing up, the way she does everything.
    lst_amity: "Dear Am. They've put me on the north picket. It's only cold. Keep my good boots, I'll want them at Candlemas. Your loving brother." And a name that's a white smear.
    lst_amity: I haven't got a brother. I'd know. I've a list of everything I've lost; I'm a nun, we keep lists.
    * She turns the letter over.
    lst_amity: ... That's my hand. On the back. "KEEP THIS. YOU WILL NOT KNOW WHY." I wrote that. I knew I'd forget him and I wrote myself an order.
    lst_amity: There's a pair of man's boots under my cot. I oil them every Candlemas. I thought it was a devotion. Well. It was.
    take lst_letter_amity
    set lst_letter_a
    end
  if q.lst_mask == 0 and crown_taken
    lst_amity: Morrow's Rest. I nurse the Faded. Nobody else will sit with them; they're not dying and they're not living and it's bad for morale.
    lst_amity: Since you're here, and you look like someone who finds things: someone's been at my stores. Bandage, bread, a blanket. Three nights running. I'd say rats, but rats don't fold what they leave.
    lst_amity: Look behind the last bed on the right, by the wall. I've not looked. If I look, I have to report it, and I've a feeling I'd rather you did the looking.
    quest lst_mask 10
  elif q.lst_mask == 100 and !lst_edda_gone
    lst_amity: Edda's on the night watch with the Faded now. She's good with them. She says they're only what she nearly was. She sits and tells them their names, the ones we know. Over and over. Like dressing a wound.
  elif q.lst_mask == 100
    lst_amity: The captain has the girl in the gatehouse. Fed, and warm, and locked. I take her bread. I'd rather have taken her on. But I'm told that's not what gates are for.
  else
    lst_amity: These two were soldiers. That one was a mother, I think: she folds things. They don't suffer, the Abbot says. I say he's blind, bless him, and I've seen her fold the same blanket nine hundred times.
    lst_amity: If your errand's what they say, then when you're up there, remember there's people down here who are neither one thing nor the other. Whatever you do, do it to them too.

[npc lst_patient]
name = A Faded Woman
sprite = char.faded
face = face.folk.faded.5
script:
  * She is folding a blanket into quarters. When it is folded she shakes it out, and folds it into quarters.
  "Faded woman": ... corners to corners, and then you ... corners to ...
  if party elowen
    elowen: I know this. It begins at the wrist. You lose the small true things first: how you fold, how you sign. The large things stand a while longer, like a house with the stairs taken out.
    elowen: I am not as far along as she is. I should like it noted that I am aware of the direction.

[npc lst_greyman]
name = A Faded Soldier
sprite = char.faded
face = face.folk.faded.3
script:
  "Faded soldier": Second company ... hold till relieved ... hold till ...
  if party corwin
    corwin: Relieved, soldier. I relieve you. Commander Hale. Stand down.
    * The grey man's shoulders come down an inch. Only an inch. It is the first time they have moved in nine years.
    corwin: ... Nobody ever told them. That's all. They're still holding the road. Somebody only had to come and say.
  else
    * He is standing to attention at the foot of his own bed. His boots have worn two pale places in the floor.

[npc lst_edda]
name = Edda
sprite = char.redactor
face = face.folk.redactor.2
script:
  if q.lst_mask == 10
    * Behind the last bed, in the angle of the wall: a girl of perhaps sixteen in a novice's white robe, with a blank mask in her lap, face up, like a plate.
    lst_edda: Don't shout. Please. If you shout, the captain comes, and she's said what she does with masks.
    lst_edda: I walked out of the camp on the fourth league. They do an exercise, with the new ones. To show it doesn't hurt. You pick one thing you love and the Hierophant takes it out, and you see you're still standing, and you say thank you.
    lst_edda: I picked my mother. I thought, they can't, not really. They did. I said thank you. I meant it. That's when I ran. Not because it hurt. Because it DIDN'T.
    lst_edda: I know I had one. I've the shape. I know she must have sung, because I know songs I never learned. I want it to hurt. Is that mad? I want to miss her properly.
    if party nib
      nib: Not mad.
      * Nib says nothing else. He has gone very still, which he never does.
    choice
      "I'll speak for you to the captain."
        lst_edda: She'll not listen. But nobody's offered before. I'll wait here. I'm good at being behind things.
        quest lst_mask 20
      "A mask is a mask. The captain should know."
        lst_edda: Yes. I'd say the same. I'd have said the same a month ago about you.
        * Captain Brask comes with two of the watch. She does not hang the girl. She looks at her a long time, and then at the mask, and has her taken to the gatehouse with a blanket round her.
        lst_capt: I'm a captain, not a Redactor. We don't dispose of people here. It's the entire point of here.
        set lst_edda_gone
        gold 600
        xp 1500
        quest lst_mask 100
  elif q.lst_mask == 20
    lst_edda: Has she said? ... No. You've not been yet. I'll be here. I've nowhere that isn't here.
  else
    lst_edda: The password on the fourth league is "stet nihil". Let nothing stand. You say it and they let you by; they think nobody but them would say such a thing aloud.
    lst_edda: I sit with the folding woman at night. I tell her a name. It isn't hers, we don't know hers. It's just so there's a name in the room.

[script lst_mask_brask]
script:
  lst_capt: Amity's thief. I know. I've known three days. I was waiting to see who she'd send, because I knew she'd not come herself.
  lst_capt: It's a Redactor, {wren}. A novice, but they all were. I've lost twenty-eight men I can't even grieve for. Give me a reason I can say out loud to the wall-watch.
  choice
    "She ran because it didn't hurt. That's the opposite of one of them."
      lst_capt: ... Huh.
      lst_capt: That's a reason. I don't like it. That's how I know it's a real one.
    "She knows the fourth league. Passwords. Numbers."
      lst_capt: Useful isn't the same as safe. But I'll take useful. I've little enough of it.
    "Because you don't hang children, Captain."
      lst_capt: No. I don't. I'd hoped someone would make me say it.
  if party corwin
    corwin: Captain. I followed an order once, to the letter, because it was easier than deciding. A village paid for it. If the girl walked away from hers, she's a better soldier than I was.
    lst_capt: Ser. ... Noted.
  lst_capt: She works for Amity. She sleeps where Amity can see her. The mask goes in my strongbox. And if she tells you anything about the Road, she tells me as well. Go and say so, before I think.
  * Edda takes the news the way people take a blow they had braced for and did not get.
  lst_edda: Then I owe you. The fourth league. There's a toll: paladins, and Hierophants behind. Say "stet nihil" at the white gate. Let nothing stand. They'll let you through. They can't imagine anyone saying it who doesn't mean it.
  set lst_passphrase
  rep crown 3
  xp 3000
  quest lst_mask 100

# ------------------------------------------------------- the half house

[npc lst_coombe]
name = Mr Coombe
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  lst_coombe: Mind the wall. People walk into it. They expect more house. I don't know why; it's always been this size.
  lst_coombe: One room and half a loft. A bachelor's house. I built it for... I built it.
  if lst_chair2
    * You say her name. Nell. He repeats it carefully, as one repeats the name of a medicine.
    lst_coombe: Nell. No. I don't... no. But say it again. It's the oddest thing. It fits my mouth. I've a place worn in my mouth for it.
  else
    lst_coombe: I lay two cups of a morning. Habit. A bachelor's allowed a habit. I drink the one and I pour the other on the step, and Odile sweeps it off, and neither of us has ever said a word.

# ----------------------------------------------------------- the map-maker

[npc lst_ines]
name = Ines Quill
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.col_cairn == 10 and not has col_token_stake and !col_tokens_laid
    lst_ines: Berta's cairn. Yes. Take a stake. It's notched for the north boundary of the March of Farrow, which isn't. Put it where the map stops. A map ought to say where it stops; it's only honest.
    give col_token_stake
    end
  if q.pal_map == 0
    lst_ines: Don't lean on that. It's wet. They're all wet; I redraw the north edge every morning and it's never where I left it.
    lst_ines: Ines Quill, cartographer to a country that's coming off the paper. I map the white. Somebody should. You can't fight a thing you've only got adjectives for.
    lst_ines: But I can only survey from the palisade, and you're going further than anyone. I want three sightings: from the monastery, from the mouth of the ice they call the Sentence, and from as high on Colophon as there's ground to stand. Come back and tell me what you see of the edge. Shape. Direction. Is it straight?
    choice
      "I'll tell you what I see."
        lst_ines: That's all a survey is. Somebody honest, standing somewhere, saying what they see.
        quest pal_map 10
      "Is it straight? What sort of question is that?"
        lst_ines: The sort that's kept me up for a month. Nature doesn't do straight. Go and look, and then tell me I'm tired.
        quest pal_map 10
  elif q.pal_map == 10
    if pal_road_walked and pal_fs_entered and col_camp1_reached
      * You give her the three sightings. She plots them without speaking. Then she lays a ruler across the sheet, and the ruler fits.
      lst_ines: There. I'm not tired. It's RULED.
      lst_ines: The white isn't spreading. Spreading is a stain, a flood, a rot: it goes outward. This goes left to right. Then it drops a little and goes left to right again. Line by line. From the top of the page down.
      lst_ines: Somebody is up there reading the world backwards, with a knife, as carefully as a clerk. He's not angry. You don't rule your lines when you're angry.
      if dele_dead
        lst_ines: And look: the lines are slower than they were. Each of his people you've put down, the hand's had more to do itself. He's getting tired. I never thought I'd draw that. I've drawn it.
      lst_ines: Take this. I won it off a surveyor from Port Sable who said the north edge couldn't be mapped. He was right. I mapped it anyway.
      give lucky_coin
      give seed_luck
      xp 4500
      quest pal_map 100
    else
      lst_ines: Three sightings. The monastery. The mouth of the Frozen Sentence. And the first good shoulder of Colophon. Tell me the shape of the edge from each.
      if pal_road_walked
        lst_ines: The monastery you've done; I can see it on you. Go on.
  else
    lst_ines: I've started a new sheet. I've left the north edge off it altogether. Not blank. Just: not drawn yet. After tomorrow, one of us will know what to put there.
