# The Lamplit Order: the guild hall beside the Athenaeum, the glyph stones, and the thirtieth column.

[npc gld_ottoline]
name = Magister Ottoline Quillfeather
sprite = char.scholar
face = face.folk.scholar.4
script:
  if !gld_met_ottoline
    set gld_met_ottoline
    gld_ottoline: Wipe your feet. Not on the mat; the mat is a seventh-century prayer rug that someone has put by a door. On the stone. Thank you.
    gld_ottoline: Ottoline Quillfeather, Registrar of Glyphs. The Athenaeum next door teaches people to scrive. This hall writes down what they scrived, whether it was legal, and who has to pay for the ceiling.
    gld_ottoline: Tench! Pimlico Tench! Stop inking the cat. ... My apprentice. He is on the roll, in the sense that a stain is on a tablecloth.
  elif hesper_erased and !gld_otto_hesper
    set gld_otto_hesper
    gld_ottoline: You find us at sixes. The city is... well. You've seen the city. I have been signing the day's returns "for the Archmagister" all week, and this morning my pen stopped, and I thought: for whom?
    gld_ottoline: There is a portrait missing from that wall. No gap; the others have closed up, the way people do on a bench. But I have dusted that wall for thirty years and my arm knows there is one more.
    choice
      "Hesper Lune. She held the gate."
        gld_ottoline: Lune. ... No. Nothing comes. But I shall write it down, because you are the only instrument in this city that still reads true, and a registrar does not argue with her instrument. "Lune, H., held the gate." There. Entered.
      "You'll remember when it matters."
        gld_ottoline: I shan't. That is not how it works and we both know it. But it is a kind lie and I have had a week short of kindness. Sit down.
  elif gld_spill_done
    gld_ottoline: Thirty columns, thirty headings. I ruled a thirty-first this morning. Empty. One should always leave room to be wrong in.
  elif hesper_erased
    gld_ottoline: The hall is open. If the world is being unwritten then somebody had better keep a register of it. Columns ruled, pen cut. What have you seen?
  elif gld_lamplit_member
    gld_ottoline: {wren}. Your last rubbing was almost square on the page. I mention it because encouragement is supposed to work on the young. Has it?
  else
    gld_ottoline: Yes? If it is about the ceiling, the form is by the door. If it is about joining, I shall need to see whether you can press charcoal to paper without losing a finger.
  choice
    "What work has the Order?"
      run gld_order_work
    "Tell me about the Register."
      gld_ottoline: Every glyph the Order knows has a column: who first drew it, on what stone, with what result. Ember, Rime, Storm, Stone, Leaf, Dawn, Dusk, and their greater and lesser forms: twenty-nine headings.
      gld_ottoline: The thirtieth column was ruled by the founders in the year 900 and left without a heading. We are taught not to ask what it was for. We are scholars. Naturally nobody has thought about anything else since.
    "Who heads the Order?" if !hesper_erased
      gld_ottoline: Archmagister Lune, at the Athenaeum, and may she continue to, because the alternative is a committee. She was my junior once. She signed her first return in green ink. I have never let her forget it.
    "Who heads the Order?" if hesper_erased
      gld_ottoline: ... I do the returns. Somebody must have, before. The seals are warm from a hand that is not mine and I cannot tell you whose. Ask me something I can answer; I am not used to the other kind.
    "Nothing, Magister."

