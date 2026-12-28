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
    scene look 25,5
    * You come through the snow to a small town: forty roofs, a wooden wall, and one great lamp that burns even in daylight.
    scene look 45,3
    * East of the last roof there is nothing. The sky and the ground are the same white, and you cannot see where one ends and the other begins.
    if party mari
      mari: So that is the Blank, seen from your side. From the Verso, the other side, we could only hear it. It sounded like a page being turned.
      * She holds her hand up against the white. You can see the white through it, a little more than yesterday.
      mari: Do not look at me like that. I knew I would fade if I came to your side. I would like to see one more ordinary thing first. A dog, perhaps.
    if party corwin
      corwin: Banners. Count them, lamplighter. Then you'll know who really came to help.
    if party saffi
      saffi: That lamp is lit at noon, so it's a ward. It keeps the white away. I didn't think anyone north of Highcalder could still draw one that size.
    if party nib
      nib: Nib has stolen from many towns. This one looks as if someone has robbed it already.
    scene look 20,26
    scene face lst_capt 20,26
    * A gate captain with frost in her eyebrows looks you over, counts you, and writes the number down.
    quest mq09 10
  elif !crown_taken and !lst_early
    set lst_early
    scene look 25,5
    * You come through the snow to a small town: forty roofs and one great lamp that burns even in daylight.
    scene look 45,3
    * After the last roof everything is white.
    scene look 20,26
    * Nobody here has time for a stranger yet. They are waiting for something, and it has not come.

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
    lst_capt: This is Lastlight. You may come in, but don't go north. Nobody who goes north comes back.
    lst_capt: If you want to help, come back later, when there's something to do. You can look at the white from here. Don't touch it.
  elif q.mq09 < 20
    lst_capt: You're the lamplighter. The Queen told me about you, and so did a monk. I'm glad you're here.
    lst_capt: Go to the Long Hearth. It's on the north street, the biggest roof, with smoke coming out. The Queen is waiting for you.
  elif q.mq09 < 90
    lst_capt: The east gate's open to you. The White Road starts where the wall stops. Keep the lamp-posts on your left going out and on your right coming home.
    lst_capt: If you can't see a lamp-post, stand still and shout. If you start to forget things, sit down, and we'll come and find you.
    if party corwin
      corwin: You were at Greywatch. Second company. You had more hair.
      lst_capt: And you had a command, Ser. We've both lost something.
  elif q.mq09 < 100
    lst_capt: So the big one's dead. I knew when it happened. Every dog in town stopped barking at once. It's our first quiet night in nine years.
    lst_capt: Your friends are at the fire, west along the fence. Go on. I'll keep the gate.
  else
    lst_capt: I have a hundred and eleven soldiers on the wall, and the mountain's a morning's march. We'll follow you up as far as the first shoulder and hold it.
    lst_capt: I'm no good at speeches. I counted you in, {wren}. I want to count you out again.

[npc lst_sledge]
name = Orrin Six-Dogs
sprite = char.farmer
face = face.folk.farmer.2
script:
  lst_sledge: Need a sledge? I've got six dogs. There used to be seven. I can't remember the other one, and I don't think the dogs can either.
  if !pal_road_walked
    lst_sledge: I can take you to the monastery, but you have to walk the road once first. That's the monks' rule, not mine. After that I'll drive you.
  else
    choice
      "To the Ashen Monastery."
        lst_sledge: Hold the rail and watch the dogs. They know the way.
        time 120
        warp asm_monastery A
      "To the first camp on Colophon." if col_camp1_reached
        lst_sledge: I go as far as the shoulder. After that it's all steps, and you'll have to walk.
        time 180
        warp col_camp1 A
      "To the second camp." if col_camp2_reached
        lst_sledge: The dogs won't like it, and nor do I. Get on.
        time 240
        warp col_camp2 A
      "Not now."
        lst_sledge: Suit yourself. I have to feed them either way.

# ------------------------------------------------------------- the street

[npc lst_bede]
name = Brother Bede
sprite = char.monk
face = face.folk.monk.1
script:
  if q.mq09 < 20
    lst_bede: Our Order came north nine years ago, when the first village went blank. We are monks of Morrow. We read out the names of the dead so they are remembered.
    lst_bede: We look after the lamp-posts on the White Road. Every night we light each one and read a name under it. That keeps the white back, most of the time.
  elif q.mq09 < 60
    lst_bede: The Road is hard to walk. You forget where you are going, and then you nearly remember, and then you forget again.
    lst_bede: Carry a light. Say the names of your friends aloud, once every league. It helps you find the way.
  elif !knows_origin
    lst_bede: The Abbot has been at the monastery since spring. He said: when the blank sheet arrives, send it up while it is warm. I think he means you.
  else
    lst_bede: You have read your page, then. I can see it in how you walk. Did they give you anything to eat up there?

[npc lst_ithiel]
name = Warden Ithiel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  if q.mq09 < 90
    lst_ithiel: Two hundred archers of the Thornwald are here, lamplighter. We came because you broke the jars and gave us our memories back, even the sad ones.
    lst_ithiel: I had forgotten my sister's death for sixty years. Now I wake up at night and say her name.
    lst_ithiel: We have cleared the start of the White Road. There were white stalkers in the ditch on the second league. We shot them all.
    if party elowen
      elowen: Ithiel. You have your sleeves rolled up. We do not show our arms to strangers.
      lst_ithiel: We all do it now, Ashbough. Our lives are written on our skin. We will not hide them from the white.
  else
    lst_ithiel: We will hold the trees on the mountain. Where the trees stop, we will hold the bare ground.

[npc lst_warden2]
name = Warden Corin Farleaf
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  lst_warden2: I have lived under leaves for three hundred and forty years. There is no roof here, only sky. I do not like it.
  lst_warden2: They tell me humans are used to it. I do not know how you sleep.

[npc lst_thurn]
name = Thurn Emberjaw
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if q.mq09 < 90
    lst_thurn: I've brought three hundred hammers and a siege-train. The Moot voted for it, and we carved the vote on a slab so nobody can deny it later.
    lst_thurn: There's a glacier north-east of here. The monks call it the Frozen Sentence. My sappers have cut a door in it, so you won't have to fight your way in.
    if party brakka
      brakka: You CUT it? With what charge? Tell me you braced the lintel, Thurn.
      lst_thurn: Braced, pinned and signed, Ironvow. Go and check it. I know you will.
  else
    lst_thurn: Snow's bad footing for a shield-wall, so we've brought our own. Forty sledges of gravel. We'll spread it and stand on it.

[npc lst_hammer2]
name = Sapper Hild
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  lst_hammer2: Do you know what I miss? Echoes. Shout in a proper hall and the mountain answers you. Shout out here and you hear nothing.
  if knows_origin
    lst_hammer2: They say you've no True Name. So the gods never wrote you down at all? I can't make sense of it.

