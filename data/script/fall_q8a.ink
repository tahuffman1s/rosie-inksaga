# Quire 8, The Back of the Page: the Well-foot and Lamptown.

[quest mq08]
name = The Back of the Page
kind = main
region = The Verso
level = 30
stage 10 = Hesper's key opens the oldest well, on Candlewick Green. It does not go down to water. Stand at the well and turn the page over.
stage 20 = The Verso: pale ground, dark sky. Follow the lamps east from the Well-foot to the town of the erased.
stage 30 = Osric is alive, on the back of the page, and running a town. Speak with him in the Lamp-house of Lamptown.
stage 40 = A pale girl comes to Lamptown's south gate at lamplighting and watches. Osric says she has been waiting for someone who cannot be read.
stage 50 = Go with Mari to Asterane-Beneath, south of Lamptown. Under the Palace of the Scribes lies the Hall of Drafts, where the truth was kept.
stage 60 = Mari sealed the Deep Margin with a word she wrote in a letter and never sent. Find her letter in the Archive of Unsent Letters, far to the west of Lamptown.
stage 70 = Carry Mari's letter to the gate of the Deep Margin, in the dark country far south of Asterane, and let her read the word.
stage 80 = The seal is open. Go down through the Deep Margin to the Binding, where the Sixth is kept and the Crown is hidden.
stage 90 = Oblivar has spoken. The Warden of the Margin stands between you and the Crown.

[item vrs_upward_water]
name = Cup of Upward Water
kind = key
price = 0
desc = Drawn from Tobin Reed's well on the Verso. It sits in the top of the cup and has to be coaxed down.

[item vrs_oak_leaf]
name = Leaf of the Moot Oak
kind = key
price = 0
desc = One green leaf. The veins of it are names: every pair that ever carved a heart in that bark.

[item vrs_osrics_lamp]
name = Osric's Second-best Lamp
kind = charm
price = 0
res = 6
spd = 2
resist = blank
desc = Trimmed by a man who has kept lamps on both sides of the page. It does not go out when things do.

[item vrs_maris_letter]
name = Mari's Unsent Letter
kind = key
price = 0
desc = Addressed "To my mother the Empress, to be opened when it is safe." It has not been safe for two thousand years.

[item vrs_crown]
name = The Palimpsest Crown
kind = key
price = 0
desc = A plain circlet, grey as a much-washed page. It will not sit on anyone who can be read.

[item vrs_letter_child]
name = A Child's Letter to the Sixth
kind = key
price = 0
desc = In round Asteranean letters: "To the one who said No. Thank you. I hope it is not too dark where they put you."

[item vrs_letter_varro]
name = The Strategos's Apology
kind = key
price = 0
desc = A general's hand, very upright. Addressed to Her Serenity the Princess-Scribe. Never sent.

[item vrs_bell_clapper]
name = Bronze Bell-clapper
kind = key
price = 0
desc = Small, green with marsh, shaped like a tadpole. It was posted to nobody.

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
    * You come up out of a well. That is the first wrong thing: you went down, and you have come up, and the bucket beside you is full of water that is quietly climbing its own rope.
    * The ground is pale as an unwritten sheet. The sky is black, and close, and faintly ruled with lines, like the back of a page held to a lamp. Far overhead, small and bright, are things that are not stars. They are wells, seen from underneath.
    if party saffi
      saffi: We're on the other side. We are standing on the back of the world. Three things. One: nobody at the Athenaeum is going to believe me. Two: there's no Athenaeum. Three ... I haven't got a three. I've always got a three.
    if party corwin
      corwin: Hm. I've woken up in worse. Not many. A ditch outside Brindleford comes close, but it had a sky.
    if party elowen
      elowen: The trees here grow root-upward. They are not dead. They are remembering being trees, as hard as they can.
    if party brakka
      brakka: The stone's the wrong way out. Look at it! The grain runs backwards. I could carve this and the letters would come through the other side. ... Oh. OH. That's what ghost-text IS.
    if party nib
      nib: Nib has been in a great many places Nib should not be. This is the first one that feels as if it had been keeping a seat.
    if q.mq08 == 10
      quest mq08 20

