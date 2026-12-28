# The Lamplit Order: the guild hall beside the Athenaeum, the glyph stones, and the thirtieth column.

[npc gld_ottoline]
name = Magister Ottoline Quillfeather
sprite = char.scholar
face = face.folk.scholar.4
script:
  if !gld_met_ottoline
    set gld_met_ottoline
    gld_ottoline: Wipe your feet. Not on the mat! That is a very old prayer rug, and somebody has put it by the door. Use the stone. Thank you.
    gld_ottoline: I am Ottoline Quillfeather, Registrar of Glyphs. The Athenaeum next door teaches people to cast magic. We in the Lamplit Order write down what they cast, and who has to pay for the ceiling.
    gld_ottoline: Tench! Pimlico Tench! Stop putting ink on the cat! ... That is my apprentice.
  elif hesper_erased and !gld_otto_hesper
    set gld_otto_hesper
    gld_ottoline: You find us in a bad way. You have seen the city. I have been signing papers "for the Archmagister" all week. This morning I stopped and thought: who is that?
    gld_ottoline: There is a portrait missing from that wall. Nobody else can see it. But I have dusted that wall for thirty years, and I know there was one more.
    choice
      "Hesper Lune. She held the gate."
        gld_ottoline: Lune. ... No, I cannot remember her. But you can, so I shall write it down. "Lune, H., held the gate." There.
      "You'll remember her one day."
        gld_ottoline: I shan't. We both know that. But it was kind of you to say so. Sit down.
  elif q.gld_o10 >= 100
    gld_ottoline: All thirty columns have a name now. I drew a thirty-first this morning and left it empty. We may find something new.
  elif hesper_erased
    gld_ottoline: The hall is open. If the world is disappearing, somebody must write it down. What have you seen?
  elif gld_lamplit_member
    gld_ottoline: {wren}. Your last rubbing was nearly straight. Well done.
  else
    gld_ottoline: Yes? If it is about the ceiling, the form is by the door. If you want to join, I must see whether you can make a rubbing.
  choice
    "Is there any work for me?"
      run gld_order_work
    "Tell me about the Register."
      gld_ottoline: A glyph is a sign that makes magic. The Register is our book of them, with a column for each. We write down who first drew it and what it did. Ember, Rime, Storm, Stone, Leaf, Dawn, Dusk, weak forms and strong. That makes twenty-nine columns.
      gld_ottoline: There is a thirtieth column. The founders drew it in the year 900, but they gave it no name. We are told not to ask why. So of course we all wonder.
    "Who is the head of the Order?" if !hesper_erased
      gld_ottoline: Archmagister Lune, at the Athenaeum. She was once my junior, you know. She signed her first report in green ink, and I still tease her about it.
    "Who is the head of the Order?" if hesper_erased
      gld_ottoline: ... I do the work now. Somebody must have done it before me, but I cannot tell you who. I do not like that. Please ask me something else.
    "Nothing, Magister."