[script gld_order_work]
script:
  if q.gld_o01 == 0
    gld_ottoline: Nobody is entered on the Order's rolls for wanting it. In the corner there is a practice stone; every apprentice since the founding has rubbed it. Lay paper on it, work charcoal across, and bring me what shows through.
    gld_ottoline: It is how glyphs were first learned, and how the lost ones are found again: the old scriveners cut their trials into stone, and time filled the cuts, and only a rubbing reads them now. If you cannot do that, you cannot do anything I need.
    quest gld_o01 10
  elif q.gld_o01 == 10
    gld_ottoline: The stone. In the corner by the door. It is the only thing in this hall that Tench has not managed to spill anything on, which should make it easy to find.
  elif q.gld_o01 == 20
    gld_ottoline: Let me see. ... Hm. Firm at the edges, light in the middle, and you have not gone through the paper. You may laugh, but one in three goes through the paper.
    gld_ottoline: That shape is Glint: the first light the Order teaches. Too small to be useful and too honest to be anything else. You have rubbed it; now you know it. That is how stones teach.
    learn wren dawn1
    give ink_vial 2
    set gld_lamplit_member
    rep lamplit 5
    xp 80
    quest gld_o01 100
    gld_ottoline: Entered: "{wren}, of Hollowmere, lamplighter." Occupation is a required field. I see nothing wrong with it. Half this Order would be improved by an honest trade.
  elif q.gld_o02 == 0
    gld_ottoline: Now, something real. There are glyph stones scattered through this kingdom and beyond, and the Order has lost the knowledge of where most of them lie. Wars, fires, tidy-minded abbots.
    gld_ottoline: One place I do know: the Erratum Undercroft, in the hills north-east of the city. The Order shelves its misprints there. There is a stone on the first level that has not been properly rubbed in sixty years. Bring me what it says. Mind the errata; they resent being wrong.
    quest gld_o02 10
    if gld_s_spark
      * You take a folded sheet from your coat. You have, as it happens, already been.
      quest gld_o02 20
      run gld_order_work
  elif q.gld_o02 == 10
    gld_ottoline: North-east, in the hills past the third milestone. The stone is on the first level. Look for a wall that seems to be holding its breath, and rub there.
  elif q.gld_o02 == 20
    gld_ottoline: Spark. The lesser Storm form; we had it only in a copy of a copy, with the tail drawn backwards, which explains a great deal about the east tower.
    gld_ottoline: Good. This is the work, {wren}. Not grand. A stone, a sheet, a column filled in. Civilisation is mostly columns filled in.
    gold 100
    give ink_vial 2
    rep lamplit 3
    xp 180
    quest gld_o02 100
  elif q.gld_o03 == 0
    if has gld_rubbing_blank
      gld_ottoline: You have been to the bottom of the Undercroft already. I can smell the dust. And you have a rubbing you are holding by the corner, like a man carrying a dead mouse. Show me.
      quest gld_o03 20
      run gld_order_work
    else
      gld_ottoline: Tench went to the Undercroft to practise, and came back white, which for Tench is clean. He says there is someone on the third level with a pumice block, scraping the stones. Scraping them, {wren}. Stones the founders cut.
      gld_ottoline: Go down. Stop it. And rub whatever they were scraping, before and after if you can. I want to know which glyph somebody thinks the world is better without.
      quest gld_o03 10
  elif q.gld_o03 == 10
    gld_ottoline: The third level of the Undercroft. A scraping sound. If it stops when you arrive, be more worried, not less.
  elif q.gld_o03 == 20
    * Ottoline takes the rubbing to the window. She looks at it for some time. Then she turns it face down on the desk, and puts her inkwell on it, as if it might blow away, or get up.
    gld_ottoline: A figure of eight. Lying on its side. Scraped out of the stone, and it comes up in the rubbing anyway, darker than the rest.
    gld_ottoline: That is the heading of the thirtieth column. I was shown it once, forty years ago, for the length of a breath, so that I should know what to burn. It is the Blank school. Erasure. The one thing the Order was founded to keep out of every hand, ours first.
    gold 200
    give staff_3
    rep lamplit 3
    xp 300
    quest gld_o03 100
    gld_ottoline: And the masked gentlemen were scraping it off the wall. Not to destroy it. One does not destroy a glyph by scraping; you have just proved that. They were taking the dust. ... The rubbing must be burned. Give it to me when you are ready. I had rather you did it willingly.
    quest gld_o04 10
    * Across the hall, Proctor Ash has stopped writing. He does not look up. He is listening with his whole back.
  elif q.gld_o04 == 10
    gld_ottoline: The rubbing, {wren}. Into my hand and then into the grate. I know what Ash will say to you; he has been saying it to me for a decade. "Chained is safer than burned." Chains have keys.
    choice
      "Burn it." if has gld_rubbing_blank
        take gld_rubbing_blank
        * The paper curls. For a moment, in the flame, the figure of eight shows white instead of black. Then it is ash, and Ottoline breaks the ash up with the poker, thoroughly, the way one kills a snake.
        gld_ottoline: Thank you. That cost you something; curiosity is an expensive thing to burn. Take this. It says your hand is known to the Order and found legible. From me that is nearly an embrace.
        give gld_register_seal
        set gld_blank_burned
        rep lamplit 5
        xp 250
        quest gld_o04 100
      "Not yet."
        gld_ottoline: Do not sleep with it under your pillow. I am not being fanciful.
  elif q.gld_o05 == 0
    gld_ottoline: A letter from Qasreth, three months late. Glasswell: a natural inkwell in the desert south and west of Zahirat, where the Calligarchy draws lumen for its scribes. Our correspondent writes that the lumen is "coming up thin". Then that it is coming up grey. The last letter is one line: "You can see the bottom."
    gld_ottoline: Lumen is black light. One does not see the bottom. Go and look, if your road takes you south; there are two stones in the cave that I should like rubbed while there is still a cave. And bring me a flask of whatever is in that well.
    quest gld_o05 10
    if gld_glasswell_done
      * You set a flask on her desk. The lamp shines straight through it.
      quest gld_o05 20
      run gld_order_work
  elif q.gld_o05 == 10
    gld_ottoline: Glasswell, in the Qasrethi desert, south-west of Zahirat. Three levels. The well itself is at the bottom. I want a flask of it and I want you back; in that order of difficulty.
  elif q.gld_o05 == 20
    * She holds the flask up to the lamp. The light goes straight through it and lies on the desk, perfectly clear, perfectly empty.
    gld_ottoline: It is still lumen. It still has the weight. But ink is black because it is full: every word that could be written is in there, on top of every other. This has been... read out. Emptied. Somebody has taken the meaning and left the wet.
    gld_ottoline: I have a column for spoiled lumen, and a column for stolen. I have nowhere to enter "forgotten". Keep the flask. I shall think of a use, and I shall not like it.
    gold 300
    give seed_ink
    rep lamplit 4
    xp 600
    quest gld_o05 100
  elif q.gld_o06 == 0
    gld_ottoline: {wren}. Thank the First Hand. Something has happened to my apprentice, and I cannot get the roll to tell me what, because the roll says I have an apprentice called Pim and there it stops.
    gld_ottoline: Pim what? I have called that boy's name every morning for three years, in a tone his mother would envy, and this morning I opened my mouth and there was a first name and then a step missing in the dark. Talk to him. He is by the pillar, not crying, very loudly.
    quest gld_o06 10
  elif q.gld_o06 == 10
    gld_ottoline: The boy first. Then me. I am going through his mother's letters. They are all addressed to "Pim, the Order's Hall". She used to write the whole name out. I remember being irritated by the flourishes. I cannot remember the flourishes.
  elif q.gld_o06 == 20
    gld_ottoline: Tench. Pimlico Tench. There it is, on the roll, in clear ink that one has to tilt to the light. And in my mouth, where it belongs. TENCH! ... Yes. That is the right amount of exasperation. It fits.
    gld_ottoline: You know what he did. He found a figure of eight somewhere and tried it on a stain. One stroke. A child could draw it; that is the horror. Every other glyph in that Register takes years. The one that unmakes things takes an afternoon and a cuff.
    give ink_flask 2
    give seed_will
    rep lamplit 4
    xp 650
    quest gld_o06 100
    gld_ottoline: And you remembered him. All of him. I begin to see what you are for, {wren}, and I do not envy you it.
  elif q.gld_o07 == 0
    gld_ottoline: The Sootwater Mill, on the coast road below Port Sable, has ground the Order's lumen for a century. Tide-mill; the sea does the work. The last three casks they sent were grey water, and the carter says nobody came out to sign.
    gld_ottoline: Two stones there, in the wheel-house and the under-race. And find out what has become of the miller. Her name is Corbel. She writes a beautiful invoice.
    quest gld_o07 10
    if gld_inkmill_done
      * You lay a copied page on her desk: the last lines of a miller's log.
      quest gld_o07 20
      run gld_order_work
  elif q.gld_o07 == 10
    gld_ottoline: Sootwater Mill, on the Tidewrit shore between Gullsworth and the fen road. Go down to the under-race, the third level. Whatever stopped the wheel will be there.
  elif q.gld_o07 == 20
    gld_ottoline: Drowned in her own race, and the pages of her own day-book walking about. Poor Corbel. I shall write to her sister; I shall have to look up whether she has one. One has to check, now.
    gld_ottoline: But this line in the log. "On the new moon the race runs inland." Inland, {wren}. Uphill. Lumen does not run uphill unless something is drinking it. And she has drawn where it goes: the old conduit. To us. To the Order's own spillway, east of the city wall.
    gold 500
    give staff_6
    rep lamplit 4
    xp 1100
    quest gld_o07 100
    gld_ottoline: Before I send you there, I must check a thing in the Index, and I find I do not wish to do it alone. Ask me again. And if Proctor Ash offers to fetch the key for me, say I have it.
  elif q.gld_o08 == 0
    gld_ottoline: The Index of Works Not to Be Consulted. I opened it this morning for the first time in my tenure. The chain has been oiled. The lock has been oiled. I did not oil them.
    gld_ottoline: The Blank folio is called De Litura. It is not there. In its place, a borrowing slip, dated 1187. "V. E. Vael, Royal Archivist. For study."
    if hesper_erased
      gld_ottoline: Countersigned by the Archmagister of the day. The countersignature is a white rectangle. I can tell you who held that office in any other year since the founding.
    else
      gld_ottoline: Countersigned "H. Lune". She taught him, you know. She was so proud of that boy. I shall ask her about it when I can think how.
    gld_ottoline: Twelve years gone, so that was not what oiled the chain. Somebody has been in the Index this month. There is only one other key. Ash went down to the cellar an hour ago, with a lamp, and has not come up. Go and see. Gently, if it can be gentle.
    quest gld_o08 10
  elif q.gld_o08 == 10
    gld_ottoline: The cellar stair is behind his desk. He is there now. I shall wait at the top; if I go down I shall say something I have been saving for ten years.
  elif q.gld_o08 == 20
    gld_ottoline: He erased a grief and it came back with teeth. And he cannot tell you what it was. ... Twenty years I have shared a hall with Benedick Ash. He brings me tea I do not want. I shall have to decide what he is now.
    choice
      "He's a man who needs watching, not hanging."
        gld_ottoline: Watching. Yes. I shall have him recatalogue the errata. All of them. By hand. He will hate it and it will keep his hands where I can see them, and in a year we shall see who he has become.
        set gld_ash_kept
      "He broke the first rule you have. Strike him from the roll."
        gld_ottoline: ... From the roll. You do hear what you have said? No. Not struck. Dismissed, in ink, with reasons, where anyone can read it. This Order does not make people not to have been. That is rather the point of us.
        set gld_ash_reported
      "Ask him what he'd do with himself."
        gld_ottoline: I did, while you were on the stair. He said: "Chain me to the Index. I am the only one who knows why it should stay shut." It is the first sensible thing he has said in a decade. I am considering it.
        set gld_ash_kept
    gold 400
    give blank_ward
    rep lamplit 4
    xp 1300
    quest gld_o08 100
  elif q.gld_o09 == 0
    gld_ottoline: I have not slept. I have been thinking about the founders and I have decided they were cowards. Wise, careful, well-meaning cowards.
    gld_ottoline: They met a school of magic that frightened them and they forbade it so thoroughly that nine hundred years later the Order cannot recognise it, cannot counter it, and cannot stop a boy doing it to his own cuff. We forgot it on purpose. And now someone who did NOT forget is using it on the world.
    gld_ottoline: The founders sank one last stone at the mouth of the Old Spillway, east of the wall. The records call it "the stone of the last column". Rub it. Bring me every line. If I am to teach what I was told to burn, I shall do it from the source.
    quest gld_o09 10
    if gld_s_last
      * You unroll four sheets across her desk, edge to edge. You have already been to the spillway.
      quest gld_o09 20
      run gld_order_work
  elif q.gld_o09 == 10
    gld_ottoline: The Old Spillway, east of the city, where the Order has poured its waste lumen since the year 900. The stone is on the first level. Do not go deeper yet. Something lives in nine hundred years of crossings-out, and I should like to know its name first.
  elif q.gld_o09 == 20
    gld_ottoline: "We do not forbid this because it is hard. Any child can draw it. We forbid it because it works." ... They knew. They wrote it down and sank it in a drain.
    gld_ottoline: Very well. The thirtieth column is opened. And you, {wren}: I have watched your hand. You draw the eight already, when you are frightened. Of course you do. You are the one person alive it cannot be turned upon. In you it is not a sin. It is a pen-knife.
    if saffi_joined
      gld_ottoline: Miss al-Zahir is another matter. She is the best pupil the Athenaeum has had since... in a long time. To know the stroke is to know where it will fall. I can teach her Fade, with witnesses, in the Register. Or I can teach her the Dawn form that answers it, and leave the eight alone.
      choice
        "Teach her the eight. Somebody on our side should know it."
          gld_ottoline: Then it is entered: "Fade. Taught to S. al-Zahir, in daylight, by the Registrar, who takes the responsibility." Tell her I said she is to hate it a little, every time. That is the only safe way to hold it.
          learn saffi blank1
          set gld_saffi_blank
        "Teach her the answer. One of us drawing that is enough."
          gld_ottoline: Daybreak, then. The greater light. It does not undo an erasure; nothing does. But things half-rubbed-out stand firmer in it. Entered.
          learn saffi dawn2
    else
      gld_ottoline: For you, then, the Dawn form that answers it. Daybreak. It does not undo an erasure; nothing does. But things half-rubbed-out stand firmer in it.
      learn wren dawn2
    rep lamplit 5
    xp 1600
    quest gld_o09 100
  elif q.gld_o10 == 0
    gld_ottoline: Now the rest of it. Every blot the Order has made since the year 900. Every spoiled working, every glyph crossed out in a temper, every love letter a magister thought better of. We did not burn them; one cannot burn lumen. We poured them down the spillway and did not think about them again.
    gld_ottoline: Nine centuries of what we wished unsaid, in one cistern, in the dark. And for twelve years, since Vael began his work, the wells have been draining INTO it. It has been fed. Corbel's mill, Glasswell, Light knows where else.
    gld_ottoline: The correspondents call it the Spill. It has eyes now. It is at the bottom, four levels down. I am asking you to go and kill the Order's conscience, and I am aware of how that sounds.
    quest gld_o10 10
    if gld_spill_done
      * You set the phial on her desk. The small eye in it regards the Registrar. The Registrar regards it back.
      quest gld_o10 20
      run gld_order_work
  elif q.gld_o10 == 10
    gld_ottoline: The Old Spillway, fourth level. Take ink. Take more than you think. And {wren}: if it speaks, it will speak in our handwriting. Do not hold that against us more than you must.
  elif q.gld_o10 == 20
    gld_ottoline: It is done? ... I felt it. Every inkwell in the hall settled at once, like a room when someone stops shouting next door.
    gld_ottoline: Sit. I am going to do something I have not done in thirty years, which is write in the Register without ruling a line first.
    * She opens the great book at the thirtieth column and writes a heading. Her hand is perfectly steady. It is the rest of her that is not.
    gld_ottoline: "BLANK. Known, taught with witnesses, and answerable." And beneath: "The Spill: ended by {wren}, lamplighter, in the year 1199. The Order's debts are the Order's own."
    if hesper_erased
      gld_ottoline: I have countersigned it myself. There is no Archmagister to do it. There was. I have her hand in forty ledgers and I cannot see whose it is. I have entered that, too. One day somebody will be able to read it.
    else
      gld_ottoline: The Archmagister countersigned it this morning. She read the whole page and then sat for a while with her hand flat on it. She looks tired, {wren}. She asked after you by name.
    give robe_7
    give seed_ink 2
    give seed_wit
    gold 2000
    rep lamplit 15
    xp 4200
    learn wren dawn2
    if saffi_joined
      learn saffi slow_time
      gld_ottoline: And for Miss al-Zahir, from the Registrar's own notebook: a Dusk working for slowing a moment. I used it for forty years to get through committee. She may find a better use.
    quest gld_o10 100
    gld_ottoline: Go on. You have a world to be the witness of. I have a thirty-first column to rule.
  else
    gld_ottoline: Nothing further on my desk, which has not happened since 1171. There are still stones unrubbed in the world, {wren}. Walls that hold their breath. Keep paper by you.