[npc vrs_tobin]
name = Tobin Reed
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if !vrs_met_tobin
    set vrs_met_tobin
    * An old man is drawing the well. He lowers an empty bucket and the water runs up the rope to meet it. He does not appear to find this worth remarking.
    vrs_tobin: Mind the coping, it's slippy. It was slippy in the drought of '71 and all, which you'd not credit in a drought, but there's a seep on the north side that ...
    vrs_tobin: Hold hard. I know that coat. That's Osric Vane's second coat, and you're the foundling out of his oil cupboard. {wren}! You were to fetch a bucket for Edda's beans, and I'd got as far as '71. I never finished.
    choice
      "Tobin. I remembered you. Nobody else did."
        vrs_tobin: No. So Osric told me, when he came down. He said, "The child knew you were gone, Tobin, when your own neighbours didn't." I've thought about that a good deal. It's a comfort and it isn't.
      "You can finish now. I've got time for '71."
        vrs_tobin: Have you? ... No. No, you've not; you've got the look of somebody with a kingdom on fire behind them. But it was civil of you to say so. I'll hold it for you.
      "Where is this?"
        vrs_tobin: The underside. Osric says "the Verso"; he would. Everything they rub out up there comes through to here. Me. My cottage. Sixty years of knowing where the water was.
    vrs_tobin: I woke up beside this well with the bucket in my hand. Different well. Same water. It only runs the other way, and once you've the knack of that, it's a well.
    vrs_tobin: You'll want Lamptown. East along the lamps. He's in the Lamp-house, or he's up a ladder. He's made a town, {wren}. Out of nothing but people nobody was looking for.
  elif q.vrs_tobin_q == 0
    vrs_tobin: Before you go. Tell me a thing, and tell me straight. Up there, at home. Does anybody ask after me?
    choice
      "Button does. He sits on your doorstep every day."
        vrs_tobin: ... Button. That daft dog. He never could be told a thing. There's no doorstep, and he's sat on it.
        vrs_tobin: I fill his bowl of a morning. In the cottage, in Lamptown; it came through with me. I know he's not here to eat it. A man has to do something with his mornings.
      "No. They don't know there was anyone to ask after."
        vrs_tobin: No. Well. I asked for it straight. Goody Ames owes me for forty years of listening, mind. You'd think that'd leave a mark.
      "They feel it. They don't know what they're feeling."
        vrs_tobin: Aye. An empty hook where a bucket hung. I know the sort of thing. I've been on the other end of it; there's names I can't get back myself.
    vrs_tobin: Here's a job, if you're going that way. The old Moot Oak came down here the same night as Osric. It stands on the green in Lamptown and it's not put out a leaf since. A Sylvar lass sits with it. I've a notion it wants home water, and this is the nearest to home water there is.
    give vrs_upward_water
    quest vrs_tobin_q 10
    vrs_tobin: Don't tip the cup. It'll go up your sleeve.
  elif q.vrs_tobin_q == 30 and has vrs_oak_leaf
    * Tobin takes the leaf and holds it up to the dark sky, and the bright wells shine through the veins.
    vrs_tobin: "T.R. and M.A." ... That's me. That's me and Mabby Ames, the summer before she married the cooper. I'd clean forgot I ever had the nerve.
    vrs_tobin: And there's Osric's hand, look, he carved nobody, only a lamp. And Edda. And the miller's lot, four generations of them, all down the one vein. It's the whole village, {wren}. The tree's been keeping it.
    choice
      "Keep it, Tobin. It's yours."
        vrs_tobin: I'll press it in the cottage bible. Then when they come for me the second time, and I reckon they'll try, there'll be a thing in Lamptown that knows who Hollowmere was.
        take vrs_oak_leaf
        set vrs_leaf_tobin
      "It should go in the Roll, where everyone can read it."
        vrs_tobin: ... Aye. You're right, and I don't like it. A village isn't one man's to keep in a book. Take it to the Roll-house. Tell the clerk to copy "T.R. and M.A." very small.
        take vrs_oak_leaf
        set vrs_leaf_roll
    quest vrs_tobin_q 100
    give well_water 3
    give seed_life
    xp 900
    vrs_tobin: Sixty years I drew water for that village. First time it's ever sent anything back.
  elif q.vrs_tobin_q == 100
    vrs_tobin: Now, the drought of '71. You'll want to sit down. There's a seep on the north side ...
    * It takes a while. It is, in fairness, quite a good story, and it has waited a long time.
  else
    vrs_tobin: Lamptown's east. Green in the middle, oak on the green. Mind the cup.

