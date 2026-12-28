# The Ashen Monastery: the mother house of Morrow's order, the true list, and the warm page.

[script asm_arrive]
script:
  if !pal_road_walked
    set pal_road_walked
    * The Road ends at a grey wall and an open gate. Over the gate is carved: WE READ YOU TO THE END.
    scene look 8,5
    * Inside there is a cloister, a garden and a bell-tower. The bell is silent.
    scene look 25,20
    * In the graveyard, more than half the stones have nothing on them.
    scene look 8,20
    if party mari
      mari: This house is built on top of my city. The lower stones are Asteranean. I wonder if the monks ever heard us down there.
    if party elowen
      elowen: It is too quiet here. Something is wrong.
    xp 2000
    if q.lst_lamp == 10 and has pal_ash_wick
    quest lst_lamp 20
  if q.mq09 >= 20 and q.mq09 < 30
      quest mq09 30

[npc asm_porter]
name = Brother Latch
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq09 < 50
    asm_porter: You walked the Road, so you may come in. That is our only rule here.
    asm_porter: The Abbot is in the Hall of Recital, the long roof north of the garden. Speak up when you go in. He is blind, and he likes to know who is there.
    asm_porter: And do not go down the low door west of the graves. A physician is down there. Eleven of us went down in the last two weeks to see what he was doing. Nine came back, and they are not themselves.
  elif !knows_origin
    asm_porter: Did you hear the bell? It rang once, by itself, just when you must have been at the bottom. It had not rung for two weeks.
  else
    asm_porter: I have kept this gate for twenty-two years, and you are the one the whole house was waiting for. I wish I had said something better. I said "mind the step". I always say that.

[npc asm_keymonk]
name = Brother Hasp
sprite = char.monk
face = face.folk.monk.0
script:
  if q.mq09 < 40
    asm_keymonk: This is the stair to the undercroft, the cellar under the monastery. The Abbot told me to keep it shut. Speak to him first. I only open it if he says so.
  elif q.mq09 < 50
    asm_keymonk: It is open. The Abbot said you would come, and that I should not go down after you. I am ashamed to say I was glad.
    asm_keymonk: There are three floors of shelves. The true list is at the bottom of the third, and so is he. You will smell him first. He smells of clean linen and burnt matches.
  else
    asm_keymonk: I went down to look, after you stopped him. There are gaps on the shelves as wide as my hand. It may take us a hundred years to find out who they were. But the gaps have stopped growing.

[npc asm_reader]
name = Sister Lection
sprite = char.monk
face = face.folk.monk.5
script:
  asm_reader: ... Hobb, called Young Hobb though he was eighty. Kept bees. Was stung on his wedding day and laughed. Read to the end.
  asm_reader: Forgive me. I am in the middle of a village. I am reading out the lives of its dead. We do it by the well, so that the water can hear. It is an old custom.
  if knows_origin
    asm_reader: You are the one with no page. I read forty lives a day, and they all end with the same words. I would love to know how yours will go.

[npc asm_oldmonk]
name = Brother Vigil
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  asm_oldmonk: These graves are our dead. Visitors think the blank stones are not finished. But they had names once. The names were erased after we buried them. We leave the stones, so people know that someone is here.
  if knows_origin
    asm_oldmonk: I met him, you know. Vael. It was twelve winters ago. A tall man in an archivist's coat came through the snow. He asked to see the first name on the true list. It was a child's.
    asm_oldmonk: He read it standing up. He asked if he might add something beside it. I said he must ask the Abbot. He left a folded sheet on the lectern and walked out into the snow with no hat.
    asm_oldmonk: I told him to mind the step.
  else
    asm_oldmonk: I have looked after this graveyard since before the first village went blank. I remember when you could read all the stones.

[npc asm_cat]
name = Requiem
sprite = char.cat
face = face.folk.cat.0
script:
  * A grey cat sits at the edge of a square of white ground. It is watching something in the white. Its tail moves.
  if party mari
    mari: Is that a small dog?
    * It is not a small dog. You explain cats to Mari. She listens very seriously.
    mari: A "cat". And it does not come when you call it? I like it very much.
  else
    * You can't see anything there. The cat goes on watching.

[npc asm_bellman]
name = Brother Toller
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq09 < 50
    asm_bellman: I ring the bell. One stroke for every life that has been read to the end. I have not rung it for two weeks.
    asm_bellman: People have died, but the rope will not move. I think it is because of the man below. While he is erasing names, the count is never right.
  else
    asm_bellman: The rope moved this morning. I rang nine hundred strokes, one for each person he erased before you stopped him. I do not know their names, but I rang for all of them.
    asm_bellman: I will ring for Sallow too. One stroke. Everyone gets one.