[npc lst_layla]
name = Scribe-Sergeant Layla
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.5
script:
  if q.mq09 < 90
    lst_layla: The Calligarch has sent four hundred scribes, and soldiers to guard them. Every morning we write down every roof and every name in this town, three times over.
    lst_layla: The enemy erases things by striking out their names. If there are three copies, that is much harder. It is dull work, but it helps.
    lst_layla: The Bleach, Brother Sallow, is somewhere east of here. We have his handwriting from the Library, and we have written a ward against it. His helpers will not be able to answer him.
    if party saffi
      saffi: You're using the long form. With two witnesses. That's slow.
      lst_layla: It is correct, Highness.
      saffi: Don't call me that. ... It is correct. Carry on.
  else
    lst_layla: When you start up the mountain, four hundred scribes will write your names, and we will not stop until you come down. I have asked for the good ink.

[npc lst_copyist]
name = Copyist Yusuf
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.0
script:
  lst_copyist: It's so cold. I had read about cold. The books did not say it was this bad.
  lst_copyist: My ink freezes, so I keep the bottle inside my shirt, under my arm. Now that is cold too.

[npc lst_jory]
name = Jory Half-a-Crown
sprite = char.pirate
face = face.folk.pirate.1
script:
  if q.mq09 < 90
    lst_jory: Don't mind the smell, it's the whaling harpoons. The Admiral says you don't duel a thing that big. You fish for it.
    lst_jory: The big white thing lives up at the ice, and it has little ones around it. We'll be on the ridge when you go in. If the little ones come out, we'll shoot them.
    if party nib
      nib: Jory! Jory owes Nib four crowns and a hat.
      lst_jory: I owe everyone four crowns and a hat, frog. You'll have to wait your turn.
  else
    lst_jory: Never thought I'd march up a hill for a good cause. I don't like it, but I'm going.

[npc lst_bosun]
name = Bosun Aggie Tarr
sprite = char.sailor
face = face.folk.sailor.6
script:
  lst_bosun: We dragged two longboats up here on runners. Don't ask me why. The Admiral said we might need them.
  lst_bosun: I've sailed past the edge of the map before. This is the first time the edge came to me.

[npc lst_refugee]
name = Marguerite of Farrowdean
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  lst_refugee: I'm from Farrowdean. You won't have heard of it. Nobody has, and nobody believes me.
  lst_refugee: I went out to buy thread. When I walked back, the road stopped and there was only white. My whole village was gone.
  if lst_letter_read
    * You tell her about the letter: the fair, the green, and the woman who wrote "tell them we were here".
    lst_refugee: There was a fair. There WAS! Oh, thank you. I've been telling people for six years, and they only nod at me.
  else
    lst_refugee: I think somebody in this town believes me. I don't know who. They leave thread on my doorstep.

[npc lst_pip]
name = Pip
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  if q.hq_mitten == 20
    lst_pip: My mitten! You went past the TREES?
    choice
      "Only a little way."
        lst_pip: That's further than the captain goes!
      "Don't you do it, though."
        lst_pip: I won't. ...I won't AGAIN.
    take hq_mitten
    lst_pip: You can have this. A soldier gave it to me. He doesn't need it now.
    give draught 2
    xp 3000
    quest hq_mitten 100
    end
  if lst_lamp_bright
    lst_pip: The Lamp's bigger! You can see it from the privy now. I checked.
  else
    lst_pip: I'm not allowed past the well after dark and I'm not allowed past the fence ever. I went past the fence once. It's all just white.
  lst_pip: That's Biscuit over there. He won't leave that white bit. Mam says there was never a kennel there. I think there was.

[npc lst_dog]
name = Biscuit
sprite = char.dog
face = face.folk.dog.2
script:
  if q.pal_hunt >= 10 and not has lst_collar and !pal_dog_done
    * Biscuit is lying at the edge of the white square with his chin on something. He looks at you for a while. Then he moves his chin.
    * It is an old leather collar with a worn brass tag. It is much too big for Biscuit.
    give lst_collar
    * The tag says MERIT. Biscuit puts his chin back down on the snow.
  else
    * A small brown dog is lying at the edge of a square of white ground. He is waiting for someone.
    if party mari
      mari: There it is. A dog. ... May I touch its ear?

[npc lst_dog_home]
name = Biscuit
sprite = char.dog
face = face.folk.dog.2
script:
  * Biscuit has left the white square. He is asleep, back to back with a large grey dog that you can partly see through.

[npc lst_merit]
name = Merit
sprite = char.dog
face = face.folk.dog.0
white = 1
script:
  * He opens one eye. He knows you.

[npc lst_odile]
name = Gran Odile
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  lst_odile: I sweep this step every morning. It's the Coombes' step. There's only half of it left, so I sweep the half.
  lst_odile: He'll tell you the house was always that size. Don't argue with him. I did, and he cried, and he didn't know why.
  if knows_origin
    lst_odile: You look better today, dear. Good. Wipe your feet.

[npc lst_garrick]
name = Garrick Fenn
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if q.pal_hunt == 0
    lst_garrick: I used to be a hunter. Now I cook for the pickets. Are you going east?
    lst_garrick: There's a pack of white stalkers on the third league of the Road, and a big one that leads them. It's grey round the edges, and the others aren't. The men call it Old Nothing.
    lst_garrick: Some nights it comes to the town wall. It doesn't hunt. It just stands there and looks at my door. I don't like it.
    choice
      "I'll deal with it."
        lst_garrick: There's fifteen hundred in the picket fund for you if you do. Third league. You'll know it when you see it. It looks at you as if it's trying to remember you.
        quest pal_hunt 10
      "Why your door?"
        lst_garrick: I wish I knew. I've never had a dog. But there's a hook by my door, just right for a dog's lead, and I don't know why I put it there.
        lst_garrick: Fifteen hundred if you end it. Third league.
        quest pal_hunt 10
      "Not my business."
        lst_garrick: No. It's not mine either. I keep telling myself that.
  elif q.pal_hunt == 10
    lst_garrick: Third league of the White Road. Grey round the edges. It'll look at you strangely. It does that to me too.
  elif q.pal_hunt == 20
    if pal_dog_saved
      * You tell him the name on the tag, and what you found on the Road.
      lst_garrick: Merit.
      lst_garrick: I had a dog. I had a DOG. That's what the hook was for. And the whistle in my coat, and that white patch by the fence. That was his kennel.
      lst_garrick: He's at the fence? He came in? ... Don't tell me he's faded. I don't mind. For nine years I didn't even know he was gone.
      lst_garrick: Here, this is his whistle. He came home, so I don't need to call him any more. You take it.
      give lst_merit_whistle
      xp 4000
      quest pal_hunt 100
    else
      lst_garrick: Is it done? ... Aye. I can tell. It doesn't feel as if anyone's watching my door.
      lst_garrick: Here's the fifteen hundred. Count it, would you? My hands aren't right tonight.
      gold 1500
      xp 3000
      quest pal_hunt 100
  elif pal_dog_saved
    lst_garrick: He sleeps by the fence with the little brown one. He won't come inside, so I put his bowl out there. I sit and talk to him.
  else
    lst_garrick: It's quiet at night now. I've taken that hook down. I don't know why I had it.

