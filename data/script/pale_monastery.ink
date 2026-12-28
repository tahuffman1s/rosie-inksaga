# The Ashen Monastery: the mother house of Morrow's order, the true list, and the warm page.

[script asm_arrive]
script:
  if !pal_road_walked
    set pal_road_walked
    * The Road ends at a wall the colour of cold ash, and a gate with no bars to it. Over the gate, cut deep: WE READ YOU TO THE END.
    * Inside there is a cloister, a garth, a bell-tower with a still bell, and a graveyard in which more than half the stones have nothing on them.
    if party mari
      mari: This house is older than it knows. The lower stones are ours. Asteranean. They built a house for reading the dead on top of a people who had declined to die. I wonder if they felt us through the floor.
    if party elowen
      elowen: It is quiet. Not peaceful. Quiet in the way of a room where someone has just stopped speaking.
    xp 2000
    if q.mq09 >= 20 and q.mq09 < 30
      quest mq09 30

[npc asm_porter]
name = Brother Latch
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq09 < 50
    asm_porter: You walked the Road. Then you may come in. That is the whole of our door policy; it is the Road that is strict, not I.
    asm_porter: The Abbot is in the Hall of Recital, the long roof north of the garth. Speak up when you go in. He is blind, not deaf, but he likes to hear how a person enters a room.
    asm_porter: And do not go down. The low door west of the graves. Eleven brothers went down this fortnight to see what the physician was about. Nine came up. I would not call them back.
  elif !knows_origin
    asm_porter: The bell. Did you hear? It rang once, by itself, about the time you would have been at the bottom. It has not rung in a fortnight. I think it had been holding its breath.
  else
    asm_porter: I have kept this gate twenty-two years. I have let in the dying, the grieving and the curious. I never before let in anyone the house had been waiting for. I should have liked to make more of it. I said "mind the step". I always say "mind the step".

[npc asm_keymonk]
name = Brother Hasp
sprite = char.monk
face = face.folk.monk.0
script:
  if q.mq09 < 40
    asm_keymonk: This is the undercroft stair. It is shut. The Abbot's word. Speak to him first; I open for his word and no other, and lately I am glad of the excuse.
  elif q.mq09 < 50
    asm_keymonk: It is open. He said you would come, and that I was to open it and not go down after you, and I am ashamed how readily I agreed to the second part.
    asm_keymonk: Three floors of shelves. The true list is at the bottom of the third. So is he. You will smell him before you see him: clean linen and something like a struck match.
  else
    asm_keymonk: I went down, after. I wanted to see. There are gaps on the shelves the width of my hand. He was there a fortnight. We shall be a hundred years finding out who they were, if finding out is even a thing that can be done. But the gaps have stopped growing.

[npc asm_reader]
name = Sister Lection
sprite = char.monk
face = face.folk.monk.5
script:
  asm_reader: ... Hobb, called Young Hobb though he was eighty. Kept bees. Was stung on the day of his wedding and laughed. Read to the end.
  asm_reader: Forgive me. I am in the middle of a village. We read at the well so that the water hears. It is a superstition. Most of what holds the world up is.
  if knows_origin
    asm_reader: You are the one with no list. May I say something impertinent? I read forty lives a day. Every one of them ends in the same three words. Yours is the only one I have ever been curious about.

[npc asm_oldmonk]
name = Brother Vigil
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  asm_oldmonk: These are the read. You see the blank stones. Visitors think they are unfinished. No. Those are the ones whose names were struck after we buried them. We leave the stone. A stone with nothing on it still says: here.
  if knows_origin
    asm_oldmonk: I let him in, you know. Twelve winters gone. A tall man in an archivist's coat, hands like a surgeon's, snow to the knee. He asked to see one entry on the true list. The first one. A child's.
    asm_oldmonk: He read it standing. He asked if he might add something to the shelf beside it. I said that was for the Abbot. He left a folded sheet on the lectern and walked out into the weather with no hat.
    asm_oldmonk: I have wondered since whether a kind word at the door would have changed anything. I did not have one. I said "mind the step". We all say "mind the step" in this house. It is very nearly our whole theology.
  else
    asm_oldmonk: I have kept this yard since before the first blank. I remember when all the stones could be read. It was a smaller yard.

[npc asm_cat]
name = Requiem
sprite = char.cat
face = face.folk.cat.0
script:
  * A grey cat, sitting with great composure at the edge of a square of white ground. It is watching something in the white. Its tail moves.
  if party mari
    mari: Is that a small dog?
    * It is not a small dog. Mari is informed. She receives the news with the gravity of a naturalist.
    mari: A "cat". And it does not come when called. On principle? How dignified. We would have got on.
  else
    * Whatever it can see in there, it has decided the thing is beneath it, and that it will go on watching anyway.

[npc asm_bellman]
name = Brother Toller
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq09 < 50
    asm_bellman: I ring the bell. One stroke for each that is read to the end. I have not rung in a fortnight.
    asm_bellman: Not for want of dead. The rope will not pull. It is as if the bell were waiting to be told the count is right. With that one below un-reading names, the count is never right.
  else
    asm_bellman: It pulled this morning. I rang nine hundred strokes for the ones he bleached before you stopped him. I do not know their names. Neither does the bell. It rang anyway. I think that is the most a bell can do.
    asm_bellman: I shall ring for him, too. Sallow. One stroke. He was read to the end like anyone. We do not get to choose who is on the list.