[npc asm_mourner]
name = A Woman from the South
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  asm_mourner: I walked here from Mosswater. It took four months. I wanted them to read my husband's life.
  asm_mourner: They looked for him. He isn't on the list of the dead. He's on the other one, the list of the erased. The Sister says he isn't dead. He's somewhere else. I asked where, and she said: underneath.
  if crown_taken
    choice
      "I've been underneath. There are lamps. Someone keeps them."
        asm_mourner: ... You mean it. I can see you do.
        asm_mourner: He was afraid of the dark. He'd never say so. I'm glad there are lamps. I'll stay here, then, until there's a way down to him. I've nothing to go home to.
      "I'm sorry."
        asm_mourner: So is everyone. Thank you.

[script asm_rub_grave]
script:
  * A blank headstone. You rub it, and letters come up where the name was erased.
  "The stone": TOBIAS REED OF HOLLOWMERE. WELL-KEEPER. HIS BROTHER, A MONK OF THIS HOUSE, ASKED FOR THIS STONE. THERE WAS NO BODY. BY EVENING THE BROTHER HAD FORGOTTEN HE ASKED.
  if !asm_rubbed_grave
    set asm_rubbed_grave
    xp 800
    * This is Tobin, who kept the well at home for sixty years. He was the first one you lost. He had a brother here, five hundred miles away.

# ------------------------------------------------------------- the Abbot

[npc asm_ferrun]
name = Abbot Ferrun
sprite = char.ferrun
face = face.ferrun
script:
  if q.mq09 < 30
    asm_ferrun: You have come early. Sit by the wall. We are not ready for you yet.
  elif q.mq09 == 30
    run asm_ferrun_meets
  elif q.mq09 == 40
    asm_ferrun: Go down, lamplighter. Three floors. He will speak gently to you, and some of what he says will be true. Stop him anyway.
    choice
      "Bless us first, Abbot."
        asm_ferrun: I do not bless people. I read. But sit a moment, and I will say your friends' names. It will help.
        heal
        save
      "I'm going."
  elif q.mq09 == 50
    asm_ferrun: He is quiet now. I felt it through the floor. Go back down, past where he was, to the lectern. Your page has waited nineteen years for you. You should read it before we talk.
  elif q.mq09 == 60
    run asm_ferrun_after
  elif q.mq09 < 90
    asm_ferrun: Go to the ice, north-east of here. The White Thing is in the middle of it. It has one eye. Do not look at the eye for long. It is a hole in the world, and everything that is erased makes it bigger.
    choice
      "Read us, Abbot."
        asm_ferrun: Sit, all of you. Tell me your names, slowly.
        heal
        save
      "We'll go."
  elif q.mq10 == 0
    asm_ferrun: It is gone. The Road will be safe again by spring. Go back to Lastlight. Your friends are waiting for you at a fire.
  else
    asm_ferrun: I am too old for the mountain. I will stay here and read. If there is still something to read tomorrow night, I will know that you won.
    asm_ferrun: Take your time at the top. Eat something first. I have read ten thousand lives, and you would be surprised how often that was the trouble.

[script asm_ferrun_meets]
script:
  * The Hall of Recital has stools for a hundred people, and nearly all are empty. An old blind man sits under the altar. He turns his head to listen.
  asm_ferrun: You walk like a lamplighter. Heel first, looking up. And there are others with you. You must tell me who they are.
  asm_ferrun: Come here. Closer. Give me your hand.
  scene hero 8,4
  * His hands are dry and very light. He holds yours for a while without speaking. Then he lets out a breath.
  asm_ferrun: Yes. Still warm. I held your hand once before, in the south, when you came for the Plume. I told you then that I felt a blank sheet, and that it was warm, as if someone had only just lifted the pen.
  asm_ferrun: There is something I did not tell you. Nineteen years ago I had a letter from Osric, about something he had found in a cupboard. It was about you. I have kept a page for you in this house ever since. I may only give it to you by hand.
  choice
    "Then give it to me. I've come a long way for it."
      asm_ferrun: You have, and I want to. But I cannot reach it.
    "Everyone's known about me for nineteen years except me."
      asm_ferrun: Only three people. Osric, me, and one other, who does not know that he knows. I am sorry we could not tell you.
    "Where is it?"
      asm_ferrun: It is below us, and that is the trouble.
  asm_ferrun: Two weeks ago a physician came to the gate. He had a soft voice and clean hands. He said the Order was sick with remembering, and that he had come to make us better.
  asm_ferrun: It was Brother Sallow. I knew what he was. But we let everyone in, and I thought I could deal with him. I was wrong. He went down to the lists.
  asm_ferrun: He is in the undercroft with the true list, the names of everyone who was ever erased. The enemy's knife cannot see our ash-ink. But Sallow uses bleach, and that works. He is wiping out the names one at a time. He thinks it is a kindness.
  if party saffi
    saffi: He did the same in Zahirat. He called our scrolls "infected" and told them to burn the Library. It's the only idea he's got.
  if party corwin
    corwin: Eleven went down, the porter says. Nine came up. We'll be careful.
  asm_ferrun: Your page is on the lectern at the bottom, past the third floor. I put it there myself the day I came north. I thought it was the safest place in the world.
  asm_ferrun: He cannot bleach it, because there is no name on it. But he will have read it. I am sorry for that. You should have been the first.
  asm_ferrun: Brother Hasp will open the stair for you. Stop Sallow. Then go on past him, and read your page.
  quest mq09 40