[npc lst_pell]
name = Ambrose Pell
sprite = char.scholar
face = face.folk.scholar.0
move = wander
script:
  if q.lst_census == 0
    lst_pell: One moment. Forty... one. You are number forty-one this morning. Thank you.
    lst_pell: I am the clerk of Lastlight. I count the people here every sunrise. For nine years, the number in my book has been one more than the number in the street.
    lst_pell: Always one too many. I have counted the people three different ways. I am a careful man, and I cannot find my mistake.
    choice
      "Maybe someone is missing."
        lst_pell: I have thought of that. But who? I cannot look for a person I do not remember. They say you never forget anyone. Perhaps you can.
        run lst_census_begin
      "Have you tried counting yourself?"
        lst_pell: Yes. I am in the book once and in the street once. I checked.
        lst_pell: ... They say you remember people the rest of us forget. Is that true? Then perhaps you can help me.
        run lst_census_begin
      "I'm no good with numbers."
        lst_pell: No. Few people are. Good day.
  elif q.lst_census == 10
    if lst_chair1 and lst_chair2 and lst_chair3
      run lst_census_end
    else
      lst_pell: Look for empty chairs, lamplighter. When people are erased, their chairs stay, and nobody knows why they keep them.
      lst_pell: There is one in Morrow's Rest that nobody will sit in. One in the Coombes' half a house. One in the Last Lamp, by the hearth wall. Rub them with your hand, and tell me who sat there.
  elif lst_pell_knows
    lst_pell: I remember Petra a little more each day. She was the better clerk. She always checked my sums.
    lst_pell: The book balances now. I wish it had been only a mistake.
  else
    lst_pell: We found two names, and the third chair was only a chair. So the book is still out by one. I tell myself it does not matter. I still count every morning.

[script lst_census_begin]
script:
  lst_pell: Then here is a job for you. There are three chairs in this town that nobody uses and nobody moves. One is in Morrow's Rest, one in the Coombe house and one in the Last Lamp.
  lst_pell: Put your hand on them. If a name comes up in the wood, bring it to me, and I will write it down.
  quest lst_census 10

[script lst_rub_chair1]
script:
  * A plain chair at the foot of the beds. When you rub it, letters show in the wood.
  "The chair": ABEL MARSH, SEXTON. HE SAT UP WITH THE DYING SO THEY WOULD NOT BE ALONE.
  if q.lst_census == 10
    set lst_chair1
    * You say the name aloud once, to remember it.
  else
    * Nobody in the room looks at the chair.

[script lst_rub_chair2]
script:
  * A chair stands by the wall, just where the wall turns white. Next to it, the floor is scratched as if there had been a second chair.
  "The chair": NELL COOMBE. SHE SAT HERE TO DO THE MENDING BECAUSE THE LIGHT WAS BETTER ON HER SIDE.
  if q.lst_census == 10
    set lst_chair2
  * So Mr Coombe had a wife.

[script lst_rub_chair3]
script:
  * A tall clerk's stool in the corner of the inn. Someone's heel has worn a dent in the rung.
  "The stool": PETRA PELL. SHE COUNTED THE EAST SIDE OF TOWN AND HER BROTHER COUNTED THE WEST, AND THEY MET AT THE WELL TO ADD IT UP.
  if q.lst_census == 10
    set lst_chair3
    * So the clerk had a sister.
  else
    * Somebody still dusts it.

[script lst_census_end]
script:
  lst_pell: You have found something. Go on. I have the book open.
  * You tell him the sexton's name, and he writes it down. You tell him Nell Coombe. He writes that too, and looks over at the half house for some time.
  lst_pell: That makes two. And the third chair, the one in the Last Lamp?
  choice
    "Petra Pell. Clerk. She counted the east side."
      * He does not write anything. He holds his pen quite still.
      lst_pell: I have a sister.
      lst_pell: I had a sister. We counted the town together. This morning I did not even know that.
      lst_pell: So that is the one too many. I have been adding her in for nine years, and I never got her numbers wrong. She would have checked.
      set lst_pell_knows
      give lucky_coin
      gold 800
    "The third was only a chair."
      lst_pell: Only a chair.
      * He looks at you over his spectacles.
      lst_pell: Then the book will stay out by one. Two names is two more than I had. Thank you.
      give iron_tongue
      gold 800
  xp 3500
  quest lst_census 100

[npc lst_faded_man]
name = A Faded Man
sprite = char.faded
face = face.folk.faded.1
script:
  * A grey, see-through man stands close to the Lamp, holding out his hands as if to a stove. He is one of the Faded: people the white has half erased.
  if q.lst_lamp >= 10
    * This is Josse, the lamp-keeper's husband. He does not turn round. His lips move.
  else
    "Faded man": ... trim it at dusk ... trim it at dusk and fill it at ... at ...
    * He forgets the rest, and starts again from the beginning.

[script lst_rub_halfhouse]
script:
  * The end wall of the half house. You rub it, and a faint drawing shows on the whitewash: the rest of the roof, a second chimney, and a window with a flowerpot.
  "The wall": COOMBE. TWO ROOMS AND A LOFT. BUILT FOR A WEDDING.
  if !lst_rubbed_half
    set lst_rubbed_half
    xp 600
    * The white begins exactly where the drawing ends. When his wife was erased, her half of the house went with her.

# ---------------------------------------------------------- the Long Hearth

[npc lst_rosalind]
name = Queen Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  if !crown_taken
    lst_rosalind: I don't know you, and I'm very busy. If you can fight, see Captain Brask. If you have news from the south, tell the herald.
  elif q.mq09 == 10
    run lst_council
  elif q.mq09 < 40
    lst_rosalind: Go out by the east gate and along the White Road to the monastery. I'd come with you, but everyone in this room has told me I can't.
    lst_rosalind: Bring me back that list, {wren}. I want to know how many of my people I've already lost.
  elif q.mq09 < 70
    if knows_origin
      lst_rosalind: Vesper says you've read your own page. She wouldn't tell me what was on it. She said it was yours.
      lst_rosalind: She's right, so I won't ask. But if it makes you want to walk up that mountain alone, don't. That is an order.
    else
      lst_rosalind: So Sallow is finished? Good. He stood by my father's sickbed and pretended to help. He asked me if I was sleeping.
  elif q.mq09 < 90
    lst_rosalind: Next is the glacier, and the thing that lives in it. After that the way to the mountain is open, and we have to march. I've been afraid of that for a month.
  elif q.mq09 < 100
    lst_rosalind: It's dead. I heard the dogs stop barking. Go to your fire, {wren}. I've kept it ready for you for a week.
    lst_rosalind: Tonight, be with your friends. Tomorrow I'm going to ask a great deal of you, and I'd like you to have slept.
  else
    lst_rosalind: I was nineteen when this started. I'm still nineteen. I checked.
    lst_rosalind: Whatever you decide up there, I'll stand by it. Other people have always tried to decide for me. You never did. You just told me what you'd seen.
    lst_rosalind: Go on up. Caldermark will hold the shoulder of the mountain.

