# The three endings, and what came after each.

# =============================================================== 1. STET

[script col_end_stet]
script:
  * You hold the Crown in both hands. It is the last work of a people who edited out their own deaths. It could mend anything. That is the trouble with it.
  * You think of a well gone white. A lane, and a lamp falling with no hand on it. A village that became a song. None of it should have happened. All of it did.
  * You bring the Crown down across your knee, the way you would break kindling.
  fx flash
  * It does not shatter. It parts: once, cleanly, like a seal on a letter. The two halves are only metal. The pen in your other hand is only five feathers, and then not even bound.
  col_editor: Stet.
  col_editor: "Let it stand." That is my own mark. I used to write it in the margin when a line was not good but was true. I had forgotten I ever used it. I had forgotten there was any mark but the one.
  col_editor: You are leaving the griefs in.
  choice
    "They're ours. You don't get to tidy them."
      col_editor: No. I see that. I was the conscience of this book and I mistook myself for its author. It is the commonest error in the trade.
    "I'm a lamplighter. I don't fix the dark. I just make it so people can see each other in it."
      col_editor: ... That is the line. The one in every margin. I have finally heard somebody say it aloud.
    "It's not ready. It's never going to be. Publish anyway."
      col_editor: Five of them said that to me once. I would not sign. Perhaps I should have signed, and then written a very long list of errata, and stayed to see how it came out.
  col_editor: Then I shall go back under. Not bound; you have broken what bound me along with the rest. I shall go because they are still down there, and they still wish to be heard, and I am the only one who has ever listened to all of it.
  col_editor: I shall try to do it without the knife. I am out of practice. Be patient with me. You will know how I am getting on by whether the wells run clear.
  * He goes down through the Last Page as ink goes into blotting-paper. Where he went, the vellum is thin: a round place the width of a well-mouth, shimmering. It does not close.
  * All over the world, at that moment, they do not close. Old wells. Standing stones. A cupboard in Hollowmere. The erased cannot come home. But the door is open, and there is a light on the other side, and somebody keeps it.
  if party mari
    mari: So it stays written. All of it. Even us, underneath. ... You have done what I did, {wren}. You had the line in your hand and you did not write it. I should like you to know that it gets easier to have chosen. Not soon. But it does.
  col_vael_after: Then she stays gone.
  choice
    "She's where everyone is that was struck. Under the page. Did you never go and look?"
      col_vael_after: No.
      col_vael_after: I told myself there was no time. That is not the truth. I was afraid I should find her, and not be able to bring her up. A man can stand at a grave. I did not think I could stand a visiting hour.
      col_vael_after: ... I think I am going to have to learn.
    "She's in Lamptown. She trims the wicks. She's nine, and she'd like some weather." if vrs_met_lis
      * He does not move. For a moment he is so still that you think the Crown has taken him after all.
      col_vael_after: You have seen her.
      col_vael_after: Twelve years I have kept her name on my arm so that I should not lose it. And she was a stair away, measuring herself against a doorpost.
      col_vael_after: Does she... No. Do not tell me. I have had everything I know of her second-hand for twelve years. I should like to be told the rest by her.
      col_vael_after: She said I would be very busy. Did she say that? She always said that. I am not busy now.
    "Yes. And you stay. That's the sentence."
      col_vael_after: It is a just one. I should know. I catalogued the statutes.
      col_vael_after: There is a way down, now. I can see it from here. If she is anywhere, she is there. I never looked. I think I was afraid of a visiting hour.
  * He gets up. It takes him two tries. He does not ask for a lamp, and you give him yours anyway, because it is your trade.
  * He goes down the mountain ahead of the army, through all the white places, which are already, at their edges, beginning to remember what colour they were.
  quest mq10 100
  time 600
  warp col_ep_well A

[script col_ep1_enter]
script:
  if !col_ep1_seen
    set col_ep1_seen
    fx light
    * Highcalder. Spring again: a year, near enough.
    * The oldest well in the city, in the little square behind the Low Wards. Hesper Lune threw you the key to it once. Nobody needs a key now. There is a lamp over it, and a lamp-keeper, and at dusk a queue.
    * They come with lanterns and with parcels. Bread. Letters. A child's drawing. They go down by the stair the Dvarrin cut, and at dawn they come back up with their eyes red and their backs straight. They are not allowed to stay. Nobody down there is allowed to come. It is a visiting hour, and it is the most precious hour in Caldermark.
    * The world kept its dead. It kept its griefs. It is exactly as it was written, except that it knows where its lost ones are, and it goes to see them.
    * You have a parcel under your arm. Lamp-oil, and a seed-cake from Marta's. You are expected.

[npc col_e1_rosalind]
name = Queen Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  col_e1_rosalind: I lit my candle. Finally. It's a great fat thing, they tell me it'll go sixty years. I intend to use every inch.
  col_e1_rosalind: First act of the reign: this well, and every thin place in the kingdom, to be kept lit and kept open, in perpetuity, at the Crown's charge. They wanted me to call it a memorial. I said no. Memorials are for people who've gone. These are for people who are in.
  col_e1_rosalind: I go down on Thursdays. Father's not there; he died, properly, in a bed, and the monks read him. It's Hesper I go to see. We don't talk about it. She teaches me statute. She's very good. She cries the whole time and so do I, and we get through a surprising amount of law.