[quest gld_o01]
name = Entered in the Register
kind = guild
region = Caldermark
level = 6
stage 10 = To be entered on the Lamplit Order's rolls, make a rubbing of the practice stone in the corner of the guild hall: stand before it and rub.
stage 20 = You have a rubbing of the practice stone. Show Magister Ottoline.

[quest gld_o02]
name = Thirty Columns
kind = guild
region = Caldermark
level = 8
stage 10 = A glyph stone on the first level of the Erratum Undercroft, in the hills north-east of Highcalder, has not been rubbed in sixty years. Find it and rub it.
stage 20 = The stone gave up the Spark glyph. Report to Magister Ottoline.

[quest gld_o03]
name = A Correction
kind = guild
region = Caldermark
level = 10
stage 10 = Someone is scraping the glyph stones on the third level of the Erratum Undercroft. Stop them, and make a rubbing of the stone they were working on.
stage 20 = You have a rubbing of the scraped stone. It shows a figure of eight. Take it to Magister Ottoline.

[quest gld_o04]
name = The Thirtieth Column
kind = guild
region = Caldermark
level = 11
stage 10 = The rubbing shows the forbidden Blank glyph. Magister Ottoline wants it burned. Proctor Ash, across the hall, would like a quiet word first. Give it to one of them.