[script asm_ferrun_after]
script:
  * Ferrun is still sitting under the altar. There is a second stool beside him now, and the brazier is lit.
  asm_ferrun: Sit down. You have the page inside your coat. I can feel it is warm. Do not talk yet. Rest a moment.
  scene hero 9,3
  scene face hero 8,3
  * You sit. The page is warm against your ribs. Somewhere above you a bell-rope creaks.
  asm_ferrun: You will want to know what you are. Tomorrow, on the mountain, Vael will tell you, and he will sound very sure. So let me tell you first. Then you can make up your own mind.
  asm_ferrun: You are not his daughter. He tried to write her back, and it did not work. And you are not a copy of her. You were always somebody else.
  asm_ferrun: Liesel was nine, and she asked for a brother or sister. Three nights after she was gone, her father wrote that wish down with a piece of the pen that wrote the world. He did not know how to finish it, so he stopped. That was you.
  asm_ferrun: The gods wrote everyone else's life from start to finish. They made me blind, and they gave your knight his long guilt. They never wrote yours.
  choice
    "Osric knew, and he raised me anyway."
      asm_ferrun: He knew from the first night. He wrote to me: "I have been holding it for an hour, and it simply is." Then there were four pages about milk.
    "So I'm a name-day present that got lost in the post."
      asm_ferrun: Seven years early, and at the wrong address. Yes. Osric taught you to trim a wick. He complained of your wicks in every letter.
    "He doesn't know I lived."
      asm_ferrun: No. He believes nothing can live unwritten. His whole plan depends on that. He has looked for "the blank" for nine years, and he never thought it might be a person.
  asm_ferrun: Now, we must be quick. The list goes to Lastlight tonight by sledge. With it the Order can read the names of the whole army on the way up the mountain, and keep them from being erased.
  asm_ferrun: But something is guarding the way to the mountain. North-east of here there is a glacier. Someone began a sentence there long ago and never finished it, and the words froze. We call it the Frozen Sentence.
  asm_ferrun: In the middle of it is the White Thing. It is white and it has one eye. It is the hole that was made twelve winters ago, when Liesel was erased. It grows every time something is erased. It lies across the only way to Mount Colophon.
  if pal_ally_dvarrin
    asm_ferrun: The Dvarrin have cut a door into the glacier for you. I heard the explosions. They woke me up.
  if pal_ally_flag
    asm_ferrun: And there are sailors on the ridge above it, with harpoons. Their Admiral says you do not duel a thing like that, you fish for it. I think I would like her.
  asm_ferrun: Kill it, and the way is open. Go carefully, lamplighter. Its eye will show you the world as if you had never been in it. It does that to everyone. For you it will not work.
  quest mq09 70
  xp 3000

[npc asm_chanter]
name = Sister Antiphon
sprite = char.monk
face = face.folk.monk.7
script:
  asm_chanter: We recite in pairs. One reads the life, and the other says "it is heard". I am the one who says it. My reader went down to the undercroft eleven days ago to talk to the physician.
  if q.mq09 >= 50
    asm_chanter: She came up this morning. She does not know my name. But I read a life to her, and she said "it is heard" in the right place. So she has not lost everything.
  else
    asm_chanter: I still come here and say "it is heard" to her empty stool. I hope she comes back.

[npc asm_vigil]
name = Brother Wake
sprite = char.monk
face = face.folk.monk.3
script:
  asm_vigil: We serve Morrow, the goddess of death. People think she judges you. She doesn't. She reads your whole life, carefully, from beginning to end.
  if knows_origin
    asm_vigil: But she has no page for you. So nobody will read your life for you. I think you'll have to pay attention to it yourself.

# ---------------------------------------------------------- the scriptorium