[npc asm_mourner]
name = A Woman from the South
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  asm_mourner: I walked here from Mosswater. Four months. I wanted them to read my husband.
  asm_mourner: They looked. He is not on the list of the dead. He is on the other one. The Sister said: then he is not dead, madam, he is elsewhere. I said: where? She said: underneath.
  if crown_taken
    choice
      "I've been underneath. There are lamps. Someone keeps them."
        asm_mourner: ... You're not mocking me. You've a face that can't.
        asm_mourner: Lamps. He was afraid of the dark; he'd never say so. Lamps. I'll stay here, then, till there's a way down. I've nothing to go home to that I can remember the other half of.
      "I'm sorry."
        asm_mourner: Everyone is. It's the one thing there's plenty of.

[script asm_rub_grave]
script:
  * A blank headstone. Under your hand the lichen gives up letters that were cut, and then un-cut, and are still there the way a healed bone remembers the break.
  "The stone": TOBIAS REED OF HOLLOWMERE. WELL-KEEPER. HIS BROTHER, A MONK OF THIS HOUSE, ASKED THAT A STONE BE SET THOUGH THERE WAS NO BODY AND, BY EVENING, NO BROTHER WHO REMEMBERED ASKING.
  if !asm_rubbed_grave
    set asm_rubbed_grave
    xp 800
    * Tobin. He drew the well for sixty years. The first one you lost. Somebody put up a stone for him five hundred miles away and then forgot why they were crying.

# ------------------------------------------------------------- the Abbot

[npc asm_ferrun]
name = Abbot Ferrun
sprite = char.ferrun
face = face.ferrun
script:
  if q.mq09 < 30
    asm_ferrun: You have come early, child. Sit by the wall. The house is not ready for you and neither am I.
  elif q.mq09 == 30
    run asm_ferrun_meets
  elif q.mq09 == 40
    asm_ferrun: Down, child. Three floors. He will speak gently to you. Let him. It is all true, what he says, and it does not matter.
    choice
      "Bless us first, Abbot."
        asm_ferrun: I do not bless. I read. But sit a moment, and breathe, and I will say your companions' names. It comes to the same.
        heal
        save
      "I'm going."
  elif q.mq09 == 50
    asm_ferrun: He is quiet. I felt it through the floor. Now go back down, past where he was. The lectern. It has waited nineteen years; do not make it wait for an old man's talk.
  elif q.mq09 == 60
    run asm_ferrun_after
  elif q.mq09 < 90
    asm_ferrun: The ice, north-east. And at its heart the thing with one eye. Do not look at the eye for longer than you can count. It is not evil. It is a place where something was cut, and the cut has learned to be hungry.
    choice
      "Read us, Abbot."
        asm_ferrun: Sit. All of you. Names, now, slowly.
        heal
        save
      "We'll go."
  elif q.mq10 == 0
    asm_ferrun: It is gone. The Road will be only a road by spring. Go back to Lastlight, child. There are people at a fire who are owed an evening of you.
  else
    asm_ferrun: I am too old for the mountain and too blind for the view. I shall be here, reading. If the world is still on the page tomorrow night, I will know, because there will be something to read.
    asm_ferrun: And if you find, at the top, that you must choose between the kind thing and the true thing: I have read ten thousand lives. In every one of them, somewhere, those two were the same. People only miss it because they are in a hurry.

[script asm_ferrun_meets]
script:
  * The Hall of Recital. Stools for a hundred, and a hundred not there. An old man sits under the altar with his face turned a little away from the door, as the blind do, the better to listen.
  asm_ferrun: That is a lamplighter's walk. Heel first, and looking up. And beside it... no, I will not guess the others. I will be told.
  asm_ferrun: Come here, child. Closer. Give me your hand.
  * His hands are dry and very light, like paper that has been kept a long time. He holds yours, and is quiet, and then he lets out a breath.
  asm_ferrun: There. Still warm. I have read ten thousand lives. I held yours once, in the south, when you came for the Plume. It was a blank sheet, and it was warm, and I told you someone had only just lifted the pen.
  asm_ferrun: I did not tell you I had held it before. Nineteen years ago, in this room, when a letter came from a magister who had found something in a cupboard. I have kept a page for you in this house ever since. I may only give it by hand.
  choice
    "Then give it to me. I've come a long way for it."
      asm_ferrun: You have. And I cannot. Not for want of will.
    "Everyone's known about me for nineteen years except me."
      asm_ferrun: Three people. A lamplighter, a blind monk, and one other who does not know that he knows. It is a small conspiracy. I am sorry it was necessary.
    "Where is it?"
      asm_ferrun: Below. And that is the trouble.
  asm_ferrun: A fortnight ago a physician came to the gate. Soft voice. Clean hands. He walked the Road as if it were a garden path. He said the Order was sick with remembering and that he had come to ease us.
  asm_ferrun: Brother Sallow. I knew what he was. I let the porter admit him, because we admit everyone, and because I thought: he cannot show a blind man the page where he does not grieve. And he could not. So he went down to the lists instead.
  asm_ferrun: He is in the undercroft with the true list. The names of the erased, in ash-ink, that the knife cannot see. He has found that bleach can. He is taking them out. Kindly. One at a time. He says each one is a small mercy.
  if party saffi
    saffi: He said that in Zahirat. "The infected stacks." He stood in front of ten thousand scrolls and called a fire a treatment. He has exactly one idea and he's had it in every country.
  if party corwin
    corwin: Eleven went down, the porter says. Nine came up. I've led patrols with worse odds. I didn't care for them either.
  asm_ferrun: Your page lies on the lectern at the foot of the third floor. I put it there myself the day I came north. I thought it the safest shelf in the world. I was a fool; I had forgotten that safe places are simply where the enemy looks last.
  asm_ferrun: He will not be able to bleach it. There is no name on it to take. But he will have read it. I am sorry for that. It was yours to read first.
  asm_ferrun: Brother Hasp will open the stair. Stop him, child. And then go on past him, and read.
  quest mq09 40