[quest gld_o05]
name = You Can See the Bottom
kind = guild
region = Qasreth
level = 15
stage 10 = The lumen of Glasswell, an inkwell cave in the desert south-west of Zahirat, is running clear. Go down to the well on its third level and bring back a flask.
stage 20 = You have a flask of clear lumen. Take it to Magister Ottoline in Highcalder.

[quest gld_o06]
name = Pim, Unsigned
kind = guild
region = Caldermark
level = 16
stage 10 = Ottoline's apprentice has lost his surname: from the roll, from his letters, from everyone's memory. Talk to Pim, by the pillar in the guild hall.
stage 20 = Pimlico Tench has his name back, written in clear lumen. Tell Magister Ottoline.

[quest gld_o07]
name = Sootwater
kind = guild
region = Tidewrit Coast
level = 22
stage 10 = The Sootwater Ink Mill on the Tidewrit shore has stopped grinding the Order's lumen. Go down to the under-race on its third level and learn what became of the miller.
stage 20 = The miller is dead, and her log says the lumen is draining inland to the Order's own spillway. Report to Magister Ottoline.

[quest gld_o08]
name = What Was Borrowed
kind = guild
region = Caldermark
level = 24
stage 10 = Someone has been into the Index of forbidden works. Proctor Ash went down to the cellar and has not come back. Speak to him at his desk in the guild hall.
stage 20 = Proctor Ash erased something of his own, and it came back. Tell Magister Ottoline what happened in the cellar.