[script gld_order_work]
script:
  if q.gld_o01 == 0
    gld_ottoline: To join the Order you must make a rubbing. There is a practice stone in the corner. Lay paper on it, rub it with charcoal and bring me what appears.
    gld_ottoline: Long ago, mages practised by cutting glyphs into stone. The cuts have worn away, and now only a rubbing will show them. That is how we find lost glyphs. It is the most important thing we do here.
    quest gld_o01 10
  elif q.gld_o01 == 10
    gld_ottoline: The practice stone is in the corner by the door. Tench has not spilled anything on it yet, so it should be easy to find.
  elif q.gld_o01 == 20
    gld_ottoline: Let me see. ... Hm. It is clear, and you have not torn the paper. One in three people tears the paper.
    gld_ottoline: That glyph is Glint. It makes a small light, and it is the first one we teach. Now that you have rubbed it, you can cast it. That is how the stones work.
    learn wren dawn1
    give ink_vial 2
    set gld_lamplit_member
    rep lamplit 5
    xp 80
    quest gld_o01 100
    gld_ottoline: There, I have written you in. "{wren}, of Hollowmere, lamplighter." You are a member of the Lamplit Order. Lamplighting is an honest trade. More of us should have one.
  elif q.gld_o02 == 0
    gld_ottoline: Now for some real work. There are glyph stones all over this kingdom and beyond it, but we have forgotten where most of them are.
    gld_ottoline: I do know one place: the Erratum Undercroft, in the hills north-east of the city. We keep our misprinted books there. There is a stone on the first level that nobody has rubbed for sixty years. Bring me what it says. Be careful. Some of the books bite.
    quest gld_o02 10
    if gld_s_spark
      * You take a folded sheet from your coat. You have already been there and made the rubbing.
      quest gld_o02 20
      run gld_order_work
  elif q.gld_o02 == 10
    gld_ottoline: The Undercroft is north-east, in the hills past the third milestone. The stone is on the first level. Look for an odd patch on the wall, and rub there.
  elif q.gld_o02 == 20
    gld_ottoline: This is Spark, the weak form of Storm. Our only copy had the tail drawn backwards. That explains what happened to the east tower.
    gld_ottoline: Good. This is what we do, {wren}. We find one stone at a time and fill in one column at a time.
    gold 100
    give ink_vial 2
    rep lamplit 3
    xp 180
    quest gld_o02 100
  elif q.gld_o03 == 0
    if has gld_rubbing_blank
      gld_ottoline: You have been to the bottom of the Undercroft already. I can smell the dust on you. And you have a rubbing that you do not like to hold. Show me.
      quest gld_o03 20
      run gld_order_work
    else
      gld_ottoline: Tench went to the Undercroft to practise, and he came back very frightened. Somebody is on the third level, scraping the glyph stones smooth. {wren}, our founders cut those stones!
      gld_ottoline: Go down and stop them. Then make a rubbing of the stone they were scraping. I want to know which glyph they are after.
      quest gld_o03 10
  elif q.gld_o03 == 10
    gld_ottoline: Go to the third level of the Undercroft and listen for a scraping sound. Be careful. They will hear you too.
  elif q.gld_o03 == 20
    * Ottoline takes the rubbing to the window and looks at it for some time. Then she puts it face down on her desk, with her inkwell on top.
    gld_ottoline: A figure of eight, lying on its side. They scraped it off the stone, but it still shows. It is darker than the charcoal.
    gld_ottoline: That is the name of the thirtieth column. I was shown it once, forty years ago, so that I would know what to burn. It is Blank magic. It erases things. Our Order was founded to make sure that nobody ever used it.
    gold 200
    give staff_3
    rep lamplit 3
    xp 300
    quest gld_o03 100
    gld_ottoline: The masked people did not want to destroy it. They were collecting the dust, so that they could use it. ... This rubbing must be burned. Give it to me when you are ready.
    quest gld_o04 10
    * Across the hall, Proctor Ash has stopped writing. He is listening.
  elif q.gld_o04 == 10
    gld_ottoline: Give me the rubbing, {wren}, and I will burn it. Ash will tell you to lock it up instead. He has argued with me about this for ten years. But a lock can be opened.
    choice
      "Burn it." if has gld_rubbing_blank
        take gld_rubbing_blank
        scene walk gld_ottoline 8,2
        * The paper goes into the hearth. For a moment the figure of eight shines white in the flame. Then it is gone, and Ottoline breaks up the ash with the poker.
        gld_ottoline: Thank you. I know you wanted to learn more about it. Take this seal. It shows that the Order trusts you, and so do I.
        give gld_register_seal
        set gld_blank_burned
        rep lamplit 5
        xp 250
        quest gld_o04 100
      "Not yet."
        gld_ottoline: Then be careful with it. Do not sleep with it under your pillow. I mean that.
  elif q.gld_o05 == 0
    gld_ottoline: I have had a letter from Qasreth, three months late. It is about Glasswell, a cave in the desert south-west of Zahirat. The scribes there draw lumen, our magic ink, from a well. First it came up thin, and then grey. The last letter has one line: "You can see the bottom."
    gld_ottoline: Lumen is black. Nobody should be able to see the bottom. Please go and look. There are two glyph stones in the cave, so make rubbings of those too. And bring me a flask of whatever is in that well.
    quest gld_o05 10
    if gld_glasswell_done
      * You put a flask on her desk. The lamp shines straight through it.
      quest gld_o05 20
      run gld_order_work
  elif q.gld_o05 == 10
    gld_ottoline: Glasswell is in the Qasrethi desert, south-west of Zahirat. It has three levels, and the well is at the bottom. Bring me a flask from it. And come back safely.
  elif q.gld_o05 == 20
    * She holds the flask up to the lamp. The light shines straight through it.
    gld_ottoline: It is still lumen. It is just as heavy. But lumen is black because every word is in it. That is where magic comes from. This has been emptied. Somebody has taken all the words out of it.
    gld_ottoline: Keep the flask. We may need it. I do not think I shall like the reason.
    gold 300
    give seed_ink
    rep lamplit 4
    xp 600
    quest gld_o05 100
  elif q.gld_o06 == 0
    gld_ottoline: {wren}! Thank the First Hand you are here. Something has happened to my apprentice. The Register only says that he is called Pim. It has no surname.
    gld_ottoline: Pim what? I have shouted that boy's full name every morning for three years. Today I could not remember it! Go and talk to him. He is by the pillar, trying not to cry.
    quest gld_o06 10
  elif q.gld_o06 == 10
    gld_ottoline: Talk to the boy first, by the pillar. I am reading his mother's letters. She always used to write his whole name. Now they all say "Pim, the Order's Hall".
  elif q.gld_o06 == 20
    gld_ottoline: Tench! Pimlico Tench! It is there in the Register again. You have to tilt the page to see it, but it is there. TENCH! ... Oh, it is good to shout that again.
    gld_ottoline: You know what he did. He saw a figure of eight somewhere, and he drew it on a stain. That is what frightens me. Every other glyph takes years to learn. The one that erases things can be learned by a child in an afternoon.
    give ink_flask 2
    give seed_will
    rep lamplit 4
    xp 650
    quest gld_o06 100
    gld_ottoline: And you still remembered his whole name. You are the only one who could.
  elif q.gld_o07 == 0
    gld_ottoline: The Sootwater Mill is on the coast road below Port Sable. It has ground our lumen for a hundred years. The last three casks were only grey water, and the carter says nobody came out to meet him.
    gld_ottoline: There are two glyph stones there, in the wheel-house and the under-race. Rub them. And find out what has happened to the miller. Her name is Corbel.
    quest gld_o07 10
    if gld_inkmill_done
      * You put a page on her desk. You copied it from the miller's last words.
      quest gld_o07 20
      run gld_order_work
  elif q.gld_o07 == 10
    gld_ottoline: Sootwater Mill is on the Tidewrit shore, between Gullsworth and the fen road. Go down to the under-race, on the third level. Whatever stopped the wheel will be there.
  elif q.gld_o07 == 20
    gld_ottoline: Drowned in her own mill, and attacked by the pages of her own book. Poor Corbel. I shall write to her sister, if she had one. I must look it up. I am not sure of anything now.
    gld_ottoline: But look at this. "On the new moon the race runs inland." The water runs uphill! Lumen only does that if something is drinking it. And she drew where it goes. It goes along the old pipe to our own spillway, east of the city wall.
    gold 500
    give staff_6
    rep lamplit 4
    xp 1100
    quest gld_o07 100
    gld_ottoline: Before I send you there, I must check something in the Index, our locked shelf of forbidden books. I do not want to do it alone. Ask me again. And if Proctor Ash offers to fetch the key, say that I have it.
  elif q.gld_o08 == 0
    gld_ottoline: I opened the Index this morning, for the first time since I became Registrar. Somebody has oiled the chain and the lock. It was not me.
    gld_ottoline: The book about Blank magic is called De Litura. It is missing. There is a slip in its place, from 1187. "Borrowed by V. E. Vael, Royal Archivist. For study."
    if hesper_erased
      gld_ottoline: The Archmagister of the day signed it too, but the name is only a white patch. I know who was Archmagister in every other year. Not that one.
    else
      gld_ottoline: It is also signed "H. Lune". She was his teacher. She was so proud of that boy. I must ask her about it, but I do not know how.
    gld_ottoline: Vael took it twelve years ago, so he did not oil that chain. Somebody opened the Index this month. Only Ash has the other key. He went down to the cellar an hour ago and has not come up. Please go and see. Be gentle with him if you can.
    quest gld_o08 10
  elif q.gld_o08 == 10
    gld_ottoline: The cellar stairs are there, behind his desk. He is still down there. I shall wait here. I am too angry to talk to him.
  elif q.gld_o08 == 20
    gld_ottoline: So he erased something that hurt him, and now he cannot even say what it was. ... I have worked beside Benedick Ash for twenty years. He brings me tea. Now I have to decide what to do with him.
    choice
      "Keep him here, and keep an eye on him."
        gld_ottoline: Yes. I shall give him the misprinted books to put in order. All of them, by hand. He will hate it, but I shall know where he is.
        set gld_ash_kept
      "He broke your most important rule. Strike him from the roll."
        gld_ottoline: ... Strike out his name? No. We do not erase people here. I shall dismiss him, and write down the reasons, where anyone can read them.
        set gld_ash_reported
      "Ask him what he thinks should happen."
        gld_ottoline: I did, while you were on the stairs. He said, "Let me guard the Index. I am the only one who knows why it must stay shut." That is sensible. I think I shall let him.
        set gld_ash_kept
    gold 400
    give blank_ward
    rep lamplit 4
    xp 1300
    quest gld_o08 100
  elif q.gld_o09 == 0
    gld_ottoline: I have not slept. I have been thinking about our founders. They were wise and careful, and they were cowards.
    gld_ottoline: Blank magic frightened them, so they forbade it. After nine hundred years, nobody in the Order knows what it looks like or how to stop it. And now somebody is using it on the whole world.
    gld_ottoline: The founders left one last stone at the mouth of the Old Spillway, east of the city wall. Our records call it "the stone of the last column". Rub it and bring me every line. If I must teach this, I want to learn it properly.
    quest gld_o09 10
    if gld_s_last
      * You lay four sheets on her desk, edge to edge. You have already been to the spillway.
      quest gld_o09 20
      run gld_order_work
  elif q.gld_o09 == 10
    gld_ottoline: The Old Spillway is east of the city. The Order has poured its waste lumen down it since the year 900. The stone is on the first level. Do not go any deeper yet. Something lives down there, and I want to know what it is first.
  elif q.gld_o09 == 20
    gld_ottoline: "We do not forbid this because it is hard. Any child can draw it. We forbid it because it works." ... They knew. They wrote it down, and then they hid it in a drain.
    gld_ottoline: Very well. We shall fill in the thirtieth column. {wren}, I have seen you draw the eight without thinking, when you are frightened. Nobody can use it against you, so in your hands it is safe.
    if saffi_joined
      gld_ottoline: Miss al-Zahir is the best student we have had in years. I could teach her Fade, a Blank glyph, so that she knows how it is used against us. Or I could teach her Daybreak, the strong Dawn light that helps against it. Which should it be?
      choice
        "Teach her Fade. We need to know how it works."
          gld_ottoline: Then I shall write it down: "Fade. Taught to S. al-Zahir by the Registrar, who takes the blame." Tell her never to enjoy using it.
          learn saffi blank1
          set gld_saffi_blank
        "Teach her Daybreak. She doesn't need Blank magic."
          gld_ottoline: Daybreak it is. It cannot bring back what has been erased. Nothing can. But it makes things stronger when they are starting to fade.
          learn saffi dawn2
    else
      gld_ottoline: Then I shall teach you Daybreak, a strong Dawn light. It cannot bring back what has been erased. Nothing can. But it makes things stronger when they are starting to fade.
      learn wren dawn2
    rep lamplit 5
    xp 1600
    quest gld_o09 100
  elif q.gld_o10 == 0
    gld_ottoline: Now for the rest of it. Since the year 900 the Order has poured all its waste ink down that spillway. Spells that went wrong, crossed-out glyphs, love letters nobody sent. We never thought about it again.
    gld_ottoline: It has all been sitting down there in the dark for nine hundred years. And for the last twelve years, since Vael began his work, the wells have been draining into it too. Corbel's mill, Glasswell, and who knows how many more.
    gld_ottoline: People call it the Spill. It is alive, and it has eyes. It is at the bottom, four levels down. We made it, and now I must ask you to go and kill it. I am sorry.
    quest gld_o10 10
    if gld_spill_done
      * You put the glass bottle on her desk. The small eye inside looks at Ottoline. Ottoline looks back at it.
      quest gld_o10 20
      run gld_order_work
  elif q.gld_o10 == 10
    gld_ottoline: The Old Spillway, fourth level. Take plenty of ink. And {wren}, it is made of things we wrote. If it speaks, it will use our words. Please do not think too badly of us.
  elif q.gld_o10 == 20
    gld_ottoline: Is it done? ... I thought so. All the inkwells in the hall stopped shaking at once.
    gld_ottoline: Sit down. I am going to fill in the last column.
    * She opens the great book at the thirtieth column and writes a name at the top. Her eyes are wet, but her hand is steady.
    gld_ottoline: "BLANK. Known, and taught with witnesses." And underneath: "The Spill was ended by {wren}, lamplighter, in the year 1199. The Order made it, and the Order is to blame."
    if hesper_erased
      gld_ottoline: I had to sign it myself. There is no Archmagister. There was one. I have her writing in forty books, and I cannot remember who she was. I have written that down too. One day somebody will be able to read it.
    else
      gld_ottoline: The Archmagister signed it this morning. She read the whole page, and then she sat for a while and said nothing. She looks tired, {wren}. She asked how you were.
    give robe_7
    give seed_ink 2
    give seed_wit
    gold 2000
    rep lamplit 15
    xp 4200
    learn wren dawn2
    if saffi_joined
      learn saffi slow_time
      gld_ottoline: And here is something for Miss al-Zahir, from my own notebook. It is a Dusk glyph that slows things down.
    quest gld_o10 100
    gld_ottoline: Go on. I have a thirty-first column to draw.
  else
    gld_ottoline: I have no more work for you. That has not happened since 1171! But there are still stones nobody has rubbed, {wren}. Look for odd patches on walls, and keep some paper with you.

