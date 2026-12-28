# Quire 8, The Back of the Page: the Well-foot and Lamptown.

[quest mq08]
name = The Back of the Page
past = You crossed to the Verso, the other side of the world. Osric was alive there. Mari led you to the Palimpsest Crown, but Vael took it.
kind = main
region = The Verso
level = 30
stage 10 = Hesper's key opens the oldest well, on Candlewick Green. The well leads to the other side of the world. Stand at it and turn the page over.
stage 20 = This is the Verso, the other side of the world, where erased people go. Follow the lamps east from the Well-foot to their town.
stage 30 = Osric is alive, and he runs the town. Speak with him in the Lamp-house of Lamptown.
stage 40 = Every evening a pale girl comes to Lamptown's south gate and watches the lamps being lit. Osric says she is waiting for someone who cannot be read. Go and meet her.
stage 50 = Go with Mari to Asterane-Beneath, south of Lamptown. In the Hall of Drafts, under the Palace of the Scribes, you can read the true story of the city.
stage 60 = Mari sealed the Deep Margin with a secret word. She wrote it in a letter and never sent it. Find her letter in the Archive of Unsent Letters, far to the west of Lamptown.
stage 70 = Carry Mari's letter to the gate of the Deep Margin, in the dark country far south of Asterane. Mari can read the word there.
stage 80 = The seal is open. Go down through the Deep Margin to the Binding. Oblivar, the sixth god, is kept there, and the Crown is hidden there.
stage 90 = You have spoken with Oblivar. Now the Warden of the Margin stands between you and the Crown.

[item vrs_upward_water]
name = Cup of Upward Water
kind = key
price = 0
desc = Water from Tobin Reed's well on the Verso. It floats at the top of the cup.

[item vrs_oak_leaf]
name = Leaf of the Moot Oak
kind = key
price = 0
desc = One green leaf. Its veins spell the names of everyone who ever carved a name in the oak's bark.

[item vrs_osrics_lamp]
name = Osric's Second-best Lamp
kind = charm
price = 0
res = 6
spd = 2
resist = blank
desc = Osric looked after this lamp himself. It stays lit even where the Fading is strong.

[item vrs_maris_letter]
name = Mari's Unsent Letter
kind = key
price = 0
desc = Addressed "To my mother the Empress, to be opened when it is safe." It is two thousand years old.

[item vrs_crown]
name = The Palimpsest Crown
kind = key
price = 0
desc = A plain grey circlet. Only someone whose name cannot be read by magic can wear it.

[item vrs_letter_child]
name = A Child's Letter to the Sixth
kind = key
price = 0
desc = In a child's round Asteranean letters: "To the one who said No. Thank you. I hope it is not too dark where they put you."

[item vrs_letter_varro]
name = The Strategos's Apology
kind = key
price = 0
desc = A letter in a general's neat writing. It is addressed to Her Serenity the Princess-Scribe, and was never sent.

[item vrs_bell_clapper]
name = Bronze Bell-clapper
kind = key
price = 0
desc = A small clapper from a bell, green with age and shaped like a tadpole. It was posted, but there is no name on it.

[shop vrs_general]
name = Finch & Nobody, Sundries
items = travel_bread tincture salve draught sovereign_remedy ink_vial ink_flask well_water smelling_salts phoenix_quill antidote eyewash lozenge panacea camp_kit

[shop vrs_armoury_shop]
name = The Armoury of Lamptown
items = sword_7 knife_7 bow_7 maul_7 heavy_7 light_7 staff_7 robe_7

# ---------------------------------------------------------------- arrival

[script vrs_arrive]
script:
  if !vrs_arrived
    set vrs_arrived
    fx page
    title "Chapter Eight" "The Back of the Page"
    set chapter 8
    * You climbed down a well, but now you are climbing up out of one. The bucket beside you is full, and its water is running up the rope.
    * The ground is as pale as paper. The sky is black, with faint lines across it. The small bright lights high above are not stars. They are wells, seen from below.
    if party saffi
      saffi: We're on the other side of the world! Nobody at the Athenaeum is going to believe me. Except ... there's no Athenaeum any more.
    if party corwin
      corwin: Hm. I've woken up in worse places. Not many.
    if party elowen
      elowen: The trees here grow with their roots in the air. They were erased, but they are not dead.
    if party brakka
      brakka: The stone's the wrong way round. Look at it! If I carved this, the letters would show on the other side. ... Oh. OH. So that's where ghost-text comes from!
    if party nib
      nib: Nib has been in many places where Nib should not be. But Nib feels at home here. Nib does not know why.
    if q.mq08 == 10
      quest mq08 20

