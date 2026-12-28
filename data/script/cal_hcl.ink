# Quire 1, second part: Highcalder. The Athenaeum, the court, the Writ.
# (The city before the fall. Lines look at plume_* and at aldric_dead where they can.)

[script hcl_enter]
script:
  if q.mq01 >= 10 and q.mq01 < 50
    * Highcalder. The High Road ends at a gate you could drive three hay-wains through abreast, and behind the gate is more city than you knew there was.
    * Lamps, already lit at midday out of sheer civic pride. A market that sounds like the sea. On the hill above it all, a keep with one high window, and in the window a single small flame.
    * Somewhere under the streets, the city's inkwell: you can feel it in your back teeth, like standing near a mill-race.
    if party corwin
      corwin: Nine years. They've moved the fish-stalls. Everything else is where I left it, including, I expect, my reputation.
    quest mq01 50

[npc hcl_gate_serjeant]
name = Gate-Serjeant Brock
sprite = char.guard
face = face.folk.guard.1
script:
  hcl_gate_serjeant: Hold there. Nothing's come up the west road in six weeks; the Brindle bridge is shut by the Chancellor's order. So either you swam, or you've a token.
  choice
    "I've a letter for the Archmagister."
      hcl_gate_serjeant: And I've a letter from my mother. Neither of them's a bridge token.
    "I need to see Hesper Lune. People are vanishing."
      hcl_gate_serjeant: People are always vanishing. It's a city. Token.
    "What would get me in?"
      hcl_gate_serjeant: A lead disc from Sergeant Oxley at Brindleford, and a knight's surety behind it. That's the order. I don't write them.
  hcl_gate_serjeant: Go back to Brindleford and do it regular. I'm sorry. You've an honest face, and that's no use to me at all.

[npc hcl_gate_guard]
name = Gate-Serjeant Brock
sprite = char.guard
face = face.folk.guard.1
script:
  if aldric_dead
    hcl_gate_guard: Gate's open and it stays open, as long as there's anyone left to walk through it.
  elif pryce_exposed
    hcl_gate_guard: Six weeks I turned people back on that man's order. Six weeks. If you hear of anyone who needed to get in and didn't, don't tell me. No. Do tell me.
  elif party corwin
    hcl_gate_guard: Ser Corwin's surety. I served under you at the Ashford muster, ser. You'll not remember.
    corwin: Brock. You had a pike you couldn't hold straight and a cough.
    hcl_gate_guard: ...Still have the cough, ser. Pass, and welcome home.
  else
    hcl_gate_guard: Token's good. Pass. Mind the Lanternmarket on a Friday: they'll sell you your own purse.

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
    hcl_saffi: The Athenaeum is closed to the public until the public learns to wipe its feet. I didn't make the rule. I only enforce it with enthusiasm.

[script hcl_saffi_scene]
script:
  * The Porter's Hall of the Athenaeum: marble, dust, and a desk built for a much larger person. Behind it sits a girl of about seventeen in a scholar's robe with ink to the elbows, reading three books at once and resenting all of them.
  hcl_saffi: No.
  choice
    "I haven't asked anything yet."
      hcl_saffi: You were going to ask to come in. Everyone does. The answer is prepared in advance for efficiency.
    "I've a letter for Archmagister Lune."
      hcl_saffi: Everyone has a letter for Archmagister Lune. There is a basket. The basket is emptied on Thursdays, into a larger basket.
    "Are you the porter?"
      hcl_saffi: I am not the porter. I am ON porter duty. There is a difference and it is the entire difference.
  hcl_saffi: Three things. One: the Archmagister does not see petitioners. Two: she especially does not see them before the noon bell. Three...
  * She has stopped. She is looking at the letter in your hand. She tilts her head until it is nearly upside down, and narrows her eyes at the back of the envelope.
  hcl_saffi: ..."Hesper. I am sending you my apprentice, and I am sorry, because it means I was right." Who writes like that? Who seals with a THUMB?
  choice
    "You can read that? Through the paper?"
      hcl_saffi: It's cheap paper and a heavy hand. Anyone could. Anyone competent. I am not showing off; this is simply what competence looks like.
    "That's private."
      hcl_saffi: Then he should have used better paper. This is a library. Reading things is the whole of the trade.
    "His name is Osric Vane."
      hcl_saffi: Vane. Vane, Vane... sixth chair, Ember school, resigned twenty years ago "over a difference of emphasis". His chair's still empty. Nobody will sit in it. I asked why and got a week of porter duty.
  hcl_saffi: "...remembers what is struck." It says you REMEMBER. That's not possible. There are four treatises proving it's not possible, and I have read all four, and two of them were mine. They were essays. They were marked highly.
  if party corwin
    corwin: Lass. The letter's for the Archmagister. Into her hand. That was the man's last instruction and I'll see it carried out if I have to carry you with it.
    hcl_saffi: "Lass." I am a scholar of the Athenaeum. ...Is that sword real? Don't answer. I'm coming.
  hcl_saffi: Up. Now. Bring the letter. Don't touch anything, don't read anything, and if a book speaks to you, don't answer. The Archmagister is going to want to see this, and I am going to be in the room when she does, because I found it.
  * She is already on the stairs. You have the impression that most people's conversations with Safiya of the Athenaeum end with them following her somewhere.
  warp hcl_ath_study A
  run hcl_hesper_scene