[quest vrs_tobin_q]
name = Sixty Years of Water
kind = side
region = The Verso
level = 30
stage 10 = Tobin Reed has drawn a cup of upward water for the Moot Oak, which has not put out a leaf since it was erased. Take it to the Sylvar who tends the oak on Lamptown's green.
stage 20 = The oak drank. Speak to Ysolwe again when she has looked at what it gave.
stage 30 = The Moot Oak put out a single leaf, veined with the names of Hollowmere. Take it back to Tobin Reed at the Well-foot.

[npc vrs_grey_soldier]
name = A man in half a uniform
sprite = char.guard
face = face.folk.guard.3
script:
  if q.vrs_roll_q == 10 and !vrs_roll_1
    vrs_grey_soldier: The clerk sent you. For the Roll. I've told her: I'd give a name if I had one about me. I was grey for a year, I think, walking a wall. Then somebody finished the job, and I woke up here all in one piece, which is more than I was.
    vrs_grey_soldier: There's a badge on the coat. Tower and a bar. You'd know it?
    if party corwin
      corwin: Greywatch. Third company; that's the bar. You'd have had Serjeant Marrable.
      vrs_grey_soldier: Marrable. With the leg. Aye! He called me ... he called all of us "you article". That's no help.
    choice
      "Greywatch garrison. Put down 'of Greywatch' and let the rest come."
        vrs_grey_soldier: "A soldier, of Greywatch." It's not a name. It's an address. But a man can be found at an address. Tell her that.
      "Pick one. You're owed a name. What do you like the sound of?"
        vrs_grey_soldier: ... Wat. I had a brother called Wat, or I was called Wat and had a brother. One of us was. I'll hold it for whichever.
    set vrs_roll_1
  else
    vrs_grey_soldier: I'm stood here because it's the way in, and somebody ought to be stood at the way in. Nobody told me to. That's the best part of it.

[script vrs_rub_wellfoot]
script:
  * Under the pale dust the well-stone is written all over, small, in every hand there ever was. A rubbing brings up one line clear:
  * "Came through 14th of Sowing. Do not know my name. Am told there is soup."
  * And beneath, in a hand you would know anywhere, with a lamp drawn for a full stop: "There is soup. O.V."
  if !vrs_rub_wf_done
    set vrs_rub_wf_done
    add vrs_rubbings 1
    xp 300

[script vrs_lamp_one]
script:
  if q.vrs_lamps == 10 and !vrs_lamp_1
    * The Well-foot lamp. Dark. The wick is good; the oil is good. It has simply not been asked.
    choice
      "Draw the caret. Kindle."
        * A caret, as he taught you, the first glyph you ever drew: two strokes, like a roof. The lamp takes.
        * For a moment you are nine, on the bottom rung of a ladder on Hollowmere green, and a voice above you is saying: "Not so hard. You're not stabbing it. You're introducing yourself."
        set vrs_lamp_1
        add vrs_lamps_lit 1
      "Later."

# ---------------------------------------------------------------- Lamptown