[script asm_ferrun_after]
script:
  * Ferrun has not moved from under the altar. But there is a second stool beside his now, and he has had someone light the brazier.
  asm_ferrun: Sit. You have it inside your coat; I can feel the warm from here. Do not speak yet. People always speak too soon after. Let it be heavy for a moment.
  * You sit. The page is warm against your ribs. Somewhere overhead a bell-rope creaks, experimentally.
  asm_ferrun: You will want to know what you are. Everyone will tell you. The enemy will tell you tomorrow, on the mountain, and he will be sure. So let an old man who reads for a living tell you first, and then you may ignore us both.
  asm_ferrun: You are not his daughter. He tried to write her and the Margin gave her back struck. You are not her replacement; a replacement has the old name with the ink scraped off, and you have no name at all.
  asm_ferrun: You are what a nine-year-old asked for and was told could not be had by asking. Someone to be older than. Her father wrote it down three nights after she was gone, with a splinter of the pen that wrote the world, and he did not know how to finish, so he did not. He lifted the pen.
  asm_ferrun: Everyone else in creation was written to the end by somebody else. The gods wrote death in at the first line. They wrote me blind and they wrote your knight his long guilt. You are the one sheet they never touched. A person nobody wrote. Written anyway. By a lamplighter, mostly, and by yourself.
  choice
    "Osric knew, and he raised me anyway."
      asm_ferrun: He raised you BECAUSE. He wrote to me: "I have been holding it for an hour, and it simply is." That is the most exact theology I have ever been sent, and it came from a man in a cupboard.
    "So I'm a name-day present that got lost in the post."
      asm_ferrun: Seven years early and to the wrong address. Yes. And kept, and fed, and taught to trim a wick. I have read worse provenance on kings.
    "He doesn't know I lived."
      asm_ferrun: No. He thinks nothing lives unwritten. He has built his whole clean page on that. He looked for "the blank" for nine years and never once thought it might have a face.
  asm_ferrun: Now. The use of it, since the world will not wait for you to be done feeling. The list goes to Lastlight tonight by sledge. With it the Order can read that army up the mountain and keep it an army.
  asm_ferrun: But the mountain has a door, and the door has a keeper. North-east of here the ice has grown round a sentence. Nobody knows whose. Nobody finished it. It has been stopped so long that it has frozen, clause on clause, and the monks call it the Frozen Sentence.
  asm_ferrun: At its heart there is a thing. White. One eye. It is not a beast. It is the hole the first erasure tore, twelve winters ago, when a child was struck from the world. Everything struck since has fed it. It lies across the only way to Colophon.
  if pal_ally_dvarrin
    asm_ferrun: The Dvarrin have cut the glacier's door for you. I heard the charges. I was grateful, and I was also asleep, and I have forgiven them.
  if pal_ally_flag
    asm_ferrun: And there are sailors on the ridge above it with harpoons, of all things. I am told their Admiral said "you don't duel it, you fish". I have never met her. I have decided she is my favourite.
  asm_ferrun: Kill it, and the way is open, and the weather will come back. Go carefully. And child: when you look into that eye, it will show you the page where you are not. Everyone sees it. You are the only one for whom it will be a lie.
  quest mq09 70
  xp 3000

[npc asm_chanter]
name = Sister Antiphon
sprite = char.monk
face = face.folk.monk.7
script:
  asm_chanter: We recite in pairs. One reads the life; one says "it is heard". I am a hearer. My reader went down to the undercroft eleven days ago to reason with the physician.
  if q.mq09 >= 50
    asm_chanter: She came up this morning. Walking. She does not know my name. She knows the response, though. I read her a life, to try, and she said "it is heard" in the right place. It is in the muscle. The Abbot says that is where the Order has always really been kept.
  else
    asm_chanter: I have been saying "it is heard" to an empty stool. Somebody must. A life read to no one has not been read.