[script lst_council]
script:
  * The Long Hearth is a big old hall with a map-table in the middle. The young woman at the head of it wears riding leathers and a sword. She has no crown.
  lst_rosalind: {wren}! You're thin, and you've been under the world. Sit down before you fall down. That's my first royal order.
  lst_rosalind: Father is dead, and I haven't been crowned. There hasn't been time, and I'm not sure how much of Caldermark is left. So just call me Rosalind.
  if party mari
    * She looks at Mari and sees that she is fading. She does not stare. She bows, as one princess to another.
    lst_rosalind: Princess. I'm told your city is under mine. I'm sorry about the noise.
    mari: You are forgiven. We could hear your bells from below. We liked them.
  lst_rosalind: Here's where we stand. I sent riders to everyone you ever helped and everyone you ever fought beside. I told them the lamplighter was going north, and asked who would come.
  lst_vesper: The Order of Morrow was here already. We came nine years ago, and we have read the names of this town's dead ever since. We will help you, lamplighter. We also look after the White Road.
  if pal_ally_sylvar
    lst_faelar: The Thornwald is here, with two hundred archers. You broke the jars and gave us our memories back. We have not forgotten that we owe you.
    if party elowen
      elowen: Warden-Captain. I thought the Reeve would forbid it.
      lst_faelar: The Reeve remembered my name, Ashbough. Then she remembered her daughter's, and she wept. Then she told us to go.
  else
    lst_rosalind: The Thornwald isn't coming. My rider says they were kind, gave her tea, and asked her three times why she was there. They've forgotten everything. I can't even be angry.
    if party elowen
      elowen: They chose to forget, and we let them. I said then that I understood. I am not sure I do now.
  if pal_ally_dvarrin
    lst_dorrin: Gravenhold is here. I was against it. But the Moot voted to march, and I obey the vote. I had my objection carved in stone and brought it along. It weighs a ton and a quarter.
    if party brakka
      brakka: UNCLE! You came! And you hauled a rock all the way up here to say you didn't want to!
      lst_dorrin: Stop grinning, niece. The law is the law.
  else
    lst_rosalind: Gravenhold has shut its gates. They sent us a stone slab. All it says is "WE ARE STILL HERE". I've put it by the door. People touch it for luck.
    if party brakka
      brakka: He did it. He actually bricked up the mountain. ... Fine. FINE. Then I'm the whole Dvarrin army. I'm loud enough.
  if pal_ally_qasreth
    lst_idris: The Sunscript Dominion is here, with four hundred scribes and a thousand lances. The Calligarch signed the order herself. You saved our Library, and Qasreth pays what it owes.
    if party saffi
      saffi: Idris. She sent YOU. She only sends you when she isn't sure a thing will work.
      lst_idris: She also gave me a letter for you, Highness. I am to hand it over only if we win. It is a long one.
  else
    lst_rosalind: Qasreth sends a very polite no. The Library burned, and the Calligarch needs every scribe to rebuild it. I understand her. I still wish she'd come.
    if party saffi
      saffi: We weren't fast enough. I wasn't. I know exactly how many scrolls burned, and I won't forget it. ... But I'm here. That's one Qasrethi, and I'm very good.
  if pal_ally_flag
    lst_marisol: And the Blotted Flag, my loves! Eleven ships' crews, and every whaling-iron on the coast. This one treated me fairly, so I owe them a war.
    if party nib
      nib: Admiral! Nib did not steal the thing. You know the thing. Nib did not steal it.
      lst_marisol: Nib, my duck, if I get it back after the war I won't ask questions. Come here. It's good to see you.
  else
    lst_rosalind: The corsairs stole my rider's horse, sold it back to her, and sent their best wishes. I'm told that means no.
  if allies >= 4
    lst_rosalind: I asked five peoples for help, and almost all of them came. We've had to borrow chairs.
  elif allies >= 2
    lst_rosalind: It's not everyone I asked, but it's enough to try with.
  else
    lst_rosalind: So we have monks, my household guard, and you. Don't look like that. I'm very glad to have you.
  lst_rosalind: Now the bad news. Captain Brask sent forty soldiers up that mountain in the autumn. Twelve came back, and they couldn't remember the other twenty-eight. An army can't fight if its people keep being erased.
  lst_vesper: The Order can help with that, and so can you. Our monastery keeps the true list. It holds the name of everyone who was ever erased. It is written in ash-ink, which the enemy's knife cannot see.
  lst_vesper: A name is very hard to erase while someone is reading it aloud. With that list, we can read this whole army up the mountain, name by name, and keep them safe.
  lst_vesper: But we have heard nothing from the monastery for two weeks. The Abbot is there. He left word in spring: "When the blank sheet comes, send it to me. There is a page here that I may only give by hand." I think that is you.
  choice
    "Then I'll go and get it."
      lst_rosalind: Thank you. I had a speech ready in case you said no.
    "A page. For me. Of course there is."
      lst_rosalind: I know. People always have something to tell you, and it's always at the far end of a dungeon.
    "Where?"
      lst_rosalind: Straight to the point. Good.
  lst_rosalind: Take the east gate and follow the White Road. It's four leagues, through what used to be the March of Farrow. The monks keep lamp-posts along it. The monastery is just past the fourth league.
  lst_vesper: Take this lamp. Its wick is made from the ash of lists we have read. It keeps the white back a little way.
  give asm_ash_lamp
  if pal_ally_sylvar
    lst_faelar: My wardens have cleared the ditch on the second league. That part of the Road is safe now.
  lst_rosalind: Rest first, if you need to. Berta's inn is the one with the lamp over the door. Most doors here have a lamp, but hers is the one that's open.
  quest mq09 20

[npc lst_vesper]
name = Sister Vesper
sprite = char.monk
face = face.folk.monk.5
script:
  if q.mq09 < 20
    lst_vesper: Speak to the Queen first. This is her hall.
  elif !knows_origin
    lst_vesper: I kept the southern lists under Abbot Ferrun for thirty years. I never saw the page he means. I think he kept it under his pillow. He said it was always warm.
  elif q.mq10 == 0
    lst_vesper: You have your page with you. I can feel the warmth of it from here.
    lst_vesper: I will tell you what we believe. When you die, Morrow reads your life from beginning to end, and pays attention to every word. That is all we promise. I think it is a great deal.
    lst_vesper: But you have no page in her book. I have looked twice. So I can tell you nothing at all, and I am not used to that.
  else
    lst_vesper: I will be at the second camp, as high as they can carry an old woman. I will have hot water ready when you come down. If you do not come down, I will read your name every night.

[npc lst_faelar]
name = Warden-Captain Faelar
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.3
script:
  lst_faelar: Among the Sylvar, a council can last a whole season. This one took a morning. I am impressed.
  if q.mq09 >= 90
    lst_faelar: The great white one is dead? Then the weather will change. You will have real snow tomorrow.
  elif q.mq09 >= 20
    lst_faelar: The second league is clear. We could not clear all four. Past the third lamp we keep losing our way. They say you will not.