[script vrs_lamptown_enter]
script:
  if q.mq08 == 20
    * A town. It should not be here, and it is doing it anyway: a street, a green, a row of lamps burning with a dark flame that makes a kind of light. Roofs that were rubbed out of six countries, set down side by side, not matching.
    * Somebody is up a ladder at the first lamp with a trimming-knife in his teeth. He looks down.
    * The knife falls out of his mouth.
    vrs_osric: {wren}!
    * Osric Vane comes down a ladder faster than any man of sixty ought to, misses the last rung, and does not seem to notice.
    vrs_osric: {wren}! You look terrible. Sit down. Have you eaten?
    vrs_osric: ... No, I suppose there's the matter of the end of the world. After that, then.
    choice
      "You were erased. I watched the lamp fall."
        vrs_osric: You did. I'm sorry for that. I'd meant to hand it to you. It's bad practice, dropping a lamp.
      "You've been here the whole time. Up a ladder."
        vrs_osric: Well, I looked round, and there were two hundred people sitting in the dark not knowing their own names, and not one lamp lit. What would you have had me do, write a poem?
      "You owe me about nine explanations."
        vrs_osric: Eleven. I've been counting. Come inside and I'll start at the cheap end.
    if party corwin
      vrs_osric: And that's Corwin Hale, or I'm a Murkin. I heard you speak at a funeral once. Good speech. Wrong about the deceased, as it turned out.
      corwin: So I've been told. By the deceased.
    if party saffi
      vrs_osric: You'll be Hesper's. You've got the look: three answers and a question, all trying to get out of the same door.
      saffi: How did ... I haven't SAID anything yet.
      vrs_osric: No. It's very striking.
    vrs_osric: Lamp-house. North-west corner, by the oak. I'll put the kettle on. There's always a kettle; it came through with somebody's kitchen.
    quest mq08 30