[npc asm_gloss]
name = Brother Anselm Gloss
sprite = char.scholar
face = face.folk.scholar.3
script:
  if q.pal_words == 0
    asm_gloss: Hm? Oh. A visitor. Mind the paper slips. No, the other slips. Those are verbs.
    asm_gloss: I'm Anselm Gloss. I study old languages, and I study the Frozen Sentence. The brothers think it's just a dangerous glacier. It is a TEXT! It is the longest sentence in the world, and nobody has read it, because there are things in there with teeth.
    asm_gloss: The ice is made of words. Most are broken. But I think there are three whole ones, in the second, third and fourth caverns. If you are going in anyway...
    choice
      "I'll bring you what I find."
        asm_gloss: Thank you! Wrap them up well. They are cold enough to burn you.
        quest pal_words 10
      "Whose sentence is it?"
        asm_gloss: THAT is the question. It isn't human, and it isn't Asteranean. It is older than our world, and it stops in the middle. Somebody very big began to say something and could not go on. Bring me the three words and I will tell you who.
        quest pal_words 10
      "Things with teeth. You said it."
        asm_gloss: Yes, well. That is why I was hoping you would go.
  elif q.pal_words == 10
    if has pal_word_i and has pal_word_am and has pal_word_sorry
      run asm_words_end
    else
      asm_gloss: Three whole words, from the second, third and fourth caverns of the ice. I've cleared my bench for them. I cleared it six years ago.
  elif asm_words_read
    asm_gloss: They read it at evening prayers. Three words. The whole house stood up. Nobody knew what to answer. I'm glad I didn't publish it.
  else
    asm_gloss: I have written my paper. "On an Unfinished Apology in the Hand of the Makers." There is nobody left to print it, so I have made four copies and sent one to Zahirat.

[script asm_words_end]
script:
  * Gloss puts the three blocks of ice on his bench. He tries them in one order, and then in another. Then he sits down suddenly.
  asm_gloss: "I." "am." "sorry."
  asm_gloss: That is all we can read. And look at the writing! Every letter has five strokes on top of each other. Five hands wrote this together.
  asm_gloss: There are thumbprints in the frost. Five of them. It was the gods. They wrote the first three words, and then they stopped.
  asm_gloss: Sorry for what? For wiping out the first world? For Asterane? For making us all die? The rest of the glacier is the rest of the sentence. It is a mile of ice, and they could not finish it.
  if party mari
    mari: I know what it is about. I was there. They are sorry for Asterane.
    * She puts her hand flat on the third block. The frost under it clears for a moment.
    mari: I have waited two thousand years to hear that. ... Their handwriting was always poor.
  asm_gloss: What do I DO with this? I could publish it. It is the greatest discovery there has ever been. Or I could give it to the Abbot, to be read aloud at evening prayers, once, and never written down.
  choice
    "Publish it. People should know the gods tried."
      asm_gloss: Yes. Yes! People ought to hear an apology. Here, take my dictionary of the ice. I won't need it now.
      take pal_word_i
      take pal_word_am
      take pal_word_sorry
      give pal_gloss
    "Read it at prayers. It was said to the dead, not to scholars."
      asm_gloss: ... You are right. I don't like it, but you are right. I will carry them to the Abbot myself.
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
    asm_tamsin: Are you the one who isn't on any list? Then I can tell you a secret.
    asm_tamsin: There's a shelf we're not allowed to open. It isn't the dead, and it isn't the erased. It's people who are still alive, but their last page is already written. I only wanted to see if I was on it. I'm not. But I read the next one.
    asm_tamsin: "Maud Brask, captain. Tonight, on the east picket, of teeth." That means she's going to die! She gave me an apple once, at the gate. She was nice to me.
    asm_tamsin: If I tell the Abbot, he'll know I read the shelf, and I'll be sent away. If I don't, she'll die. You're going to Lastlight. You could just... tell her.
    choice
      "I'll find her."
        asm_tamsin: Don't tell her it was me. Say it was a novice. There are lots. Well, there are four.
        quest asm_ahead 10
      "The page is written. Can it even be changed?"
        asm_tamsin: Everyone says no. But everyone also says a person can't have no page at all, and you haven't got one. So please try.
        quest asm_ahead 10
      "You should tell the Abbot."
        asm_tamsin: I know I should. I'm scared to. Please, will you tell her?
  elif q.asm_ahead == 10
    asm_tamsin: She's at the south gate of Lastlight. Captain Brask. It says TONIGHT. I think that means whichever night you get there.
  elif q.asm_ahead == 20
    * Tamsin already has the book open. She turns it round to show you.
    if asm_brask_stood
      asm_tamsin: It's still there. "Tonight, on the east picket, of teeth." But look! After "teeth" the ink's still WET. It says: "sixteen stitches. Lived. Had pie."
      asm_tamsin: None of the monks wrote that. I don't know who did. The page just... went on.
    else
      asm_tamsin: It's gone. The whole entry. It wasn't bleached, there's no stain. The next name has just moved up.
      asm_tamsin: So nobody stood on the picket? Nobody at ALL? Then it couldn't come true.
    asm_tamsin: So the lists can be wrong. We're all taught that they can't be. What am I supposed to do now?
    choice
      "Be glad. It means the last page isn't written till you get there."
        asm_tamsin: ... I'm going to tell the Abbot. All of it. Even about the shelf. I think he'd want to know before tomorrow.
      "Don't read ahead again."
        asm_tamsin: No. I won't. I don't need to, if it can change.
    if asm_brask_stood
      give ring_guard
    else
      gold 1000
    xp 4000
    quest asm_ahead 100
  else
    asm_tamsin: The Abbot wasn't angry. He laughed. He said he's been wrong for seventy years, and he's never been so happy about it. Then he told me to dust that shelf. I think it's a punishment.