[quest gld_o09]
name = The School Nobody Teaches
kind = guild
region = Caldermark
level = 26
stage 10 = The founders sank a last glyph stone at the mouth of the Old Spillway, east of Highcalder. Rub it, on the first level, and bring every line to Ottoline.
stage 20 = "We forbid this because it works." Bring the founders' words to Magister Ottoline.

[quest gld_o10]
name = The Spill
kind = guild
region = Caldermark
level = 30
stage 10 = Nine hundred years of the Order's crossings-out have pooled in the Old Spillway and grown eyes. The Spill waits on the fourth level.
stage 20 = The Spill is ended. Tell Magister Ottoline, and see the thirtieth column given its heading.

# ---------------------------------------------------------------- Proctor Ash

[npc gld_benedick]
name = Proctor Benedick Ash
sprite = char.mage
face = face.folk.mage.2
script:
  if q.gld_o04 == 10 and has gld_rubbing_blank
    gld_benedick: A moment. Quietly; she hears like a bat. ... You have a rubbing of the eight. She will have told you to burn it.
    gld_benedick: I keep the Index. Forbidden works, under chain. I have kept it for twenty years and never opened a cover. But I am the one they will send for, {wren}, on the day someone uses that glyph on this city, and I shall stand there with a key and no notion what I am looking at.
    gld_benedick: You do not burn the only map of the minefield. Let me chain it. Nobody consults the Index. That is what it is for.
    choice
      "Chained is safer than burned. Take it."
        take gld_rubbing_blank
        gld_benedick: Thank you. Thank you. You will not regret it. ... People always say that, don't they. I mean to deserve it. Here: my own lens. I shan't need it for what I am going to not read.
        give clear_lens
        set gld_ash_has_blank
        rep lamplit 2
        xp 250
        quest gld_o04 100
        * Across the hall, Ottoline has not looked up. Her pen has stopped, though.
      "No. It burns."
        gld_benedick: Then burn it. And when the day comes, remember that I asked. ... No. That was unworthy. Forget I said it. An unfortunate turn of phrase, in this hall.
      "Why do you want it so badly?"
        gld_benedick: Because I am frightened of it, and I have never in my life got over being frightened of a thing by not looking at it. Have you?
  elif q.gld_o08 == 10
    run gld_ash_cellar
  elif q.gld_o08 >= 20 and gld_ash_reported
    gld_benedick: Dismissed, with reasons, in ink. I asked her to read me the reasons. They were fair. I am to clear my desk by... I have forgotten by when. I forget a good deal. I have a ring and no idea whose hand put it on.
  elif q.gld_o08 >= 20
    gld_benedick: I am recataloguing the errata. Nine thousand misprints. It is a penance, and do you know, {wren}, I am enjoying it? Every one is a mistake somebody kept. Wrote down, shelved, and kept. Nobody scraped them. I had not understood until now why that mattered.
  elif gld_ash_has_blank
    gld_benedick: It is chained. I have not opened it. I think about not opening it a great deal. That is not the same as thinking about opening it. I am almost sure.
  elif hesper_erased
    gld_benedick: I keep finding notes in my own files, initialled "H.L." Sharp little notes. "Ash: no." "Ash: certainly not." Whoever she was, she had the measure of me.
  else
    gld_benedick: Proctor Ash; I keep the Index. That shelf, the chained one. No, you may not. Nobody may. I may not. It is the most restful post in the Order; one is paid to not do a thing, and I have not done it faithfully for twenty years.

[script gld_ash_cellar]
script:
  * His desk is empty. Behind it a narrow stair goes down into a smell of damp paper and something sharper, like the air after a slate is wiped.
  * The cellar. Ash is sitting on the floor in a ring of pages. Every page is blank. He is holding a wedding ring up to the lamp and turning it, reading the inside, and there is nothing written there either.
  gld_benedick: {wren}. Good. You remember things. Tell me: was I married?
  gld_benedick: I must have had a reason. I am a careful man; I would not have used it without a very good reason. I think something hurt. I think I came down here and drew one small eight over where it hurt, and it stopped, and I was so relieved that I...
  if gld_ash_has_blank
    gld_benedick: I only meant to look at the rubbing. To know the shape.
  else
    gld_benedick: She burned the rubbing. But the binding of the old folio is still in the Index, and the glyph had pressed through into the leather. You only need to see it once. That is what nobody tells you. It is the easiest glyph there is.
  * The blank pages are lifting at the corners. There is no draught. Something that was taken out of the world would like to come back in, and it is not in a good temper.
  battle ghost_scribe drowned_page drowned_page regret nolose
  if won
    * The pages settle. On the topmost one, for a breath, there is handwriting: a woman's, sloping, a shopping list. "Candles. Thread. B's lozenges, he will forget." Then white.
    gld_benedick: Lozenges. ... I do forget them. Somebody used to... No. It's gone. It is like pressing on a tooth that has been drawn.
  else
    * The pages bury you both, and then, as if ashamed, drift off you again. When you can see, Ash is holding one against his chest. It is blank. He will not let go of it.
  choice
    "You don't have to carry that alone."
      gld_benedick: I am not carrying anything. That is precisely the trouble. I put it down so well I cannot find it.
    "Twenty years of not opening one book. You nearly managed it."
      gld_benedick: Nineteen years and eleven months. Ottoline will have the exact figure. She always does.
    "Get up. You're going to tell Ottoline yourself."
      gld_benedick: Yes. Yes, that is right. She will be magnificent about it. I am dreading it very much.
  gld_benedick: Go up first. Tell her what you saw. I shall follow when I have counted these pages. I want to know how much I got rid of. It seems only polite to know.
  quest gld_o08 20