[npc asm_vigil]
name = Brother Wake
sprite = char.monk
face = face.folk.monk.3
script:
  asm_vigil: Morrow is the Reader. People think that means she judges. She does not judge. She reads. Carefully, once, to the end, without skipping. Do you know how rare that is? Most of us are never once read without being skimmed.
  if knows_origin
    asm_vigil: And you: no Reader. I have been turning it over. I think it means nobody is going to do it for you. You will have to be the one who pays attention to your own life. I find I am a little envious, and a little appalled.

# ---------------------------------------------------------- the scriptorium

[npc asm_gloss]
name = Brother Anselm Gloss
sprite = char.scholar
face = face.folk.scholar.3
script:
  if q.pal_words == 0
    asm_gloss: Hm? Oh. A visitor. Mind the slips. No, the other slips. Those are verbs.
    asm_gloss: Anselm Gloss. Philologist. I study the Frozen Sentence. The brothers think it a hazard. It is a TEXT. The largest single utterance in the world and nobody has parsed it because it is on a glacier and there are things with teeth.
    asm_gloss: The ice is words. Stopped ones. Most are fragments. But lower down there are whole ones, clear as flies in amber. Three, I think, by my soundings: in the second, third and fourth caverns. If you are going in anyway...
    choice
      "I'll bring you what I find."
        asm_gloss: Wrap them. They are cold enough to burn, and they resent being read out of order.
        quest pal_words 10
      "Whose sentence is it?"
        asm_gloss: THAT is the question. The grammar is not human. It is not Asteranean. It is older than the Third Writing and it stops in the middle. Somebody very large began to say something and could not go on. Bring me the three and I shall tell you who.
        quest pal_words 10
      "Things with teeth. You said it."
        asm_gloss: Yes, well. Scholarship has costs. I had rather hoped they would be yours.
  elif q.pal_words == 10
    if has pal_word_i and has pal_word_am and has pal_word_sorry
      run asm_words_end
    else
      asm_gloss: Three whole words. Second, third and fourth caverns of the ice. I have the bench cleared. I have had it cleared for six years.
  elif asm_words_read
    asm_gloss: They read it at vespers. Three words. The whole house stood. Nobody said "it is heard"; it did not seem to be ours to answer. I have written no paper. Some findings are not for publishing. They are for knowing.
  else
    asm_gloss: I have written the paper. "On an Unfinished Apology in the Hand of the Makers." Nobody will print it. There is nobody left to print it. I have made four fair copies and sent one to Zahirat, on principle.

[script asm_words_end]
script:
  * Gloss sets the three blocks on his bench in the order you found them, and then in another order, and then sits down rather suddenly on a stool that is not quite behind him.
  asm_gloss: "I." "am." "sorry."
  asm_gloss: That is all. That is the whole legible part. And look at the hand. Look at the pressure. Five strokes laid over one another in every letter, as if five pens wrote it at once and none of them wanted to be the one seen writing it.
  asm_gloss: There are thumbprints in the frost. Five. I have spent six years on the grammar of a sentence, and it is the oldest sentence there is, and the makers of the world got three words into it and stopped.
  asm_gloss: Sorry for what? For the first scraping? For Asterane? For writing death in? The rest of the glacier is the rest of the sentence. A mile of ice. They could not finish.
  if party mari
    mari: I can finish it for them. I was there for what it is about.
    * She does not finish it. She puts her hand, flat, on the third block, and the frost under it clears for a moment, like breath off a window.
    mari: No. Let them. I have waited two thousand years. I can wait until they find the words. But it is something, to know they started.
  asm_gloss: What does one DO with this? I could publish. It is the greatest discovery in the history of letters. Or I could give it to the Abbot, to be read aloud at vespers, once, and never written down.
  choice
    "Publish it. People should know the gods tried."
      asm_gloss: Yes. Yes. An apology nobody hears is only a regret. I shall call it a preliminary note. I shall be insufferable. Take this; it is my working lexicon, and I shan't need it now. I know how the sentence starts.
      take pal_word_i
      take pal_word_am
      take pal_word_sorry
      give pal_gloss
    "Read it at vespers. It was said to the dead, not to scholars."
      asm_gloss: ... You are right, and I resent it, and I shall carry them over myself. The Abbot will know how to say three words. He has had practice with the short ones.
      take pal_word_i
      take pal_word_am
      take pal_word_sorry
      set asm_words_read
      rep monks 10
      give seed_will
      give seed_ink
  xp 5000
  quest pal_words 100