[npc vrs_tobin]
name = Tobin Reed
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if !vrs_met_tobin
    set vrs_met_tobin
    * An old man is drawing water. He lowers an empty bucket, and the water runs up the rope to meet it.
    vrs_tobin: Mind the edge, it's slippy. It was slippy in the drought of '71 too. You wouldn't think so in a drought, but there's a seep on the north side that ...
    vrs_tobin: Wait. I know that coat. That's Osric Vane's. You're the baby he found in his oil cupboard. {wren}! You came to fetch a bucket for Edda's beans, and I was telling you about '71. I never finished.
    choice
      "Tobin. I remembered you. Nobody else did."
        vrs_tobin: So Osric told me, when he came down. My own neighbours forgot me, but you didn't. Thank you, {wren}.
      "You can finish your story now. I've got time."
        vrs_tobin: Have you? ... No, you haven't. You look like you're in trouble. But it was kind of you to say so. I'll tell you later.
      "Where are we?"
        vrs_tobin: The other side of the world. Osric calls it "the Verso". Everything they erase up there comes down here. Me. My cottage. All of it.
    vrs_tobin: I woke up beside this well with the bucket in my hand. The water runs the wrong way, but I'm used to it now.
    vrs_tobin: You'll want Lamptown. Follow the lamps east. Osric's in the Lamp-house, or up a ladder. He built a whole town for us, {wren}.
  elif q.vrs_tobin_q == 0
    vrs_tobin: Before you go, tell me something, and tell me the truth. Does anybody at home ask after me?
    choice
      "Button does. He sits on your doorstep every day."
        vrs_tobin: ... Button. That daft dog. There's no doorstep there now, and he still sits on it.
        vrs_tobin: I fill his bowl every morning, in my cottage in Lamptown. I know he's not here to eat it. I just like to do it.
      "No. They've forgotten you. I'm sorry."
        vrs_tobin: No. Well, I did ask. Goody Ames listened to my stories for forty years. I thought she might remember.
      "They know something is missing. They don't know what."
        vrs_tobin: Aye. I know that feeling. There are names I can't remember myself.
    vrs_tobin: I've a job for you, if you're going that way. The old Moot Oak came down here the same night as Osric. It's on the green in Lamptown, and it hasn't grown a leaf since. I think it wants water from home, and this is as near as we've got.
    give vrs_upward_water
    quest vrs_tobin_q 10
    vrs_tobin: Don't tip the cup. The water will go up your sleeve.
  elif q.vrs_tobin_q == 30 and has vrs_oak_leaf
    * Tobin takes the leaf and holds it up. The light shines through its veins, and you can read the names.
    vrs_tobin: "T.R. and M.A." ... That's me. That's me and Mabby Ames, the summer before she married the cooper. I'd forgotten I ever carved that.
    vrs_tobin: And there's Osric's. He only carved a lamp. And Edda. And the miller's family, four generations of them. It's the whole village, {wren}. The tree remembered us all.
    choice
      "Keep it, Tobin. It's yours."
        vrs_tobin: I'll press it in the family book. Then there'll always be something here to tell people about Hollowmere.
        take vrs_oak_leaf
        set vrs_leaf_tobin
      "It should go in the Roll, where everyone can read it."
        vrs_tobin: ... Aye. You're right. The village belongs to all of us. Take it to the Roll-house, then. And ask the clerk to write "T.R. and M.A." very small.
        take vrs_oak_leaf
        set vrs_leaf_roll
    quest vrs_tobin_q 100
    give well_water 3
    give seed_life
    xp 900
    vrs_tobin: I drew water for that village for sixty years. This is the first time it's sent me anything back.
  elif q.vrs_tobin_q == 100
    vrs_tobin: Now, the drought of '71. You'll want to sit down. There's a seep on the north side ...
    * It takes a while. It is quite a good story.
  else
    vrs_tobin: Lamptown's east of here. The oak's on the green, in the middle of town. Mind the cup.