[npc col_e1_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
script:
  col_e1_corwin: They offered me the command back. Knight-Commander of Caldermark, the whole hat. I said I'd take this instead. Warden of the Well.
  col_e1_corwin: I count them down at dusk and I count them up at dawn. If the numbers don't match, I go and fetch whoever couldn't make themselves leave. Gently. I know how it is. Greywatch is down there. All of second company. I go on Tuesdays and we don't say much.
  if isolde_spared
    col_e1_corwin: Isolde takes the night watch. She's good with the ones who come up not knowing their own names for an hour. She tells them. She's had practice needing to be told.
  else
    col_e1_corwin: I look for her in the queue. Every dusk. A tall woman who doesn't know where to put her hands. She's not come yet. She'd have to give a name at the gate. I've left word that any name will do.
  col_e1_corwin: Go on down, Wren. He's been asking the watch every evening whether you've eaten.

[npc col_e1_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  col_e1_isolde: They put my name back on the rolls. I asked them to leave the line through it. Visible. With the date it was struck and the date it was restored.
  col_e1_isolde: A record ought to show its corrections. Otherwise it's only another clean page.
  col_e1_isolde: Kerr. You kept it for me. I've come to take it off your hands. Thank you for the loan.

[npc col_e1_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  col_e1_saffi: Three things. One: I have my own key to the Great Library and my aunt and I have had four arguments about cataloguing, all of which I won on points. Two: I am writing a book.
  col_e1_saffi: It's about the Fading. All of it. What he did and why and what it cost, with the names. Every chapter has a margin twice as wide as the text, so that the next person can write in what I got wrong.
  col_e1_saffi: Three. I came north for the anniversary because there's a first-year at the Athenaeum on punishment duty at the porter's lodge who reads letters upside down through the envelope. I've told her she's quite good. She was furious. She'll be fine.

[npc col_e1_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  col_e1_elowen: It stopped. The night you broke it. The bare place at my wrist has not climbed since.
  col_e1_elowen: It has not grown back, either. There are forty years of my life that are not written anywhere but in you. I have decided to regard that part of my arm as a margin. One needs somewhere to put the notes.
  if jars_kept
    col_e1_elowen: My mother is in the Glade still, smiling. I visit. I tell her my name each time, and each time she is pleased to meet me. I have stopped thinking of it as a wound. It is a very long introduction.
  col_e1_elowen: I go down, sometimes. There are Sylvar beneath who were forgotten before I was born. I read them my arm. They read me theirs. It takes a season. We are in no hurry. You taught me how to hurry; I have chosen to keep it for special occasions.

[npc col_e1_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  col_e1_brakka: See the well-head? That's mine. Brannoch granite, four ton, hauled it myself with eleven cousins and a writ.
  col_e1_brakka: Every name on the monks' list, cut a thumb deep. Round and round, like a screw-thread, all the way down the shaft. You read them as you go down the stair. Takes exactly as long as the stair does. I measured. I'm a PROFESSIONAL.
  col_e1_brakka: And there's room left at the bottom. I'm not daft. Stone stays, but I've learned a thing: you leave space. For the ones you've not found yet.
  if moot_swayed
    col_e1_brakka: Uncle Dorrin's opened the gates for good. Says it was his idea. I've a carved minute of the Moot says otherwise and I'm having it framed.
  else
    col_e1_brakka: Uncle's unbricked the mountain. Took him a month. He kept the slab, mind. "We are still here." It's over the gate now, facing OUT.

[npc col_e1_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  col_e1_nib: Nib is in the queue! Nib has a parcel! It is flies. Good ones. Do not ask where Nib got them; they were unattended.
  col_e1_nib: There is a place down there with forty lily-houses and a bell. Nib walked in at dusk, the first week, and nobody knew Nib, and Nib sang verse one. And a door opened. A wrong-green door.
  col_e1_nib: Nib is expected on Wednesdays. By a large frog. Who sings. Who says Nib has got verse thirty-one all wrong, it was the OTHER shutter that stuck.
  col_e1_nib: Nib has to come back up at dawn. Every time. That is the rule and Nib hates the rule. But Nib used to carry forty houses, and now Nib only carries flies. That is a much better weight for a small thief.

[npc col_e1_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  col_e1_mari: I was waiting for you. I thought we might go down together. I am going home.
  col_e1_mari: The Recto was not written for me, and it has been very polite about it, but I can see my hand through my other hand now. Underneath, I am quite solid. It is the back of the page, but it is where I am from.
  col_e1_mari: Do not be sad. I had a year of dogs and bread and not knowing. I am told I may come up to visit, for an hour, on days when there is weather. I have asked the Warden to send word whenever it looks like rain.
  col_e1_mari: I have still not seen it. I have decided that is a good thing to have left to look forward to. We never had that, in Asterane. We had already had everything.

[npc col_e1_widow]
name = The Woman from Mosswater
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  col_e1_widow: You were at the monastery. You told me there were lamps.
  col_e1_widow: There are. He's got a room over a cobbler's. He doesn't know me yet, not every time. But he knows he's glad when I come, and he's started keeping the good chair free.
  col_e1_widow: It isn't what we had. It's a great deal more than nothing. I'd have walked four months for less. I did.

[script col_ep1_end]
script:
  * The stair goes round the inside of the well, and the names go round with it, a thumb deep. You read them as you go down. Tobias Reed. The Moot Oak. A shelf of Hallets. You know more of them than anyone alive.
  * Near the bottom the stone changes colour, and the air, and which way up you are. You come out of a well that flows upward into a street under a dark sky, and every lamp in the street is trimmed.
  if vrs_met_lis
    * At the far end of the street a tall grey man is holding a ladder steady with both hands and far more care than a ladder needs. At the top of it a girl of nine is trimming a wick and explaining to him what he is doing wrong. He has ink on his cuffs still. He is not looking for anybody.
    * There is a doorpost beside them with a great many notches cut at one height, and one new notch, a finger above the rest.
  else
    * A tall grey man is going from door to door at the far end with a borrowed lantern, knocking, asking, being told no, thanking them, knocking at the next. It is a big country. He has only been looking a year. He knocks.
  * And nearer, on a ladder, with a taper in his teeth and oil on his cuffs, doing the bracket outside a house that has a second cup on its windowsill:
  "Osric": {wren}! You look terrible. Sit down. Have you eaten? ... No, I can see you've brought cake, that's not what I asked.
  choice
    "Os. In the lane. You said 'Run, and don't'. Don't WHAT?"
      "Osric": Don't what? Oh, that. Good grief. Have you been carrying that about?
    "I've had a year to wonder how that sentence ended."
      "Osric": Which sentence? I say a great many. Most of them don't deserve finishing.
  "Osric": "Run, {wren}, and don't forget your scarf." That's all it was. It was April. You never wore one. What did you think it was?
  * You tell him what you thought it was. It takes a while. He comes down the ladder to hear it.
  "Osric": Well. I'm sorry it wasn't grander. I'm a lamplighter. We're not a profession that runs to last words. We say "mind the oil" and "back by dark".
  "Osric": Come in. I can't come up, and you can't stay, and the kettle doesn't know either of those things. Tell me everything. Start with the knight. I liked the sound of the knight.
  * Above you both, on the other side of the page, it is dusk in Highcalder, and somebody is lighting the lamps.
  * The world keeps its griefs and its dead. It has been left as it was written, with all its errors standing, and a light at every door between.
  * Stet.
  ending 1

# ============================================================ 2. REWRITE

[script col_end_rewrite]
script:
  * You put the Crown on.
  * It fits. Of course it fits. It is the first thing in your life that was ever made to your measure.
  * And you can SEE it: the whole page, every line, and how easily each might have gone otherwise. A well, clear. A lane, with a man walking home down it, whistling. A white field with a child in it and a father who is, this time, fast enough.
  if party mari
    mari: {wren}. That is the same knife. It only cuts in the other
  if party corwin
    corwin: Wren, d
  if party saffi
    saffi: Wait. Three things. One
  if party elowen
    elowen: I asked you to remember that I
  if party brakka
    brakka: You put that DOWN, you daft
  if party nib
    nib: But the song. Who will
  if party isolde
    isolde: Kerr. You said you'd keep
  * They do not finish. You have already begun to write, and where the pen goes there was never a reason for any of them to be standing on a mountain.
  fx page
  * You write it kind. You write it carefully. You take out the Greywatch road and the jars and the fire in the stacks. You take out a wager over forty houses. You take out a tower in Asterane and the knife above it. You take out the winter of the first blank.
  * It takes no time at all. Each line, as you finish it, has always been so.
  col_vael_after: What are you... no. No, not for me. I told you not to write it for
  * And then he is not kneeling on the Last Page, because he never climbed it. He is in an archive in Highcalder, late for supper, with a child's drawing pinned over his desk.
  * The last thing on the mountain, besides yourself, is a tall robed shape with a blank circle for a face. It is looking at what you have written. It reads to the end.
  col_editor: It is very good. I can find nothing wrong with it.
  col_editor: That was always how I knew.
  * It is not there. There was never anything bound beneath the page; there was never anything to bind it for.
  * You come to the last line. Yours. Somewhere to put the lamplighter. You hold the pen over it for a long time.
  * There is nowhere. You look. In a world where nobody was lost, nobody tried to write one back. No splinter is stolen. No child is left in the warm. You are the one thing this world has no reason to contain.
  * And you cannot be written in. You have no name to write. You knew that. You have known it since a cellar in the snow.
  * You lift the pen.
  fx blank
  quest mq10 100
  warp col_ep_hollowmere A

[script col_ep2_enter]
script:
  if !col_ep2_seen
    set col_ep2_seen
    if party corwin
      leave corwin
    if party saffi
      leave saffi
    if party elowen
      leave elowen
    if party brakka
      leave brakka
    if party nib
      leave nib
    if party mari
      leave mari
    if party isolde
      leave isolde
    fx light
    * Hollowmere, in the Tamsin Vale. Spring.
    * The mill is turning. The Moot Oak is in leaf. There are three lamps on the green and a fourth by the store, and the well in the middle is clear to the bottom; you can see the pebbles.
    * It is exactly as you remember it. It is better. Somebody has mended the lamp-house gutter that Osric never got round to.
    * You are standing outside your own door. There is a sign on it you have not seen before.

[npc col_e2_osric]
name = The Lamplighter
sprite = char.osric
face = face.osric
script:
  "Osric": Afternoon. Passing through? Mill road's the pretty way, if you've time.
  "Osric": Apprentice? Me? No, never took one. Never seemed to need it. It's four lamps and a well-light, and to be honest with you they more or less see to themselves these days. I only go round at dusk for the walk.
  choice
    "Do you know me?"
      "Osric": Should I? You've a look of... no. No, it's gone. Sorry. I've a good memory for faces. Everyone does, here. Nobody ever forgets anything. I couldn't tell you the last time I lost so much as a glove.
    "Your oil cupboard. Is there anything in it?"
      "Osric": Oil. What an odd question. Though, since you ask... it's always seemed a bit big, that cupboard. For oil. I've thought once or twice of keeping something else in it. Never could think what.
    "Did you ever teach at the Athenaeum?"
      "Osric": Still do! Tuesdays. I come home at the weekend for the quiet. Vaughn Vael has the chair next to mine; lovely man, bores for Caldermark about his daughter. I never had a reason to leave. Why would anyone?
  "Osric": I laid two cups this morning. Isn't that strange? Habit of some kind. I live alone. I drank the one and I stood there with the other, and then I poured it on the step.
  "Osric": Well. Safe road, friend. Mind the... no, I don't know why I was going to say that. There's nothing to mind.

[npc col_e2_tobin]
name = Tobin Reed
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  "Tobin Reed": Sixty-one years I've drawn this well. Sweet as ever. Have a cup; it's free to strangers.
  "Tobin Reed": White? The water? Never. What a thing to ask an old man. It's never been anything but clear. Nothing here's ever been anything but what it is.
  * He does not know you. He drew you water every morning of your life, and told you each time not to gulp it. He hands you the cup with great courtesy.

[npc col_e2_marta]
name = Marta
sprite = char.merchant
face = face.folk.merchant.5
script:
  "Marta": Oil? I've a shelf of it and it never moves. Nobody's bought a wick off me in... do you know, I don't think anyone ever has. The lamps just come on. They always have. I couldn't tell you why I stock the stuff.
  "Marta": I bake a seed-cake on Fridays for somebody. I've no idea who. It goes stale on the counter and I give it to the miller's pig. Every Friday. You'd think I'd learn.

[npc col_e2_corwin]
name = The Knight-Commander
sprite = char.corwin
face = face.corwin
script:
  "Ser Corwin Hale": Good day. Knight-Commander Hale, on progress through the Vale. Nothing to report. There is never anything to report; I've had the same dispatch copied out for thirty years.
  "Ser Corwin Hale": Never lost a man. Never had to. Never had to decide anything, if I'm honest. One reads about the old commanders, having to choose. Can't imagine it. Sounds dreadful. I expect it made something of them.
  * He is sober. His armour is perfect. There is nothing behind his eyes that was not issued to him. He does not call you lamplighter. He has no reason to call you anything.

[npc col_e2_isolde]
name = The Knight-Captain
sprite = char.isolde
face = face.isolde
script:
  "Dame Isolde Kerr": Knight-Captain Kerr. The Commander's shield-sister. We ride the same circuit every spring.
  "Dame Isolde Kerr": My mother's well, thank you for asking. Everyone's mother is well.
  * Her crest has no line through it. It never had. She has never done anything that would need forgiving, and so nobody has ever forgiven her, and she does not know what she is missing.

[npc col_e2_child]
name = A Village Child
sprite = char.child_f
face = face.folk.child_f.3
script:
  "A child": We're playing Kings. Everybody wins. You can play if you want. You just stand there and then you've won.
  "A child": It's a bit boring. Don't tell. I made up a game last week where somebody had to lose and Mam said that wasn't a nice game and where did I get such an idea. I don't know where. It just came.

[npc col_e2_dog]
name = A Dog
sprite = char.dog
face = face.folk.dog.1
script:
  * A brown dog on the lamp-house step. It lifts its head when you come near. It looks at you. It is the only thing in Hollowmere that has.
  * It gets up. It comes over. It sniffs your coat, on the left side, where something folded and warm is still against your ribs.
  * It sits down at your feet and will not be moved. It does not know who you are. It knows that you are, which is more than the gods managed, and it has decided that is sufficient.

[npc col_e2_singer]
name = A Murkin Pedlar
sprite = char.murkin_a
face = face.folk.murkin_a.0
script:
  "A Murkin pedlar": Lily-cakes! Honest weight! This one is a licensed trader of the Lower Lilies and has never stolen so much as a glance.
  "A Murkin pedlar": A song? About the village? There is no song about the village. Why would there be? It is just houses. Forty of them. Nobody sings about a thing that is simply there.
  "A Murkin pedlar": ... This one sometimes wakes up humming. A very silly tune. Forty verses, all nearly the same. This one does not know any words to it. It is quite annoying.

[npc col_e2_vael]
name = The Royal Archivist
sprite = char.vael
face = face.vael
script:
  "Vaughn Vael": Good afternoon. We're on holiday; forgive the ink, I can never quite get it off. Royal Archive. Dull work. Nothing is ever lost, so there is nothing to find; I mostly dust.
  "Vaughn Vael": That's my daughter on the bridge. Liesel. She's nine. She's been nine for... well. It feels as if she's been nine for a long time. It's a lovely age. I'd keep her at it for ever, if one could.
  * He smiles at you: a pleasant, rested, unremarkable man. He has never sat three nights in a cold room with a splinter of the First Pen. He has never left anything on a doorstep.
  "Vaughn Vael": Do I know you? No. Silly of me. For a moment I thought... no. I was going to say you'd my wife's chin. I must want my tea.

[npc col_e2_liesel]
name = Liesel Vael
sprite = char.child_f
face = face.folk.child_f.2
script:
  "Liesel": Hello! I'm Liesel and I'm nine and this is my bridge. You can cross for a penny. I'm not allowed to charge really.
  "Liesel": It's my name-day soon. I asked for a brother or a sister. I don't mind which. Only someone to be older than. Papa says such things can't be had by asking.
  "Liesel": I think he's wrong. I think if you asked hard enough, somebody would come.

[script col_ep2_end]
script:
  * The mill bridge. A girl of nine is sitting on the rail with her feet over the water, which she has certainly been told not to do.
  * She looks up. She has ink on her chin. She sees a stranger on the road with a brown dog at heel: nobody she knows, nobody anyone knows.
  * She waves. Not politely. With her whole arm, the way you wave at someone you have been expecting.
  "Liesel": Papa! Papa, who's THAT?
  "Vaughn Vael": Nobody, sweetheart. A traveller. Don't lean.
  "Liesel": They look like somebody.
  * She goes on waving until her father lifts her down. You lift your hand. It is all there is to do.
  * It is dusk. Along the green, one after another, the lamps of Hollowmere come on by themselves. Nobody trims them. Nobody ever needed to. In the window of the lamp-house a man you love sets out one cup, pauses, and sets out a second.
  * It is the kindest world there has ever been. Nobody in it has died. Nobody in it has been erased. Nobody in it is brave, because nothing has ever asked them to be; nobody is forgiven; nobody sings.
  * And there is one thing walking in it that nobody wrote. It has no name here and no door. It has a dog, and a page inside its coat, still warm, and the whole of a road.
  * You cross the bridge. You do not pay the penny. Behind you a child is saying, to nobody in particular, that she is going to ask harder.
  * Rewrite.
  ending 2

# ========================================================= 3. PALIMPSEST

[script col_end_palimpsest]
script:
  * You put the Crown on. It fits. You do not look at the whole page. You have seen what happens to people who look at the whole page.
  * You look at one place on it: the place where the Third Writing lies over the Second, and the ink of one has drowned the other. You can see both. You have always been able to. You have been rubbing walls since Hollowmere and watching what was underneath come up grey.
  if party mari
    mari: {wren}? You are not writing "endure". You are not writing anything I know. What is that line?
  * A palimpsest is a page that has been scraped and written over. Everyone in this story has treated that as a tragedy or as an opportunity. Scrape it again; or mourn what was scraped.
  * Nobody has ever simply held it up to the light.
  * You write one line. Not a world. Not a correction. An instruction to a reader.
  "The line": Let both sides be read.
  fx page
  * And before the ink is dry, before the Crown can so much as suggest a second line, you take it off, and you break it across your knee like kindling.
  fx flash
  * For a moment nothing happens. Then the Last Page goes translucent under your feet, the way paper does against a window.
  * You can see through it. Dark sky, pale ground, a street of trimmed lamps. And the people in the street are looking UP, at a lamplighter standing on the other side of their sky.
  * The page does not tear. It does not turn. It becomes a page with two texts, each showing through the other, and neither of them scraped.
  col_vael_after: What have you done? That's not a rewrite. You haven't changed a word.
  choice
    "No. I've only stopped anyone hiding half of it."
      col_vael_after: Then she... is she...
    "I'm a lamplighter. I held it up to the lamp."
      col_vael_after: Then everything that was struck...
    "Look down."
      col_vael_after: ...
  * He looks down. Through the page. There is a child standing directly beneath him on the other side, nine years old, with ink on her chin and her arms folded, looking up with the expression of someone who has been kept waiting twelve years outside a shop.
  * She is ghost-text. Pale, and you can see the street through her. She will always be nine. She says something. The page is thin enough, now, to hear.
  "Liesel": You retied my ribbon. I'd done it FINE.
  * Vaughn Vael makes a sound that is not a word in any Writing. He puts his hand flat on the Last Page. A small pale hand comes up on the other side and is set against it, palm to palm, with the vellum between, and then with nothing between.
  col_editor: There is nothing to correct.
  * Oblivar is standing where he stood. The knife is still upright in the page where it fell. He has not reached for it. He is reading: you can tell by the stillness.
  col_editor: I have gone over it twice. Both texts. Every line of each is exactly as flawed as it was, and I cannot find the place to put a mark. They explain one another. The griefs in this one are answered in that one. Not mended. Answered.
  col_editor: I was bound beneath a page with everything they struck. There is no beneath, now. I am... I do not appear to be bound.
  col_editor: I have nothing to correct. I do not know what I am for.
  choice
    "Read. Not to fix it. Just read."
      col_editor: For... no purpose? Simply to find out what happens?
      col_editor: I have never done that. In three Writings I have never once read a line without a pen in my hand. I wonder if I shall like it.
    "You were the one who wouldn't lift the knife. Be him again."
      col_editor: He was a long time ago. He had opinions about prose rhythm. ... I should like to meet him. Perhaps if I sit somewhere quiet he will come back.
    "Sit down. You're tired. You've said so three times."
      col_editor: I have. I am. It did not occur to me that sitting down was among the available responses.
  * He caps the pen. It is the first time in the history of the world. He puts it in his sleeve, like a clerk at the end of the day, and walks down off the Last Page by the stair, on foot, looking at things.
  if party mari
    mari: I am not fading.
    * She is holding her hand up against the white. You cannot see the white through it. You can see, very faintly, a tower through it; but the tower is behind her, and it is real, and it is hers.
    mari: {wren}. I am not fading. I am on the page. I am on the same page as bread.
  * Down the mountain, a sound comes up: not the rota of names. That has stopped. This is the other thing, the thing that happens when four hundred scribes and three hundred hammers and two hundred bows and eleven ships' companies and forty monks all see, at once, somebody they had lost walk up to them through the snow, pale as a rubbing, and say their name.
  quest mq10 100
  time 600
  warp col_ep_dusk A

[script col_ep3_enter]
script:
  if !col_ep3_seen
    set col_ep3_seen
    fx light
    * Highcalder. A year on. Dusk.
    * At this hour the light comes level up the hill, and you can see both cities: the slate roofs and chimney-smoke of the one, and over them, faint as a watermark, the towers of Asterane, going up and up into a sky that has, lately, two sets of stars.
    * The erased came home. Not as they were. They are ghost-text: pale, a little see-through, apt to be a few words out of date. They cannot lift anything heavy. They can be seen, and heard, and known, and they are in every street.
    * It is not a kind world. People still die in it; the monks still read them. It is not a clean one. It is a page with two texts, and at dusk you can read them both.
    * You have a taper in your hand. There are twice as many lamps as there used to be. Half of them light only for the other half of the town. You do them all.

[npc col_e3_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  "Osric": There you are. You've missed the two by the fountain; I did them. Don't look at me like that, I can still do a ghost-lamp. It's the real ones my hand goes through. We're a partnership now. You're the half with thumbs.
  "Osric": {wren}! You look terrible. Have you eaten? I can't cook any more, the pan won't have me, but I can stand behind you and criticise. It's all I ever did.
  choice
    "Os. The lane. 'Run, and don't.' Don't what?"
      "Osric": Don't forget your scarf. It was April! You never wore one. Have you been carrying that about for two years? Oh, child. I'd have made something up, if I'd known it would matter.
    "You knew what I was. All along."
      "Osric": I knew you were a baby in a cupboard. Everything after that was guesswork, and you. Mostly you.
  "Osric": Vaughn came by. Stood on the step a good ten minutes before he'd knock. I said: you're nineteen years late, the lamp's been lit the whole time. He laughed. First time since we were students. Then he cried on my good chair. I can't even be cross; I can't sit in it any more.
  "Osric": Go on up the hill. They're all out tonight. And somebody at the top's been watching the sky since noon with a face like a child at a shop window.

[npc col_e3_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
script:
  col_e3_corwin: Second company's back. All of them. Pale as milk and still arguing about whose turn it was on the picket. I took the roll this morning. First time in ten years I've read that list aloud and had it answer.
  col_e3_corwin: The village is back as well. The one on the Greywatch road. They know what I did. They can't forget it and I can't either, and last week their headman, who is dead, and see-through, and eighty, walked up to me in the market and said: "You came last out. I watched you." Then he bought me a drink. I couldn't take it. I told him why. He drank it for me.
  col_e3_corwin: I'm Knight-Commander again. Of both garrisons. The living one and the other. Don't thank me. Thank the armour. ... You know, I don't think I've said that and meant it in a year. Something's wrong with me. I think I'm content, Wren.

[npc col_e3_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  col_e3_isolde: Nine hundred. I struck them. They're in the streets. I see them every day.
  col_e3_isolde: I go to each one. I say my name. I say what I did. Some of them spit. It goes through me; they're not solid enough. They do it anyway. I stand for it.
  col_e3_isolde: Forty-one so far have said: all right. Not forgiven. All right. I'm keeping count. It's the one list I've ever wanted to be on.
  col_e3_isolde: My mother's dead. Properly; the monks read her. But she was read with a daughter in it. They went back and corrected the copy. Corwin took me to hear it. Kerr. Isolde. It's on the rolls. No line.

[npc col_e3_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  col_e3_saffi: Three things. One: the Blank Stacks aren't blank. Hold a page to a lamp and the old text comes up grey under the new. Every book in the Great Library is now two books. My aunt has had to double the catalogue. She is in heaven. She has not slept.
  col_e3_saffi: Two: I have a chair at the Athenaeum. Comparative Palimpsestry. I invented the field on a mountain and I'm the only one in it, which makes me, technically, the best in the world. I've decided not to mind that it's a small world.
  col_e3_saffi: Three. She's over there. Hesper. She won't come nearer. I've told her: you were terrible, and you were kind, and you got me out of the city in the same hour. I can't file you. I've made a new drawer. It's called "both". There's a great deal going in it lately.

[npc col_e3_hesper]
name = Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  "Hesper Lune": {wren}. Don't come too close. I'm not sure I've earned being looked at.
  "Hesper Lune": I gave him the Plumes. I buried a husband and a son, and he showed me a page where I hadn't, and I opened my hands. And then you went and made a page where I did bury them, and they are also standing at my gate every evening, pale as paper, asking whether I've eaten.
  "Hesper Lune": I was so sorry. I was not sorry enough. I find I have a great deal of time, now, in which to become so. The Queen has me teaching her statute. She says a traitor who knows the law is more use than a loyal fool. She is going to be formidable.
  "Hesper Lune": Osric says I'm to stop apologising to you and come to supper. He says it as if it were simple. It always was, for him. That was what Vaughn and I could never forgive.

[npc col_e3_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  * Elowen's sleeve is rolled. She holds out her arm to you without being asked. She has been showing it to people. It is not done, among the Sylvar. She is doing it.
  col_e3_elowen: Look. The bare place is not bare. The script has come back. But not in my hand. It is pale; it is ghost-ink. It is what you said to me at the fire, when you read the part that was not there.
  col_e3_elowen: I have two texts on one arm. The life I wrote, and the life someone remembered for me. The Reeve says no Sylvar has ever had such a thing. She says it every time I see her. She remembers that she has said it. She says it anyway, because she likes to.
  if jars_kept
    col_e3_elowen: My mother woke. Not from your jars; from the page. What she gave away came back to her pale, as everything does. She has her grief again, in ghost-ink. She says it is lighter in that hand. She knows my name.
  col_e3_elowen: I am not afraid of never having been. I have been twice. Your people burn so quickly. I have decided to burn at your pace for a century or so, and see what it is like.

[npc col_e3_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  col_e3_brakka: Mind the scaffold! I'm re-cutting the city gate. Two columns. Left side, the Third Writing: stone. Right side, the Second: I've had to work out how to carve so it only shows at dusk. Took me a month and a lawsuit against a sunbeam.
  col_e3_brakka: The Wall of Law's got its statutes back. Pale ones. Shining through where the blanks were. And every Dvarrin whose tag went empty has got the oath back on it, grey as breath. Uncle Dorrin cried in the Moot. On the RECORD. I had the clerk carve it twice.
  col_e3_brakka: Ink runs, stone stays. And it turns out there's a third thing, and I've no slogan for it yet. Something about how what's under the ink stays too. I'm working on it. It'll be LOUD.
  col_e3_brakka: Your name's still on the hammer. I'm told there's one in the Margin now as well, sort of. A pale one. Somebody wrote it in from this side. Wasn't me. I'd have used capitals.

[npc col_e3_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  col_e3_nib: {wren}! Nib has come up from the fen for the anniversary and Nib has stolen NOTHING. Check Nib's pockets. Not that one.
  col_e3_nib: There are forty lily-houses on the Lower Lilies. And a bell. You can see through them a bit, at noon. At dusk you cannot tell. There are lights in the windows. There is a wrong-green door.
  col_e3_nib: A large frog lives there. She sings. She is see-through and she cannot hold a spoon and she says Nib is too thin and Nib's rhymes are a disgrace to the pond.
  col_e3_nib: The song is out of date now. It says the houses are gone. So Nib is writing verse forty-one. It is the first new verse in the history of the song. It rhymes "home" with "home". Nib could not find a better word. Nib does not think there is one.

[npc col_e3_tom]
name = A Man with a Name
sprite = char.tom
face = face.tom
script:
  "A man with a name": Evening! Evening. Have we met? We have. You're the one. I'd know you anywhere, which is a thing I can say now. I know people anywhere. I've a list.
  "A man with a name": I shan't tell you my name. You know it; you gave it me. But I tell everyone else. Twice. I stop them in the road. They used to cross over when they saw me coming, and they still do, but now it's because I talk.
  "A man with a name": Do you know what the best part is? Not having it. Being ASKED it. A fellow at the inn said "and what do they call you?" and I had to sit down. Nobody'd wanted to know for the length of three kings.

[npc col_e3_oblivar]
name = A Reader on a Bench
sprite = char.oblivar
face = face.oblivar
script:
  * A very tall person in a plain robe, sitting on a public bench with a ballad-sheet, the kind that sells for a farthing. There is a pen in the sleeve. It is capped. The face is still a blank circle, but it has learned, somehow, to look absorbed.
  "The reader": Hush. I am at the part where the miller's third daughter comes back. There were only two for a while. The verse was restored last spring. I want to see if it scans.
  "The reader": It does not scan. There is a foot too many in the second line. Someone who loved her wrote it and could not bear to cut a word.
  "The reader": I am leaving it. I have read it four times. I find I look forward to the extra foot. It is like a step on a stair that you know is uneven.
  "The reader": I read for pleasure now, little blank. It is very difficult. I keep reaching for the margin. But I have got as far as a whole ballad without a single note, and at the end of it I did not know what would happen next. I had forgotten there was such a feeling. I think it is the one they made the world for.

[npc col_e3_rosalind]
name = Queen Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  col_e3_rosalind: I lit my candle. And father's is burning again beside it, pale, about a thumb high. He comes to Council. He can't sign anything, the pen goes through. He sits behind me and says "hm" at the right moments. It's the best counsel I've ever had.
  col_e3_rosalind: I'm queen of two cities in one place. Parliament has benches for the erased. They can't vote, yet; I'm working on it. The Princess-Scribe of Asterane sits opposite me as a sister sovereign and corrects my Latin.
  col_e3_rosalind: Everyone asks what to call it. What you did. The scholars say "the Palimpsest". The Dvarrin say "the Second Reading". The Murkin say "the time the joke had another line". I just say: the year the lamplighter held it up to the light.

[npc col_e3_vael]
name = Vaughn Vael
sprite = char.vael
face = face.vael
script:
  col_e3_vael: I am cataloguing the Archive of the Erased. Every name I struck. It is the Queen's sentence and it is just. It will take the rest of my life. I asked for longer; she said that was not hers to give.
  col_e3_vael: I do it here, on the steps, so that anyone may come and tell me I have it wrong. They do. Daily. I write down what they say. The catalogue has very wide margins.
  col_e3_vael: She is nine. She will always be nine. I shall be an old man and she will be nine, and correcting my spelling. I have decided I can bear that. It is so much more than I was owed.
  col_e3_vael: And you. I never did write you a name. I have thought of forty. None of them is right; you had already become someone they did not fit. So I have stopped. I only want to say: it took. The one good line I ever wrote. It took, and it walked up a mountain and told me no.

[npc col_e3_liesel]
name = Liesel Vael
sprite = char.child_f
face = face.folk.child_f.2
script:
  "Liesel": You're them! You're my name-day present! You're LATE. You're twelve years late and you're older than me, which is NOT what I asked for.
  "Liesel": Papa says I have to be polite because you saved the world. I said I asked for someone to be older THAN. He said these things can't be had exactly as ordered. I said he should have read the order.
  * She is pale as a rubbing and you can see the archive steps through her. She has ink on her chin. She looks you up and down with enormous satisfaction, as at a parcel that was delayed in the post but has, on inspection, arrived whole.
  "Liesel": I've decided it's all right. You can be the older one. But I'm in charge. Papa's spelt "palimpsest" wrong again. Come and look.

[npc col_e3_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if !mari_joined
    * A girl in archaic court dress is standing at the top of the hill with her face turned up. She is ghost-text, and perfectly solid, and paying no attention to anyone.
  * The top of the hill. Mari is standing on the old terrace with her head tipped back. Over her, the towers of her own city go up faint into the dusk. She is not looking at the towers. She is looking at a cloud.
  col_e3_mari: {wren}. Hush. Do not say anything clever. Something is about to happen, and I have waited two thousand and one years for it.
  col_e3_mari: The Warden said there would be weather. Elowen said the air was right. The Dvarrin said her knee hurt, which I am told is conclusive.
  * You stand beside her. Below, the lamps are lit, both kinds. Someone is singing a very silly song with forty-one verses. Someone is reading a ballad on a bench. A child is correcting her father.
  * Something lands on Mari's upturned face. She flinches. Then something else. Then the whole terrace is spotted dark, and the smell comes up off the stone, the smell that has no name in any language and that everyone knows.
  col_e3_mari: Oh.
  col_e3_mari: It is not like snow that has made up its mind. It is not like anything. We wrote eleven treatises and none of them said it had a SMELL.
  * It is landing on her. It does not go through. It runs down her face and off her chin, and she holds out both her hands, palms up, and watches them fill.
  col_e3_mari: It is on both of us. The same rain. On the same page. I am being rained on in a city where people die, and are sorry, and get up in the morning. I should like it noted that I am extremely happy and I have no idea what happens next.
  choice
    "Neither have I. That's the good part."
      col_e3_mari: Yes. I know. You taught me. Stand here and do not know it with me for a while.
    "You'll catch cold. It's a thing we have."
      col_e3_mari: A cold! We wrote about those. I should be honoured. Do they also have a smell?
    "(Say nothing. Hold out your hands too.)"
      * You hold out your hands. They fill, like hers.
  * The rain comes down on Highcalder and on Asterane. On the living and the pale. On a queen and a knight and a girl who is nine. On a lamplighter, who nobody wrote, who has a name now, faint, in the Margin, in a hand that might be anyone's: a foster-father's, a friend's, a child's, your own.
  * It falls on the lamps, and they do not go out.
  * Let both sides be read.
  ending 3