# ---------------------------------------------------------------- Pim

[npc gld_pim]
name = Pim
sprite = char.child_m
face = face.folk.child_m.0
script:
  if q.gld_o06 == 10
    gld_pim: It's Pim. Just Pim. I've looked. I looked in my collar, where Mother sews it. There's a Pim and then some thread that isn't spelling anything.
    gld_pim: I only did it to my cuff. There was ink on my cuff, and the Magister counts cuffs, and I'd seen the shape through the Proctor's door, a sideways eight, so I drew a little one. The stain went! It worked! And then I went to sign the practice book, and I got as far as Pim, and my hand just... stopped. Like the end of a pier.
    if has gld_clear_lumen
      gld_pim: The Magister tried writing it back for me, only she can't remember it either, and ordinary ink won't stay. She said something about your flask. The clear stuff. She said it's ink with room in it.
      gld_pim: Do YOU know it? My whole name? She shouted it at me the first day you came. She shouts it every day. Shouted.
      run gld_pim_name
    else
      gld_pim: The Magister says ordinary ink won't hold it; it needs lumen with "room in it", whatever that is, and somebody who remembers. I don't suppose you remember? Even if you did, we've nothing to write it in.
  elif q.gld_o06 >= 20
    gld_pim: Pimlico Tench! Pimlico Tench. I say it when I go upstairs and when I come down. I used to hate it. Pimlico. It sounds like a kind of bird that falls off things. I'd fight anyone for it now.
    if q.gld_o10 >= 100
      gld_pim: The Magister let me rule the thirty-first column. It's a bit wobbly. She looked at it for ages and then she said "leave it. It should look as if a person did it."
  elif hesper_erased
    gld_pim: The Magister says we keep working. I said what if they come here and she said "then they will find the returns in order". I think that was her being brave. It's hard to tell with her. It looks the same as cross.
  elif gld_lamplit_member
    gld_pim: You got Glint on your first rubbing? I went through the paper. Twice. The second time I went through the paper and my thumb.
  else
    gld_pim: Are you joining? You have to rub the stone. Don't lick the charcoal. Nobody tells you that. They just let you find out.

[script gld_pim_name]
script:
  choice
    "Pimlico Tench."
      * You uncork the flask. The clear lumen takes the pen like water and leaves nothing on the page; and then, as you finish the last letter, the whole name is there at once, pale as a watermark: Pimlico Tench.
      * In the next room a chair goes over. "TENCH!" shouts Magister Ottoline, with enormous relief. "What have you done to my prayer rug?"
      gld_pim: Tench. Tench! Like the fish! I'm a fish! Oh, I knew it was something stupid!
      take gld_clear_lumen
      quest gld_o06 20
    "Pimlico Trench."
      * The clear lumen takes the pen and writes it. The name sits on the page like a hat on a dog. Then it runs off the edge and is gone.
      gld_pim: That's not it. I don't know how I know. It's like a shoe on the wrong foot.
      run gld_pim_name
    "Pimlico Finch."
      * The lumen writes it, considers it, and lets it go. The page is blank again.
      gld_pim: Finch is nice. I'd have liked Finch. It isn't mine, though, is it?
      run gld_pim_name
    "Let me think."

# ---------------------------------------------------------------- the others in the hall

[npc gld_stationer]
name = Mistress Vellacott
sprite = char.merchant
face = face.folk.merchant.7
script:
  if hesper_erased
    gld_stationer: Ink's dear this week. I'm not profiteering; the wells are low, and what comes up has to be coaxed. I talk to it. Don't tell the Registrar.
  else
    gld_stationer: Ink, quills, staves, robes, and lozenges for the throat, because none of you will learn to scrive without muttering. The Order's Stationer, by appointment. What do you lack?
  shop gld_shop_lamplit

[npc gld_tutor]
name = Magister Emeritus Cobb
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if gld_spill_done
    gld_tutor: Thirty headings. I never thought I'd see it. I rather hoped I wouldn't. But I've been wrong about most things since about 1150, and it has not killed me yet.
  elif gld_stones >= 5
    gld_tutor: You've a rubber's thumb. Black to the first knuckle. I had one of those. Then they gave me a chair. Never let them give you a chair, child.
  else
    gld_tutor: Hm? I was not asleep. I was consulting the inside of my eyelids, which are better catalogued than this library.
    gld_tutor: Stones. You'll want to know about stones. The first scriveners had no paper to waste, so they practised on rock. Cut a glyph, see what happened, cut it better. A stone that was cut well still holds the trick of it. Rub it, and your hand learns what theirs knew.
    gld_tutor: They say there were thirty good ones. They are in cellars, wells, tombs, under mills. Where a wall seems to be holding its breath: rub there. That's all the art there is. The rest is knees.

[script gld_practice_stone]
script:
  if q.gld_o01 == 10
    * You lay the sheet flat and work the charcoal across in long strokes, the way Osric taught you to black a lamp-glass. Under your hand a shape comes up out of the grey: a small check-mark of light, worn soft by nine hundred years of apprentices.
    quest gld_o01 20
  else
    * The practice stone. Under the charcoal: Glint, and round it, scratched by generations of bored apprentices, a great many initials, a rude drawing of a magister, and "H.L. + nobody, 1162".

# ---------------------------------------------------------------- the stones