[npc asm_copyist]
name = Brother Minim
sprite = char.monk
face = face.folk.monk.2
script:
  asm_copyist: I copy the lists in ash-ink. Do you know how we make it? When a life has been read to the end, we burn the page and mix the ash into the ink.
  asm_copyist: The enemy's knife looks for True Names, and it can't find them in ash. We thought that made the list safe. Then the physician came with his bleach. Bleach takes out anything dark.

[script asm_rub_shelf]
script:
  * Someone has cut letters into the end of this shelf with a pen-knife. They are almost worn away. You rub the wood with your thumb.
  "The shelf": V.E.V. WAS HERE AND THINKS THE CATALOGUE IS BAD. H.L. WAS HERE TOO AND THINKS V.E.V. IS WORSE. O.V. WAS ONLY LOOKING FOR THE PRIVY.
  if !asm_rubbed_shelf
    set asm_rubbed_shelf
    xp 800
    * Three students were here on a winter visit, forty years ago. Vaughn Erasmus Vael. Hesper Lune. Osric Vane. They were friends once.

# ------------------------------------------------------- refectory and guests

[npc asm_suet]
name = Brother Suet
sprite = char.monk
face = face.folk.monk.0
script:
  asm_suet: We eat barley, barley, and on feast days, barley with a little onion. The Order says good food would distract us from reading. I make very good dumplings, but I am not allowed to.
  if party brakka
    brakka: Not ALLOWED? Who signed that? Show me the rule. I'll have it cancelled by supper.
    asm_suet: It is not written down. Everybody just knows it.
    brakka: Then it's not a rule! Make the dumplings, man! If anyone complains, send them to me!
  if q.mq09 >= 60
    asm_suet: I made the dumplings, on the night you came up from below. Nobody complained. The Abbot had three.

[npc asm_eater]
name = Brother Ember
sprite = char.monk
face = face.folk.monk.1
script:
  asm_eater: I was one of the nine who came back up. They tell me I went down there to argue with him.
  asm_eater: I do not remember the argument. I remember he was very pleasant, and I agreed with everything. I came up feeling happy. An hour later I found I could not remember my mother's name.
  if q.mq09 >= 50
    asm_eater: It has not come back. It may be on the list, so I am going down to look. I am afraid. I might read her name and not know it is hers.

[npc asm_pilgrim]
name = Ysbel, a Pilgrim
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  asm_pilgrim: I came to have my life read early. I'm eighty-four. I thought I'd get it done while I can still correct their mistakes.
  asm_pilgrim: They won't do it. They say they can only read it at the END. The Sister said, "Then there is more to come, madam." Cheeky. I liked her.

[npc asm_guestmaster]
name = Brother Hospes
sprite = char.monk
face = face.folk.monk.1
script:
  asm_guestmaster: This is the guest-house. The beds are hard, but the blankets are warm. It costs nothing. You may leave something in the box if you wish.
  choice
    "A bed for the night, please."
      inn 0
    "What's in the cupboard?"
      shop asm_stores
    "Nothing, thanks."

# ----------------------------------------------------------- the undercroft

[npc asm_hollow_brother]
name = A Hollow Brother
sprite = char.monk
face = face.folk.monk.2
script:
  * A monk sits on the floor with his back to a shelf. His hands lie open in his lap. He looks up at your light and smiles. He does not seem to know where he is.
  "Hollow brother": Oh. Good evening. Have you come to see the physician? He is further down. He is so gentle.
  "Hollow brother": I came down to stop him, I think. I was very angry about something. He asked me what it was, and I told him, and now I cannot remember it.
  "Hollow brother": I feel so much better. I keep trying to think what it was. But it is gone, and it is very peaceful.
  if party elowen
    elowen: I have seen that smile before, on my mother. Do not smile back.