[npc lst_dorrin]
name = High Graver Dorrin Flintlaw
sprite = char.dorrin
face = face.dorrin
script:
  lst_dorrin: I said we should shut the gates. I lost the vote, four hammers to three, and now I'm standing in the snow at my age. I still say I was right.
  lst_dorrin: But I saw something on the road north. A village with one wall left, and on it someone had written in chalk: "we were here." Chalk washes off. They wrote it anyway.
  lst_dorrin: I had my masons cut it into the stone. It took an hour. The whole column stood about in the snow and waited.
  if party brakka
    brakka: You old softie. You did that for strangers, and for free.
    lst_dorrin: I sent the Moot the bill. Don't fuss.

[npc lst_idris]
name = Scribe-General Idris al-Katib
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.3
script:
  lst_idris: I have commanded the Calligarch's scribes for twenty years. This is the first time she has sent us to a war.
  if q.mq09 >= 60
    lst_idris: The Bleach is dead. Officially I have no feelings about it. But he told a woman who loved her library to burn it, and I was in the room. I shall have a small drink tonight.
  else
    lst_idris: They say Brother Sallow is somewhere in this country. If you meet him, lamplighter, his helpers will not be able to come to him. We have written a ward to stop them.

[npc lst_marisol]
name = Admiral Marisol Vance
sprite = char.marisol
face = face.marisol
script:
  lst_marisol: Look how serious they all are. A Dvarrin, a Sylvar, a scribe and a nun. It sounds like the start of a joke.
  lst_marisol: I'll tell you why I came, lamplighter. I've run away from trouble all my life. Then I heard this Vael means to rub out the sea, because it made his little girl sad.
  lst_marisol: Well, he can't have it. I keep my ships there.
  if q.mq09 >= 70 and q.mq09 < 90
    lst_marisol: My harpoons are on the ridge over that glacier. When you go in after the big one, don't worry about the little ones. We'll take care of them.

[npc lst_herald]
name = Fenwick, Herald
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  lst_herald: I am the herald of the royal court of Caldermark. At the moment the court is that table. I announce people to it, even when they are already there.
  if q.mq09 >= 100
    lst_herald: I have been practising how to announce you when you come back down. I have three versions, and I have written them all out so that I cannot forget them.
  else
    lst_herald: The late King used to say a kingdom is the things people do without being told. So I polish the door-handle every morning.

# ------------------------------------------------------------------- the inn

[npc lst_berta]
name = Berta Holloway
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if q.mq10 >= 10 and q.col_cairn == 0
    lst_berta: You're going up the mountain. The whole town knows, and we've made a collection.
    lst_berta: Not money. Keepsakes. The monks say there's a cairn below the top, a pile of stones where people leave things. We'd each like to send something, and we'd like you to carry it.
    lst_berta: Here's mine. This spoon has fed everyone who ever sat in this room. Henna at the Lamp-house has something too. So has Ines the map-maker, and the old soldier in the corner here. Go and ask them.
    give col_token_spoon
    quest col_cairn 10
    end
  lst_berta: Welcome to the Last Lamp. We've got a Last Baker as well. He's not very good, but he's the only one.
  if q.mq09 >= 90 and q.mq09 < 100
    lst_berta: You won't want a bed tonight. You've got your own fire to go to. I sent a ham over.
  choice
    "A room, please."
      inn 60
    "Does anyone play cards?"
      lst_berta: Old Captain Orrel plays Blot every night. Bring a full purse.
      cards orrel
    "What's the news?"
      if q.mq09 < 20
        lst_berta: Everyone's talking about you. Before that it was whether the well tasted funny.
      elif q.mq09 < 60
        lst_berta: They say the monastery bell hasn't rung for two weeks. It rings for the dead, so it ought to have. I think something's wrong up there.
      elif q.mq09 < 90
        lst_berta: They say there's a thing in the ice north-east, and it's huge. Captain Brask won't let her lookouts watch it for longer than a count of ten. After that they start to forget who they are.
      else
        lst_berta: Tomorrow, but nobody will say so. They talk about the day after. Four people have booked my good room for the day after.
    "Nothing, thanks."

[npc lst_tansy]
name = Tansy Rue
sprite = char.bard
face = face.folk.bard.4
script:
  lst_tansy: I sing ballads. All my songs have started losing verses, so I came north to find out why.
  lst_tansy: Take "The Miller's Three Daughters". There are only two daughters in it now, and nobody notices but me. It scares me.
  if party nib
    nib: Nib knows a song with forty houses in it. Every verse is the same, so nobody can lose one. It is a very stupid song.
    lst_tansy: ... That's clever. I might try that.
  if q.mq09 >= 100
    lst_tansy: I've started a song about you. I've written it down in four different places, so it can't get lost. Please come back alive. I want a happy ending.

[npc lst_oldsoldier]
name = Serjeant Dunmore
sprite = char.knight
face = face.folk.knight.3
script:
  if q.col_cairn == 10 and not has col_token_tag and !col_tokens_laid
    lst_oldsoldier: Berta's told you, then. Aye. Here.
    lst_oldsoldier: It's a beard-tag. The Dvarrin carve their promises on them. A sapper gave it to me when he died, on the retreat from Greywatch. I can't remember his name. He asked me to put it somewhere it would stay.
    lst_oldsoldier: It's blank now. The words went when his law was erased. But he wanted that promise kept, so please put it on the mountain.
    give col_token_tag
    end
  lst_oldsoldier: I was at Greywatch, in the retreat. I don't like to talk about it.
  if party corwin
    * The old serjeant looks at Corwin. Corwin looks at the table.
    lst_oldsoldier: Commander.
    corwin: Dunmore. I'm not a commander now. I resigned.
    lst_oldsoldier: I was there. You came last over the bridge, holding them off with a broken shield-arm. You gave the order because you'd been given it. I've had nine years to decide who I blame, and it isn't you.
    corwin: ... Can I get you another, Dunmore?
  else
    lst_oldsoldier: We left a village behind. We were ordered to. I hated the knight who gave the order for a year. Then I saw him in Brindleford, asleep on a table.

