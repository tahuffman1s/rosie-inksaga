# Quire 1, second part: Highcalder. The Athenaeum, the court, the Writ.
# (The city before the fall. Lines look at plume_* and at aldric_dead where they can.)

[script hcl_enter]
script:
  # Before the gate and without a knight one has not got in yet; the passage from the
  # Barrowdowns comes up inside (hcl_wards_enter).
  if !corwin_joined and !hcl_got_in
    end
  # In Candle Week there is one Highcalder, and the King is in his bed (fall_city.map).
  if q.mq07 >= 10 and q.mq07 < 40
    warp fal_bunting A
    end
  if hesper_erased and !hcl_whitened
    set hcl_whitened
    run hcl_after_the_fall
  # The white patches of the city: four to begin with (one is in the Wards), more when
  # Pryce has gone; whole streets are white when it has fallen (above).
  if !hcl_white_1
    set hcl_white_1
    scene white hcl_city 30,6 1x1
    scene white hcl_city 13,15 1x1
    scene white hcl_city 44,15 1x1
  if pryce_exposed and !hcl_white_2
    set hcl_white_2
    scene white hcl_city 21,3 1x1
    scene white hcl_city 7,15 1x1
    scene white hcl_city 29,25 1x1
    scene white hcl_city 41,23 1x1
    scene white hcl_hill 12,13 1x1
    scene white hcl_hill 10,24 1x1
    scene white hcl_wards 28,10 1x1
  if q.mq01 >= 10 and q.mq01 < 50
    if corwin_joined
      * You reach Highcalder, the capital. The High Road ends at a huge gate, wide enough for three hay-wagons side by side.
    else
      * So this is Highcalder, the capital. You have come up in the middle of it, like a mole.
    scene look 25,12
    * You have never seen a city this big. The lamps here are lit day and night. A keep stands on the hill above the city. In its highest window a single small flame is burning.
    * There is a great well of magic ink somewhere under the streets. You can feel it humming through your boots.
    if party corwin
      corwin: Nine years. They've moved the fish stalls. Everything else looks the same.
    quest mq01 50
  elif aldric_dead and q.mq07 >= 100 and !hcl_came_back
    set hcl_came_back
    * The south gate of Highcalder stands open. Whole streets behind it are white, and nobody goes near them.
    * There is smoke from a few chimneys. People have been coming back at night by the water-gate, one family at a time.
  elif saffi_joined and !intro_purse_seen and !aldric_dead and day
    run intro_purse

# What is white of the city since the fall: every door is left that somebody may want.
[script hcl_after_the_fall]
script:
  scene white hcl_city 1,2 5x3
  scene white hcl_city 1,5 1x4
  scene white hcl_city 1,10 6x3
  scene white hcl_city 12,24 3x3
  scene white hcl_city 3,17 4x2
  scene white hcl_city 11,17 2x2
  scene white hcl_city 36,2 4x2
  scene white hcl_city 44,10 2x2
  scene white hcl_city 43,17 2x3
  scene white hcl_city 26,20 5x2
  scene white hcl_city 17,20 4x2
  scene white hcl_city 28,24 5x2
  scene white hcl_city 35,15 8x2

[script hcl_chandler_enter]
script:
  # (Who has rooms over the shop comes down into Candle Week.)
  if q.mq07 >= 10 and q.mq07 < 40
    warp fal_chandler 12,6

[script hcl_wards_enter]
script:
  if !corwin_joined and !hcl_got_in
    * You climb a long stair and come out beside an old well, among washing lines. This is not a barrow. It is a street.
    set hcl_got_in

[npc hcl_gate_serjeant]
name = Gate-Serjeant Brock
sprite = char.guard
face = face.folk.guard.1
script:
  hcl_gate_serjeant: Stop there. Nobody has come up the west road in six weeks. The Brindle bridge is shut by the Chancellor's order. So where's your bridge token?
  choice
    "I have a letter for the Archmagister."
      hcl_gate_serjeant: That's not a bridge token.
    "I need to see Hesper Lune. People are vanishing."
      hcl_gate_serjeant: I'm sorry to hear it. But I need to see a token.
    "How can I get in?"
      hcl_gate_serjeant: You need a lead token from Sergeant Oxley at Brindleford, and a knight to vouch for you. Those are the orders. I didn't write them.
  hcl_gate_serjeant: Go back to Brindleford and get one. I'm sorry. You look honest, but I can't let you in.

[npc hcl_gate_guard]
name = Gate-Serjeant Brock
sprite = char.guard
face = face.folk.guard.1
script:
  if aldric_dead
    hcl_gate_guard: The gate is open, and it stays open. Anyone who wants to get out can get out.
  elif pryce_exposed
    hcl_gate_guard: I turned people away for six weeks because of that man. Some of them must have needed help. I keep thinking about it.
  elif party corwin
    hcl_gate_guard: You're here with Ser Corwin. I served under you at the Ashford muster, ser. You won't remember me.
    corwin: Brock. You had a bad cough, and you couldn't hold a pike straight.
    hcl_gate_guard: ...I still have the cough, ser. Go on in, and welcome home.
  elif !corwin_joined
    hcl_gate_guard: I had the gate shut all day, and I never saw you come through it. ...Do I want to know?
    hcl_gate_guard: No, I don't. You can go in and out. Just do it when I'm looking the other way.
  else
    hcl_gate_guard: The token's good. Go on in. Watch your purse in the Lanternmarket.