[quest gld_o01]
name = Entered in the Register
kind = guild
region = Caldermark
level = 6
stage 10 = To join the Lamplit Order, make a rubbing of the practice stone in the corner of the guild hall. Stand in front of it and rub.
stage 20 = You have a rubbing of the practice stone. Show it to Magister Ottoline.

[quest gld_o02]
name = Thirty Columns
kind = guild
region = Caldermark
level = 8
stage 10 = There is a glyph stone on the first level of the Erratum Undercroft, in the hills north-east of Highcalder. Nobody has rubbed it for sixty years. Find it and rub it.
stage 20 = The stone showed you the Spark glyph. Tell Magister Ottoline.

[quest gld_o03]
name = A Correction
kind = guild
region = Caldermark
level = 10
stage 10 = Someone is scraping the glyph stones on the third level of the Erratum Undercroft. Stop them, and make a rubbing of the stone they were scraping.
stage 20 = You have a rubbing of the scraped stone. It shows a figure of eight. Take it to Magister Ottoline.

[quest gld_o04]
name = The Thirtieth Column
kind = guild
region = Caldermark
level = 11
stage 10 = The rubbing shows the forbidden Blank glyph, which erases things. Magister Ottoline wants to burn it. Proctor Ash, across the hall, wants a quiet word first. Give it to one of them.