[npc lst_cook]
name = Fonz Marrow
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  if q.lst_stew == 0
    lst_cook: Don't touch that. Don't touch that either. You're the lamplighter? Good. You look hungry.
    lst_cook: The Queen wants a supper for the whole town before the march, all from one pot. I'm using my mother's recipe. It's on that board by the hearth, and it's called "For when everybody is coming".
    lst_cook: But the last line's gone white. I've made it six times without that line, and it doesn't taste right. I can't remember my mother's face either. I try not to think about it. I've forty pounds of turnip to peel.
    choice
      "Let me look at the board."
        lst_cook: Please do. Try rubbing it with your sleeve. They say lost words come up for you.
        quest lst_stew 10
      "Turnip can't be that hard."
        lst_cook: Out.
        lst_cook: ... No. Stay. Go and look at the board by the hearth. If you can read the missing line, you can say what you like about my turnip.
        quest lst_stew 10
  elif q.lst_stew == 10
    lst_cook: It's the board by the hearth. Put your hand on it. I'll be here, peeling.
  elif q.lst_stew == 20
    lst_cook: "And one thing a stranger brings, whatever it is, and you don't complain."
    lst_cook: That's it? That's the LINE? I've been looking for a spice for nine years!
    lst_cook: Well, you're a stranger. What have you got?
    choice
      "Travel bread." if has travel_bread
        take travel_bread
        lst_cook: Road bread. It's very hard, but it'll thicken the stew. ... Oh. Oh, that IS it. That's how she made it!
      "Strong tea." if has strong_tea
        take strong_tea
        lst_cook: Tea. In a stew. I'm not complaining, it says not to. ... Huh. It's a little bitter. That's what was missing!
      "Water from a well that flows upward." if has well_water
        take well_water
        lst_cook: Upward? I won't ask. ... It tastes just like when I was small. That's it. That's her stew!
      "All I have is a story."
        * You tell him where you have been while he stirs: Hollowmere, the bridge, the forest, the desert, the sea, and the other side of the world. He listens to all of it.
        lst_cook: That'll do. ... It does taste different. I don't know how. I only stirred it.
    if party brakka
      brakka: Is there meat in that? I can't smell meat. A stew needs meat.
      lst_cook: It says "you don't complain".
      brakka: I'm not complaining. I'm raising an objection. That's different.
    lst_cook: Sit down. The first bowl's yours.
    heal
    give seed_life
    xp 2500
    quest lst_stew 100
  else
    lst_cook: I've carved the line back into the board, so it won't go again. A Dvarrin showed me how to hold the chisel.

[script lst_rub_recipe]
script:
  * A recipe is burnt into a pine board. FOR WHEN EVERYBODY IS COMING. Turnip, barley, a ham hock, and a long list after that. The last line is gone. There is only bare pale wood.
  * You rub it with your hand. Dark letters come up in the wood.
  "The board": AND ONE THING A STRANGER BRINGS, WHATEVER IT IS, AND YOU DON'T COMPLAIN.
  if q.lst_stew == 10
    quest lst_stew 20
    * Below it, in smaller letters: "that means you, Alphonse."

# ----------------------------------------------------------------- the shops

[npc lst_wilmot]
name = Wilmot Ash
sprite = char.merchant
face = face.folk.merchant.3
script:
  lst_wilmot: This is Ash's Necessaries. The sign used to say "and Luxuries", but I ran out of those.
  if q.mq10 >= 10
    lst_wilmot: My nephew Tam's taken a mule up the mountain behind your lot. If you see him, he's to sell to you at cost. Tell him I said so.
  choice
    "Let's see what you have."
      shop lst_general
    "How do goods get here at all?"
      lst_wilmot: There's one road south, and carters still use it. Each one tells me about a village that isn't there any more. My books say I sold candles to those places for years, and I've never heard of them.
    "Nothing."

[npc lst_dorcas]
name = Dorcas Penn
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if q.lst_letters == 0
    lst_dorcas: Yes, there's post, even here.
    lst_dorcas: But I've a drawer full of letters I can't deliver. The sender's name has gone white on every one, and people won't take a letter from nobody.
    lst_dorcas: They say you never forget anyone. Maybe they'll listen to you. Take these three. Give them to the right people, and stay until they've read them.
    give lst_letter_amity
    give lst_letter_hroda
    give lst_letter_whoever
    lst_dorcas: One's for Sister Amity at Morrow's Rest. One's for Hroda Vann at the forge. The last one only says "To Whoever Remembers". I've had it for six years. I think it's for you.
    quest lst_letters 10
  elif q.lst_letters == 10
    if lst_letter_a and lst_letter_h and lst_letter_read
      lst_dorcas: All three? Delivered, and read? Don't tell me what was in them, that's private. Just tell me they were opened.
      * You tell her they were opened.
      lst_dorcas: Forty years I've been a postmistress. I've a whole drawer of letters nobody would open. These are the first three that ever got through. Thank you.
      lst_dorcas: Here. This is the postage money from six years of letters I couldn't deliver. I kept it separate. You've earned it.
      gold 1200
      give seed_wit
      xp 3500
      quest lst_letters 100
    else
      lst_dorcas: Amity is at the chapel. Hroda is at the forge. And I think the one with no name is for you. Go on, open it.
      if has lst_letter_whoever
        choice
          "Open the third letter."
            run lst_letter_open
          "Not yet."
  else
    lst_dorcas: I've sorted the rest of the drawer. If things go well tomorrow, maybe I can deliver those too.

[script lst_letter_open]
script:
  take lst_letter_whoever
  * The seal is plain candle-wax. The paper inside is small and folded many times.
  "The letter": To whoever remembers. I do not know if there is such a person. The monk says there may be one day, so I am writing this.
  "The letter": We are the village of Farrowdean, in the March. There are eighty-one of us. The white came up the east field on Tuesday. The Hallets' farm is gone, and my husband says there were never any Hallets. I have their butter-dish in my hand.
  "The letter": I think by Thursday I will have forgotten too. So here it is. We had a fair at midsummer with a greased pole. There was a pear tree on the green. My name is Annis Voss, and I made the best plum cheese in the March.
  "The letter": Tell them we were here. That is all. You need not be sad. Only tell them, and do not forget the plum cheese.
  set lst_letter_read
  if party mari
    mari: We did that too, at the end, in Asterane. We wrote small letters and gave them to anyone who was leaving. I never heard that one arrived.
  * There is a woman from Farrowdean in this town. She is usually near the Dvarrin fires.

[npc lst_tolley]
name = Mrs Tolley
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  lst_tolley: I'm buying candles. I buy a dozen a week. I don't know why. I've got a good lamp.
  lst_tolley: I put one in the back window every night. I don't know who it's for. One night I didn't, and I couldn't sleep. I felt I'd left someone out in the dark.

[npc lst_hroda]
name = Hroda Vann
sprite = char.smith
face = face.folk.smith.4
script:
  if has lst_letter_hroda
    * She takes the letter with her tongs, out of habit, and then with her hand.
    lst_hroda: No sender. It's heavy. ... It's a medal from the Greywatch garrison. And a note: "Mam. I've put Kit with the carter. He's three. He likes the bellows. Don't tell him I was a soldier, tell him I was tall."
    lst_hroda: I don't have a daughter.
    lst_hroda: But a carter left Kit on my step nine years ago. He walked straight to the bellows. And I wash a second cup every night, and I never knew why. The boy's got my nose. I always wondered about that.
    lst_hroda: ... Tall. Aye. She would be. Kit! Come here. No, you're not in trouble. Come here and stand up straight a minute.
    scene walk lst_kit 8,4
    scene face lst_kit 5,2
    take lst_letter_hroda
    set lst_letter_h
    end
  lst_hroda: Vann and Vann. I make swords and axes. My brother makes armour. We argued once about which matters more, so now there's a counter down the middle.
  choice
    "Show me the weapons."
      shop lst_arms
    "Can you make anything better than this?"
      lst_hroda: Better than what's on that wall? No. Nobody can now. The best weapons are old ones. You'd have to find them up the mountain, in the ice, or down under the monastery. If you do, I'd love to hold one.
    "Nothing."