[npc vrs_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  if q.mq08 == 30
    vrs_osric: Sit. That chair. It's from Qasreth and the table's from the Deepholds, and the kettle is Tamsin Vale iron, and none of them have ever been introduced. That's Lamptown.
    vrs_osric: The cheap end first. When a thing is rubbed out up there, it isn't destroyed. Nobody ever had the power to destroy; the Scriveners only had a pen and a knife. It's scraped off the face of the page and it comes through to the back. Here.
    vrs_osric: Every well that went white. Every neighbour nobody can place. The Moot Oak's on my green. Tobin Reed is boring a new generation rigid about the drought of '71. Six hundred and twelve of us, as of the last count. I've a sign.
    choice
      "Why didn't you tell me what I was?"
        vrs_osric: Because the minute I told you, you'd have had to carry it. I wanted you to have nineteen years of only being late for the lamps. I'd do it again. I'd tell you sooner; but I'd do it again.
      "Hesper gave Vael the Plumes." if !hesper_erased
        vrs_osric: ... Hesper. Did she. He'll have shown her the boy. Oh, Hesper. I told her thirty years ago that her one fault was she could always see the other fellow's argument.
      "Hesper's dead. Erased. She held the gate for us." if hesper_erased
        vrs_osric: I know. She came through three nights ago by your reckoning. She's sitting on the bench at the east end of the street and she won't come in, and I have walked past that bench eleven times with a cup of tea going cold in my hand.
        vrs_osric: We'll come to that. I'm a coward about exactly one thing and you've found it in a minute.
      "What do we do?"
        vrs_osric: "We." Good. I was afraid you'd come down here to be looked after.
    vrs_osric: Now the dear end. Vael has five Plumes. Five will scrape; you've seen it. Five will not WRITE. To write the world again he needs the thing the old empire made for the purpose, and never used. The Palimpsest Crown. "Five to write and one to mend."
    vrs_osric: He hasn't got it. I know he hasn't, because it's down here, and so is the person who hid it.
    vrs_osric: There's a girl. Ghost-text, from the old city to the south; you can see the lamplight through her if she stands wrong. For two years she has come to the south gate at lamplighting, and stood, and watched me do the round. Never comes in.
    vrs_osric: She asked me one thing, once. Whether I had ever met a person who could not be read. I said I'd raised one, and she went so white I could hardly see her at all.
    vrs_osric: She'll be at the south gate now. It's always lamplighting, here; I had to decide on an hour and stick to it. Go and be unreadable at her. I think she has been waiting rather a long time.
    quest mq08 40
    xp 500
  elif q.vrs_hesper_q == 10
    run vrs_osric_hesper
  elif q.vrs_lamps == 10 and vrs_lamps_lit >= 3
    vrs_osric: All three? Let me see your thumb. ... Soot on the left side. You still hold the spill like a quill; I never could break you of it.
    vrs_osric: I lit those three myself every evening for two years, and for the last month they've gone out behind me. It isn't the oil. Something down south is breathing in. I wanted to know whether they'd stay lit for you. They will. You've no name for the dark to get a grip on.
    quest vrs_lamps 100
    give vrs_osrics_lamp
    xp 900
    vrs_osric: Take the second-best lamp. The best one stays on the hook; I'm sentimental, not stupid.
  elif q.mq08 >= 100
    vrs_osric: Still here. Still six hundred and something. The south's quieter since the gaoler fell; people have started planting things, which is how you know a town means to stay.
    vrs_osric: Go on back up. I'll be along when there's a road wide enough for all of us. Not before. A lamplighter doesn't go home till the round's done.
    if q.vrs_lamps == 0
      run vrs_lamps_offer
  elif q.mq08 >= 50
    vrs_osric: You've got her with you. Good. She laughed at the kettle yesterday. Two thousand years old, and she'd never seen one boil.
    if q.vrs_lamps == 0
      run vrs_lamps_offer
    else
      vrs_osric: The old city's south; the Archive's a long way west; and the Deep Margin's south again, past anything I'd call a road. Don't go down there tired. Use the inn. I'm not above ordering you.
  elif q.mq08 == 40
    vrs_osric: South gate. Pale girl. Go on; I'll keep the tea warm. I've had practice keeping things warm for you.
    if q.vrs_lamps == 0
      run vrs_lamps_offer
  else
    vrs_osric: There you are. Kettle's on.

[script vrs_lamps_offer]
script:
  vrs_osric: While you're about the town. I've three lamps out, and I've a reason for not lighting them myself. One at the Well-foot, on the road. One in the south-east corner, by the pond. One at the south gate.
  vrs_osric: You know how. Caret. Don't stab it.
  choice
    "I'll do the round."
      quest vrs_lamps 10
      vrs_osric: There. That's the first time I've heard those words and not had to go out after you with a ladder.
    "Later."
      vrs_osric: They'll wait. It's the one thing a lamp is patient about.

[quest vrs_lamps]
name = Somebody Has to Keep the Lamps
kind = side
region = The Verso
level = 31
stage 10 = Osric has three lamps out and wants them lit by your hand: one on the road at the Well-foot, one in Lamptown's south-east corner by the pond, one at the south gate. Then tell him.

[script vrs_lamp_two]
script:
  if q.vrs_lamps == 10 and !vrs_lamp_2
    * The pond lamp. Dark, and cold to the hand.
    choice
      "Draw the caret. Kindle."
        * It takes at the second stroke.
        * You are twelve, and you have let the green lamp go out in a gale, and you are waiting to be shouted at. He says: "Well. Now you know what the dark looks like when it's your fault. Most people never find out. Light it again."
        set vrs_lamp_2
        add vrs_lamps_lit 1
      "Later."

[script vrs_lamp_three]
script:
  if q.vrs_lamps == 10 and !vrs_lamp_3
    * The south gate lamp. Beyond it the road runs down toward a faint, tall city, and beyond that toward a dark that the eye slides off.
    choice
      "Draw the caret. Kindle."
        * It takes at once, and burns higher than the others, leaning south, like something listening.
        * You are nineteen. It is a spring morning. You have overslept, and he has already gone to trim the lamps on the green, and you have no idea at all that it is the last ordinary day.
        set vrs_lamp_3
        add vrs_lamps_lit 1
      "Later."

[npc vrs_lis]
name = Lis
sprite = char.child_f
face = face.folk.child_f.3
script:
  vrs_lis: I trim the wicks. Osric does the high ones. I've been here longer than him, longer than anybody except the pale people, so really it's my town and I let him run it.
  choice
    "How long is longer?"
      vrs_lis: Twelve years. I was nine when I came and I'm nine now. I measure on the doorpost every name-day and it's always the same notch. Osric says nobody grows on this side. He says it like it's sad.
    "Do you remember where you're from?"
      vrs_lis: A house with a lot of books. A window with a river. Father's hands had ink on them all the time; he'd leave thumb-marks on the bread.
      vrs_lis: When I got ill he wrote my name on his arm, here, so he wouldn't lose it. So I expect he's still got it. I expect he's very busy.
    "It's a good town."
      vrs_lis: It's all right. There's no weather. I'd like some weather.
  if !vrs_met_lis
    set vrs_met_lis
    * Osric, across the room, has stopped trimming. He catches your eye and shakes his head, very slightly: not now. Not in front of her.

[npc vrs_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if mari_joined
    vrs_mari: I am here. I am always a little surprised to be.
    end
  * At the south gate, just beyond the last lamp, a girl is standing. She might be fourteen. The lamplight goes through her at the edges, like light through a held-up page, and where it does you can see writing.
  * She has been looking at you since you came round the corner. She is frowning, the way one frowns at a word in a language one almost knows.
  vrs_mari: Forgive me. It is discourteous to stare. But I am reading you, and there is nothing there.
  vrs_mari: I can read the lamplighter: he is all footnotes and one great kindness. I can read the old man at the well: sixty years of water. I can read the roofs. I look at you and it is like looking at the margin. Clean.
  vrs_mari: I have waited two thousand years for someone I could not read.
  choice
    "You don't have to wait alone any more."
      vrs_mari: That is a kind thing to say to a person one has known for a quarter of a minute. Is that usual, on the other side? We wrote that the Third People were hasty. We did not write that they were kind. I shall correct the entry.
    "I get that a lot lately. Usually from people trying to kill me."
      vrs_mari: I do not intend to kill you. I should not know how to begin. We abolished it. ... That was a jest. I see. I have not been jested at in some centuries. Pray continue; I shall improve.
    "Who are you?"
      vrs_mari: Directly asked. Good. I shall answer in the same hand.
  vrs_mari: I am Marginalia, of the House of the Open Book, Princess-Scribe of Asterane, and the last. The lamplighter calls me "Mari", because, he says, life is short. It is not. But I find I like the name.
  vrs_mari: I hid a thing from the gods, on the night they took the knife to us. I have kept it hidden from every reader since. It can only be given to one who cannot be found by reading. So you see I had a difficulty.
  if party elowen
    elowen: You are fading. I know the look of it. It begins at the wrists.
    vrs_mari: We do not fade, Leafwrit. We were scraped, all at once. I am only thin. It is a different sorrow. But I thank you for seeing it; yours is the first living face to trouble.
  if party nib
    nib: Nib can see through the pale girl. Nib means this as a compliment. Nib can usually only see through people in the other way.
    vrs_mari: Is that a ... what is that? It speaks of itself as though it were standing a little to one side.
    nib: It is a Nib. There is only the one. Admire it while supplies last.
  if party brakka
    brakka: Two thousand years! And they call ME stubborn. Lass, you've outwaited a mountain.
  vrs_mari: I will not tell you the rest at a gate. It is not a story for a gate. Come with me to my city, to Asterane-Beneath, a little south of here. Under the palace is the Hall of Drafts, where we kept what we knew. You should read it yourself. You are the only one who can read it and not be read back.
  vrs_mari: May I walk with you? I have a stylus, and some skill in the Dusk hand, and a little in the hand that has no name. And I should very much like to see what you do next. I have never before not known.
  join mari
  set mari_joined
  quest mq08 50
  xp 600
  * Mari steps over the line of the last lamp, into Lamptown, for the first time in two years. She looks down at her own feet as though they had done something clever.

# ---------------------------------------------------------------- Hesper

[npc vrs_hesper]
name = Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  if q.vrs_hesper_q == 0
    * A thin woman in a chalk-stained robe sits on the bench at the east end of the street, with her hands in her lap, palms up, as if she had just put something down.
    vrs_hesper: {wren}. Yes. It's me. It appears one keeps everything, on this side. I had rather hoped not.
    if party saffi
      saffi: Hesper Lune. Hesper Lune. I said it every day. I didn't know what it was the name OF, I only knew it was mine to say. And it's you. It was you the whole time.
      vrs_hesper: Safiya. You said it every day? ... I taught four hundred students the Stet. One of them finally used it on me. Come here, child. No, don't; I've no right. Stay there and let me look.
    vrs_hesper: He's in that house with the lamps. I can hear him telling somebody they're holding a spill wrong. Thirty years, and I walked away from his letters, and then I did the one thing he warned me of, and now I'm to knock and say what? "Osric, I've come about the kettle"?
    choice
      "He's walked past this bench eleven times."
        vrs_hesper: Has he. With a cup of tea, I suppose, going cold. He always did carry his courage in a cup.
      "You held the gate. Sixty people are alive."
        vrs_hesper: And eleven thousand are grey because I opened a door. Don't do my sums for me, dear. I was Archmagister. I can subtract.
      "Sitting here isn't penance. It's just sitting."
        vrs_hesper: ... Yes. That's the lamplighter's child, all right. He'd have said it more gently and meant it exactly as hard.
    vrs_hesper: Tell him I'm here. He knows; tell him anyway. It is different, being told.
    quest vrs_hesper_q 10
  elif q.vrs_hesper_q == 10
    vrs_hesper: The Lamp-house. Go on. I shall sit here and be not sorry enough.
  elif q.vrs_hesper_q == 20
    vrs_hesper: Well?
    * You give her Osric's answer, word for word: that supper is on Tuesday, that it has been on Tuesday for thirty years, and that she is late.
    vrs_hesper: ... "Late." Thirty years and a kingdom, and he says I'm late for supper.
    vrs_hesper: I don't know what I'm for, {wren}. Up there I was the finest hand in the Order. Down here I'm an old woman who gave away the world. What does one do with the afternoon, after that?
    choice
      "Teach. Six hundred people here have never drawn a glyph. He's coming for them again."
        vrs_hesper: Teach. ... A Stet in every hand in Lamptown. Six hundred people who can say "let it stand" and mean it. He'd have to strike every one of them singly. He hates working singly.
        vrs_hesper: Yes. Yes, I can do that. I can do that better than anyone living, and I believe I'm not, so there's no one to argue.
        set vrs_hesper_teaches
      "Go to supper. Let somebody forgive you. Start there."
        vrs_hesper: Without earning it first? That's not how I was brought up.
        vrs_hesper: ... No. It's how he was. All right. I'll knock. If he says one word about the kettle I shall come straight back to this bench.
        set vrs_hesper_supper
    quest vrs_hesper_q 100
    give seed_wit
    give ink_flask 2
    xp 900
    vrs_hesper: Here. From my sleeves; a scrivener is never without. And {wren}: I looked at his page for six weeks and never asked who was missing from yours. I'm asking now. When you find out, come and tell me. I'd like to have deserved to know.
  elif vrs_hesper_teaches
    vrs_hesper: "Not so hard, you're not stabbing it." I hear myself saying it and it's his voice coming out. Forty in the class this morning. A Murkin got it first. He's insufferable.
  else
    vrs_hesper: Tuesday. He burned the supper. He has always burned the supper. I ate all of it.

[script vrs_osric_hesper]
script:
  vrs_osric: She sent you. Of course she did; she'd never come herself, she'd think it presumed.
  vrs_osric: I had a speech. I've had thirty years to work on it. It began "Hesper, I told you so," and I find I can't say that to a woman who stood in a gateway and held it with my own glyph. She used my Stet, {wren}. She said it was the best she knew. She never told me that. She corrected my serifs.
  choice
    "Then say something shorter."
      vrs_osric: Shorter. Aye. I was never good at shorter.
    "Do you forgive her?"
      vrs_osric: There's nothing in it for me to forgive. It was your Plumes and Aldric's city. I only lost a correspondent. ... That's a lie. Yes. Of course I do. I did before she'd finished doing it.
  vrs_osric: Tell her supper's on Tuesday. Tell her it has been on Tuesday for thirty years. And tell her she's late.
  quest vrs_hesper_q 20

[quest vrs_hesper_q]
name = Not Sorry Enough
kind = side
region = The Verso
level = 31
stage 10 = Hesper Lune sits on a bench at the east end of Lamptown and will not go in. Tell Osric, in the Lamp-house, that she is here.
stage 20 = Carry Osric's answer back to Hesper on her bench.