[script hcl_hesper_scene]
script:
  * The Archmagister's study. Books to the ceiling, a brass orrery with one planet missing, an owl asleep on the curtain-rail. A woman of sixty or so, grey-haired, ink on her cuff, is correcting a manuscript with the air of someone bailing a boat.
  hcl_saffi: Archmagister! A letter. From Osric Vane. Sixth chair. It says...
  hcl_hesper: It says whatever it says to me, Safiya, since it's addressed to me. Thank you. You may stay if you can be a wall.
  * She takes the letter, breaks the thumb-seal, and reads it standing. Then she reads it again. Then she sits down, not quite on purpose.
  hcl_hesper: Osric Vane. Twenty years, and he writes to me as if we'd had supper on Tuesday.
  hcl_hesper: He asks after my knees. He tells me the lamps of Hollowmere draw badly in an east wind. And then, on the second page, as if it were a matter of the price of oil...
  hcl_hesper: He says you are Unwritten. Do you know what that means?
  choice
    "No. He said you'd tell me."
      hcl_hesper: He would. He never could finish a hard sentence himself. He'd hand you the pen and go and trim something.
    "It means I remember people who are gone."
      hcl_hesper: That is what it does. I asked what it means.
    "It means they couldn't erase me."
      hcl_hesper: They tried? ...Yes. I see they did. Sit down, child. No; sit. I will, if you will.
  hcl_hesper: Every thing that is has a True Name, and every True Name is kept in the Margin: the bright edge of the world, where the unborn wait. A scrivener of my rank can look there. It is most of what my rank is for.
  hcl_hesper: When I look for your name in the Margin, there is a space the shape of a person.
  hcl_hesper: It means prophecy cannot find you, and the knife cannot find you either. It means you are the only witness the world has.
  * She puts the letter down very carefully, squaring it against the edge of the desk.
  hcl_hesper: And Osric? He does not say how he is. He would not. Tell me.
  choice
    "He held the lane so I could run. They took him."
      hcl_hesper: ...Yes. He would hold a lane.
    "Erased. In the middle of a sentence."
      hcl_hesper: He was always in the middle of a sentence.
    "Nobody in Hollowmere remembers him. I do."
      hcl_hesper: And now I do. That is two. I had him by heart before I broke the seal, and I thought: Osric, yes, the sixth chair, why have I not thought of Osric in a month? And the answer is that there has been no Osric to think of since the night you ran.
  hcl_hesper: I read the name in his own hand, and it came back. Remember that, {wren}. What is written by one who knew him can call him back to mind, a little. It is not much of a weapon. It is the one we have.
  * The owl on the curtain-rail has woken, and is looking at you with its head on one side. Saffi has stopped being a wall some time ago.
  hcl_saffi: Archmagister, this isn't POSSIBLE. Thessaly's Fourth Proof...
  hcl_hesper: Thessaly had never met one. Neither had I. Be quiet, Safiya, and learn something; it is what we keep you for.
  hcl_hesper: Now. You have been walking about with a small piece of the truth, and it is not safe to carry only a small piece. Here is the rest that I am sure of.
  hcl_hesper: The common folk call it the Fading, or the Greyplague. Things go: a well, a neighbour, a village, a word. A white stain is left where they stood, and everyone forgets. For ten years this house has called it a natural decay of the page. A sort of foxing.
  hcl_hesper: It is not. Decay does not choose. Somebody is scraping the page, as the old tales say was done before. They call themselves the Order of the Clean Page. We call them Redactors, since one must call them something.
  hcl_hesper: They can erase a man. They cannot yet erase a mountain, or a kingdom, or the sea. For that they would need what the world was written with.
  choice
    "The First Pen?"
      hcl_hesper: Osric did teach you something besides wicks. Yes.
    "What was it written with?"
      hcl_hesper: A pen. One. The only one there has ever been.
    "Then they can't. Can they?"
      hcl_hesper: I should like to say no. I am too old to say things for the pleasure of it.
  hcl_hesper: The Scriveners broke the First Pen when the writing was done, so that it could never be used to scrape again. Five feathers of it they gave away: one to each people. The Plume of Dawn to Qasreth. Of Stone, to the Dvarrin. Of Leaf, to the Sylvar. Of Tides, to the sea-folk. Of Dusk, to the monks of Morrow.
  hcl_hesper: You know the rhyme. Every child does. "Five to write and one to mend..."
  hcl_saffi: "...crown the hand that holds the pen." It's a skipping song. We had it at home with different words.
  hcl_hesper: It is a skipping song, and it is also the only surviving line of a book this house burned eight hundred years ago. I have never been able to decide which of those facts frightens me more.
  hcl_hesper: Here is what I fear, {wren}. I think someone is gathering the Five Plumes. I have letters going unanswered from places that used to answer. I have a border keep gone silent. And now I have Redactors walking openly in the Tamsin Vale, looking for a quill-knife and a child who remembers.
  hcl_hesper: Show me the knife.
  * You put it on the desk. She does not touch it. The owl shuffles three steps further away along the rail.
  hcl_hesper: ...Put it away. Keep it on you. Do not lend it, do not lose it, and do not, I beg you, trim any more wicks with it.
  hcl_hesper: The court must be told, today, by someone who has seen a mask up close. If I go, the Chancellor will smile and call it a scholar's alarm. He has done so before. A witness is another matter.
  hcl_hesper: Go up to Calder Keep. Through the north arch, on King's Hill. Ask to be heard by the King: use my name, and Osric's letter. Tell him what you told me.
  hcl_hesper: Safiya will go with you. To carry the books.
  hcl_saffi: What books?
  hcl_hesper: I expect you will find some. You generally do.
  hcl_saffi: Archmagister, I'm on porter duty until the end of the month.
  hcl_hesper: You were. I am commuting the sentence to something worse. You are the quickest Ember hand this house has had since Osric Vane, and you have never once been outside a classroom when it mattered. Go and find out what you are for.
  * Saffi opens her mouth, shuts it, and looks at you as if you were an examination she had not been told about.
  hcl_saffi: Three things. One: I am not a porter and I am not a pack-mule. Two: if there is fighting, stand behind me. Three: I have never actually done this outside a classroom.
  choice
    "Glad to have you."
      hcl_saffi: Yes. Well. You should be. ...Thank you.
    "You read my post. You owe me."
      hcl_saffi: That is not how owing works. But I accept the premise for the present.
    "Keep up."
      hcl_saffi: I'll be in front. I have the shorter stride and the better sense of direction.
  join saffi
  set saffi_joined
  rep lamplit 3
  give ink_vial 3
  * (Saffi joins the company. She writes Ember and Rime, and will learn Storm. A scrivener's glyphs cost Ink; draw them large for the greater forms, when she has learned them.)
  hcl_hesper: {wren}. One thing more. At court, do not say the word "Unwritten". Say you are a witness. Let them think you were merely lucky.
  hcl_hesper: There are people who have been looking for a space the shape of a person for a very long time.
  quest mq01 60

[npc hcl_hesper]
name = Archmagister Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  if q.mq01 == 50
    run hcl_hesper_scene
  elif q.mq01 == 60
    hcl_hesper: Calder Keep, {wren}. North arch, King's Hill. The chamberlain is a fussy man called Odo; tell him I sent you and he will sigh and let you in. I have that effect.
  elif q.mq01 == 70
    hcl_hesper: Greywatch. I see. "Go and look at the thing that stopped answering" is a fine way to be rid of a witness.
    hcl_hesper: Go, since the King commands it. But look at the gate-book when you are there: who came, who was let in, on whose word. Chancellors leave very little lying about. Garrisons write everything down.
    if party saffi
      hcl_hesper: And Safiya: Faded men are not monsters. They are men with the middle taken out. Strike if you must. Do not enjoy it.
      saffi: I wasn't going to enjoy it. I was going to be efficient.
  elif q.mq01 == 80
    hcl_hesper: You have it in your coat; I can tell by how you are standing. Don't show me. Show the Princess. Then come back and I will tell you where to go next, which I have been drawing up all week and hoping not to need.
  elif q.mq01 == 90
    run hcl_hesper_plumes
  elif plume_leaf and plume_stone and plume_dawn and plume_tides and plume_dusk
    hcl_hesper: All five. In one coat. Do you know, I can hear them from here? Like five people humming different parts of a tune.
    hcl_hesper: The King has asked that they be warded. The vault below the Stacks is ready. ...You look tired, {wren}. So am I. It is nearly over.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_hesper: Three. Leaf, Stone and Dawn, and the three of them in a lamplighter's coat. Osric would say something unbearable about it.
    hcl_hesper: Two remain, and I have at last something better than rumour. The Plume of Tides went to the Merrow, who lost it; follow the coast road east to Port Sable and ask what flag the pirates fly. The Plume of Dusk is with the Ashen Monks, at the Moon Abbey in the Gloamfen, south and west. The monks will not hide it. They will make you earn it.
    if !plume_tides and !plume_dusk
      hcl_hesper: Take them in either order. Port Sable is louder.
  elif plume_leaf or plume_stone or plume_dawn
    hcl_hesper: You have one. I felt it come through the gate with you; every lamp in this house leaned.
    if !plume_leaf
      hcl_hesper: The Leaf is still in the Thornwald. North-west, by Mosswater.
    if !plume_stone
      hcl_hesper: The Stone is still under Brannoch. North-east, by Cinderfoot.
    if !plume_dawn
      hcl_hesper: The Dawn is still in Qasreth. South, by the oasis of Tamar.
    hcl_hesper: Do not leave them here with me. Not yet. Carry them. They are safest with the one person who cannot be found.
  else
    hcl_hesper: Three within reach, {wren}. Leaf in the Thornwald, north-west by Mosswater. Stone under the Deepholds, north-east by Cinderfoot. Dawn in Qasreth, south by Tamar. Any order. Go while the roads are open.
    if party saffi
      hcl_hesper: Safiya. You have ink on your nose. It suits you. Go on.

[script hcl_hesper_plumes]
script:
  hcl_hesper: The Royal Writ. Three seals. I have seen that vellum exactly twice in forty years, and the last time it started a war.
  hcl_hesper: So. Pryce. I sat across a council table from that man for eleven years and thought him merely tidy.
  hcl_hesper: Here is what I have. I have been at the old registers every night since you first walked in, and Safiya's essays turn out to have had footnotes worth following.
  if party saffi
    saffi: I did say.
    hcl_hesper: You did. Repeatedly.
  hcl_hesper: Five Plumes. Two are beyond my reach: the Tides were lost at sea three hundred years ago, and the monks who keep the Dusk do not answer letters; they consider it frivolous. I will keep digging.
  hcl_hesper: Three I can put on a map.
  hcl_hesper: The Plume of Leaf was given to the Sylvar. It lies somewhere in the Thornwald, north and west of here. No one enters the forest but by Mosswater, the trading hamlet at its eaves. The forest has "closed", they say. Your Writ opens borders. I do not know whether it opens trees.
  hcl_hesper: The Plume of Stone was given to the Dvarrin. It lies under the Deepholds of Brannoch, north and east. The road goes by Cinderfoot, a mining town at the mountain's foot. The Dvarrin will want everything in writing, and then will distrust it because it is in writing.
  hcl_hesper: The Plume of Dawn was given to Qasreth. It lies in the south, across the desert, somewhere about Zahirat, the City of Ten Thousand Scrolls. The caravan road runs by the oasis of Tamar.
  if party saffi
    * Saffi has become very interested in the orrery.
    hcl_hesper: Safiya knows the south. She will be an excellent guide, when she is ready to be.
    saffi: I know the LIBRARY. I've read about the rest.
  hcl_hesper: Take them in what order you please; the Redactors will not be courteous enough to wait in one place. Reach each Plume before they do. Carry it. Do not send it to me by courier, do not leave it with a king.
  choice
    "And when I have them?"
      hcl_hesper: Then you will be the most dangerous person in Aumeren, and we shall have a different conversation.
    "Why me? You've magisters. The King has knights."
      hcl_hesper: Because a Plume-bearer can be struck from the page and the Plume picked up from where he stood, and nobody would even know to be sorry. That cannot happen to you.
    "What will you do?"
      hcl_hesper: What I am good at. I shall sit in a room and read until I find where the last two are. It is not heroic. Somebody has to do the footnotes.
  hcl_hesper: Osric wrote that you eat badly on the road. I am instructed to mention it. Consider it mentioned.
  hcl_hesper: Go well, {wren}. Come back and tell me about it. I should like one story this year that I was not too late for.
  quest mq01 100
  xp 400
  gold 200
  rep lamplit 3
  set chapter 2
  * (The roads are open to you now. Thornwald, by Mosswater, north-west. The Deepholds, by Cinderfoot, north-east. Qasreth, by Tamar, south. Three Plumes, in any order. The world is as wide as you care to walk it.)
  save

[npc hcl_owl]
name = Marginalia the Owl
sprite = char.crow
face = face.folk.crow.0
script:
  if plume_leaf or plume_stone or plume_dawn
    * The owl takes one look at your coat and walks sideways to the far end of the curtain-rail.
  else
    * A small brown owl. It looks at the knife on your belt, and then at you, and then at the knife, and declines to be involved.

[npc hcl_porter]
name = Brother Quillon
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq01 < 100
    hcl_porter: I am the porter now. Safiya's duty has been "commuted", the Archmagister says. I asked to what. She said "to consequences". Go up; you are expected.
  elif plume_dawn
    hcl_porter: The desk is quieter without her. I have read an entire book since Michaelmas without once being told what was wrong with it.
  else
    hcl_porter: Go up, go up. The Stacks are through the far door. Don't answer the books.

[npc hcl_ath_fresher]
name = Perkin
sprite = char.scholar
face = face.folk.scholar.2
script:
  if saffi_joined
    hcl_ath_fresher: Saffi's gone travelling? With a knight? She told me fieldwork was "what people do who can't find the index".
  else
    hcl_ath_fresher: Don't ask the porter anything. She answered my question last week and I've had to rewrite my whole thesis.

[npc hcl_ath_copyist]
name = Sister Emmeline
sprite = char.monk
face = face.folk.monk.7
script:
  hcl_ath_copyist: I copy the registers of Caldermark. Births, deeds, wills. Forty years. I can tell you the hand of every clerk in the kingdom.
  hcl_ath_copyist: This spring I find lines in my own hand that I do not remember copying, and they are blank. I ruled them. I numbered them. I must have had something to put there.

[script hcl_vault_door]
script:
  * A bronze door at the back of the Stacks, with no handle and no keyhole. Glyphs run round the frame in a hand you almost recognise. It is warm.
  * It does not open. It is not the kind of door that opens for wanting.

# ------------------------------------------------------------------ the court

[npc hcl_keep_halberd]
name = Halberdier
sprite = char.guard
face = face.folk.guard.2
script:
  hcl_keep_halberd: The Keep's closed to petitioners. Chancellor's order. If you've business with the court, bring a name the Chamberlain knows.
  if q.mq01 == 50
    hcl_keep_halberd: The Athenaeum's that way. North-west of the market. If Archmagister Lune sends you, that's a name.

[npc hcl_keep_guard]
name = Keep Guard
sprite = char.knight
face = face.folk.knight.1
script:
  if aldric_dead
    hcl_keep_guard: The candle's out. We stand the watch anyway. You don't stop because the reason's gone.
  elif pryce_exposed
    hcl_keep_guard: We let that man walk past us every morning for eleven years. He used to ask after my daughter. By name.
  else
    hcl_keep_guard: Calder Keep. Four hundred years, never taken. Mostly because nobody's wanted it badly enough.

[npc hcl_hall_guard]
name = Door-warden
sprite = char.knight
face = face.folk.knight.2
script:
  hcl_hall_guard: The Candle Court sits behind this door, and nobody passes it unannounced. Speak to the Chamberlain.

[npc hcl_chamberlain]
name = Chamberlain Odo
sprite = char.noble_m
face = face.folk.noble_m.2
script:
  if q.mq01 < 60
    hcl_chamberlain: The King is not receiving. The King has not been receiving since Candlemas. I have a list of people who are waiting, and the list has people on it who have died of age.
  elif q.mq01 == 60
    hcl_chamberlain: From the Archmagister? Oh, dear. She only ever sends when it's true. One moment. Stand up straight. Is that a LANTERN? No, keep it, there isn't time.
    hcl_chamberlain: His Majesty tires quickly. Say the important thing first. Do not look at the candle. Everyone looks at the candle.
    warp hcl_keep_throne A
    run hcl_court
  elif q.mq01 == 80
    hcl_chamberlain: You're back from the north. You have the look. Go straight in; Her Highness has had the door left open for you for three days, which is against every protocol I possess.
  elif aldric_dead
    hcl_chamberlain: I have announced four kings. I do not know how to announce an empty chair.
  elif pryce_exposed
    hcl_chamberlain: I announced that man into the royal presence eleven thousand times, at a conservative reckoning. I have been trying to work out what I should have said instead.
  else
    hcl_chamberlain: Go in, go in. Do not look at the candle.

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
    hcl_aldric: Greywatch, child. Bring me word of my garrison. Ninety-one men. I used to know all their names. I should like to be told I still do.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_aldric: Three, Rosalind tells me. I asked her to tell me twice. It is so seldom that anyone brings a king good news that he hardly knows where to put it.
    hcl_aldric: The candle is lower. Do not look; I see you not looking. It is kind of you. Everyone is very kind, lately. It is how I know.
  elif plume_leaf or plume_stone or plume_dawn
    hcl_aldric: You have been somewhere I have never been, and come back with something older than my crown. Sit a moment and tell me what the country looked like. I do not get out.
  else
    hcl_aldric: Lamplighter. I was thinking of you. I lit one candle in my life, at my crowning, and have spent forty years watching it. You have lit thousands and walked away from every one.
    hcl_aldric: I think yours is the better trade. Go safely. Come back while there is someone here to tell.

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
  elif q.mq01 == 70
    hcl_rosalind: Greywatch. He was very quick to suggest it, wasn't he? I noticed. I notice a great deal; it is the only thing they let me do.
    hcl_rosalind: Look at everything. Bring me something I can hold up in council. I am nineteen and a woman and the heir, and none of those is evidence.
  elif plume_leaf and plume_stone and plume_dawn
    hcl_rosalind: Three Plumes, and my father still alive to hear of it. I had not let myself hope for both.
    hcl_rosalind: I have had the Low Wards' wells boarded and a watch set on every white stain in the city. There are eleven. There were four when you left. Go quickly, {wren}.
  elif plume_leaf or plume_stone or plume_dawn
    hcl_rosalind: You have one. Good. I have raised the muster, opened the granaries, and made an enemy of every lord who found the Chancellor convenient. We are both, I think, having a busy year.
  else
    hcl_rosalind: You have the Writ. It says "at every border we have and several we have not." I wrote that part. The clerks wanted it out. I told them I'd find the several.
    hcl_rosalind: I would give a great deal to be going with you. Instead I am going to sit in council and be patient at old men. Bring me something to have been patient for.

[npc hcl_pryce]
name = Chancellor Pryce
sprite = char.pryce
face = face.pryce
script:
  if q.mq01 == 60
    run hcl_court
  elif q.mq01 == 70
    hcl_pryce: Still here? The north road is long, and His Majesty's patience is a thing we must all husband. Do give my regards to the Captain of Greywatch. A most punctual correspondent, until lately.
  else
    hcl_pryce: One does what one can to keep the realm legible. A great deal of statecraft, you will find, is simply good filing.

[script hcl_throne_step]
script:
  if q.mq01 == 60
    run hcl_court
  elif q.mq01 == 80
    run hcl_court_return

[script hcl_court]
script:
  * The Candle Court. It is smaller than a throne room has any right to be, and warmer. At the far end, in a chair that was made for a bigger man, sits King Aldric the Ninth with a rug over his knees.
  * Beside him, on an iron pricket, burns a candle about as high as your thumb. Everybody in the room is standing so as not to make a draught.
  * At his right hand: a young woman in riding leathers under a court gown, who has clearly been told to stand still and is doing it under protest. At his left: a neat man in grey, with a pleasant, unremarkable face, holding a folder.
  hcl_chamberlain: Majesty. A witness, sent by the Archmagister, concerning the Fading. Of... Hollowmere. In the Tamsin Vale.
  hcl_aldric: Hollowmere. The mill with the green wheel. I rode through it as a boy. A man held my horse and would not take the penny. Come nearer, child; my eyes go no further than my hand now.
  if party corwin
    * The King's gaze stops on the big grey man behind you, and stays there.
    hcl_aldric: Hale. Corwin Hale. They told me you had taken up carpentry.
    corwin: Fences, Majesty.
    hcl_aldric: You gave me back your spurs. I kept them. They are in that chest. I thought, one day he may want them again, and I should not like to have to send out.
    corwin: ...I've not earned them back, sire.
    hcl_aldric: No. Nor had you the first time. That is not how it is done. Stand easy, old friend.
  hcl_aldric: Now. The Archmagister does not send to me lightly. Tell me what you saw.
  choice
    "Tell it plainly: the well, Tobin, the masks, Osric."
      * You tell it. It takes less time than it should. A man, a house, an oak, a man. The King listens with his eyes shut, and his hand moves a little on the rug at each name, as if he were counting.
    "Tell it short: people are being erased, and I watched it done."
      * You tell it short. The King asks for the names. You give him the names: Tobin Reed. Osric Vane. His hand moves on the rug at each one, as if he were counting.
    "Show him the lantern."
      * You hold up the dented lantern. "This fell in the lane," you say, "with nobody near it. A man was holding it. His name was Osric Vane." It is, it turns out, all that needs saying.
  hcl_aldric: I knew it. Not in my head. Here. One wakes in the night and counts one's kingdom and it comes out short, and the stewards say, no, Majesty, it was always so.
  hcl_rosalind: Father. Greywatch has sent no rider in two months. Three villages on the north march paid no Lady Day rents and nobody can tell me their names. I have ASKED. I have been asking since February.
  hcl_pryce: Highness, with the greatest respect, and with every sympathy for this young person's evident distress...
  * The neat man has opened his folder. He has the voice of someone reading you the terms of a loan.
  hcl_pryce: A lamplighter's apprentice has lost a master. That is a grief. Griefs make stories, and stories, in a frightened season, make panics. I have here the returns from the Tamsin Vale. Hollowmere: eighty-one souls at Michaelmas. Eighty-one now. Not a name short.
  choice
    "Eighty-three. Count the white lines."
      hcl_pryce: White lines are where a careful clerk has left room. I am sure the Vale has careful clerks.
    "You've got the returns for Hollowmere to hand? Today?"
      hcl_pryce: I have the returns for everywhere to hand. It is my office.
      hcl_rosalind: It is very much to hand, Chancellor. I asked you for the north march returns a month ago and was told they were at the binder's.
    "I know what I saw."
      hcl_pryce: I don't doubt you believe so. That is rather the difficulty with witnesses.
  hcl_pryce: However. Her Highness raises Greywatch, and Her Highness is right to. A keep that does not answer letters is a matter of state. If there is an enemy in the north, Greywatch will have seen it.
  hcl_pryce: Might I suggest, Majesty, that we send someone to look? Not a column; columns alarm the markets. A small party. Persons of proven... conviction. This witness, since the witness is so certain. And an escort who knows the road.
  if party corwin
    hcl_pryce: Ser Corwin commanded there, I believe. Before his retirement.
    corwin: You know damned well I did, Edmund. You countersigned the order that ended it.
    hcl_pryce: Did I? One signs so much.
  hcl_rosalind: You are sending the only witness we have to the one place nobody comes back from.
  hcl_pryce: I am proposing, Highness, that the question be answered by the people asking it. I can think of nothing fairer.
  * The King is quiet for a while. The candle does what candles do.
  hcl_aldric: Edmund is right that I cannot raise the muster on a story. And Rosalind is right that it is not a story. I am too tired to be clever about it, so I shall be plain.
  hcl_aldric: Go to Greywatch, child. Look. Come back and tell me what is there, and I will believe you over any folder in this room. That is a king's word, and I have not so many left that I spend them carelessly.
  hcl_rosalind: Then they go with the Keep's provisions and my own purse. Chamberlain. See to it.
  gold 150
  give salve 3
  give tincture 3
  * As you are shown out, the Princess contrives to be at the door.
  hcl_rosalind: Greywatch is on the north march: out by the city gate, and north, where the road climbs. If the gate-book survives, bring it. If there are orders, bring those. He was very ready with that folder.
  hcl_rosalind: And come back. I am so tired of sending people to places.
  if party saffi
    saffi: Three things about that man. One: he had Hollowmere's returns in the folder before we were announced. Two: his cuffs are too clean for someone who files. Three: I don't like him. That's not evidence. I'm noting it anyway.
  quest mq01 70
  warp hcl_keep_hall C

[npc hcl_pryce_hall]
name = Chancellor Pryce
sprite = char.pryce
face = face.pryce
script:
  hcl_pryce_hall: Ah. The witness returns. And in one piece; how gratifying. I had half composed the letter of condolence. One likes to be beforehand.
  hcl_pryce_hall: And how did you find Greywatch? Punctual as ever?
  choice
    "Show him the orders. Let him see what you hold."
      * You take the paper out and hold it where he can read his own seal.
      * He reads it. He does not change colour. He smiles a very little, as a man does who is shown a clerical error in someone else's column.
      hcl_pryce_hall: Now, that is a pity. I did tell them to burn the day-book. Soldiers will keep things.
      hcl_pryce_hall: You could have walked past me, you know, and had me taken at the King's elbow with my hand on a folder. Instead you have given me a quarter of an hour. I wonder why. Fair play? You will find it an expensive habit.
      hcl_pryce_hall: I shall use the quarter-hour to tidy my desk. Do give Her Highness my resignation. I have always believed a letter should be delivered by hand.
      fx blank
      * He turns and walks down the Long Hall at no great pace. Nobody stops him. By the time you think to shout, the door-warden is asking you who you mean.
      set hcl_pryce_fled
      set pryce_exposed
    "Quiet as a grave, Chancellor. Nothing to report."
      hcl_pryce_hall: Quiet. Yes. I had rather thought it would be. Well. Go in and say so; His Majesty frets.
      * He goes back to his folder. You walk past him with the paper burning a hole in your coat.
      set hcl_pryce_lulled
    "I'll make my report to the King."
      hcl_pryce_hall: As is proper. I shall follow you in directly. I would not miss it.

[script hcl_court_return]
script:
  * The Candle Court. The candle is lower. The Princess is on her feet before the door is shut.
  hcl_rosalind: Well?
  choice
    "Greywatch is Faded. All ninety-one."
      hcl_rosalind: All... Father.
    "The garrison's still walking its rounds. They don't know their names."
      hcl_rosalind: Oh, the poor men. Father, did you hear?
    "The enemy was inside the gate. He was let in. Here's by whose order."
      hcl_rosalind: Give it to me.
  take gry_orders
  * She reads it once, fast, and then holds it out to the King at the length of his hand, so that he can see the seal.
  hcl_rosalind: "The garrison will admit the bearers of the blank seal and will not record their coming. E. Pryce, Chancellor." It is his hand. It is his seal. It is dated the week Greywatch stopped writing.
  hcl_aldric: Edmund. Eleven years at my left hand.
  hcl_aldric: He used to trim that candle for me. Every morning. I thought it a courtesy.
  if hcl_pryce_fled
    hcl_rosalind: Guard! The Chancellor: bring him here, now, in whatever he is wearing.
    * They are gone some time. They come back with a folder, a ring of keys, and a smooth white mask with nothing on it, which had been left on his desk, squarely, like a paperweight.
    hcl_rosalind: Gone. With the border-maps and the muster lists. Somebody warned him.
    * She looks at you. She does not ask. That is worse.
    hcl_rosalind: Then he knows what we know, and has an hour's start on it. So be it. I would rather have had him in a cell. I will settle for having him out of the room.
    rep crown -1
  else
    hcl_rosalind: Guard. The Chancellor is in the Long Hall. Take him. If he reaches for a pen, break his hand.
    * There is a scuffle beyond the door, very brief and very polite. When they bring him in he has not a hair out of place.
    hcl_pryce: Majesty. Highness. I see the garrison kept its day-book after all. One cannot get the staff.
    hcl_rosalind: You opened my father's keep to the people who are unmaking his kingdom.
    hcl_pryce: I opened a door. It is all I have ever done. Highness, you are nineteen. You have not yet buried anyone you could not bear to. When you have, come and find us. We shall have a clean page for you, and you will be astonished how little you mind.
    hcl_aldric: Take him down, please. I find I cannot look at him and remain a gentle man.
    * They take him down. In the morning the cell will be empty and two of his gaolers will not be able to say whom they were guarding. But his desk is not empty, and his keys fit a great many drawers.
    rep crown 3
    give seed_luck
    set hcl_pryce_taken
  set pryce_exposed
  if party corwin
    corwin: Nine years ago. "Fall back, do not engage, do not record." I never saw who signed it. I thought it was the King.
    hcl_aldric: It was not, Corwin. I would ask your pardon, but I think you have been asking your own, all this time, for something that was never yours to be forgiven.
    corwin: ...I'll take the spurs now, sire. If the offer stands.
    hcl_aldric: It has stood for nine years. It is rather stiff. Rosalind, the chest.
  hcl_rosalind: {wren}. The Archmagister has told me what she believes about the Plumes. I did not understand half of it. I understood this: somebody must reach them before those people do, and it cannot be a column, because a column can be struck from the muster and no one the wiser.
  hcl_rosalind: You came back from Greywatch. Nobody else has.
  * She takes a sheet of vellum from the table. It has three seals on it already. She writes two lines across the foot, quickly, and puts it in the King's hand with the pen.
  * King Aldric signs it. It takes him a long time, and nobody in the room breathes on the candle.
  hcl_aldric: There. I have not signed anything I was so sure of since my marriage lines.
  give cal_royal_writ
  set has_writ
  * (The Royal Writ. Border-posts, toll-gates and closed roads throughout Aumeren will open to the bearer.)
  hcl_rosalind: That opens every border Caldermark has a treaty with, and I have worded it to embarrass the ones we haven't. Here is the charge. Reach the Plumes before the Redactors do.
  hcl_rosalind: I will hold the kingdom together behind you. I have been wanting to DO something for three years. I had hoped it would be something else.
  gold 300
  xp 300
  choice
    "I'll come back. With all of them."
      hcl_rosalind: See that you do. I am keeping a list of people who came back. It is short and I should like it longer.
    "I light lamps, Highness. But I'll try."
      hcl_rosalind: Then think of it as a round. Five lamps, rather far apart.
    "Keep him alive till I do."
      * She looks at the candle, and then, deliberately, away from it.
      hcl_rosalind: I am doing nothing else.
  hcl_rosalind: Go to the Athenaeum before you leave. Hesper Lune says she knows where three of them lie.
  quest mq01 90
  save

[npc hcl_throne_knight]
name = Knight of the Candle
sprite = char.knight
face = face.folk.knight.0
script:
  if aldric_dead
    hcl_throne_knight: I stood here when it went out. I saw the smoke go straight up. There was no draught. I want that known. There was no draught.
  elif pryce_exposed
    hcl_throne_knight: We stand closer to the candle now. Her Highness's order. Nobody trims it but the King's own hand.
  else
    hcl_throne_knight: Sworn to stand between that flame and any wind. It is duller than it sounds. I would not trade it.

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
    hcl_pryce_clerk: The Chancellor sees no one without an appointment, and appointments are made through me, and I am not making any.
    hcl_pryce_clerk: He is a very great man. He knows the name of every soul in the kingdom. He says a realm is only a list, properly kept.

[npc hcl_courtier]
name = Lord Varley
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if aldric_dead
    hcl_courtier: I have been three reigns at this court and I have never before not known whom to flatter.
  elif pryce_exposed
    hcl_courtier: I never cared for Pryce. I said so often. Privately. To myself.
  else
    hcl_courtier: Pryce is the only man here worth the cultivating. The King is a candle and the Princess is a draught. You may quote me, since nobody will believe you were spoken to.

[npc hcl_petitioner]
name = Goodman Thrale
sprite = char.farmer
face = face.folk.farmer.1
script:
  if pryce_exposed
    hcl_petitioner: Three weeks I waited on the Chancellor. Princess saw me in an afternoon. My boundary's still wrong, mind, but she LOOKED at it.
  else
    hcl_petitioner: Three weeks I've stood in this yard to see the Chancellor about my boundary stone. It's moved. Stones don't move. But there's a white patch where it stood and my neighbour's ploughing over my turnips.