[npc lst_hrolf]
name = Hrolf Vann
sprite = char.smith
face = face.folk.smith.3
script:
  lst_hrolf: Has my sister told you she makes the weapons? Armour's what keeps you alive.
  if party corwin
    corwin: That's the old Caldermark pattern. I haven't seen a gorget like that since they changed the rules.
    lst_hrolf: They changed it to save tin, Ser. I didn't. It still has to cover your throat.
  choice
    "Show me the armour."
      shop lst_armour
    "Any advice for the white?"
      lst_hrolf: Buy a Blank Ward, if you can pay for it. Steel stops teeth, but it won't stop you being erased. I sold a man my best armour once. I've still got his measurements, but I can't remember who he was.
    "Nothing."

[npc lst_kit]
name = Kit
sprite = char.child_m
face = face.folk.child_m.3
script:
  if lst_letter_h
    lst_kit: Gran says I'm to stand up straight. She says my mam was tall. I'm not tall YET. Gran says I will be.
  else
    lst_kit: I do the bellows. I've always done the bellows. I think I was born doing the bellows. Mistress Vann says I wasn't.
  if party brakka
    brakka: Elbows IN, boy. Slow and steady. There! Hear that? That's a proper fire.

# ------------------------------------------------------------- the Lamp-house

[npc lst_henna]
name = Henna Lightbody
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  if q.col_cairn == 10 and not has col_token_wick and !col_tokens_laid
    lst_henna: Is this for the cairn? Then take this. It's the end of the old wick. It burned every night, and we're still here. I'd like the mountain to have it.
    give col_token_wick
    end
  if q.lst_lamp == 0
    lst_henna: You're a lamplighter. I could tell, you looked at the lamp before you looked at me. Who taught you?
    choice
      "Osric Vane's. Of Hollowmere."
        lst_henna: Vane. The professor who gave it all up to light lamps in a village? We heard about him even here. People said he'd wasted himself. I never thought so.
      "It's a long story."
        lst_henna: Then tell me another time. Let me show you my lamp.
    lst_henna: This is the Lamp of Lastlight. It was here before the town. The white can't come near its light. It stops forty yards past the edge. I've measured it.
    lst_henna: But the wick's nearly finished. It's a special kind, made with ash from the monks' read lists. There's a waystone lamp on the second league of the White Road. A spare wick should be coiled up in its base.
    lst_henna: Bring me that wick, and the Lamp will keep the white forty yards further away.
    quest lst_lamp 10
  elif q.lst_lamp < 100
    if has pal_ash_wick
      run lst_lamp_choice
    else
      lst_henna: Go to the second league of the White Road. Look for a coil of white braid in a waystone. Mind your fingers, it's sharp.
  elif lst_lamp_bright
    lst_henna: Eighty yards now. I've measured it. Pip can go as far as the old kennel, and his mother can still see him.
    lst_henna: I still look for Josse at dusk. Then I remember he's gone where you said, with the lamps, and that man Vane looks after them. I hope he wipes his feet.
  else
    lst_henna: Still forty yards. And Josse is still there every night, warming his hands. I know he isn't really my husband any more. I like to sit with him anyway.

[script lst_lamp_choice]
script:
  * Henna takes the coil of white wick and weighs it in her hand.
  scene walk lst_henna 8,7
  * She does not go to the Lamp. She goes to the door and looks out.
  lst_henna: Before I thank you, I should tell you what this will do.
  lst_henna: There's a grey man who stands by my lamp every night and says half a sentence. That's Josse, my husband. He kept this lamp for thirty years. Then the white took him, and that's all that was left.
  lst_henna: The old wick is dim, so he can bear it. This one burns white, and the Faded can't stand in a light like that. He'll be gone from here, to wherever they go.
  if crown_taken
    * You have been there. On the Verso, the other side of the world, Osric walks among the erased every dusk and lights the lamps.
  choice
    "Fit it. He'll go to a place with lamps. I've seen it."
      lst_henna: You've SEEN it? ... I believe you.
      lst_henna: He used to say "trim it at dusk and fill it at dawn" every night as he went up. For thirty years. I'll say it for him tonight. Then I'll fit your wick.
      if hour < 17 or hour >= 20
        time until 18
      warp lst_town 22,7
      scene face hero 26,6
      scene come lst_henna 24,6
      scene emerge lst_faded_man 26,6
      lst_henna: Trim it at dusk and fill it at dawn.
      * The grey man looks up. He says it with her, to the end.
      fx flash
      scene fade lst_faded_man
      * The Lamp of Lastlight burns white. There is nobody at it but Henna.
      take pal_ash_wick
      set lst_lamp_bright
      give dawn_ward
      gold 1500
      rep monks 5
    "Keep the old wick. Forty yards has done so far."
      lst_henna: Thank you. I couldn't have said it myself.
      lst_henna: But you keep the new wick. If it's in the house, I'll feel I ought to fit it.
      lst_henna: And take these seeds. Josse grew them on the windowsill.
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
    * Sister Amity reads the letter standing up.
    lst_amity: "Dear Am. They've put me on the north picket. It's only cold. Keep my good boots, I'll want them at Candlemas. Your loving brother." The name at the end has gone white.
    lst_amity: I haven't got a brother. I'd know.
    * She turns the letter over.
    lst_amity: ... That's my writing. On the back. "KEEP THIS. YOU WILL NOT KNOW WHY." I knew I was going to forget him.
    lst_amity: There's a pair of man's boots under my bed. I oil them every Candlemas. I never knew why. They're his.
    take lst_letter_amity
    set lst_letter_a
    end
  if q.lst_mask == 0 and crown_taken
    lst_amity: This is Morrow's Rest. I nurse the Faded, the people the white has half erased. Nobody else will sit with them.
    lst_amity: Can you help me with something? Someone's been taking things from my stores. A bandage, bread, a blanket. Three nights in a row. It isn't rats. They left everything neatly folded.
    lst_amity: Look behind the last bed on the right, by the wall. I haven't looked. If I find someone, I have to report it. I'd rather you went.
    quest lst_mask 10
  elif q.lst_mask == 100 and !lst_edda_gone
    lst_amity: Edda sits with the Faded at night now. She's good with them. She nearly became like them herself. She tells them their names, the ones we know, over and over.
  elif q.lst_mask == 100
    lst_amity: The captain has the girl locked in the gatehouse. She's fed and warm, and I take her bread. I would rather have kept her here with me.
  else
    lst_amity: These two were soldiers. I think that one was a mother. She folds the same blanket all day. The Abbot says they don't suffer. I'm not so sure.
    lst_amity: When you're up on that mountain, please remember these people too. They aren't dead and they aren't alive. Whatever you do, help them if you can.

[npc lst_patient]
name = A Faded Woman
sprite = char.faded
face = face.folk.faded.5
script:
  * She folds a blanket into quarters. Then she shakes it out and folds it again.
  "Faded woman": ... corners to corners, and then you ... corners to ...
  if party elowen
    elowen: I know how this begins. You forget the small things first, like how you fold and how you sign your name. The large things go later.
    elowen: It has started in me too. I am not as far along as she is.