[quest vrs_tobin_q]
name = Sixty Years of Water
kind = side
region = The Verso
level = 30
stage 10 = Tobin Reed has given you a cup of water for the Moot Oak, which has not grown a leaf since it was erased. Take it to the Sylvar who looks after the oak on Lamptown's green.
stage 20 = You watered the oak. Speak to Ysolwe again to see what it has grown.
stage 30 = The Moot Oak has grown a single leaf, and its veins spell the names of Hollowmere. Take it back to Tobin Reed at the Well-foot.

[npc vrs_grey_soldier]
name = A man in half a uniform
sprite = char.guard
face = face.folk.guard.3
script:
  if q.vrs_roll_q == 10 and !vrs_roll_1
    vrs_grey_soldier: The clerk sent you, didn't she? For the Roll. I'd give her a name if I had one. I was Faded for about a year, walking up and down a wall. Then somebody erased me, and I woke up here.
    vrs_grey_soldier: There's a badge on my coat. A tower and a bar. Do you know it?
    if party corwin
      corwin: That's Greywatch. The bar means third company. Your serjeant was Marrable.
      vrs_grey_soldier: Marrable. The one who lost his leg. Aye! But I don't remember him ever using my name.
    choice
      "You were at Greywatch. She can put down 'of Greywatch'."
        vrs_grey_soldier: "A soldier, of Greywatch." It's not a name, but it's a start. If somebody comes looking for me, they'll know. Tell her that.
      "Pick a new name. What do you like the sound of?"
        vrs_grey_soldier: ... Wat. I think I had a brother called Wat. Or I was Wat. Tell her Wat.
    set vrs_roll_1
  else
    vrs_grey_soldier: I'm guarding the way in. Nobody ordered me to. I just thought somebody should.

[script vrs_rub_wellfoot]
script:
  * The stone of the well is covered in small writing, by many different people. You take a rubbing, and one line comes out clearly:
  * "Came through 14th of Sowing. Do not know my name. Am told there is soup."
  * Underneath, in Osric's handwriting, with a little lamp drawn beside it: "There is soup. O.V."
  if !vrs_rub_wf_done
    set vrs_rub_wf_done
    add vrs_rubbings 1
    xp 300

[script vrs_lamp_one]
script:
  if q.vrs_lamps == 10 and !vrs_lamp_1
    * The lamp at the Well-foot is out. It has a good wick and plenty of oil.
    choice
      "Draw the caret and light it."
        * You draw a caret, two strokes like a roof. It is the first glyph Osric ever taught you. The lamp lights.
        * You remember being nine years old, on a ladder on Hollowmere green, with Osric beside you. "Not so hard," he said. "You're not stabbing it."
        set vrs_lamp_1
        add vrs_lamps_lit 1
      "Later."

# ---------------------------------------------------------------- Lamptown

[script vrs_lamptown_enter]
script:
  if q.mq08 == 20
    * You see a town, with a street, a green and a row of lamps. The houses come from six different countries, and no two match.
    * Somebody is up a ladder at the first lamp, with a trimming-knife in his teeth. He looks down.
    * The knife falls out of his mouth.
    vrs_osric: {wren}!
    * Osric Vane comes down the ladder much too fast. He misses the last rung and doesn't notice.
    vrs_osric: {wren}! You look terrible. Sit down. Have you eaten?
    vrs_osric: ... No, I suppose we have the end of the world to deal with. Food after that, then.
    choice
      "You were erased. I saw your lamp fall."
        vrs_osric: You did. I'm sorry you had to see that. I'd meant to hand the lamp to you.
      "You've been here the whole time, up a ladder?"
        vrs_osric: Well, when I got here there were two hundred people sitting in the dark. They didn't know their own names, and there wasn't one lamp lit. I had to do something.
      "You've got a lot of explaining to do."
        vrs_osric: I know. Come inside, and I'll start with the easy part.
    if party corwin
      vrs_osric: And you're Corwin Hale. I heard you speak at a funeral once. It was a good speech. Though I hear she wasn't really dead.
      corwin: No. She told me so herself.
    if party saffi
      vrs_osric: And you must be Hesper's student. I can see you've got a hundred questions.
      saffi: How did ... I haven't SAID anything yet.
      vrs_osric: No, but you're about to.
    vrs_osric: Come to the Lamp-house. It's in the north-west corner, by the oak. I'll put the kettle on.
    quest mq08 30