[script gld_stone_spark]
script:
  if gld_s_spark
    * The stone of Spark. Your first rubbing has left a ghost of charcoal on it. It looks pleased to have been read.
    end
  set gld_s_spark
  add gld_stones 1
  * The wall here seems to be holding its breath. You lay paper to it and rub, and a jagged stroke comes up, sharp as a crack in ice: a zig-zag, cut by a hand that jumped as it cut.
  * Your own hand jumps in sympathy. You know how this goes, now.
  learn wren storm1
  if party saffi
    saffi: That is Spark, and the tail goes LEFT. Left! Do you know how many marks I lost in second year for drawing it the way the textbook has it? I am going to write to the textbook.
  if q.gld_o02 == 10
    quest gld_o02 20

[script gld_stone_glint]
script:
  if gld_s_glint
    * A second stone of Glint, cut smaller and neater than the one in the guild hall. Somebody was showing off.
    end
  set gld_s_glint
  add gld_stones 1
  * The rubbing brings up a check-mark of light, and beside it a line in a cramped founder's hand: "Third attempt. The first two are why this room has no door."
  if saffi_joined
    learn saffi dawn1
    * It is the Dawn form, plain and small. Saffi will want this one; the Athenaeum teaches black-robes fire and frost and forgets to teach them a light to read by.
    if party saffi
      saffi: I know Glint. Everybody knows Glint. ... I do not know Glint, I was ill that week, do not tell anyone. Hold the paper still.
  else
    * It is the Dawn form, plain and small, the same as the hall's. Folded into the crack beside the stone, forgotten by some earlier student: a seed.
    give seed_wit

[script gld_under_censor]
script:
  if gld_censor_done
    end
  * A scraping sound, patient and regular, like someone grating a nutmeg. Three figures in blank masks stand at the far wall. One works a pumice block across the stone. The other two are catching the dust in a silk bag.
  "Censor": ...carefully. Every grain. The Lord Redactor wants the stroke, not the stone.
  * The masks turn. They have no eye-holes. They do not seem to need them.
  "Censor": A reader. In the errata, of all places. How apt. Hold still; this will not hurt, and afterwards it will never have happened.
  battle redactor_censor redactor_acolyte redactor_acolyte
  if won
    set gld_censor_done
    * The silk bag has split. The dust in it is not grey; it is perfectly white, and where it has spilled, the flagstones have lost their cracks. You do not touch it.
    * The stone they were scraping stands just beyond, a pale scoured patch on the wall. It still seems to be holding its breath.

[script gld_stone_scraped]
script:
  if gld_s_scraped
    * The scraped stone. Your charcoal ghost of the sideways eight is still on it. You did not leave it that dark.
    end
  set gld_s_scraped
  add gld_stones 1
  * There is nothing on this stone. It has been pumiced smooth as an egg. You lay paper on it anyway, because that is the job, and rub.
  * A figure of eight comes up, lying on its side. It is darker than the charcoal you are using. It is darker than charcoal gets.
  give gld_rubbing_blank
  if party saffi
    saffi: That is not in the syllabus. That is not in the Register. I have read the whole Register, twice, for pleasure, and that is... put it away. Please. I keep wanting to copy it and I do not know why.
  if party corwin
    corwin: I've seen that mark. Greywatch. Chalked on a door, and there was no room behind the door. Roll it up, lamplighter.
  if q.gld_o03 == 10
    quest gld_o03 20

[script gld_stone_frost]
script:
  if gld_s_frost
    * The stone of Frostwrit. There is rime on it in the shape of your last sheet of paper.
    end
  set gld_s_frost
  add gld_stones 1
  * In the desert, a wall that is cold to the hand. The rubbing brings up three short strokes meeting like a snowflake's arms, and a line in old Qasrethi: "Cut at noon, in high summer, as a joke. It was not a joke by evening."
  learn wren rime1
  if party saffi
    saffi: Three strokes, sixty degrees. Yours are more like seventy, fifty and whatever is left. It will still work. It will just be a slightly ugly snowflake.

[script gld_stone_still]
script:
  if gld_s_still
    * The stone of Still. The drip from the roof above it hangs, and hangs, and falls when you look away.
    end
  set gld_s_still
  add gld_stones 1
  * Beside the dead well, a stone so quiet that your own breathing sounds rude. The rubbing shows a single check-stroke with a bar across it: a word stopped halfway.
  if saffi_joined
    learn saffi still
    * A Dusk working: to stop one thing, mid-motion, mid-word. It wants a quick, exact hand. You know whose.
    if party saffi
      saffi: Oh, that is elegant. That is one stroke and a bar. Do you know what I could have done to my cousin Tariq at dinner with one stroke and a bar?
  else
    learn wren still
    * A Dusk working: to stop one thing, mid-motion, mid-word. Your hand has it now.

[script gld_glasswell_boss]
script:
  if gld_glasswell_done
    end
  * The well. A round pool in the rock, and you can see the bottom: every pebble, a dropped bucket, the bones of a small lizard. It is the clearest water you have ever seen, and it is not water.
  * A hut by the rim, a desk, a pen laid down mid-word. The Order's correspondent is not here. On the page: "You can see the bottom", forty times, each fainter than the last, and the last only a dent.
  * Something stands up out of the pool. It is the ink that is left: all of it, pulled into one shape, furious at how little of itself there is.
  battle ink_elemental ink_elemental glass_serpent
  if won
    set gld_glasswell_done
    * It falls back into the well and goes clear as it falls. You fill a flask. The flask weighs what a flask of lumen should. It simply has nothing to say.
    give gld_clear_lumen
    if q.gld_o05 == 10
      quest gld_o05 20
    if party saffi
      saffi: I drew from this well. When I was small. My mother brought me, to show me where words come from. It was black as a pupil. You could not see your hand in it. ... I should like to leave now.