# ------------------------------------------------------------------ the Athenaeum

[script hcl_ath_enter]
script:
  if q.mq01 == 50 and !saffi_joined
    run hcl_saffi_scene

[npc hcl_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  if q.mq01 == 50
    run hcl_saffi_scene
  else
    hcl_saffi: The Athenaeum is closed to visitors. I didn't make the rule. But I do enjoy it.

[script hcl_saffi_scene]
script:
  scene hero 8,7
  if party corwin
    scene come brf_corwin 9,9
  * The Porter's Hall of the Athenaeum, the great school of magic. A young woman of about twenty-two sits behind a very large desk. Her sleeves are covered in ink, and she is reading three books at once.
  hcl_saffi: No.
  choice
    "I haven't asked anything yet."
      hcl_saffi: You were going to ask to come in. Everyone does. The answer is no.
    "I have a letter for Archmagister Lune."
      hcl_saffi: Everyone has a letter for Archmagister Lune. Put it in the basket. Somebody empties it on Thursdays.
    "Are you the porter?"
      hcl_saffi: I am NOT the porter. I am a scholar on porter duty. It's a punishment.
  hcl_saffi: Three things. One: the Archmagister does not see visitors. Two: she never sees them before noon. Three...
  * She stops. She has seen the letter in your hand. She tilts her head and squints at the back of the envelope.
  hcl_saffi: ..."Hesper. I am sending you my apprentice, and I am sorry, because it means I was right." Who writes like that? And who seals a letter with a THUMB?
  choice
    "You can read that? Through the paper?"
      hcl_saffi: It's cheap paper, and he presses hard. Anyone could read it. Well, anyone clever.
    "That's private."
      hcl_saffi: Then he should have used thicker paper.
    "His name is Osric Vane."
      hcl_saffi: Vane... He was a master here! He taught Ember magic, and he left twenty years ago. Nobody will say why. I asked, and I got a week of porter duty.
  hcl_saffi: "...remembers what is struck." It says you REMEMBER people who were erased. That's not possible. There are four books that prove it's not possible. Well, two books. The other two are my essays.
  if party corwin
    corwin: Scholar, the letter goes to the Archmagister, into her own hand. That's what the man asked for. I'll carry you up there with it if I have to.
    hcl_saffi: You can't CARRY people up the stairs of the Athenaeum. ...Is that sword real? Never mind. I'm coming.
  hcl_saffi: Come on. Bring the letter. Don't touch anything, and if a book talks to you, don't answer. The Archmagister has to see this. And I'm staying in the room, because I found it.
  scene leave hcl_saffi
  * She is already on the stairs.
  warp hcl_ath_study A
  scene stand hcl_saffi 9,7
  scene sleep hcl_owl
  if party corwin
    scene come brf_corwin 6,9
  run hcl_hesper_scene

[script hcl_hesper_scene]
script:
  * The Archmagister's study. There are books up to the ceiling, and an owl asleep beside the desk. A grey-haired woman of about sixty is correcting a pile of papers.
  hcl_saffi: Archmagister! There's a letter! It's from Osric Vane! It says...
  hcl_hesper: It is addressed to me, Safiya, so I will read it myself. Thank you. You may stay if you are quiet.
  * She breaks the seal and reads the letter standing up. She reads it again. Then she sits down.
  hcl_hesper: Osric Vane. I have not heard from him in twenty years. And he writes as if we had supper last week.
  hcl_hesper: He asks about my knees. He tells me about the lamps in Hollowmere. And then, on the second page...
  hcl_hesper: He says you are Unwritten. Do you know what that means?
  choice
    "No. He said you'd tell me."
      hcl_hesper: That is like him. He always left the hard parts to me.
    "It means I remember people who are gone."
      hcl_hesper: Yes. But there is more to it than that.
    "It means they couldn't erase me."
      hcl_hesper: They tried? ...Yes, I see they did. Sit down.
  hcl_hesper: Every living thing has a True Name. The True Names are kept in the Margin, the bright edge of the world, where people wait to be born. A mage of my rank can look there and find anyone.
  hcl_hesper: But when I look for you, there is only a gap. You have no True Name. That is what Unwritten means.
  hcl_hesper: No prophecy can find you. The Redactors cannot erase you, because they need a True Name to do it. And when they erase someone else, you still remember. You are the only witness we have.
  * She puts the letter down carefully on the desk.
  hcl_hesper: And Osric? He does not say how he is. Please tell me.
  choice
    "He fought them so I could get away. They took him."
      hcl_hesper: ...Yes. He would do that.
    "They erased him. He was still talking."
      hcl_hesper: Oh, Osric.
    "Nobody in Hollowmere remembers him. I do."
      hcl_hesper: Now I do too. I had forgotten him completely. I did not think of him once this past month. Then I saw his writing, and it all came back.
  hcl_hesper: Remember that, {wren}. If someone is erased, their own writing can bring back the memory of them, a little. It is not much, but it is all we have.
  scene rise hcl_owl
  * The owl has woken up. It is staring at you. Saffi has been quiet for as long as she can.
  hcl_saffi: Archmagister, this isn't POSSIBLE! There are proofs! Thessaly's Fourth Proof...
  hcl_hesper: Thessaly never met an Unwritten person. Nor had I. Be quiet, Safiya, and listen.
  hcl_hesper: Now, {wren}. You know a little of what is happening. Let me tell you the rest of what I know.
  hcl_hesper: People call it the Fading, or the Greyplague. A well disappears, or a neighbour, or a whole village. A white patch is left behind, and everyone forgets. For ten years this school has said it happens by itself, because the world is getting old.
  hcl_hesper: That is wrong. Somebody is doing it on purpose. They call themselves the Order of the Clean Page. We call them Redactors.
  hcl_hesper: They can erase a man or a village. They cannot erase a mountain or a kingdom yet. For that they would need the pen that wrote the world.
  choice
    "The First Pen?"
      hcl_hesper: Yes. I see Osric taught you more than lamps.
    "What was it written with?"
      hcl_hesper: A pen. The gods had only one. We call it the First Pen.
    "Then they can't. Can they?"
      hcl_hesper: I wish I could say no. I am not sure.
  hcl_hesper: The gods broke the First Pen, so nobody could use it to erase things. They gave away its five feathers, the Plumes. Dawn went to Qasreth, Stone to the Dvarrin of the mountains, Leaf to the Sylvar of the forest, Tides to the sea-folk, and Dusk to the monks of Morrow.
  hcl_hesper: You know the rhyme. Everybody does. "Five to write and one to mend..."
  hcl_saffi: "...crown the hand that holds the pen." It's a skipping song. We had different words at home.
  hcl_hesper: It is also the last line left of a very old book. This school burned that book eight hundred years ago. I would like to know why.
  hcl_hesper: I am afraid someone is gathering the Five Plumes, {wren}. Places that used to answer my letters have stopped. One of our border keeps has gone silent. And now Redactors come to your village and look for a quill-knife and someone who remembers.
  hcl_hesper: Show me the knife.
  scene put icon.knife 7,7 0.7
  * You hold it out. She does not touch it.
  scene walk hcl_owl 11,9
  scene take 7,7
  hcl_hesper: ...Put it away. Keep it with you always. Do not lend it to anyone and do not lose it. And please stop trimming lamps with it.
  hcl_hesper: The King must hear about this today. If I go, the Chancellor will smile and say that scholars worry too much. He has done it before. But you saw the Redactors yourself. He cannot say that to you.
  hcl_hesper: Go up to Calder Keep, on King's Hill, through the north arch. Ask to see the King. Use my name, and show them Osric's letter. Then tell him what you told me.
  hcl_hesper: Safiya will go with you, to carry the books.
  hcl_saffi: What books?
  hcl_hesper: I am sure you will find some. You always do.
  hcl_saffi: Archmagister, I'm on porter duty until the end of the month.
  hcl_hesper: Not any more. This will be harder. You are the best student of Ember magic since Osric Vane, but you have never used it outside a classroom. It is time you did.
  * Saffi opens her mouth and shuts it again. Then she looks at you.
  hcl_saffi: Three things. One: I am not carrying any books. Two: if there is a fight, stand behind me. Three: I have never actually done this before.
  choice
    "Glad to have you."
      hcl_saffi: Yes. Well. Good. ...Thank you.
    "You read my letter. You owe me."
      hcl_saffi: That's not how it works. But all right.
    "Keep up."
      hcl_saffi: I'll be in front. You'll have to keep up with me.
  join saffi
  set saffi_joined
  rep lamplit 3
  hcl_saffi: I have Ember and Rime. Storm is next term, so don't ask for lightning.
  hcl_hesper: Take these vials, {wren}. She casts until her Ink runs out, and then she is surprised.
  give ink_vial 3
  hcl_hesper: One more thing, {wren}. Do not say the word "Unwritten" at court. Just say you saw what happened.
  hcl_hesper: Someone has been looking for a person like you for a very long time. I do not want them to hear about it.
  scene walk hcl_saffi 9,8
  scene hide hcl_saffi
  scene hide brf_corwin
  quest mq01 60

[npc hcl_hesper]
name = Archmagister Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  if q.mq01 == 50
    run hcl_hesper_scene
  elif q.mq01 == 60
    hcl_hesper: Go to Calder Keep, {wren}. It is on King's Hill, through the north arch. Ask for the chamberlain, Odo. Tell him I sent you. He will sigh, and then he will let you in.
  elif q.mq01 == 70
    hcl_hesper: Greywatch. The Chancellor wants you far away from the King. I do not like it.
    hcl_hesper: But the King commands it, so go. Look for the garrison's records when you get there. Find out who was let in, and who ordered it. Soldiers write everything down.
    if party saffi
      hcl_hesper: And Safiya, the Faded are not monsters. They are people who have been partly erased. Fight them if you must, but remember that.
      saffi: I will, Archmagister.
  elif q.mq01 == 80
    hcl_hesper: You have found something. I can see it. Don't show me. Show the Princess. Then come back here, and I will tell you where to go next.
  elif q.mq01 == 90
    run hcl_hesper_plumes
  elif plume_leaf and plume_stone and plume_dawn and plume_tides and plume_dusk
    hcl_hesper: All five Plumes! I can hear them from here. They are humming.
    hcl_hesper: The King wants them kept safe. The vault below the Stacks is ready. ...You look tired, {wren}. So am I. It is nearly over.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_hesper: Leaf, Stone and Dawn. That makes three.
    hcl_hesper: Two are left. The Plume of Tides went to the Merrow, the sea-folk, and they lost it. Follow the coast road east to Port Sable and ask about the pirates' flag. The Plume of Dusk is at the Moon Abbey in the Gloamfen, south-west of here. The monks will make you earn it.
    if !plume_tides and !plume_dusk
      hcl_hesper: You can take them in either order.
  elif plume_leaf or plume_stone or plume_dawn
    hcl_hesper: You have one! I felt it when you came through the gate. Every lamp in the house flickered.
    if !plume_leaf
      hcl_hesper: The Plume of Leaf is still in the Thornwald. Go north-west, by Mosswater.
    if !plume_stone
      hcl_hesper: The Plume of Stone is still under Brannoch. Go north-east, by Cinderfoot.
    if !plume_dawn
      hcl_hesper: The Plume of Dawn is still in Qasreth. Go south, by the oasis of Tamar.
    hcl_hesper: Do not leave the Plumes here with me yet. Carry them yourself. They are safest with you, because the Redactors cannot find you.
  else
    hcl_hesper: There are three Plumes you can reach now, {wren}. Leaf is in the Thornwald, north-west by Mosswater. Stone is under the Deepholds, north-east by Cinderfoot. Dawn is in Qasreth, south by Tamar. Take them in any order, but go soon.
    if party saffi
      hcl_hesper: Safiya, you have ink on your nose. Go on, both of you.

[script hcl_hesper_plumes]
script:
  hcl_hesper: The Royal Writ, with all three seals. I have only seen that twice in forty years.
  hcl_hesper: So it was Pryce. I sat across a table from him for eleven years, and I never guessed.
  hcl_hesper: I have been reading the old records every night since you first came here. Safiya's essays were a great help.
  if party saffi
    saffi: I told you they were good.
    hcl_hesper: You did. Many times.
  hcl_hesper: There are five Plumes. I cannot find two of them yet. Tides was lost at sea three hundred years ago. Dusk is with some monks, and they do not answer letters. I will keep looking.
  hcl_hesper: I know where to look for the other three.
  hcl_hesper: The Plume of Leaf was given to the Sylvar. It is somewhere in the Thornwald, north and west of here. The only way in is by Mosswater, a small trading village at the edge of the forest. They say the forest is closed. Your Writ may help you there.
  hcl_hesper: The Plume of Stone was given to the Dvarrin. It is under the Deepholds of Brannoch, north and east. The road goes by Cinderfoot, a mining town at the foot of the mountain. Mind what you promise there. The Dvarrin take their laws seriously.
  hcl_hesper: The Plume of Dawn was given to Qasreth, in the south, across the desert. It is somewhere near Zahirat, the City of Ten Thousand Scrolls. The caravan road goes by the oasis of Tamar.
  if party saffi
    * Saffi looks away from you both and studies the bookshelf.
    hcl_hesper: Safiya knows the south. She can be your guide, when she is ready.
    saffi: I know the LIBRARY there. I've only read about the rest.
  hcl_hesper: Take them in any order. Get to each Plume before the Redactors do, and carry it yourself. Do not send it to me, and do not leave it with any king.
  choice
    "And when I have them?"
      hcl_hesper: Then you will be very powerful, and very much in danger. Come to me, and we will decide what to do.
    "Why me? The King has knights."
      hcl_hesper: A knight can be erased. Then the Redactors would pick up his Plume, and nobody would remember that he ever had it. They cannot do that to you.
    "What will you do?"
      hcl_hesper: I will stay here and read until I find the last two. Somebody has to.
  hcl_hesper: Osric wrote that you forget to eat when you travel. He wanted me to remind you.
  hcl_hesper: Good luck, {wren}. Come back safely.
  quest mq01 100
  xp 400
  gold 200
  rep lamplit 3
  set chapter 2
  save

[npc hcl_owl]
name = Marginalia the Owl
sprite = char.crow
face = face.folk.crow.0
script:
  if plume_leaf or plume_stone or plume_dawn
    * The owl looks at your coat and moves to the far end of the room.
  else
    * A small brown owl. It looks at the knife on your belt and then hides its head under its wing.

[npc hcl_porter]
name = Brother Quillon
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq01 < 100
    hcl_porter: I am the porter now. Safiya has been sent away on a mission. Go up, please. They are expecting you.
  elif plume_dawn
    hcl_porter: It is quieter without Safiya. I read a whole book last month.
  else
    hcl_porter: Go on up. The Stacks are through the far door. If the books talk to you, don't answer.

[npc hcl_ath_fresher]
name = Perkin
sprite = char.scholar
face = face.folk.scholar.2
script:
  if saffi_joined
    hcl_ath_fresher: Saffi's gone travelling? With a knight? But she hates going outside!
  else
    hcl_ath_fresher: Don't ask the porter anything. I asked her one question last week, and now I have to rewrite my whole thesis.

[npc hcl_ath_copyist]
name = Sister Emmeline
sprite = char.monk
face = face.folk.monk.7
script:
  hcl_ath_copyist: I copy the records of Caldermark. Births, deeds and wills. I have done it for forty years.
  hcl_ath_copyist: This spring I found empty lines in my own books. I ruled them and numbered them. I must have written something there, but I do not remember what.

[script hcl_vault_door]
script:
  * A bronze door at the back of the Stacks. It has no handle and no keyhole. Glyphs run round the frame, and the metal is warm.
  * It does not open.

# ------------------------------------------------------------------ the court

[npc hcl_keep_halberd]
name = Halberdier
sprite = char.guard
face = face.folk.guard.2
script:
  hcl_keep_halberd: The Keep is closed to visitors. Chancellor's orders. If you have business at court, you need someone important to send you.
  if q.mq01 == 50
    hcl_keep_halberd: Try the Athenaeum, north-west of the market. If Archmagister Lune sends you, I'll let you in.

[npc hcl_keep_guard]
name = Keep Guard
sprite = char.knight
face = face.folk.knight.1
script:
  if aldric_dead
    hcl_keep_guard: The King's candle is out. We still stand guard. I don't know what else to do.
  elif pryce_exposed
    hcl_keep_guard: Pryce walked past us every morning for eleven years. He used to ask after my daughter. He knew her name.
    if hcl_pryce_taken
      hcl_keep_guard: We locked him up, you know. In the morning the cell was empty. The two at the door couldn't tell me who had been in it. One of them is my brother-in-law.
  else
    hcl_keep_guard: This is Calder Keep. It has stood for four hundred years, and nobody has ever taken it.

[npc hcl_hall_guard]
name = Door-warden
sprite = char.knight
face = face.folk.knight.2
script:
  hcl_hall_guard: The throne room is through this door. Nobody goes in without being announced. Speak to the Chamberlain.

[npc hcl_chamberlain]
name = Chamberlain Odo
sprite = char.noble_m
face = face.folk.noble_m.2
script:
  if q.mq01 < 60
    hcl_chamberlain: The King is not seeing visitors. He has not seen any since the winter. There is a very long list.
  elif q.mq01 == 60
    hcl_chamberlain: The Archmagister sent you? Oh dear. Then it must be serious. One moment. Stand up straight. Is that a LANTERN? No, keep it, there isn't time.
    hcl_chamberlain: His Majesty tires quickly, so say the important thing first. And do not stare at the candle. It is tied to his life. When it goes out, he dies.
    warp hcl_keep_throne A
    run hcl_court
  elif q.mq01 == 80
    hcl_chamberlain: You're back from Greywatch! Go straight in. Her Highness has kept the door open for you for three days.
  elif aldric_dead
    hcl_chamberlain: I have served four kings. This morning I went in to announce somebody, and there was nobody to announce them to.
  elif pryce_exposed
    hcl_chamberlain: I opened that door for Pryce every day for eleven years. I never suspected him. I feel such a fool.
  else
    hcl_chamberlain: Go in, go in. Do not stare at the candle.

[npc hcl_aldric]
name = King Aldric
sprite = char.aldric
face = face.aldric
script:
  if q.mq01 == 60
    run hcl_court
  elif q.mq01 == 80
    run hcl_court_return
  elif q.mq01 == 70
    hcl_aldric: Go to Greywatch, lamplighter, and bring me word of my garrison. There are ninety-one men there. I used to know all their names.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_aldric: Rosalind says you have three Plumes. I made her tell me twice! I so seldom get good news.
    hcl_aldric: The candle is lower now. You are trying not to look at it. It is all right. Look.
  elif plume_leaf or plume_stone or plume_dawn
    hcl_aldric: You found a Plume! Sit down a moment, and tell me what the country looked like. I never get out now.
  else
    hcl_aldric: Ah, the lamplighter. I lit this candle when I was crowned, and I have watched it for forty years. It smokes. What do you do when they smoke?
    hcl_aldric: Go safely. Come back while I am still here.

[npc hcl_rosalind]
name = Princess Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  if q.mq01 == 60
    run hcl_court
  elif q.mq01 == 80
    run hcl_court_return
  elif q.hcl_candle == 20 and has hcl_false_candle
    run hcl_candle_rosalind
  elif q.gry_names < 100 and has gry_roll
    run gry_roll_rosalind
  elif q.mq01 == 70 and !corwin_joined
    hcl_rosalind: Fetch Ser Corwin first. He is at the Speckled Hen in Brindleford. The road to Greywatch is not on any map we have left, and he has walked it.
  elif q.mq01 == 70
    hcl_rosalind: Pryce was very quick to suggest Greywatch, wasn't he? I do not trust him.
    hcl_rosalind: Look at everything there, and bring me proof. The council will not listen to me without it. They think I am too young.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_rosalind: Three Plumes, and my father is still alive to hear about it. I hardly dared hope for that.
    hcl_rosalind: There are eleven white patches in the city now. There were four when you left. I have put a guard on every one of them. Please hurry, {wren}.
  elif plume_leaf or plume_stone or plume_dawn
    hcl_rosalind: You have one. Good! I have called up the army and opened the grain stores. Half the lords are angry with me. I do not care.
  else
    hcl_rosalind: You have the Writ. It will get you past any border guard. I wrote most of it myself.
    hcl_rosalind: I wish I were going with you. Instead I have to sit in council with a lot of old men. Good luck, {wren}.

[npc hcl_pryce]
name = Chancellor Pryce
sprite = char.pryce
face = face.pryce
script:
  if q.mq01 == 60
    run hcl_court
  elif q.mq01 == 70
    hcl_pryce: Still here? It is a long way to Greywatch, and the King is waiting. Do give my regards to the Captain. He used to write so regularly.
  else
    hcl_pryce: I keep the kingdom in good order. You would be surprised how much of that is simply filing.

[script hcl_throne_step]
script:
  if q.mq01 == 60
    run hcl_court
  elif q.mq01 == 80
    run hcl_court_return

[script hcl_court]
script:
  scene come hcl_chamberlain 9,10
  * The throne room. They call it the Candle Court. It is small and warm. King Aldric the Ninth sits at the far end with a rug over his knees. He looks old and ill.
  * The candle on the iron stand is about as long as your thumb. Everyone is careful not to make a draught.
  * A young woman in riding clothes stands on his right. This is Princess Rosalind. On his left stands a neat man in grey with a folder. He is Chancellor Pryce.
  hcl_chamberlain: Majesty, the Archmagister has sent a witness about the Fading. From... Hollowmere. In the Tamsin Vale.
  hcl_aldric: Hollowmere. The mill with the green wheel. I rode through there when I was a boy. Come closer. My eyes are bad now.
  scene hero 8,5
  if party corwin
    scene come brf_corwin 8,7
    hcl_aldric: Hale. Corwin Hale. They told me you were a carpenter now.
    corwin: I mend fences, Majesty.
    hcl_aldric: You gave me back your spurs when you left. I kept them for you. They are in that chest.
    corwin: ...I don't deserve them, sire.
    hcl_aldric: That is for me to say. It is good to see you, old friend.
  hcl_aldric: Now, lamplighter. The Archmagister does not send people to me for nothing. Tell me what you saw.
  choice
    "Tell him everything: the well, Tobin, the masks, Osric."
      * You tell him about the white well and Tobin Reed's house, about the Moot Oak, and about Osric. The King listens with his eyes shut.
    "Keep it short: people are being erased, and I saw it."
      * You keep it short. The King asks for the names. You give him two: Tobin Reed. Osric Vane. He repeats them quietly.
    "Show him the lantern."
      * You hold up the dented lantern. "A man was holding this," you say. "His name was Osric Vane. They erased him, and it fell in the lane."
  hcl_aldric: I knew it. I lie awake at night and count the towns of my kingdom, and some are missing. My stewards always tell me I am wrong.
  hcl_rosalind: Father, Greywatch has sent no rider in two months. Three villages in the north paid no rent, and nobody can tell me their names. I have been asking since February!
  hcl_pryce: Highness, with respect. This young person is clearly upset...
  * The man in grey has opened his folder.
  hcl_pryce: A lamplighter's apprentice has lost a master. That is sad. But stories like this frighten people. I have the records for the Tamsin Vale here. Hollowmere had eighty-one people last autumn. It has eighty-one now. Nobody is missing.
  choice
    "It was eighty-three. Look for the empty lines."
      hcl_pryce: Clerks often leave a line empty. It means nothing.
    "You just happened to bring the records for Hollowmere?"
      hcl_pryce: I keep the records for everywhere. It is my job.
      hcl_rosalind: That is strange, Chancellor. I asked you for the northern records a month ago. You told me they were being bound.
    "I know what I saw."
      hcl_pryce: I am sure you believe it. But people make mistakes when they are frightened.
  hcl_pryce: However, Her Highness is right to worry about Greywatch. If there is an enemy in the north, the garrison will have seen it.
  hcl_pryce: May I suggest, Majesty, that we send someone to look? Not soldiers. That would alarm people. A small party. This witness, for example, with a guide who knows the road.
  if party corwin
    hcl_pryce: Ser Corwin used to command there, I believe. Before he retired.
    corwin: You know damned well I did, Edmund. You were there when I resigned.
    hcl_pryce: Was I? I see so many people.
  hcl_rosalind: You are sending our only witness to a place nobody comes back from!
  hcl_pryce: The witness wants answers, Highness. Greywatch is the place to find them.
  * The King rubs his eyes and looks at the candle.
  hcl_aldric: I cannot call up the army without proof. Edmund is right about that. But Rosalind is right too. Something is wrong up there.
  if !corwin_joined
    hcl_aldric: Take Corwin Hale with you. He commanded there, and nobody knows that road better. They tell me he drinks at an inn in Brindleford now. The Speckled Hen.
  hcl_aldric: Go to Greywatch. Look around, then come back and tell me what you found. I will believe you, whatever is in that folder. You have my word.
  hcl_rosalind: Then they will have supplies from the Keep, and money from my own purse. Chamberlain, see to it.
  gold 150
  give salve 3
  give tincture 3
  scene walk hcl_rosalind 7,10
  scene hero 8,9
  * The Princess is at the door before you.
  hcl_rosalind: Greywatch is north of here. Go out by the city gate, and follow the road north where it climbs. If you find any records or orders, bring them to me. Pryce had that folder ready very quickly.
  hcl_rosalind: And please come back. Too many people have not.
  if party saffi
    saffi: Three things about that man. One: he had Hollowmere's records in his folder before we even came in. Two: he wants us far away. Three: I don't like him. I know that's not proof.
  quest mq01 70
  warp hcl_keep_hall C

[npc hcl_pryce_hall]
name = Chancellor Pryce
sprite = char.pryce
face = face.pryce
script:
  hcl_pryce_hall: Ah, the witness. You came back, and in one piece. I am so pleased.
  hcl_pryce_hall: And how was Greywatch? How is the Captain?
  choice
    "Show him the orders."
      * You take out the paper and hold it up. He can see his own seal on it.
      * He reads it to the end, folds it along the old creases, and gives it back to you.
      hcl_pryce_hall: What a pity. I told them to burn the day-book. Soldiers never throw anything away.
      hcl_pryce_hall: You should have gone straight to the King, you know. His guards would have caught me. Now I have time to leave. Thank you.
      hcl_pryce_hall: Do tell Her Highness that I resign.
      fx blank
      scene walk hcl_pryce_hall 8,10
      scene hide hcl_pryce_hall
      * Nobody stops him. You shout for the Chamberlain, but he only asks you who you mean.
      set hcl_pryce_fled
      set pryce_exposed
      if q.hcl_posy == 10
        quest hcl_posy 30
    "It was quiet, Chancellor. Nothing to report."
      hcl_pryce_hall: Quiet. Yes, I thought it would be. Well, go in and tell His Majesty. He worries so.
      * He goes back to his folder. You still have the order in your coat.
      set hcl_pryce_lulled
    "I'll tell the King about it."
      hcl_pryce_hall: Of course. I will join you in a moment.

[script hcl_court_return]
script:
  scene walk hcl_rosalind 7,6
  * The Candle Court. The candle is lower than before.
  hcl_rosalind: Well?
  choice
    "Greywatch has Faded. All ninety-one men."
      hcl_rosalind: All of them? Oh, Father.
    "The soldiers still walk their rounds, but they don't know their names."
      hcl_rosalind: Those poor men. Father, did you hear?
    "Someone let the enemy in. Here's the order."
      hcl_rosalind: Give it to me.
  take gry_orders
  * She reads it quickly. Then she holds it out to the King, so that he can see the seal.
  hcl_rosalind: "The garrison will admit the bearers of the blank seal and will not record their coming. E. Pryce, Chancellor." It is his writing and his seal. And the date is the week Greywatch stopped writing to us.
  hcl_aldric: Edmund. I trusted him for eleven years.
  hcl_aldric: He used to trim that candle for me every morning.
  if hcl_pryce_fled
    hcl_rosalind: Guards! Find the Chancellor and bring him here, now!
    scene leave hcl_throne_knight
    scene come hcl_throne_knight 9,8
    * It took them some time. They have come back with a folder, a ring of keys, and a smooth white mask with no face. They found the mask on his desk.
    hcl_rosalind: He is gone. He took the border maps and the army lists. Somebody warned him.
    * She looks at you, but she does not ask.
    hcl_rosalind: So he knows what we know, and he has a head start. I wanted him in a cell. At least he is out of this room.
    rep crown -1
  else
    hcl_rosalind: Guards! The Chancellor is in the Long Hall. Take him. Do not let him use a pen.
    scene leave hcl_throne_knight
    * There is a short scuffle outside the door.
    scene come hcl_pryce 10,7
    scene come hcl_throne_knight 10,9
    * Pryce is straightening his collar.
    hcl_pryce: Majesty. Highness. So the garrison kept its day-book after all. How annoying.
    hcl_rosalind: You let the Redactors into my father's keep! They are destroying his kingdom!
    hcl_pryce: I opened a door. You are nineteen, Highness. You have never lost anyone you could not live without. When you do, come to us. We can take the pain away.
    hcl_aldric: Take him away, please. I do not want to look at him.
    scene leave hcl_pryce
    scene leave hcl_throne_knight
    * They have taken his keys off him. One of them opens the desk in the Long Hall.
    rep crown 3
    give seed_luck
    set hcl_pryce_taken
  set pryce_exposed
  if q.hcl_posy == 10
    quest hcl_posy 30
  if party corwin
    corwin: Nine years ago I got an order. "Fall back, do not engage, do not record." I never knew who signed it. I thought it was the King.
    hcl_aldric: It was not me, Corwin. I never saw it. Nine years! You should have come and shouted at me.
    corwin: ...I'll take those spurs now, sire. If I still can.
    hcl_aldric: You always could. Rosalind, the chest.
    scene walk hcl_rosalind 5,4
    scene put tile.chest.open 5,3
    scene wait 4
    scene come brf_corwin 9,8
    * He looks at the spurs for a while, and then he puts them in his pocket.
    scene walk hcl_rosalind 7,5
  hcl_rosalind: {wren}, the Archmagister has told me about the Plumes. Somebody must reach them before the Redactors do. I cannot send soldiers. They could be erased, and we would never even know we had sent them.
  hcl_rosalind: But you came back from Greywatch. Nobody else has.
  * She takes a sheet of parchment out of her sleeve. It already has three seals on it. She adds two lines and gives it to the King with a pen.
  * King Aldric signs it. His hand shakes, and it takes him a long time.
  hcl_aldric: There. I am glad to sign this one.
  give cal_royal_writ
  set has_writ
  hcl_rosalind: Show that at any border, toll-gate or closed road, and they will let you through. Reach the Plumes before the Redactors do, {wren}. That is what I ask of you.
  hcl_rosalind: I will look after the kingdom while you are gone.
  gold 300
  xp 300
  choice
    "I'll come back. With all of them."
      hcl_rosalind: Please do.
    "I light lamps, Highness. But I'll try."
      hcl_rosalind: Then think of them as five more lamps. Rather far apart.
    "Look after your father."
      * She looks at the candle, and then quickly away from it.
      hcl_rosalind: I will.
  hcl_rosalind: Go to the Athenaeum before you leave. Hesper Lune says she knows where three of the Plumes are.
  quest mq01 90
  save

[npc hcl_throne_knight]
name = Knight of the Candle
sprite = char.knight
face = face.folk.knight.0
script:
  if aldric_dead
    hcl_throne_knight: I stood here when it went out. There was no draught. Nobody was careless. Put that down, if you are writing it down.
  elif pryce_exposed
    hcl_throne_knight: The Princess wants us to stand closer to the candle now. Only the King may trim it.
  else
    hcl_throne_knight: I swore to guard that candle from the wind. You can't sneeze in here.

[npc hcl_pryce_clerk]
name = Under-clerk Sprote
sprite = char.scholar
face = face.folk.scholar.1
script:
  if q.hcl_posy == 10 and has hcl_maud_posy
    run hcl_posy_clerk
  elif q.hcl_candle == 20 and has hcl_false_candle
    run hcl_candle_clerk
  else
    hcl_pryce_clerk: The Chancellor sees nobody without an appointment. I make the appointments, and I am not making any today.
    hcl_pryce_clerk: He is a very great man. He keeps a list of every person in the kingdom.

[npc hcl_courtier]
name = Lord Varley
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if aldric_dead
    hcl_courtier: I have been at this court for three reigns. Now I don't know who is in charge.
  elif pryce_exposed
    hcl_courtier: I never liked Pryce. I always said so. Well, I thought it.
  else
    hcl_courtier: If you want something here, ask Pryce. The King is ill, and nobody listens to the Princess.

[npc hcl_petitioner]
name = Goodman Thrale
sprite = char.farmer
face = face.folk.farmer.1
script:
  if pryce_exposed
    hcl_petitioner: I waited three weeks for the Chancellor. The Princess saw me the same afternoon! She hasn't fixed my boundary yet, but she came and looked at it.
  else
    hcl_petitioner: I've waited three weeks to see the Chancellor about my boundary stone. It's gone. There's just a white patch where it stood. Now my neighbour is ploughing up my turnips.