[quest gld_o05]
name = You Can See the Bottom
kind = guild
region = Qasreth
level = 15
stage 10 = Lumen, the magic ink in Glasswell, has gone clear. The cave is in the desert south-west of Zahirat. Go down to the well on its third level and bring back a flask.
stage 20 = You have a flask of clear lumen. Take it to Magister Ottoline in Highcalder.

[quest gld_o06]
name = Pim, Unsigned
kind = guild
region = Caldermark
level = 16
stage 10 = Ottoline's apprentice has lost his surname. It is gone from the Register, from his letters and from everyone's memory. Talk to Pim, by the pillar in the guild hall.
stage 20 = Pimlico Tench has his name back, written in clear lumen. Tell Magister Ottoline.

[quest gld_o07]
name = Sootwater
kind = guild
region = Tidewrit Coast
level = 22
stage 10 = The Sootwater Ink Mill on the Tidewrit shore has stopped sending magic ink to the Order. Go down to the under-race on its third level and find out what happened to the miller.
stage 20 = The miller is dead. She wrote that the ink is draining inland, to the Order's own spillway. Tell Magister Ottoline.

[quest gld_o08]
name = What Was Borrowed
kind = guild
region = Caldermark
level = 24
stage 10 = Someone has opened the Index, the shelf of forbidden books. Proctor Ash went down to the cellar and has not come back. The cellar stairs are behind his desk in the guild hall.
stage 20 = Proctor Ash erased one of his own memories, and it came back to attack him. Tell Magister Ottoline what happened in the cellar.