[npc asm_tamsin]
name = Novice Tamsin
sprite = char.child_f
face = face.folk.child_f.1
script:
  if q.asm_ahead == 0
    asm_tamsin: Are you the one who can't be read? Then I can tell you, because you can't be on any list and so you can't tell the list on me.
    asm_tamsin: There's a shelf we're not to open. Not the dead, and not the erased. The DUE. People who aren't finished yet, but the last page is already written. I only wanted to see if I was on it. I'm not. It was the next one along.
    asm_tamsin: "Maud Brask, captain. Tonight, on the east picket, of teeth." She gave me an apple once, at the gate. She said I'd a good straight back for a nun.
    asm_tamsin: If I tell the Abbot, I've read the shelf, and I'm out. If I don't, she's on the picket. You go to Lastlight. You could just... say.
    choice
      "I'll find her."
        asm_tamsin: Don't tell her it was me. Tell her it was a novice. There are lots. Well, there are four.
        quest asm_ahead 10
      "The page is written. Can it even be changed?"
        asm_tamsin: Everyone says no. But everyone also said nobody could have no page at all, and you're standing on my foot.
        quest asm_ahead 10
      "You should tell the Abbot."
        asm_tamsin: I know I should. That's why I'm telling you.
  elif q.asm_ahead == 10
    asm_tamsin: South gate of Lastlight. Captain Brask. It says TONIGHT. Whichever tonight you get there, I think. The shelf's funny about time.
  elif q.asm_ahead == 20
    * Tamsin already has the book open. She has had it open since you left. She turns it round to show you.
    if asm_brask_stood
      asm_tamsin: It's still there. "Tonight, on the east picket, of teeth." But look. After "teeth". The ink's WET. Somebody's added: "sixteen stitches. Lived. Had pie."
      asm_tamsin: It's not a monk's hand. It's not anyone's. The page just... went on.
    else
      asm_tamsin: It's gone. The whole entry. Not bleached, look, there's no stain. There's just the next name moved up. As if the book had coughed.
      asm_tamsin: Nobody stood the picket? Nobody at ALL? Then there wasn't anybody there for it to be true about.
    asm_tamsin: The lists can be wrong. That's the worst thing I've ever found out. I'm a novice of an order that's only FOR the lists.
    choice
      "Or it's the best thing. It means the last page isn't written till you get there."
        asm_tamsin: ... I'm going to tell the Abbot. All of it. The shelf too. I think he'd want to know before tomorrow. I think it might be the only thing anyone's found out this year that he'd want to know.
      "Don't read ahead again."
        asm_tamsin: No. I shan't need to. It doesn't work.
    if asm_brask_stood
      give ring_guard
    else
      gold 1000
    xp 4000
    quest asm_ahead 100
  else
    asm_tamsin: The Abbot wasn't angry. He laughed. He said, "Seventy years I have been telling the bereaved it was written, and a child with an apple has found the erratum." Then he gave me the shelf to dust. I think it was a punishment. I think it was also a promotion.

[npc asm_copyist]
name = Brother Minim
sprite = char.monk
face = face.folk.monk.2
script:
  asm_copyist: Ash-ink. Do you know how it is made? When a life has been read to the end we burn the reading-copy and grind the ash with gall. So every name on the true list is written in other people's finished stories.
  asm_copyist: The knife does not see it. The knife looks for a True Name, and ash has none; it has been read already. We thought that made the list safe. Then the physician came with a bottle of something that does not look for names at all. It only looks for dark.

[script asm_rub_shelf]
script:
  * The end of a shelf, where a hand has rested for decades. You rub the wood with your thumb and letters rise in it, shallow, cut with a pen-knife by somebody bored.
  "The shelf": V.E.V. WAS HERE AND FOUND THE CATALOGUE WANTING. ALSO H.L., WHO FOUND V.E.V. WANTING. ALSO O.V., WHO WAS ONLY LOOKING FOR THE PRIVY.
  if !asm_rubbed_shelf
    set asm_rubbed_shelf
    xp 800
    * Three students of the Athenaeum on a winter visit, forty years ago. Vaughn Erasmus Vael. Hesper Lune. Osric Vane. They were friends. Of course they were. It is always the people who shared a bench.

# ------------------------------------------------------- refectory and guests

[npc asm_suet]
name = Brother Suet
sprite = char.monk
face = face.folk.monk.0
script:
  asm_suet: Barley, barley, and on feast days, barley with a rumour of onion. The Order holds that the body should not distract from the reading. I hold that the Order has never had my dumplings, because I am not allowed to make them.
  if party brakka
    brakka: Not ALLOWED? Who signed that? Show me the rule. I'll have it struck by supper.
    asm_suet: It is not written. It is only understood.
    brakka: Then it's not a rule, it's a mood! Make the dumplings, man! I'll indemnify you!
  if q.mq09 >= 60
    asm_suet: I made the dumplings. The night you came up from below. Nobody said a word. The Abbot had three.

[npc asm_eater]
name = Brother Ember
sprite = char.monk
face = face.folk.monk.1
script:
  asm_eater: I was one of the nine who came up. From below. I am told I went down to argue with him.
  asm_eater: I do not remember the argument. I remember it was pleasant. He had a way of agreeing with you until you had nothing left. I came up the stair feeling very light. It was an hour before I noticed I could not think of my mother's name.
  if q.mq09 >= 50
    asm_eater: It has not come back. They say it may be on the list. I am going to go down and look. I am afraid to. Imagine reading a stranger's name and being told: that was the person who loved you first.

[npc asm_pilgrim]
name = Ysbel, a Pilgrim
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  asm_pilgrim: I came to be read early. I'm eighty-four and I thought: why wait, get it done while I can still correct them.
  asm_pilgrim: They won't. They say it has to be to the END. I said I've been at the end for six years, it's just very slow. The Sister said, "Then there is more to read than you think, madam." Cheek. I rather liked her.