[script gld_stone_hasten]
script:
  if gld_s_hasten
    * The stone of Hasten. The mill-wheel's shadow crosses it slightly faster than it crosses anything else.
    end
  set gld_s_hasten
  add gld_stones 1
  * On the wheel-house wall, worn by a century of spray: a zig-zag cut in one impatient stroke. Under it, in the same hand: "For the grinding. The sea is slow and the Order's invoices are not."
  learn wren hasten
  * A Dawn working that shortens the company's moments. Your hand has it; your feet are already tapping.

[script gld_stone_hush]
script:
  if gld_s_hush
    * The stone of Hush. Even the race is quieter here.
    end
  set gld_s_hush
  add gld_stones 1
  * Low on the wall of the under-race, where a miller might sit to eat her bread: a small crescent, cut gently, and a line: "For nights when the wheel will not let me sleep. C."
  if saffi_joined
    learn saffi dusk1
    * Hush: the least of the Dusk forms. Not a school the Athenaeum gives its fire-scholars. That seems, suddenly, like the Athenaeum's mistake.
    if party saffi
      saffi: Dusk. They told me Dusk was for monks and poisoners. ... It's a lullaby. She cut a lullaby into the wall. I am going to learn it properly, and I should like nobody to remark on my face while I do.
  else
    learn wren dusk1
    * Hush: the least of the Dusk forms. A lullaby, cut into a wall. Your hand has it.

[script gld_inkmill_boss]
script:
  if gld_inkmill_done
    end
  * The under-race. The great wheel hangs still. Below it the water is running the wrong way: up the channel, inland, grey as dishwater, and on it, turning slowly, the pages of a day-book.
  * The miller is here. She is sitting against the sluice with her pen in her hand and her mouth full of the sea. She has been writing on the wall, since the paper ran out: "On the new moon the race runs inland. Something is drinking. Tell the Registrar: the old conduit. Tell her the invoice is in the"
  * The water stands up. So do the pages.
  battle tide_elemental drowned_page drowned_page
  if won
    set gld_inkmill_done
    * The wheel groans and begins, very slowly, to turn the right way. The grey water goes on creeping inland all the same. Whatever is drinking has not stopped.
    * You copy the miller's last lines, and a rough map she scratched beside them: a conduit running from the coast under half of Caldermark, to a mark east of Highcalder's wall.
    if q.gld_o07 == 10
      quest gld_o07 20

[script gld_stone_last]
script:
  if gld_s_last
    * The stone of the last column. The founders' words are still black on it. They do not fade. That was rather the point.
    end
  set gld_s_last
  add gld_stones 1
  * At the mouth of the spillway, half under the scum of nine centuries, a stone the size of a table. You scrape it clean and lay on four sheets edge to edge.
  * A figure of eight on its side, a yard across, cut deep and clean and without a tremor. And round it, small, in a founder's hand:
  * "We do not forbid this because it is hard. Any child can draw it. We forbid it because it works. If you are reading this, then forbidding has failed, as we feared it would. Teach it. Teach it in daylight, with witnesses, and with shame. O.Q., 901."
  if party saffi
    saffi: "O.Q." Quillfeather. It runs in the family. Nine hundred years of the same woman telling people to wipe their feet.
  if party mari
    mari: We had no stone like this. We thought nothing we had made should ever be forbidden us. It is a great deal of why you are walking on our roofs.
  if q.gld_o09 == 10
    quest gld_o09 20

[script gld_cistern_rub]
script:
  * The wall is furred with dried lumen. Under the charcoal, layer on layer of handwriting comes up, every line of it struck through:
  * "My dear Ottoline, I have long wished to" ... "RETRACTED: the east tower is perfectly safe" ... "I, Vaughn Vael, apprentice, promise I will not again" ... "Hesper. I am sorry about the green ink. I only" ...
  * Nine hundred years of people thinking better of it. All of it came down here. None of it went away.

[script gld_spill_fight]
script:
  if gld_spill_done
    end
  * The cistern is the size of a cathedral and it is full. Not of water. The surface is black and has a skin on it like cooling gravy, and across the skin, slowly, eyes are opening: white, round, lidless, as many as there are stars on a bad night.
  * It speaks. It has no voice of its own. It has everyone's.
  "The Spill": ...my dear, I have long wished to... the east tower is perfectly... I promise I will not again... I only meant...
  "The Spill": YOU POURED US OUT. Every word you were ashamed of. Every line you wished unsaid. We are what the Lamplit Order did not mean. We are nine hundred years of NOT MEANING IT.
  choice
    "Nobody remembers you. I'm sorry. I will."
      "The Spill": ...sorry... sorry... we have four thousand of that word in here. It was the one they struck out most.
    "You're a drain with opinions."
      "The Spill": WE ARE A LIBRARY. The only honest one. Up there they shelve what they are proud of.
    "Whatever you were, you're drinking the wells dry. That ends."
      "The Spill": We were thirsty. He opened the conduits, the grey man with the careful voice, and said DRINK, and for the first time in nine centuries something was GIVEN to us.
  "The Spill": Read us. All of us. We will hold you under until you have.
  battle the_spill sewer_blot sewer_blot noflee
  if won
    set gld_spill_done
    fx flash
    * The skin splits. The eyes close in their hundreds, like a city putting out its lamps. What drains away through the old conduits is only ink again: black, full, ordinary. Somewhere far off, a desert well will be dark by morning.
    * At the bottom of the empty cistern, in a hollow of the stone, is one last cupful that did not go. It has a single small eye. It looks up at you without malice, like something that has finally been listened to all the way through.
    give gld_spill_phial
    if q.gld_o10 == 10
      quest gld_o10 20
    if party saffi
      saffi: Three things. One: I am never crossing anything out again. Two: yes I am, I cross out constantly, it is how thinking works. Three... three, I am going to keep what I cross out. In a box. With a label. So it knows I know.
    if party mari
      mari: Asterane kept everything it was proud of, and that is all that is left of us. I think I should rather have been a drain with opinions.