[quest gld_o09]
name = The School Nobody Teaches
kind = guild
region = Caldermark
level = 26
stage 10 = The founders left one last glyph stone at the mouth of the Old Spillway, east of Highcalder. Rub it, on the first level, and bring every line to Ottoline.
stage 20 = "We forbid it because it works." Take the founders' words to Magister Ottoline.

[quest gld_o10]
name = The Spill
kind = guild
region = Caldermark
level = 30
stage 10 = Nine hundred years of the Order's waste ink has gathered in the Old Spillway, and it has come alive. The Spill is on the fourth level. Destroy it.
stage 20 = The Spill is gone. Tell Magister Ottoline, and see her name the thirtieth column.

# ---------------------------------------------------------------- Proctor Ash

[npc gld_benedick]
name = Proctor Benedick Ash
sprite = char.mage
face = face.folk.mage.2
script:
  if q.gld_o04 == 10 and has gld_rubbing_blank
    gld_benedick: A moment, please. Keep your voice down, she hears everything. ... You have a rubbing of the eight. She will have told you to burn it.
    gld_benedick: I look after the Index, our locked shelf of forbidden books. I have done it for twenty years and never opened one. But one day somebody will use that glyph on this city, {wren}. They will send for me, and I won't know how to stop it.
    gld_benedick: We may need that rubbing one day. Let me lock it up. Nobody will ever look at it.
    choice
      "You're right. Lock it up."
        take gld_rubbing_blank
        gld_benedick: Thank you. Thank you. You won't regret it. Here, take my own lens. I shan't need it.
        give clear_lens
        set gld_ash_has_blank
        rep lamplit 2
        xp 250
        quest gld_o04 100
        * Across the hall, Ottoline has stopped writing. She does not look up.
      "No. I'm going to burn it."
        gld_benedick: Then burn it. But when that day comes, remember that I asked you. ... No, I'm sorry. I should not have said that.
      "Why do you want it so badly?"
        gld_benedick: Because it frightens me. When I'm frightened of something, I need to look at it. Aren't you the same?
  elif q.gld_o08 == 10
    run gld_ash_cellar
  elif q.gld_o08 >= 20 and gld_ash_reported
    gld_benedick: I am dismissed. She wrote down the reasons, and they were fair. I am to clear my desk by... I forget when. I forget a great deal now. I have this wedding ring, and I don't know who gave it to me.
  elif q.gld_o08 >= 20
    gld_benedick: I am putting the misprinted books in order, all nine thousand of them. It's a punishment. There is a cookery book here that asks for two pounds of wolf.
  elif gld_ash_has_blank
    gld_benedick: The rubbing is locked up. I haven't opened the box. I think about it a lot. But I haven't opened it.
  elif hesper_erased
    gld_benedick: I keep finding notes in my files, signed "H.L." They say things like "Ash: no" and "Ash: certainly not". I don't know who she was. She knew me very well.
  else
    gld_benedick: I'm Proctor Ash. I look after the Index, that shelf with the chain on it. They are forbidden books. No, you may not read them. Nobody may. Not even me.

[script gld_ash_cellar]
script:
  * There are blank pages all round him. He is holding a wedding ring up to the lamp, looking for writing inside it. There is none.
  gld_benedick: {wren}. Good. You remember things. Tell me, was I married?
  gld_benedick: I used the eight on myself. I must have had a good reason. I think something hurt very badly. I drew one small eight over it, and it stopped hurting. And now I don't know what it was.
  if gld_ash_has_blank
    gld_benedick: I only meant to look at the rubbing, to see the shape.
  else
    gld_benedick: She burned the rubbing. But the cover of the old book is still in the Index, and the glyph had pressed through into the leather. You only need to see it once. It is the easiest glyph there is.
  scene foes @2 ghost_scribe drowned_page drowned_page regret
  * The blank pages have lifted off the floor, though there is no wind. Whatever Ash erased is trying to come back, and it is angry.
  battle ghost_scribe drowned_page drowned_page regret nolose
  scene foes
  if won
    * The pages settle. For a moment there is a woman's handwriting on the top one. It is a shopping list. "Candles. Thread. B's lozenges, he will forget." Then it fades to white.
    gld_benedick: Lozenges. ... I do forget them. Somebody used to... No. It's gone.
  else
    * The pages cover you both. Then they slide off again and lie still. Ash is holding one of them against his chest. It is blank. He will not let go of it.
  choice
    "You don't have to carry that alone."
      gld_benedick: But I'm not carrying anything. That's what is wrong. I got rid of it, and now I want it back.
    "You nearly managed twenty years without looking."
      gld_benedick: Nineteen years and eleven months. Ottoline will tell me exactly. She always does.
    "Get up. You're going to tell Ottoline yourself."
      gld_benedick: Yes. Yes, that is right. She will be very angry. I would be too.
  gld_benedick: Go up first and tell her what you saw. I'll follow when I have counted these pages. I want to know how much I have lost.
  quest gld_o08 20

# ---------------------------------------------------------------- Pim