[npc asm_guestmaster]
name = Brother Hospes
sprite = char.monk
face = face.folk.monk.1
script:
  asm_guestmaster: The guest-house. The beds are hard and the blankets are honest. We ask nothing. You may leave something in the box if you wish, but most who come here have already given the Order all they had: somebody to read.
  choice
    "A bed for the night."
      inn 0
    "What's in the cupboard?"
      shop asm_stores
    "Nothing."

# ----------------------------------------------------------- the undercroft

[npc asm_hollow_brother]
name = A Hollow Brother
sprite = char.monk
face = face.folk.monk.2
script:
  * A monk sitting on the floor with his back to a shelf, hands open in his lap. He looks up at your light, pleasantly, as at a visitor whose name is on the tip of his tongue.
  "Hollow brother": Oh. Good evening. Have you come to be eased? He is further down. He has such a gentle way.
  "Hollow brother": I came down to stop him. I think. There was something I was very angry about. He asked me what it was, and I told him, and he said "there, now", and I have not been able to find it since.
  "Hollow brother": I feel so much better. I keep reaching for it, to check. Like a tongue to a tooth. It is very peaceful where the tooth was.
  if party elowen
    elowen: I have seen that smile. In a glade, on my mother. Do not envy him. It is a house with the lamps lit and no one home.

[script asm_rub_shelfmark]
script:
  * A shelf-mark painted on the end of the stack, and under it, where your palm passes, a second label in ash that only shows when it is touched.
  "The shelf": HERE BEGIN THE ERASED. THEY ARE NOT DEAD. DO NOT RING FOR THEM. READ THEM ALOUD WHEN YOU CAN, SO THAT SOMEWHERE THEY HEAR THEIR NAMES.
  if !asm_rubbed_mark
    set asm_rubbed_mark
    xp 800

[script asm_under_voice]
script:
  * A voice comes up through the floor of the stacks: soft, unhurried, the voice of a man reading to an invalid.
  "A voice below": ...Hallet, Jonas. Hallet, Margery. Hallet, the infant, not yet named. There. And there. And there. You see? Nobody cried out. Nobody ever does.
  * Between the shelves, three hooded shapes turn toward your light. They have the Order's habit. Under the hoods there is the Order's face, with everything that was written on it carefully removed.
  if party corwin
    corwin: Those were the two who didn't come up. And one other. Steady. They'd thank us if they could find the word for it.
  battle hollow_monk hollow_monk hollow_monk noflee
  * They fold down where they stood, like habits dropped on a floor. There is nothing in them to bury. There will be three more blank stones in the yard.

[script asm_sallow]
script:
  * The foot of the last stair. A long room of shelves in ash-ink, and at a reading-desk in the middle of it a thin man in bleached robes, gloved, with a censer smoking white at his elbow and a ledger open before him.
  * He is drawing a small sponge down the page, one line at a time, with the care of a nurse washing a face.
  "Brother Sallow": One moment. I do not like to stop in the middle of a family.
  * He finishes the line. He lays the sponge in its dish. He turns, and smiles, and it is a kind smile, and that is the worst of it.
  "Brother Sallow": The lamplighter. You look tired, my dear. You always look tired; I noticed it in Zahirat. That is what remembering does. It is a wasting disease, and you have the worst case I have ever seen.
  if party saffi
    saffi: You burned my Library.
    "Brother Sallow": I recommended a treatment, Highness. Your aunt administered it. I never light the fire myself. I have very clean hands; it is rather the point of me.
  "Brother Sallow": Do you know what this is? The monks' great secret. A list of every wound the world has. They KEEP them. In a cellar. They come down and read them aloud so the wounds will stay open.
  "Brother Sallow": I have taken nine hundred names out this fortnight. And nine hundred times, somewhere, a widow has put down a letter and wondered why she was crying, and stopped. I have watched it happen. Their faces go smooth. It is the loveliest thing.
  if lst_edda_gone or q.lst_mask >= 100
    "Brother Sallow": There was a novice. Edda. She said thank you so nicely. Then she ran from us in the night. I have wondered since what I did wrong. I think I left a corner of it in.
  choice
    "Their faces go smooth because there's no one behind them."
      "Brother Sallow": Yes. Peace often looks like that from the outside. You should see your own face, my dear, and then tell me which you would rather wear.
    "You missed one. The page on the lectern. No name to sponge."
      "Brother Sallow": Ah. Yes. I read it. I confess it troubled me; I do not like a wound I cannot find the edges of. I read it four times and had to sit down.
    "Put the sponge down."
      "Brother Sallow": I shall. When the page is clean. One does not leave a dressing half done.
  "Brother Sallow": I read your page, you see. I know what you are and I know who made you, and I have not told him. Shall I say why? Because it would HURT him. He believes nothing lives unwritten. If he learned his one failure had been walking about for nineteen years, lighting lamps, being loved...
  "Brother Sallow": He might stop. And then all of this would go on. All of it. Every sickroom. Every little grave. I could not bear that. So I have been merciful to him, as I am to everyone, and kept it from him.
  "Brother Sallow": I cannot ease you. There is nothing in you to take hold of. So I am afraid we shall have to do this the other way. I am sorry. I do so dislike a scene.
  if pal_ally_qasreth
    * He lifts two gloved fingers to summon his Hierophants out of the stacks. Nothing comes. On the floor between the shelves lie two white masks, and across the brow of each a line of neat Qasrethi script: COUNTER-SIGNED. VOID.
    "Brother Sallow": ... Oh. Scribes. How very thorough of them.
    battle sallow_2 noflee
  else
    * He lifts two gloved fingers, and two blank-masked Hierophants step out of the stacks on either side of him with the white light already in their hands.
    battle sallow_2 redactor_hierophant redactor_hierophant noflee
  * The censer rolls under the desk and goes out. Brother Sallow sits down on the floor against the shelves of the erased with his gloves in his lap, quite gently, as he did everything.
  "Brother Sallow": Well. That is unpleasant. I had forgotten how much it... no. I had not forgotten. I had it taken out. Years ago. I had forgotten that I had it taken out.
  "Brother Sallow": There was a ward. Children. A grey fever. I sat with forty of them and I could do nothing, and one night I thought: if I did not remember this, I could go on. And a voice under the floor said: I can arrange that.
  "Brother Sallow": It has all come back in. Just now. All forty. Their names. Oh. Oh, that is what it was for.
  * He reaches for the sponge. His hand stops over it, and stays there.
  "Brother Sallow": No. I think... I think I shall keep them. Just for the minute I have. Somebody should have. Lamplighter. You cannot forget. I am sorry; that means you are going to have to remember me. It is the one unkindness I ever meant.
  * He says the forty names. He gets to the end of them. Then he is only a thin man in white, asleep against a shelf, and the ledger on the desk has stopped going pale.
  if party saffi
    saffi: I wanted to hate him the whole way through. He's made even that difficult. Add it to the list of things he bleached.
  if party nib
    nib: He was the only one of them who was sorry. Nib does not know if that is better. Nib thinks it might be worse.
  xp 9000
  give sovereign_remedy
  * Beyond the desk the stair goes down once more, into a room with a single lectern.
  quest mq09 50