[npc vrs_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  if q.mq08 == 30
    vrs_osric: Sit down. That chair's from Qasreth, the table's from the Deepholds, and the kettle's from Tamsin Vale. Everything in Lamptown was erased from somewhere.
    vrs_osric: The easy part first. When something is erased up there, it isn't destroyed. Not even the gods can do that. It just comes through to this side.
    vrs_osric: The wells that went white, the neighbours nobody remembers, they're all here. The Moot Oak is on my green. Tobin Reed is telling everyone about the drought of '71. There are six hundred and twelve of us, at the last count.
    choice
      "Why didn't you tell me what I was?"
        vrs_osric: Because it's a heavy thing to know. I wanted you to have an ordinary childhood first. I should have told you sooner. I'm sorry.
      "Hesper gave Vael the Plumes." if !hesper_erased
        vrs_osric: ... Hesper did that? He must have shown her the boy. Oh, Hesper. She never got over losing him.
      "Hesper's gone. She was erased, holding the gate for us." if hesper_erased
        vrs_osric: I know. She came through three nights ago. She's sitting on the bench at the east end of the street, and she won't come in. I've walked past her eleven times with a cup of tea. I didn't know what to say.
        vrs_osric: We'll talk about that later. Fighting Redactors doesn't scare me. That does.
      "What do we do?"
        vrs_osric: "We." Good. I'm glad you're not leaving it all to me.
    vrs_osric: Now the hard part. Vael has the five Plumes. With those he can erase things, but he can't WRITE. To write the world again, he needs the Palimpsest Crown. The old empire made it and never used it. "Five to write and one to mend."
    vrs_osric: He hasn't got it yet. It's down here, and so is the person who hid it.
    vrs_osric: There's a girl from the old city to the south. She was erased long ago, and you can almost see through her. For two years she's come to the south gate every evening to watch me light the lamps. She never comes in.
    vrs_osric: She only ever asked me one thing. Had I ever met a person who could not be read? I said I'd raised one. It gave her quite a shock.
    vrs_osric: She'll be at the south gate now. Go and talk to her. She's been waiting for you for a very long time.
    quest mq08 40
    xp 500
  elif q.vrs_hesper_q == 10
    run vrs_osric_hesper
  elif q.vrs_lamps == 10 and vrs_lamps_lit >= 3
    vrs_osric: All three? Let me see your thumb. ... Soot on the left side. You still hold the match wrong. I never could teach you.
    vrs_osric: I used to light those three myself every evening. For the last month they've gone out as soon as I turned my back. Something in the south is putting them out. But it can't read your name, so I thought it might not touch yours. I was right.
    quest vrs_lamps 100
    give vrs_osrics_lamp
    xp 900
    vrs_osric: Take my second-best lamp. I'm keeping the best one.
  elif q.mq08 >= 100
    vrs_osric: Still here, all six hundred of us. It's quieter in the south since you beat the Warden. People have started planting gardens.
    vrs_osric: You go on back up. I'll come home when there's a way for all of us. Until then, somebody has to keep the lamps.
    if q.vrs_lamps == 0
      run vrs_lamps_offer
  elif q.mq08 >= 50
    vrs_osric: You've got Mari with you. Good. She laughed at the kettle yesterday. In two thousand years, she'd never seen one boil.
    if q.vrs_lamps == 0
      run vrs_lamps_offer
    else
      vrs_osric: The old city's south. The Archive's a long way west. The Deep Margin's south of the city, a long way past the end of the road. Don't go down there tired. Rest at the inn first.
  elif q.mq08 == 40
    vrs_osric: She's at the south gate. A pale girl. Go on, I'll keep your tea warm.
    if q.vrs_lamps == 0
      run vrs_lamps_offer
  else
    vrs_osric: There you are. The kettle's on.

[script vrs_lamps_offer]
script:
  vrs_osric: While you're in town, I have three lamps out, and I'd like you to light them. One's at the Well-foot, on the road. One's in the south-east corner, by the pond. One's at the south gate.
  vrs_osric: You know how. Draw a caret. And don't stab it.
  choice
    "I'll do the round."
      quest vrs_lamps 10
      vrs_osric: Thank you. That's the first time you've ever offered.
    "Later."
      vrs_osric: All right. They'll still be there.

[quest vrs_lamps]
name = Somebody Has to Keep the Lamps
kind = side
region = The Verso
level = 31
stage 10 = Osric has three lamps out and wants you to light them: one on the road at the Well-foot, one in Lamptown's south-east corner by the pond, one at the south gate. Then tell him.

[script vrs_lamp_two]
script:
  if q.vrs_lamps == 10 and !vrs_lamp_2
    * The lamp by the pond is out, and cold.
    choice
      "Draw the caret and light it."
        * You draw the caret. The lamp lights.
        * You remember being twelve. You had let the green lamp go out in a storm, and you thought Osric would shout at you. He only said, "Well. Now you know what happens. Light it again."
        set vrs_lamp_2
        add vrs_lamps_lit 1
      "Later."

[script vrs_lamp_three]
script:
  if q.vrs_lamps == 10 and !vrs_lamp_3
    * The lamp at the south gate is out. Beyond it the road runs down to a tall, pale city. Past that, everything is dark.
    choice
      "Draw the caret and light it."
        * The lamp lights at once. It burns higher than the others, and the flame leans south.
        * You remember the last spring morning at home. You had overslept, and Osric had already gone to trim the lamps on the green. It was the last ordinary day.
        set vrs_lamp_3
        add vrs_lamps_lit 1
      "Later."

[npc vrs_lis]
name = Lis
sprite = char.child_f
face = face.folk.child_f.3
script:
  vrs_lis: I trim the wicks. Osric does the high ones. I've been here longer than him. I've been here longer than anybody except the pale people. So really it's my town, and I let him run it.
  choice
    "How long have you been here?"
      vrs_lis: Twelve years. I was nine when I came and I'm still nine. I measure myself on the doorpost every name-day, and it's always the same. Osric says nobody grows on this side. He looks sad when he says it.
    "Do you remember where you're from?"
      vrs_lis: A house with lots of books. My window looked out on a river. Father always had ink on his hands. He left thumb-marks on the bread.
      vrs_lis: When I got ill he wrote my name on his arm, here, so he wouldn't lose it. I expect it's still there. I expect he's very busy.
    "It's a good town."
      vrs_lis: It's all right. There's no weather, though. I'd like some rain.
  if !vrs_met_lis
    set vrs_met_lis
    * Osric is watching from across the room. He catches your eye and shakes his head. He does not want to talk about it in front of her.

[npc vrs_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if mari_joined
    vrs_mari: I am here. I am still a little surprised by it.
    end
  * A girl stands at the south gate, just beyond the last lamp. She looks about fourteen. The lamplight shines through her, and you can see writing under her skin.
  * She has been staring at you since you came round the corner. She is frowning.
  vrs_mari: Forgive me, it is rude to stare. But I am trying to read you, and there is nothing there.
  vrs_mari: I can read everyone else. The lamplighter, the old man at the well, even the houses. When I look at you, I see only a blank page.
  vrs_mari: I have waited two thousand years for someone I could not read.
  choice
    "You don't have to wait any more."
      vrs_mari: That is a kind thing to say to someone you have just met. We wrote that your people were hasty. We did not write that they were kind. I shall correct that.
    "People keep saying that. Usually they're trying to kill me."
      vrs_mari: I do not intend to kill you. I would not know how to begin. ... That was a joke. You may laugh. I am out of practice.
    "Who are you?"
      vrs_mari: I shall tell you.
  vrs_mari: I am Marginalia, Princess-Scribe of Asterane, and the last of my house. The lamplighter calls me "Mari". He says it saves time. I find I like it.
  vrs_mari: On the night the gods erased my city, I hid something from them. I have kept it hidden ever since. I can only give it to someone the gods cannot read. So I have been waiting for you.
  if party elowen
    elowen: You are fading. I know how it looks. It begins at the wrists.
    vrs_mari: No, Leafwrit. My people were erased all at once, long ago. This is only how I look now. But thank you for asking.
  if party nib
    nib: Nib can see right through the pale girl. Nib means this kindly.
    vrs_mari: What is that? Why does it talk about itself as if it were someone else?
    nib: It is a Nib. There is only one.
  if party brakka
    brakka: Two thousand years! And they call ME stubborn.
  vrs_mari: The rest is a long story. Come with me to my city, Asterane-Beneath, a little south of here. Under the palace is the Hall of Drafts, where we kept our records. You should read the truth for yourself.
  vrs_mari: May I walk with you? I have a stylus, and I know some magic. And I would very much like to see what you do next.
  join mari
  set mari_joined
  quest mq08 50
  xp 600
  * Mari steps past the last lamp into Lamptown, for the first time in two years. She looks down at her feet and smiles.

# ---------------------------------------------------------------- Hesper

[npc vrs_hesper]
name = Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  if q.vrs_hesper_q == 0
    * A thin woman in a robe stained with chalk sits on the bench at the east end of the street. Her hands lie empty in her lap.
    vrs_hesper: {wren}. Yes, it's me. I remember everything I did. I had rather hoped I wouldn't.
    if party saffi
      saffi: Hesper Lune. Hesper Lune. I said that name every day. I couldn't remember whose it was, but I knew it mattered. And it's you!
      vrs_hesper: Safiya. You said it every day? ... Oh, my dear girl. Come here. No, don't. I don't deserve it. Just let me look at you.
    vrs_hesper: Osric's in the house with the lamps. I can hear him. He wrote to me for years, and I stopped answering. Then I did the very thing he warned me about. How can I knock on his door now?
    choice
      "He's walked past this bench eleven times."
        vrs_hesper: Has he? With a cup of tea, I suppose. He never did know what to say to me.
      "You held the gate for us. Sixty people are alive."
        vrs_hesper: And eleven thousand were erased or turned grey because of me. Don't try to make it better, dear.
      "Sitting out here won't help anyone."
        vrs_hesper: ... No. It won't. You sound just like him.
    vrs_hesper: Tell him I'm here. He knows, but tell him anyway.
    quest vrs_hesper_q 10
  elif q.vrs_hesper_q == 10
    vrs_hesper: He's in the Lamp-house. Go on. I'll wait here.
  elif q.vrs_hesper_q == 20
    vrs_hesper: Well?
    * You give her Osric's answer. Supper is on Tuesday. It has been on Tuesday for thirty years, and she is late.
    vrs_hesper: ... "Late." After thirty years, and everything I did, he says I'm late for supper.
    vrs_hesper: I don't know what to do now, {wren}. I was the best mage in the Order. Now I'm an old woman who gave away the world.
    choice
      "Teach. Six hundred people here don't know one glyph, and Vael will come for them again."
        vrs_hesper: Teach. ... I could teach everyone in Lamptown to write a Stet. "Let it stand." It protects whoever writes it. If they all knew it, Vael would have to break them one at a time.
        vrs_hesper: Yes. Yes, I can do that. I was always good at that.
        set vrs_hesper_teaches
      "Go to supper. Let him forgive you. Start there."
        vrs_hesper: But I haven't done anything to earn it.
        vrs_hesper: ... No. He wouldn't mind that, would he? All right. I'll go and knock.
        set vrs_hesper_supper
    quest vrs_hesper_q 100
    give seed_wit
    give ink_flask 2
    xp 900
    vrs_hesper: Here, take these. I always keep some in my sleeves. And {wren}, for six weeks I looked at Vael's page, and I never asked who you had lost. I should have. If you ever find out where you came from, come and tell me.
  elif vrs_hesper_teaches
    vrs_hesper: Forty in the class this morning. I keep telling them, "Not so hard, you're not stabbing it." That's what Osric always says. A Murkin got the glyph right first, and he won't stop talking about it.
  else
    vrs_hesper: I went on Tuesday. He burned the supper. He always burns the supper. I ate all of it.

[script vrs_osric_hesper]
script:
  vrs_osric: She sent you, did she? She'd never come herself.
  vrs_osric: I've had thirty years to think of what I'd say. It began, "Hesper, I told you so." But I can't say that now. She held that gate for you, {wren}, and she used my Stet to do it. She never once told me she liked it.
  choice
    "Then say something short."
      vrs_osric: Short. Aye. I was never good at that.
    "Do you forgive her?"
      vrs_osric: Yes. Of course I do. I forgave her as soon as I heard.
  vrs_osric: Tell her supper's on Tuesday. It's been on Tuesday for thirty years. And tell her she's late.
  quest vrs_hesper_q 20

[quest vrs_hesper_q]
name = Not Sorry Enough
kind = side
region = The Verso
level = 31
stage 10 = Hesper Lune sits on a bench at the east end of Lamptown and will not go in. Tell Osric, in the Lamp-house, that she is here.
stage 20 = Take Osric's answer back to Hesper on her bench.