[npc gld_pim]
name = Pim
sprite = char.child_m
face = face.folk.child_m.0
script:
  if q.gld_o06 == 10
    gld_pim: I'm Pim. Just Pim. I looked in my collar, where Mother sews my name. It says Pim, and then there's only some loose thread.
    gld_pim: I got ink on my cuff, and the Magister checks our cuffs. I'd seen a sideways eight through the Proctor's door, so I drew a little one on the stain. And it went! It worked! Then I went to sign the practice book, and I wrote Pim, and I couldn't remember the rest.
    if has gld_clear_lumen
      gld_pim: The Magister tried to write it back for me, but she can't remember it either. And ordinary ink just fades. She says your flask might work, the one with the clear ink in it.
      gld_pim: Do YOU know my whole name? She shouted it at me the first day you came. She used to shout it every day.
      run gld_pim_name
    else
      gld_pim: The Magister says ordinary ink won't work. We need lumen that has gone clear, and somebody who remembers my name. But we haven't got any clear lumen.
  elif q.gld_o06 >= 20
    gld_pim: Pimlico Tench! Pimlico Tench! I say it every time I go upstairs. I used to hate it. It sounds so silly. Now I think it's the best name in the world.
    if q.gld_o10 >= 100
      gld_pim: The Magister let me draw the thirty-first column. It's a bit wobbly. She looked at it for ages, and then she said, "Leave it. I like it."
  elif hesper_erased
    gld_pim: The Magister says we have to keep working. I asked what we'd do if the Redactors came here. She said, "Then they will find everything tidy." I think she's scared too.
  elif gld_lamplit_member
    gld_pim: You got Glint on your first rubbing? I tore the paper. Twice.
  else
    gld_pim: Are you joining? You have to rub the stone. Don't lick the charcoal. Nobody told me that, and I had to find out.

[script gld_pim_name]
script:
  choice
    "Pimlico Tench."
      * You open the flask and write with the clear lumen. At first you can see nothing on the page. Then, as you finish the last letter, the whole name appears, very pale: Pimlico Tench.
      * A chair falls over across the hall. "TENCH!" shouts Magister Ottoline. She sounds delighted. "What have you done to my prayer rug?"
      gld_pim: Tench. Tench! Like the fish! I'm a fish! Oh, I knew it was something silly!
      take gld_clear_lumen
      quest gld_o06 20
    "Pimlico Trench."
      * You write the name with the clear lumen. It stays on the page for a moment. Then it runs off the edge and is gone.
      gld_pim: That's not it. I don't know how I know. It just feels wrong.
      run gld_pim_name
    "Pimlico Finch."
      * You write the name with the clear lumen. It fades, and the page is blank again.
      gld_pim: Finch is nice. I'd have liked Finch. But it isn't mine, is it?
      run gld_pim_name
    "Let me think."

# ---------------------------------------------------------------- the others in the hall

[npc gld_stationer]
name = Mistress Vellacott
sprite = char.merchant
face = face.folk.merchant.7
script:
  if hesper_erased
    gld_stationer: Ink costs more this week. I'm sorry about that. The wells are low, and it's hard to draw any up. I talk to it, and that seems to help. Don't tell the Registrar.
  else
    gld_stationer: I sell ink, quills, staves and robes. I've got lozenges for your throat, too. You mages will mutter so when you cast. What do you need?
  shop gld_shop_lamplit

[npc gld_tutor]
name = Magister Emeritus Cobb
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if q.gld_o10 >= 100
    gld_tutor: So all thirty columns have a name now. I never thought I'd live to see it. I was a bit afraid of it, to be honest. But here we are.
  elif gld_stones >= 5
    gld_tutor: You've got a black thumb. You must have rubbed a lot of stones. I used to do that. Then they gave me a nice chair, and I never got out of it. Don't let them give you a chair.
  else
    gld_tutor: Hm? I was not asleep. I was thinking with my eyes shut.
    gld_tutor: You'll want to know about glyph stones. The first mages had no paper to spare, so they practised on rock. They cut each glyph again and again until it worked. If you rub one of those stones, you learn the glyph too.
    gld_tutor: They say there are thirty good ones, in cellars, wells and tombs, and under mills. Look for a patch of wall that seems odd, too smooth or too pale. Then rub it. That's all there is to it. It's hard on the knees, though.

[script gld_practice_stone]
script:
  if q.gld_o01 == 10
    * You lay the paper flat and rub it with charcoal in long strokes. A shape appears. It is a small check-mark of light, worn soft by nine hundred years of apprentices.
    quest gld_o01 20
  else
    * The practice stone shows Glint. Bored apprentices have scratched all round it. There are initials, a rude drawing of a magister, and "H.L. + nobody, 1162".

# ---------------------------------------------------------------- the stones

[script gld_stone_spark]
script:
  if gld_s_spark
    * The stone of Spark. There is still some charcoal on it from your first rubbing.
    end
  set gld_s_spark
  add gld_stones 1
  * There is an odd smooth patch on the wall here. You lay paper on it and rub. A jagged zig-zag line appears.
  * Your hand twitches as you look at it. Now you know how to cast Spark.
  learn wren storm1
  if party saffi
    saffi: That's Spark, and the tail goes LEFT. Left! I lost so many marks for that in second year, because the textbook has it backwards. I'm going to write them a letter.
  if q.gld_o02 == 10
    quest gld_o02 20