[script asm_rub_shelfmark]
script:
  * A label is painted on the end of the shelf. You rub under it, and a second label comes up in ash.
  "The shelf": HERE BEGIN THE ERASED. THEY ARE NOT DEAD. DO NOT RING THE BELL FOR THEM. READ THEM ALOUD WHEN YOU CAN, SO THAT SOMEWHERE THEY HEAR THEIR NAMES.
  if !asm_rubbed_mark
    set asm_rubbed_mark
    xp 800

[script asm_under_voice]
script:
  * You hear a voice from the floor below. It is soft and slow, like a man reading to a sick person.
  "A voice below": ...Hallet, Jonas. Hallet, Margery. Hallet, the baby, not yet named. There. All gone. You see? It does not hurt anyone.
  scene come asm_hollow_a ~-2,-1 asm_hollow_b ~2,-1 asm_hollow_c ~0,-2
  * Three hooded monks have seen your light. Under their hoods the faces are blank. Everything they were has been wiped away.
  if party corwin
    corwin: Two of those must be the ones who didn't come up. Steady. We can't bring them back. We can only end it.
  battle hollow_monk hollow_monk hollow_monk noflee
  scene fall asm_hollow_a
  scene fall asm_hollow_b
  scene fall asm_hollow_c
  * There is nobody in the robes any more. There will be three more blank stones in the graveyard.
  scene hide asm_hollow_a
  scene hide asm_hollow_b
  scene hide asm_hollow_c

[npc asm_hollow_a]
name = A Hollow Monk
sprite = char.monk
face = face.folk.monk.2

[npc asm_hollow_b]
name = A Hollow Monk
sprite = char.monk
face = face.folk.monk.2

[npc asm_hollow_c]
name = A Hollow Monk
sprite = char.monk
face = face.folk.monk.2

[npc asm_hiero_a]
name = A Hierophant
sprite = char.redactor
face = face.folk.redactor.2

[npc asm_hiero_b]
name = A Hierophant
sprite = char.redactor
face = face.folk.redactor.2

[npc asm_sallow_desk]
name = Brother Sallow
sprite = char.sallow
face = face.sallow
script:
  "Brother Sallow": One moment, my dear.

[script asm_sallow]
script:
  warp asm_desk A
  * The last stair ends in a long room full of shelves. A thin man in bleached robes and gloves stands at a desk in the middle. White smoke rises from a censer beside him. There is a book of names open in front of him.
  scene hero 8,7
  * He wipes a small sponge down the page, one line at a time, very carefully. Each name he touches disappears.
  "Brother Sallow": One moment. I do not like to stop in the middle of a family.
  * He finishes the line and puts the sponge in its dish. Then he looks up and gives you a kind smile.
  scene friends 7,8 9,8 8,9
  "Brother Sallow": The lamplighter. You look tired, my dear. You looked tired in Zahirat, too. It is because you remember everything. It is an illness, and yours is the worst case I have ever seen.
  if party saffi
    saffi: You burned my Library.
    "Brother Sallow": I only gave advice, Highness. Your aunt lit the fire. I always keep my hands clean.
  "Brother Sallow": Do you know what this is? It is a list of everything sad that has happened to the world. The monks KEEP it in a cellar. They read it aloud, so that nobody can ever get over it.
  "Brother Sallow": I have taken out nine hundred names in two weeks. Each time, somewhere, a widow stopped crying. I have seen it happen. They forget, and their faces go smooth. It is lovely.
  if lst_edda_gone or q.lst_mask >= 100
    "Brother Sallow": We had a novice called Edda. She thanked me so nicely. Then she ran away in the night. I think I must have left a little of her mother in.
  choice
    "Their faces go smooth because there's no one behind them."
      "Brother Sallow": They are at peace, my dear. You are not. I know which I would choose.
    "You missed one. The page on the lectern. No name to sponge."
      "Brother Sallow": Ah. Yes. I read it. It upset me, I confess. There was nothing on it that I could take away. I read it four times.
    "Put the sponge down."
      "Brother Sallow": I will, when the page is clean. I always finish my work.
  "Brother Sallow": I read your page, you see. I know what you are, and I know that Vael made you. I have not told him. Shall I say why? Because it would HURT him. He believes nothing can live unwritten. He thinks you were gone by the morning after he wrote you.
  "Brother Sallow": If he knew you were alive, he might stop. Then everyone would go on suffering, all over the world. I could not bear that. So I have kept it from him. It is a kindness, like everything I do.
  "Brother Sallow": I cannot make you forget. So I am afraid I must kill you instead. I am sorry. I do hate a fuss.
  if pal_ally_qasreth
    * He lifts two fingers to call his Hierophants. Nobody comes. Two white masks lie on the floor between the shelves. Across each one is a line of neat Qasrethi writing: COUNTER-SIGNED. VOID.
    "Brother Sallow": ... Oh. The scribes. They have been very thorough.
    battle sallow_2 noflee
  else
    scene come asm_hiero_a 5,7 asm_hiero_b 11,7
    * He lifts two fingers. Two Hierophants in blank masks have come out from behind the shelves, with white light in their hands.
    battle sallow_2 redactor_hierophant redactor_hierophant noflee
  scene hide asm_hiero_a
  scene hide asm_hiero_b
  set asm_censer_out
  scene kneel asm_sallow_desk
  * The censer has gone out. Brother Sallow is on his knees behind the desk. He does not get up again.
  "Brother Sallow": Oh. It hurts. I had forgotten how much it... no. I did not forget it. I had it taken out of me, years ago.
  "Brother Sallow": I was a doctor. There was a ward full of children with a grey fever. Forty of them. I could not save any. One night I thought I could only go on if I forgot them. And a voice under the floor said it could do that for me.
  "Brother Sallow": It has all come back, just now. All forty of them. I know their names again.
  * He reaches for the sponge. His hand stops over it, and stays there.
  "Brother Sallow": No. I think... I think I will keep them, for the minute I have left. Somebody should remember them. Lamplighter, you cannot forget. So you will have to remember me as well. I am sorry.
  * He says the forty names. He gets to the end of them.
  scene fall asm_sallow_desk
  * He is dead. On the desk, the names have stopped fading.
  if party saffi
    saffi: I wanted to hate him the whole time. Now I can't even do that properly.
  if party nib
    nib: Nib is not going to take his gloves.
  xp 9000
  give sovereign_remedy
  * Behind the desk the stair goes down once more.
  scene friends in
  quest mq09 50