# ------------------------------------------------------------- the true list

[script asm_rub_ledger]
script:
  * The floor between the shelves is worn in two tracks by a century of sandals. Between the tracks, where no one treads, your hand finds a line of ash-script set into the stone itself.
  "The floor": ENTRY THE FIRST. THE WINTER OF THE FIRST BLANK. BEFORE HER THERE WAS NO LIST BECAUSE THERE WAS NO NEED OF ONE.
  if !asm_rubbed_ledger
    set asm_rubbed_ledger
    xp 800

[script asm_origin]
script:
  if knows_origin
    * The lectern is bare. The page is inside your coat, where it has been since, and it is still warm.
    if party mari
      mari: Leave the lectern empty. It looks well. It looks like a thing that has finished waiting.
    end
  * The true list. It is not a book. It is a room: shelf on shelf of grey ledgers, every line in ash-ink, the names of everyone the world has been made to forget.
  * You walk the shelves with your lamp, and the names come up to the light like fish.
  * TOBIAS REED, WELL-KEEPER. Then, on its own line, because the monks are thorough: THE MOOT OAK OF HOLLOWMERE, AGED FOUR HUNDRED YEARS, A TREE.
  * OSRIC VANE, LAMPLIGHTER, FORMERLY MAGISTER. TAKEN IN THE MILL LANE IN THE MIDDLE OF A SENTENCE. THE SENTENCE WAS: "RUN, {wren}, AND DON'T".
  * They did not write what he was going to say next. They did not know. You do not know either. You have had a year to wonder.
  if hesper_erased
    * HESPER LUNE, ARCHMAGISTER. AT THE GATE OF THE ATHENAEUM, HAVING FIRST THROWN A KEY.
  if party nib
    * Nib has stopped at a low shelf. He is reading with one finger, which he never does, because he says reading with a finger is for people who do not trust the words to stay put.
    nib: Lower Lilies. Forty houses and a bell. "Entered on the word of a child found in the reeds who would give no name but a pen's."
    nib: They wrote it down. Somebody wrote it DOWN. Nib has been singing it for years to people who clap in the wrong places, and it was in a cellar in the snow the whole time, spelled right.
  if party elowen
    elowen: There is a shelf for the Thornwald. It is longer than I had hoped, and shorter than I had feared. I am going to stand here a moment. Do not wait for me.
  if party corwin
    corwin: Greywatch. Second company. All of them. And at the foot of the page, in a different hand: "one further name was presented by its owner, to be entered as struck by her own choice. The Order declined. The Order does not list the living."
    corwin: She came here. She asked them to write her down as gone, and they wouldn't. Stubborn old crows. I could kiss every one of them.
  * At the far end the shelves stop. There is a lectern, and above it, on the wall, the first entry of all, cut into the stone because there was no ledger yet to put it in.
  "The wall": LIESEL VAEL OF HIGHCALDER, AGED NINE. NOT DEAD. STRUCK. THE FIRST. HER MOTHER LAID ONE PLACE AT TABLE THAT NIGHT AND DID NOT KNOW WHY SHE WEPT.
  "The wall": HER LAST RECORDED WISH, AS GIVEN TO THIS HOUSE BY HER FATHER: FOR HER NAME-DAY, A BROTHER OR A SISTER. "I DON'T MIND WHICH. ONLY SOMEONE TO BE OLDER THAN."
  * On the lectern under it lies a single sheet. There is no name at the head. You put your hand on it, as you would on a rubbing, and it is warm.
  * Three hands have written on it. The first is small, upright and exact: a scholar's. The ink has gone brown.
  "The first hand": Third night. I have written LIESEL forty-one times with the splinter and the Margin returns it struck each time. She cannot be written back. A name once cut does not take ink.
  "The first hand": I stopped. I sat. And then, I do not know why, I wrote the other thing instead. The thing she asked for in the autumn, that I told her could not be had by asking. I did not write a name. I had none left in me. I only wrote: someone.
  "The first hand": It took. God help me, it took. There was a child on the page. It was warm. It looked at me. And I looked for it in the Margin while I held it, and there was a space there the shape of a person, and nothing in the space.
  "The first hand": Nothing lives unwritten. I know the law of it better than any man alive. It will be gone by morning and I cannot watch a second one go. I have wrapped it in her blanket with the splinter, which I never want to see again.
  "The first hand": There is a lamplighter's door at the end of the street. They keep a light all night; it is the one trade that does. I left it on the step, in the warm, and I did not knock. I am sorry, little one. Whoever you were going to be. V.E.V.
  * The second hand is a different matter: broad, quick, ink-spotted, a hand you have seen on a thousand slate-bills and on the lid of the oil-cupboard at home. The date on it is seven years EARLIER than the first.
  "The second hand": Ferrun. There is a baby in my oil cupboard. It was not there at dusk and the door was latched. With it: a blanket in a scholar's knot, and a quill-knife I would know anywhere, it is the shaft-splinter from the Athenaeum reliquary, which I saw in its case this morning.
  "The second hand": I have looked for the child in the Margin. There is a space the shape of a person. No name. I do not know whose it is or what it is or when it is from, and I have a professional suspicion that last question is the right one.
  "The second hand": I am resigning my chair. I am going to go and trim lamps somewhere nobody looks, and raise whatever this is as if it were simply a child. Because, Ferrun, I have been holding it for an hour. And it simply is. Yours in haste and some alarm, Osric.
  "The second hand": Postscript, seven years on. Vaughn Vael has left court and they say the reliquary splinter went with him. It did not. It has been in my oilcloth since before he took it. I know his knot. I have stopped trying to do the arithmetic. The child is seven, cannot whistle, and calls me "Os". Say nothing to anyone. Least of all to him. It would break what is left.
  * The third hand is a monk's, in ash, and very shaky: an old blind man's, written by feel.
  "The third hand": Entered here because there is nowhere else to enter it. Not dead. Not struck. Not born. A thing with no True Name is not pinned to its line; it comes to rest where there is room. There was room in a cupboard in Hollowmere. I held this page the night the letter came. It was warm. Someone had only just lifted the pen. I have kept it under my own pillow nineteen years. It has never cooled. F.
  * That is all that is on the page. Below the third hand there is a great deal of space.
  fx blank
  * You were Liesel Vael's name-day gift. Asked for by a child of nine. Written by her father three nights after she was gone, with a piece of the pen that wrote the world. Left at a door. Found, seven years the wrong side of that night, by the only man in Caldermark who would look at a thing with no name and say: it simply is.
  * Nobody wrote you. You were written anyway.
  choice
    "(Fold the page and put it inside your coat.)"
      * It sits against your ribs like a hand.
    "(Read it again.)"
      * You read it again. It says the same thing. It is still warm.
      * You fold it and put it inside your coat.
    "(Say it aloud, once: 'Someone to be older than.')"
      * The shelves of the erased take the sound and keep it. The wall with the first entry on it is very quiet.
      * You fold the page and put it inside your coat.
  give asm_page
  set knows_origin
  if party corwin
    corwin: ...
    corwin: I'll say something at the fire. Not here. I'm not built for saying things in cellars.
  if party saffi
    saffi: The dates are wrong. Seven years wrong. A thing can't arrive before it's sent. Unless it isn't pinned. Unless having no name means having no "when"... I am going to need a much bigger sheet of paper. Later. I'm sorry. Later. Are you all right?
  if party brakka
    brakka: A scholar's knot and a cupboard. HA! That's no kind of provenance. I've seen foundling-tags with more on them. ... You want my professional opinion? Fine work. Whoever finished it.
  if party mari
    mari: You were written straight on to the page, with no draft, by a man who did not know how to stop, and you stood. I have something to tell you about that. Tonight, or tomorrow. When there is a fire.
  if party isolde
    isolde: He told me nothing lives unwritten. He was certain. It was what I struck my name on.
    isolde: He was wrong. I'd like to be there when he finds out.
  * Behind you on the stair, a stick taps, and stops.
  asm_ferrun: You have read it. I can hear it in how you are standing. Come up when you are ready, child. Not before. There is a stair in the corner that leads to the Hall. I shall have them light the brazier.
  xp 8000
  quest mq09 60