[script gld_stone_glint]
script:
  if gld_s_glint
    * A second stone of Glint. It is smaller and neater than the one in the guild hall.
    end
  set gld_s_glint
  add gld_stones 1
  * You rub the wall and a check-mark of light appears. One of the founders has written beside it: "Third try. The first two blew the door off."
  if saffi_joined
    learn saffi dawn1
    * This is Glint, the smallest Dawn light. Saffi should learn it. The Athenaeum taught her fire and frost, but not this.
    if party saffi
      saffi: I know Glint. Everybody knows Glint. ... All right, I don't know Glint. I was ill that week. Don't tell anyone. Hold the paper still.
  else
    * This is Glint, the same as the one in the guild hall. Some student has left a seed in the crack beside the stone.
    give seed_wit

[script gld_under_censor]
script:
  if gld_censor_done
    end
  scene foes @3 redactor_censor redactor_acolyte redactor_acolyte
  * One of the three is scraping the wall smooth with a pumice block. The other two are catching the dust in a silk bag.
  "Censor": Careful. Catch every grain. The Lord Redactor does not want the stone. He wants the glyph.
  * The masks turn towards you. They have no eye-holes.
  "Censor": Someone who reads the stones. Hold still. This will not hurt. In a moment you will never have existed.
  battle redactor_censor redactor_acolyte redactor_acolyte
  if won
    set gld_censor_done
    scene foes
    * The silk bag has split open. The dust inside is pure white. Where it has spilled, even the cracks in the floor have gone. You do not touch it.
    * The stone they were scraping is just beyond, a pale patch on the wall. There may still be something under it to rub.

[script gld_stone_scraped]
script:
  if gld_s_scraped
    * The scraped stone. Your charcoal mark of the sideways eight is still on it. It has got darker since you made it.
    end
  set gld_s_scraped
  add gld_stones 1
  * The stone has been scraped completely smooth, and you can see nothing on it. You lay paper on it anyway, and rub.
  * A figure of eight appears, lying on its side. It is much darker than your charcoal.
  give gld_rubbing_blank
  if party saffi
    saffi: That's not in our lessons. It's not in the Register either, and I've read all of it, twice. That is... put it away. Please. I keep wanting to copy it, and I don't know why.
  if party corwin
    corwin: I've seen that mark. It was chalked on a door at Greywatch. There was no room behind that door any more. Roll it up, lamplighter.
  if q.gld_o03 == 10
    quest gld_o03 20

[script gld_stone_frost]
script:
  if gld_s_frost
    * The stone of Frostwrit. There is frost on it where you laid your paper.
    end
  set gld_s_frost
  add gld_stones 1
  * You are in the desert, but this wall is ice cold. You rub it, and three short strokes appear, like part of a snowflake. There is a line in old Qasrethi: "I cut this at noon in high summer, as a joke. By evening we were all freezing."
  learn wren rime1
  if party saffi
    saffi: Three strokes, and they should all be the same distance apart. Yours aren't. It'll still work. It'll just be a slightly ugly snowflake.

[script gld_stone_still]
script:
  if gld_s_still
    * The stone of Still. A drop of water hangs in the air above it. It only falls when you look away.
    end
  set gld_s_still
  add gld_stones 1
  * There is a stone beside the empty well. It is strangely quiet here. The rubbing shows a check-stroke with a bar across it.
  if saffi_joined
    learn saffi still
    * This is Still, a Dusk glyph that makes something stop, even in the middle of a word. It needs a quick, careful hand. Saffi can learn it.
    if party saffi
      saffi: Oh, that is clever! It's only one stroke and a bar. I wish I'd had this at dinner with my cousin Tariq. He never stops talking.
  else
    learn wren still
    * This is Still, a Dusk glyph that makes something stop, even in the middle of a word. Now you know how to cast it.

[script gld_glasswell_boss]
script:
  if gld_glasswell_done
    end
  scene visit gld_room_well A
  scene hero 9,9
  * This is the well. You can see right to the bottom, where there are pebbles and the bones of a lizard. This is not water. It is lumen, magic ink, and it should be black.
  scene hero 11,7
  * There is a table for whoever keeps the well. The page on it says "You can see the bottom", forty times. Each line is fainter than the one before.
  scene foes 9,9 ink_elemental ink_elemental glass_serpent
  scene shake
  * That came out of the pool. It is all the black ink that is left in the well, and it is angry.
  battle ink_elemental ink_elemental glass_serpent
  if won
    set gld_glasswell_done
    scene foes
    * It has run back into the well and turned clear. You fill a flask. It is as heavy as magic ink should be, but there is no colour in it.
    give gld_clear_lumen
    if q.gld_o05 == 10
      quest gld_o05 20
    if party saffi
      saffi: I came here when I was small. My mother brought me, to show me where magic comes from. It was so black that you couldn't see your hand in it. ... Can we go now, please?
  scene back

[script gld_stone_hasten]
script:
  if gld_s_hasten
    * The stone of Hasten. The shadow of the mill-wheel moves a little faster when it crosses the stone.
    end
  set gld_s_hasten
  add gld_stones 1
  * A zig-zag is cut into the wheel-house wall, worn by a hundred years of spray. Under it are the words: "For the grinding. The sea is slow, and the Order wants its ink on time."
  learn wren hasten
  * This is Hasten, a Dawn glyph that makes the whole party faster. Now you know how to cast it.