[npc lst_greyman]
name = A Faded Soldier
sprite = char.faded
face = face.folk.faded.3
script:
  "Faded soldier": Second company ... hold till relieved ... hold till ...
  if party corwin
    corwin: You're relieved, soldier. This is Commander Hale. Stand down.
    * The grey man's shoulders drop a little. It is the first time he has moved in nine years.
    corwin: ... Nobody told them. Nine years, and nobody told them.
  else
    * He stands to attention at the foot of his bed. His boots have worn two marks in the floor.

[npc lst_edda]
name = Edda
sprite = char.redactor
face = face.folk.redactor.2
script:
  if q.lst_mask == 10
    * Someone is hiding behind the last bed. It is a girl of about sixteen in a white robe. She has a blank white mask in her lap. She is a Redactor, one of the people who erase things for Vael.
    lst_edda: Don't shout. Please. If you shout, the captain will come, and she hates people with masks.
    lst_edda: I ran away from the camp on the fourth league. They make the new ones do a test, to show it doesn't hurt. You pick one thing you love, and the Hierophant takes it out of your memory. Then you say thank you.
    lst_edda: I picked my mother. I didn't think they could really do it. They did, and I said thank you, and I meant it. It didn't hurt at all. That's what scared me. So I ran.
    lst_edda: I know I had a mother. I think she used to sing, because I know songs I never learned. I want to miss her, and I can't. Is that mad?
    if party nib
      nib: Not mad.
      * Nib says nothing else. He sits very still.
    choice
      "I'll speak for you to the captain."
        lst_edda: She won't listen. But nobody's ever offered before. Thank you. I'll wait here.
        quest lst_mask 20
      "You're a Redactor. The captain should know."
        lst_edda: Yes. I understand. I'd have said the same about you, a month ago.
        scene come lst_capt 10,6
        * Captain Brask looks at the girl, and then at the mask. She puts a blanket round her.
        lst_capt: Nobody's going to hurt her. We're not Redactors. But she stays locked up.
        scene leave lst_edda
        scene leave lst_capt
        set lst_edda_gone
        gold 600
        xp 1500
        quest lst_mask 100
  elif q.lst_mask == 20
    lst_edda: Have you asked the captain yet? ... No. I'll wait here. I've nowhere else to go.
  else
    lst_edda: The password on the fourth league is "stet nihil". It means "let nothing stand". Say it and they'll let you by. They think only their own people know it.
    lst_edda: I sit with the woman who folds blankets. We don't know her name, so I gave her one. I say it to her every night.

[script lst_mask_brask]
script:
  lst_capt: You've found Amity's thief. I've known about her for three days. I was waiting to see who Amity would send.
  lst_capt: She's a Redactor, {wren}. Only a novice, but still. I lost twenty-eight soldiers up there, and I can't even remember them. Give me a reason I can tell my guards.
  choice
    "She ran away because it didn't hurt. She wants her memories back."
      lst_capt: ... Huh.
      lst_capt: Then she's not like the rest of them. All right. That's a reason.
    "She knows the fourth league. Passwords. Numbers."
      lst_capt: That doesn't make her safe. But it's useful, and I need all the help I can get.
    "Because you don't hang children, Captain."
      lst_capt: No. I don't. Thank you for saying it.
  if party corwin
    corwin: Captain. That girl was given an order and walked away from it. I'd have her in my company.
    lst_capt: Ser. ... You haven't got a company.
  lst_capt: She works for Amity, and she sleeps where Amity can see her. I'm locking up the mask. If she tells you anything about the Road, she tells me too. Go and let her know before I change my mind.
  warp lst_chapel 12,6
  scene face hero 12,7
  * Edda was so sure it would be bad news that she needs a moment to believe you.
  lst_edda: Then I owe you. There's a gate on the fourth league, with a paladin and two Hierophants. Say "stet nihil" when they stop you. It means "let nothing stand". They'll think you're one of them and let you through.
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
  lst_coombe: Mind the wall. People walk into it. They expect the house to be bigger. I don't know why. It's always been this size.
  lst_coombe: One room and half a loft. It's a house for a man on his own. I built it for... I built it.
  if lst_chair2
    * You say her name. Nell. He repeats it slowly.
    lst_coombe: Nell. No, I don't... no. But say it again. I don't know anyone called that. But it feels as if I've said it many times.
  else
    lst_coombe: I put out two cups every morning. It's just a habit. I drink one, and I pour the other out on the step. Odile sweeps it away and doesn't say anything.

# ----------------------------------------------------------- the map-maker

[npc lst_ines]
name = Ines Quill
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.col_cairn == 10 and not has col_token_stake and !col_tokens_laid
    lst_ines: Is this for Berta's cairn? Then take this stake. It's from the north boundary of the March of Farrow, which is gone now. Put it at the top, where my map stops.
    give col_token_stake
    end
  if q.pal_map == 0
    lst_ines: Don't lean on that, it's wet. I have to redraw the north edge every morning, because it keeps moving.
    lst_ines: I'm Ines Quill, and I make maps. I'm mapping the white. If we want to fight it, we need to know where it is and where it's going.
    lst_ines: I can only see it from the town wall, and you're going much further. I need you to look at the edge of the white from three places: the monastery, the mouth of the Frozen Sentence, and as high up Colophon as you can stand. Then tell me its shape. Is it straight?
    choice
      "I'll tell you what I see."
        lst_ines: Thank you. That's all I need.
        quest pal_map 10
      "Is it straight? What sort of question is that?"
        lst_ines: One that's kept me awake for a month. Nothing in nature is straight. Go and look, and then tell me I'm wrong.
        quest pal_map 10
  elif q.pal_map == 10
    if pal_road_walked and pal_fs_entered and col_camp1_reached
      * You tell her what you saw from the three places. She marks them on the map. Then she lays a ruler across the sheet, and it fits exactly.
      lst_ines: There. I was right. It's a STRAIGHT LINE.
      lst_ines: The white isn't spreading like a flood. It goes from left to right. Then it drops down a little and goes from left to right again. Line by line, from the top of the page to the bottom.
      lst_ines: Somebody is up there erasing the world one line at a time, very carefully. He isn't angry. Angry people don't work in neat lines.
      if dele_dead
        lst_ines: And look, the lines are getting slower. Every time you beat one of his people, he has to do more of the work himself. He's getting tired.
      lst_ines: Take this. I won it from a surveyor in Port Sable. He bet me that nobody could map the north edge.
      give lucky_coin
      give seed_luck
      xp 4500
      quest pal_map 100
    else
      lst_ines: I need you to look from three places: the monastery, the mouth of the Frozen Sentence, and the first good shoulder of Colophon. Tell me the shape of the edge from each one.
      if pal_road_walked
        lst_ines: You've done the monastery already. Go on to the next one.
  else
    lst_ines: I've started a new map. I've left the north edge empty. I'm hoping you'll have something for me to draw there after tomorrow.