# ------------------------------------------------------------- the true list

[script asm_rub_ledger]
script:
  * The floor between the shelves is worn from a hundred years of sandals. Between the worn parts you find a line of ash-writing in the stone.
  "The floor": THE FIRST ENTRY. THE WINTER OF THE FIRST BLANK. BEFORE HER THERE WAS NO LIST, BECAUSE NOBODY HAD EVER BEEN ERASED.
  if !asm_rubbed_ledger
    set asm_rubbed_ledger
    xp 800

[script asm_origin]
script:
  if knows_origin
    * The lectern is bare. You have the page inside your coat, and it is still warm.
    if party mari
      mari: Leave it empty. The page is where it belongs now.
    end
  * This is the true list. It fills a whole room, with shelf after shelf of grey books. They hold the names of everyone the world has been made to forget.
  scene friends 2,7 14,7 6,9
  scene hero 4,7
  scene face hero 4,5
  * You read the names on the nearest shelf.
  * TOBIAS REED, WELL-KEEPER. Under him, on its own line: THE MOOT OAK OF HOLLOWMERE, AGED FOUR HUNDRED YEARS, A TREE.
  * OSRIC VANE, LAMPLIGHTER, FORMERLY MAGISTER. TAKEN IN THE MILL LANE IN THE MIDDLE OF A SENTENCE. THE SENTENCE WAS: "RUN, {wren}, AND DON'T".
  * The monks did not know what he was going to say next. Nor do you. You have wondered about it for a year.
  if hesper_erased
    * HESPER LUNE, ARCHMAGISTER. AT THE GATE OF THE ATHENAEUM, AFTER THROWING A KEY.
  if party nib
    * Nib has stopped at a low shelf. He is reading very slowly, with one finger on the page.
    nib: Lower Lilies. Forty houses and a bell. "Written down on the word of a child found in the reeds, who would give no name but a pen's."
    nib: That is Nib's village. Somebody wrote it DOWN. Nib has sung about it for years, and nobody believed Nib. And it was here the whole time, spelled right.
  if party elowen
    elowen: There is a shelf for the Thornwald. It is a long one. I am going to stand here a moment. Do not wait for me.
  if party corwin
    corwin: Greywatch. Second company. All of them. And at the bottom: "One further name was presented by its owner, to be entered as erased by her own choice. The Order declined. The Order does not list the living."
    corwin: That's Isolde. She came here. She asked them to write her down as gone, and they said no. Good for them.
  scene hero 8,6
  scene face hero 8,5
  * The shelves end at a lectern. On the wall above it is the very first entry. It is cut into the stone, because there was no book yet to write it in.
  "The wall": LIESEL VAEL OF HIGHCALDER, AGED NINE. NOT DEAD. ERASED. THE FIRST. HER MOTHER LAID ONE PLACE TOO MANY AT TABLE THAT NIGHT, AND CRIED, AND DID NOT KNOW WHY.
  "The wall": HER LAST WISH, AS TOLD TO THIS HOUSE BY HER FATHER: FOR HER NAME-DAY, A BROTHER OR A SISTER. "I DON'T MIND WHICH. ONLY SOMEONE TO BE OLDER THAN."
  * A single sheet lies on the lectern. There is no name at the top. You put your hand on it, and it is warm.
  * Three people have written on it. The first writing is small and neat, a scholar's. The ink has gone brown.
  "The first hand": Third night. I have written LIESEL forty-one times with the splinter of the First Pen. Each time the name was struck out again. She cannot be written back.
  "The first hand": So I stopped. Then I wrote something else. In the autumn she asked me for a brother or a sister, and I told her it was not so easy. I could not think of a name. I only wrote: someone.
  "The first hand": It worked. God help me, it worked. There was a child on the page. It was warm. It looked at me. I looked for its True Name while I held it, and there was only an empty space in the shape of a person.
  "The first hand": Nothing can live unwritten. I know that law better than any man alive. It will be gone by morning, and I cannot watch a second child go. I have wrapped it in her blanket, with the splinter. I never want to see that again.
  "The first hand": There is a lamplighter's door at the end of the street. They keep a light on all night. I left it on the step, where it was warm, and I did not knock. I am sorry, little one, whoever you were going to be. V.E.V.
  * The second writing is broad and quick, with ink spots. You know it at once. It is Osric's. The date is seven years EARLIER than the first.
  "The second hand": Ferrun. There is a baby in my oil cupboard. It was not there at dusk, and the door was shut. With it are a blanket tied in a scholar's knot and a quill-knife. The knife is the splinter of the First Pen from the Athenaeum. But I saw that in its case this morning.
  "The second hand": I have looked for the child's True Name. There is an empty space in the shape of a person, and no name. I do not know whose child it is, or where it is from. I think I should be asking when it is from.
  "The second hand": I am giving up my post. I am going to go and light lamps in some quiet village, and bring this child up like any other. I have been holding it for an hour, Ferrun. And it simply is. Yours in haste and some alarm, Osric.
  "The second hand": Seven years later. Vaughn Vael has left court. They say he took the splinter, but I had it before then. And I know his knot, so I know whose child this is. The child is seven, cannot whistle, and calls me "Os". Tell nobody. Least of all him. It would break his heart.
  * The third writing is in ash and very shaky. An old blind man wrote it by feel.
  "The third hand": I write this here because it fits in no other list. This child is not dead, not erased, and was never born. Someone with no True Name is not tied to one place or time. I held this page the night Osric's letter came. It was warm, and in nineteen years it has never gone cold. Ferrun.
  * That is all. The rest of the page is empty.
  fx blank
  * So now you know. You were Liesel Vael's name-day gift. She asked for a brother or sister. After she was erased, her father wrote you, with a piece of the pen that wrote the world. You arrived at a lamplighter's door, seven years too early, and Osric kept you.
  choice
    "(Fold the page and put it inside your coat.)"
      * You feel it there, warm against your ribs.
    "(Read it again.)"
      * You read it again. It says the same thing. It is still warm.
      * You fold it and put it inside your coat.
    "(Say it aloud, once: 'Someone to be older than.')"
      * Your voice sounds small in the long room. You look at Liesel's name on the wall.
      * You fold the page and put it inside your coat.
  give asm_page
  set knows_origin
  scene friends 7,8 9,8 8,8
  scene face hero 8,8
  if party corwin
    corwin: ...
    corwin: I'll say something at the fire. Not here. I need to think about it first.
  if party saffi
    saffi: The dates are wrong. Seven years wrong. You can't arrive before you're sent. Unless having no name means you haven't got a "when" either... I need a bigger sheet of paper. No. Later. I'm sorry. Are you all right?
  if party brakka
    brakka: You want my professional opinion? Fine work. Whoever finished it.
  if party mari
    mari: He did not know how to finish you, and you lived. I have something to tell you about that. Tonight, or tomorrow, when there is a fire.
  if party isolde
    isolde: He told me nothing can live unwritten. He was certain. That's why I erased my own name.
    isolde: He was wrong. I want to be there when he finds out.
  * You hear a stick tapping on the stair.
  scene come asm_ferrun 11,11
  asm_ferrun: You have read it. Come up when you are ready, and not before. This stair leads to the Hall. I will have the brazier lit for you.
  scene leave asm_ferrun
  scene friends in
  xp 8000
  quest mq09 60