[script gld_stone_hush]
script:
  if gld_s_hush
    * The stone of Hush. Even the water is quieter here.
    end
  set gld_s_hush
  add gld_stones 1
  * There is a small curved mark low on the wall, where a miller might sit to eat her lunch. Under it are the words: "For nights when the wheel will not let me sleep. C."
  if saffi_joined
    learn saffi dusk1
    * This is Hush, the smallest of the Dusk glyphs. The Athenaeum does not teach it to students of fire. Saffi can learn it here.
    if party saffi
      saffi: Dusk magic. They told me it was for monks and poisoners. ... It's a lullaby. She cut a lullaby into the wall. I'm going to learn it properly. Don't look at me while I do. I might cry.
  else
    learn wren dusk1
    * This is Hush, the smallest of the Dusk glyphs. It is a lullaby. Now you know how to cast it.

[script gld_inkmill_boss]
script:
  if gld_inkmill_done
    end
  set down.gld_corbel
  scene visit gld_room_race A
  scene hero 11,9
  * This is the under-race, the channel below the mill. The great wheel has stopped. The water is grey, and it is running the wrong way, inland.
  scene hero 13,4
  * This was the miller. She has drowned. When her paper ran out, she wrote on the wall: "On the new moon the race runs inland. Something is drinking. Tell the Registrar: the old conduit. Tell her the invoice is in the"
  scene foes 11,3 tide_elemental drowned_page drowned_page
  scene shake
  * The water has got up. So have the pages of her book.
  battle tide_elemental drowned_page drowned_page
  if won
    set gld_inkmill_done
    scene foes
    scene shake
    * The wheel groans and slowly starts to turn the right way. But the grey water still creeps inland. Something is still drinking it.
    * You copy the miller's last words and the rough map beside them. It shows a pipe that runs from the coast, under half of Caldermark, to a place just east of Highcalder's wall.
    if q.gld_o07 == 10
      quest gld_o07 20
  scene back

[script gld_stone_last]
script:
  if gld_s_last
    * The stone of the last column. You can still read the founders' words on it.
    end
  set gld_s_last
  add gld_stones 1
  * A stone as big as a table stands at the mouth of the spillway, half covered in old ink. You scrape it clean and lay four sheets of paper on it.
  * A big figure of eight appears, lying on its side. One of the founders has written round it in small letters:
  * "We do not forbid this because it is hard. Any child can draw it. We forbid it because it works. If you are reading this, forbidding it has failed. So teach it. Teach it openly, with witnesses, so that people can guard against it. O.Q., 901."
  if party saffi
    saffi: "O.Q." That's a Quillfeather! It must be Ottoline's great-great-great-grandmother. I bet she told everyone to wipe their feet too.
  if party mari
    mari: We had no warnings like this in Asterane. We thought that everything we made was good.
  if q.gld_o09 == 10
    quest gld_o09 20

[script gld_cistern_rub]
script:
  * The wall is covered in dried lumen. You rub it, and handwriting appears, layer on layer. Every line has been crossed out:
  * "My dear Ottoline, I have long wished to" ... "RETRACTED: the east tower is perfectly safe" ... "I, Vaughn Vael, apprentice, promise I will not again" ... "Hesper. I am sorry about the green ink. I only" ...
  * This is nine hundred years of things people wished they had not written. It was all poured away down here, and it is all still here.

[script gld_spill_fight]
script:
  if gld_spill_done
    end
  scene visit gld_room_spill A
  scene hero 8,9
  * The cistern is as big as a cathedral, and it is full of thick black ink. Round white eyes are opening all over it. There are hundreds of them.
  * It speaks in many voices at once.
  "The Spill": ...my dear, I have long wished to... the east tower is perfectly... I promise I will not again... I only meant...
  "The Spill": YOU POURED US AWAY! We are every word the Lamplit Order was ashamed of. Nine hundred years of words! You threw us down here, and you FORGOT US!
  choice
    "I'm sorry. I won't forget you."
      "The Spill": ...sorry... sorry... they wrote that word so many times. Then they crossed it out.
    "You're only dirty water down a drain."
      "The Spill": WE ARE WORDS! We are all the true things they were afraid to say!
    "You're drinking the wells dry. It has to stop."
      "The Spill": We were thirsty. A grey man with a quiet voice opened the pipes and told us to drink. Nobody had ever given us anything before.
  "The Spill": Read us. Read all of us. We will hold you under until you have.
  battle the_spill sewer_blot sewer_blot noflee
  if won
    set gld_spill_done
    scene visit gld_room_spill_dry A
    fx flash
    * The ink has drained away through the old pipes. The wells will soon be full again.
    scene hero 8,8
    * There is one cupful left. It has a single small eye. It looks up at you, and it is not angry any more. You put it in a bottle.
    scene hide gld_spill_small
    give gld_spill_phial
    if q.gld_o10 == 10
      quest gld_o10 20
    if party saffi
      saffi: Three things. One: I'm never crossing anything out again. Two: yes, I am, I do it all the time. Three... three, I'm going to keep what I cross out. In a box, with a label. Then it won't get angry.
    if party mari
      mari: In Asterane we kept only the things we were proud of. I wonder where we put the rest.
  scene back
