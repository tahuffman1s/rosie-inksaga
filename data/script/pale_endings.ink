# The three endings, and what came after each.

# =============================================================== 1. STET

[script col_end_stet]
script:
  * You hold the Crown in both hands. The people of Asterane made it, and it can change anything.
  * You think of the well that went white. You think of the lane, and Osric's lamp falling to the ground. You think of Nib's village.
  * You break the Crown across your knee, like a stick for the fire.
  fx flash
  scene put icon.crown.broken 9,3 0.9
  scene put icon.plume.dawn 6,3 0.6
  scene put icon.plume.stone 5,4 0.6
  scene put icon.plume.leaf 10,4 0.6
  scene put icon.plume.tides 11,3 0.6
  scene put icon.plume.dusk 10,5 0.6
  * The two halves are only metal. The five Plumes have come loose from the pen. They are only feathers.
  col_editor: Stet.
  col_editor: That is my own mark. It means "let it stand". I used to write it beside a line that was not perfect, but was true. I had forgotten it.
  col_editor: You are leaving the griefs in.
  choice
    "They're ours. You don't get to take them away."
      col_editor: No. I see that. I was only the editor. It was never my book.
    "I'm a lamplighter. I don't stop it getting dark."
      col_editor: ... No. They never did, the ones who kept the lamps. They only went round again the next night.
    "The world isn't ready. It never will be. Let it live anyway."
      col_editor: The other five said that to me once, and I would not sign. Perhaps I should have signed, and stayed to help.
  col_editor: Then I shall go back under the page. You have broken what locked me in, so I am free to leave. But the erased are still down there, and they want somebody to listen.
  col_editor: This time I will not bring the knife. I am out of practice, so please be patient with me. If the wells run clear, you will know I am doing well.
  scene sink col_editor
  scene put tile.thin 8,2 1
  * Where he stood there is a thin round place, as wide as a well. You can see through it. It does not close.
  * All over the world, the other thin places stay open too: old wells, standing stones, a cupboard in Hollowmere. The erased cannot come home. But now people can go and visit them.
  if party mari
    mari: So it stays as it is. Even us, underneath. ... You have done what I did, {wren}. You could have written that line, and you did not. Sit down for a moment. It makes one's knees go.
  col_vael_after: Then she stays gone.
  choice
    "She's with the others you erased, under the page. Did you never go and look?"
      col_vael_after: No.
      col_vael_after: I told myself there was no time. That is not true. I was afraid I would find her and not be able to bring her home. I did not think I could bear to visit her and leave again.
      col_vael_after: ... I think I shall have to learn.
    "She's in Lamptown. She trims the wicks. She's nine, and she'd like some weather." if vrs_met_lis
      * He does not move. He hardly breathes.
      col_vael_after: You have seen her.
      col_vael_after: I have kept her name on my arm for twelve years, so that I would not lose it. And she was just down there, all that time.
      col_vael_after: Does she... No. Don't tell me. I want to hear it from her.
      col_vael_after: She used to say I was always busy. I am not busy now.
    "Yes. And you stay here, and live with what you did."
      col_vael_after: That is fair.
      col_vael_after: There is a way down now. I can see it from here. If she is anywhere, she is there. I never looked. I was afraid to. I would like to look now.
  scene rise col_vael_after
  scene wait 3
  scene kneel col_vael_after
  scene wait 3
  scene rise col_vael_after
  * It takes him two tries to stand up. He does not ask for a lamp. You give him yours anyway.
  scene leave col_vael_after
  warp col_w_hlm 10,3
  scene come col_vael_after 8,3
  * He goes down the mountain ahead of you, through all the white places.
  scene walk col_vael_after 5,6
  scene colour
  * Behind him they are getting their colours back.
  scene leave col_vael_after
  quest mq10 100
  time until 19
  warp col_ep_well A

[script col_ep1_enter]
script:
  if !col_ep1_seen
    set col_ep1_seen
    scene come col_l_visit_a 7,7 col_l_visit_b 6,8
    * Highcalder, in spring. Almost a year has passed.
    * You are in a little square behind the Low Wards, by the oldest well in the city. Hesper Lune threw you the key to it once. Nobody needs a key now. There is a lamp over it, and every evening people wait here in a queue.
    * They bring lanterns and parcels, with bread, letters, a child's drawing. At dusk they go down the stair to see the people they lost. At dawn they must come back up, with their baskets empty. The erased cannot come up with them.
    * The dead are still dead, and the erased are still erased. But people know where the erased are now.
    * You have a parcel under your arm, with lamp-oil and one of Marta's seed-cakes. Someone is waiting for you.

[npc col_e1_rosalind]
name = Queen Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  col_e1_rosalind: I've lit my candle at last. It's a great fat thing. They tell me it will burn for sixty years, and I'm going to use them all.
  col_e1_rosalind: My first law was about this well. Every thin place in the kingdom is to be kept lit and open for ever, and I will pay for it. They wanted to call it a memorial. I said no. You can still talk to these people.
  col_e1_rosalind: I go down on Thursdays. Father's not there. He died in his bed, and the monks read his name. I go to see Hesper. She teaches me law. She cries the whole time, and so do I, but we get a lot done.

[npc col_e1_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
script:
  col_e1_corwin: They offered me my old command back. Knight-Commander of Caldermark. I said I'd rather do this. I'm Warden of the Well.
  col_e1_corwin: I count them down at dusk, and I count them up at dawn. If someone's missing, I go and fetch them. Gently. I know how hard it is to leave. My second company is down there, from Greywatch. I visit them on Tuesdays. We don't say much.
  if isolde_spared
    col_e1_corwin: Isolde takes the night watch. Some people come up and can't remember their own names for an hour. She sits with them and tells them. She's good at it.
  else
    col_e1_corwin: I look for Isolde in the queue every evening. She's not come yet. I've told the guards to let her in, whatever name she gives.
  col_e1_corwin: Go on down, {wren}. He's been asking every evening whether you've eaten.

[npc col_e1_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  col_e1_isolde: They put my name back on the rolls. I asked them to leave the line through it, so people can see it was erased, and when, and when it came back.
  col_e1_isolde: Kerr. Isolde Kerr. You remembered it for me when nobody else could. Thank you.

[npc col_e1_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  col_e1_saffi: Three things. One: I have my own key to the Great Library! My aunt and I have had four arguments about the catalogue, and I won them all. Two: I'm writing a book.
  col_e1_saffi: It's about the Fading. It says what Vael did, and why, and who was lost. I've left wide margins, so the next person can write in what I got wrong.
  col_e1_saffi: Three: there's a first-year at the Athenaeum who reads other people's letters through the envelope. I told her she's quite good. She was furious. She'll be fine.

[npc col_e1_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  col_e1_elowen: It has stopped. The bare place on my wrist has not grown since the night you broke the Crown.
  col_e1_elowen: But the lost writing has not come back. Forty years of my life are written nowhere now. Only you remember them. Some evenings I may ask you.
  if jars_kept
    col_e1_elowen: My mother is still in the Glade, smiling. I tell her my name every time I visit, and she is always pleased to meet me.
  col_e1_elowen: Sometimes I go down to the other side. There are Sylvar there who were forgotten before I was born. I read them my arm, and they read me theirs. It takes all season. We are in no hurry.

[npc col_e1_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  col_e1_brakka: See that well-head? I made that! Brannoch granite, four tons of it. I hauled it here myself. Well, me and eleven cousins.
  col_e1_brakka: I carved every name from the monks' list on the wall of the shaft, all the way down. You can read them from the stair. The last name's right by the last step. I measured. I'm a PROFESSIONAL.
  col_e1_brakka: And I left space at the bottom, for the ones you've not found yet.
  if moot_swayed
    col_e1_brakka: Uncle Dorrin's opened the gates for good. He says it was his idea. It was NOT. I have the minutes of the Moot, and I'm having them framed.
  else
    col_e1_brakka: Uncle's opened the mountain again. It took him a month to get the bricks out. He kept the slab, though. "We are still here." It's over the gate now, and it faces OUT.

[npc col_e1_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  col_e1_nib: Nib is in the queue! Nib has a parcel! It is flies. Good ones. Do not ask where Nib got them.
  col_e1_nib: There is a place down there with forty lily-houses and a bell. In the first week Nib went there at dusk. Nobody knew Nib. So Nib sang verse one. And a door opened. A wrong-green door.
  col_e1_nib: Now Nib visits on Wednesdays. A large frog lives there. She sings. She says Nib has got verse thirty-one all wrong. It was the OTHER shutter that stuck.
  col_e1_nib: Nib has to come back up at dawn, every time. Nib hates that rule. But Nib does not have to carry forty houses any more. Now Nib only carries flies.

[npc col_e1_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  col_e1_mari: I was waiting for you. I thought we might go down together. I am going home.
  col_e1_mari: I do not belong on this side of the page. I can see right through my own hand now. Down there I am quite solid, and it is where I am from.
  col_e1_mari: Do not be sad. I had a whole year of dogs and bread. And I may come up for an hour, now and then. I have asked the Warden to tell me when it looks like rain.
  col_e1_mari: I have still not seen it. They tell me it is mostly a nuisance.

[npc col_e1_widow]
name = The Woman from Mosswater
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  col_e1_widow: You were at the monastery. You told me there were lamps down there.
  col_e1_widow: You were right. He's got a room over a cobbler's. He doesn't always know me yet. But he's glad when I come, and he keeps the good chair free for me.
  col_e1_widow: I walked four months just to hear his name read. Now he asks me if I've wiped my feet.

[script col_ep1_end]
script:
  * The stair goes round the inside of the well. Names are carved all the way down, and you read them as you go. Tobias Reed. The Moot Oak. The Hallets. You remember more of them than anyone alive.
  warp col_ep_street A
  * Near the bottom, up and down change places. You climb out of a well that flows upward, into a street under a dark sky. Every lamp in the street has been trimmed.
  scene hero 8,8
  if vrs_met_lis
    scene face col_s_vael 3,6
    * A tall grey man and a girl of nine are seeing to a lamp together. She is telling him what he is doing wrong. He still has ink on his cuffs.
    * On the doorpost behind them there are many notches, all at the same height. Now there is a new one, a finger higher.
  else
    scene walk col_s_vael 4,6
    scene face col_s_vael 5,5
    * A tall grey man with a borrowed lantern is asking at a door. A woman shakes her head.
    scene walk col_s_vael 2,7
    * He thanks her and goes on to the next. He has been looking for a year.
  scene hero 11,8
  scene face hero 12,7
  * A man is lighting the lamp outside his house. He has oil on his cuffs. There is a second cup on the windowsill.
  scene face col_s_osric 11,8
  "Osric": {wren}! You look terrible. Sit down. Have you eaten? ... I can see you've brought cake. That's not what I asked.
  choice
    "Os. In the lane. You said 'Run, and don't'. Don't WHAT?"
      "Osric": Don't what? Oh, that! Good grief. Have you been worrying about that?
    "I've had a year to wonder how that sentence ended."
      "Osric": Which sentence? I say a lot of things.
  "Osric": "Run, {wren}, and don't forget your scarf." That was all. It was cold for April, and you never wore one. What did you think it was?
  * You tell him what you thought it was. It takes a while. The match burns down in his hand.
  "Osric": Well. I'm sorry it wasn't something grander.
  "Osric": Come in. I know you can't stay, but there's time for tea. Tell me everything. Start with the knight. I liked the sound of the knight.
  scene walk col_s_osric 12,6
  scene hide col_s_osric
  scene hero 12,6
  * Above you, on the other side of the page, it is getting dark in Highcalder. Somebody is lighting the lamps.
  * Stet: let it stand.
  ending 1

# ============================================================ 2. REWRITE

[script col_end_rewrite]
script:
  set col_rewriting
  * You put the Crown on.
  * It fits.
  * Now you can see the whole page of the world, and how easy it is to change. You could make the well clear again. You could let Osric walk home down the lane. You could let Liesel's father reach her in time.
  if party mari
    mari: {wren}. No. It is the same mistake. Please do not
    scene hide party_mari
  if party corwin
    corwin: {wren}, d
    scene hide party_corwin
  if party saffi
    saffi: Wait. Three things. One
    scene hide party_saffi
  if party elowen
    elowen: I asked you to remember that I
    scene hide party_elowen
  if party brakka
    brakka: You put that DOWN, you daft
    scene hide party_brakka
  if party nib
    nib: But the song. Who will
    scene hide party_nib
  if party isolde
    isolde: Kerr. You said you'd keep
    scene hide party_isolde
  * They did not finish. You had already begun to write. In the world you are writing, they never had a reason to climb this mountain.
  * You write a kind world, and you write it carefully. You take out the Greywatch road, the jars, and the fire in the Library. You bring back forty houses. You take out the end of Asterane. You take out the winter when Liesel died.
  * Each line comes true as soon as you finish it. Then it has always been true.
  scene lay col_last_page 1,0 15x2 .
  scene lay col_last_page 1,0 4x2 t
  scene lay col_last_page 11,0 5x1 r
  scene lay col_last_page 11,1 5x1 #
  tile col_last_page 13,1 +
  * At the edge of the page the wood is back. So is the farm.
  scene rise col_vael_after
  col_vael_after: What are you... no. Not for me. I told you not to write it for
  scene hide col_vael_after
  * He never climbed the mountain. He is in his archive in Highcalder, late for supper. A child's drawing is pinned up over his desk.
  * Only Oblivar is left with you. He is reading what you have written. He reads to the end.
  col_editor: It is very good. I can find nothing wrong with it.
  col_editor: And it is so quiet.
  scene hide col_editor
  * In this world nobody was ever erased, so nobody was ever locked up under the page.
  * You come to the last line. It is your own. You look for a place in the world to put the lamplighter. A drop of ink gathers on the pen.
  scene take icon.crown
  * There is no place. Nobody was lost, so Vael never tried to write a child. Nobody left a baby in the oil cupboard. This world has no reason to have you in it.
  * And you cannot write yourself in, because you have no True Name to write.
  * You lift the pen.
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
    scene colour
    * Hollowmere, in the Tamsin Vale. It is spring.
    * The mill is turning. The Moot Oak has new leaves. There are three lamps on the green and a fourth by the store. The water in the well is so clear that you can see the pebbles at the bottom.
    * It is just as you remember it. Somebody has even mended the gutter on the lamp-house. Osric never got round to that.
    * You are standing outside your own front door. There is a sign on it that you have not seen before.

[npc col_e2_osric]
name = The Lamplighter
sprite = char.osric
face = face.osric
script:
  "Osric": Afternoon. Passing through? The mill road's the pretty way, if you've time.
  "Osric": An apprentice? Me? No, I never took one. There's not much to do. It's four lamps and a well-light, and they mostly light themselves these days. I only go round at dusk for the walk.
  choice
    "Do you know me?"
      "Osric": Should I? You look a bit like... no. No, it's gone. Sorry. I'm usually good with faces. Nobody here ever forgets anything.
    "Your oil cupboard. Is there anything in it?"
      "Osric": Oil. What an odd question! But it's always seemed too big for just oil. I've thought of keeping something else in there. I never could think what.
    "Did you ever teach at the Athenaeum?"
      "Osric": I still do! On Tuesdays. I come home at the weekend for the quiet. Vaughn Vael has the room next to mine. Lovely man. He never stops talking about his daughter.
  "Osric": I put out two cups this morning. Isn't that strange? I live alone. I drank mine, and I stood there holding the other one. Then I poured it away.
  "Osric": Well. Safe journey, friend. Mind the... no. I don't know what I was going to say.

[npc col_e2_tobin]
name = Tobin Reed
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  "Tobin Reed": I've drawn water from this well for sixty-one years. It's as sweet as ever. Have a cup. It's free to strangers.
  "Tobin Reed": White? The water? Never. What a strange question. It's always been clear.
  * He does not know you. He gave you water every morning of your life, and told you each time not to drink too fast. He hands you the cup politely.

[npc col_e2_marta]
name = Marta
sprite = char.merchant
face = face.folk.merchant.5
script:
  "Marta": Oil? I've a whole shelf of it, but nobody ever buys any. The lamps just come on by themselves. I don't know why I keep it.
  "Marta": Every Friday I bake a seed-cake for somebody, and I've no idea who. Nobody comes for it. It goes stale, and I give it to the miller's pig.

[npc col_e2_corwin]
name = The Knight-Commander
sprite = char.corwin
face = face.corwin
script:
  "Ser Corwin Hale": Good day. I'm Knight-Commander Hale. I'm riding through the Vale to see that all is well. All is well. It always is. I've sent the same report for thirty years.
  "Ser Corwin Hale": I've never lost a man. I've never had to make a hard choice, either. I read about the old commanders sometimes, and the things they had to decide. It sounds dreadful.
  * He is sober, and his armour is perfect. He looks at you politely. He does not call you lamplighter.

[npc col_e2_isolde]
name = The Knight-Captain
sprite = char.isolde
face = face.isolde
script:
  "Dame Isolde Kerr": Knight-Captain Kerr. The Commander and I ride this way every spring.
  "Dame Isolde Kerr": My mother's well, thank you for asking. Everyone's mother is well.
  * There is no line through her crest. She has never done anything wrong. She smiles at you and forgets you at once.

[npc col_e2_child]
name = A Village Child
sprite = char.child_f
face = face.folk.child_f.3
script:
  "A child": We're playing Kings. Everybody wins. You can play if you want. You just stand there, and then you've won.
  "A child": It's a bit boring. Don't tell. Last week I made up a game where somebody had to lose. Mam said it wasn't a nice game. She asked where I got the idea. I don't know. I just thought of it.

[npc col_e2_dog]
name = A Dog
sprite = char.dog
face = face.folk.dog.1
script:
  * A brown dog is lying on the lamp-house step. It lifts its head and looks at you. Nobody else in Hollowmere has really looked at you.
  * It gets up and comes over. It sniffs the left side of your coat, where the page is. The page is still warm.
  * It sits down at your feet and will not go away.

[npc col_e2_singer]
name = A Murkin Pedlar
sprite = char.murkin_a
face = face.folk.murkin_a.0
script:
  "A Murkin pedlar": Lily-cakes! Fair prices! This one is a licensed trader of the Lower Lilies and has never stolen anything.
  "A Murkin pedlar": A song about the village? There is no song about the village. Why would there be? It is just houses. Forty of them. Nobody sings about houses.
  "A Murkin pedlar": ... Sometimes this one wakes up humming. It is a very silly tune, with forty verses, all nearly the same. This one does not know the words.

[npc col_e2_vael]
name = The Royal Archivist
sprite = char.vael
face = face.vael
script:
  "Vaughn Vael": Good afternoon. We're on holiday. Excuse my inky hands, I can never get them clean. I work in the Royal Archive. It's dull work. Nothing is ever lost, so I mostly dust.
  "Vaughn Vael": That's my daughter on the bridge. Liesel. She's nine. She's been nine for... well, it feels like a long time. It's a lovely age. I'd like her to stay nine for ever.
  * He smiles at you. He has put on a little weight.
  "Vaughn Vael": Do I know you? No. Silly of me. For a moment I thought... no. You have my wife's chin, that's all. I must need my tea.

[npc col_e2_liesel]
name = Liesel Vael
sprite = char.child_f
face = face.folk.child_f.2
script:
  "Liesel": Hello! I'm Liesel and I'm nine and this is my bridge. You can cross for a penny. I'm not really allowed to charge.
  "Liesel": It's my name-day soon. I asked for a brother or a sister. I don't mind which. I just want someone to be older than. Papa says you can't get that by asking.
  "Liesel": I think he's wrong. I think if I asked hard enough, somebody would come.

[script col_ep2_end]
script:
  scene hero 26,8
  scene come col_e2_dog 25,8
  scene face hero 27,7
  scene face col_e2_liesel 26,8
  * A girl of nine is sitting on the rail of the mill bridge, with her feet over the water. She has ink on her chin. The brown dog has come after you.
  * She waves with her whole arm, as if she has been waiting for you.
  "Liesel": Papa! Papa, who's THAT?
  scene walk col_e2_vael 26,7
  "Vaughn Vael": Nobody, sweetheart. Just a traveller. Don't lean out.
  "Liesel": They look like somebody.
  scene hero 30,8
  scene walk col_e2_dog 29,8
  scene face hero 26,8
  * She goes on waving until her father lifts her down. You wave back.
  scene walk col_e2_liesel 27,8
  time until 21
  scene walk col_e2_liesel 24,8
  * It is getting dark. All along the green the lamps of Hollowmere have come on by themselves. In the window of the lamp-house, Osric puts out one cup. He stops for a moment. Then he puts out a second one.
  * It is a kind world. Nobody here has died, and nobody has been erased. Nobody sings.
  * You are the only one here whom nobody wrote. You have no name in this world and no home. You have a dog, and a warm page inside your coat.
  * Behind you Liesel is telling her father that she is going to ask harder.
  scene hero 31,12
  scene walk col_e2_dog 31,11
  * Rewrite.
  ending 2

# ========================================================= 3. PALIMPSEST

[script col_end_palimpsest]
script:
  * You put the Crown on. It fits. You do not look at the whole page of the world. You know what that did to Vael.
  * You look at one place only, where our world is written over Asterane. You can see both of them. You have always been able to. All year you have been rubbing walls and finding the old words underneath.
  if party mari
    mari: {wren}? You are not writing "endure". You are not writing anything I know. What is that line?
  * A palimpsest is an old page that has been scraped clean and written on again. The old words are still there, under the new ones.
  * If you hold a page like that up to a lamp, you can read both.
  * You write one line. You do not change anything that is already there.
  "The line": Let both sides be read.
  scene put icon.crown.broken 9,3 0.9
  * You take the Crown off at once, before you can think of a second line. You break it across your knee, like a stick for the fire.
  scene wait 6
  * For a moment nothing happens.
  warp col_clear 8,3
  scene put icon.crown.broken 9,3 0.9
  scene kneel col_vael_after
  scene friends 7,4 9,4 8,5
  * The Last Page has turned clear, like paper held up to a window. All round it there is a dark sky, and streets full of lamps. The people in the streets are looking UP at you.
  * The page does not tear. Now there are two worlds on it, and both of them can be seen.
  col_vael_after: What have you done? You haven't changed a word.
  choice
    "No. But now nobody can hide half of it."
      col_vael_after: Then she... is she...
    "I'm a lamplighter. I held it up to the lamp."
      col_vael_after: Then everyone I erased...
    "Look down."
      col_vael_after: ...
  * He looks down through the page. A girl is standing right under him, on the other side. She is nine years old. She has ink on her chin, and her arms are folded. She has been waiting for him for twelve years.
  "Liesel": You retied my ribbon. I'd done it FINE.
  * Vaughn Vael makes a sound, but no words come. He puts his hand flat on the page. A small pale hand comes up from the other side and presses against it.
  scene emerge col_l_liesel 7,6
  scene face col_l_liesel 6,6
  * Then there is no page between them. He is holding her hand. She is ghost-text now. She is pale, and you can see the street through her. She will always be nine.
  col_editor: There is nothing to correct.
  * Oblivar has not moved. His knife is still standing in the page where it fell. He does not reach for it. He is reading.
  col_editor: I have read both worlds twice. They have all the same faults as before. But when I read them together, I do not want to change them.
  col_editor: I was locked up under the page, with everyone they erased. Now there is no under. I am... I think I am free.
  col_editor: I have nothing to correct. I do not know what to do.
  choice
    "Read. Not to fix it. Just read."
      col_editor: Only to find out what happens?
      col_editor: I have never done that. I have read three worlds, and I always had a pen in my hand. I wonder if I shall like it.
    "Once you wouldn't use the knife. Be like that again."
      col_editor: That was a very long time ago. ... I should like to be him again. Perhaps if I sit somewhere quiet, I shall remember how.
    "Sit down. You're tired. You've said so three times."
      col_editor: I have. I am. I did not think of sitting down.
  * He puts the cap on his pen and puts the pen in his sleeve.
  scene leave col_editor
  if party mari
    mari: I am not fading.
    * She holds her hand up against a lamp. You cannot see through it any more.
    mari: {wren}. I am not fading. I am on the page. I am on the same page as bread!
  warp col_camp1 8,9
  * Down the mountain the voices have stopped reading names. Now they are shouting, and laughing, and crying.
  scene come col_l_a 12,7 col_l_b 6,7 col_l_c 9,8
  * Somebody they had lost is walking towards them through the snow, pale as paper, and saying their name.
  quest mq10 100
  time until 19
  warp col_ep_dusk A

[script col_ep3_enter]
script:
  if !col_ep3_seen
    set col_ep3_seen
    scene lamps off
    * Highcalder, a year later. The sun is going down.
    * At this hour you can see two cities. Between the slate roofs of Highcalder, very faint, stand the houses of Asterane.
    * The erased came home. They are ghost-text now. They are pale, and you can see through them a little, and they cannot lift anything heavy. But people can see them and talk to them, and they are in every street.
    * People still die, and the monks still read their names.
    * There are twice as many lamps as there used to be. Half of them are ghost-lamps, for the other half of the town. You start with the one on your left.
    scene hero 7,26
    scene face hero 6,27
    run kindle_lamp
    scene lamps on
    * Up the hill somebody was waiting for that. The whole street is lit in a minute.

[npc col_e3_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  "Osric": There you are. I did the two lamps by the fountain. I can still light a ghost-lamp. It's the real ones my hand goes through. So we'll share the work. You do the real ones.
  "Osric": {wren}! You look terrible. Have you eaten? I can't cook any more, I can't hold the pan. But I can stand behind you and tell you what you're doing wrong.
  choice
    "Os. The lane. 'Run, and don't.' Don't what?"
      "Osric": Don't forget your scarf. It was April, and you never wore one! Have you been worrying about that for two years? Oh, {wren}. I'm sorry.
    "You knew what I was. All along."
      "Osric": I knew you were a baby in a cupboard, and you were hungry. I guessed the rest.
  "Osric": Vaughn came by. He stood on the step for ten minutes before he knocked. I told him he was nineteen years late. He laughed. I haven't heard him laugh since we were students. Then he sat in my good chair and cried.
  "Osric": Go on up the hill. They're all out tonight. And Mari's been at the top since noon, looking at the sky.

[npc col_e3_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
script:
  col_e3_corwin: My second company's back. All of them. They're pale as milk, and they still argue about whose turn it is to stand guard. I read out the roll this morning, and they answered. I've waited ten years for that.
  col_e3_corwin: The village on the Greywatch road is back too. They know what I did. Last week their headman came up to me in the market. He said: "You were the last to leave. I watched you." Then he bought me a drink. I told him why I don't drink now, so he drank it for me.
  col_e3_corwin: I'm Knight-Commander again. I've got two garrisons now, a living one and a ghost one. ... I've had the armour cleaned, {wren}. Did you notice?

[npc col_e3_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  col_e3_isolde: Nine hundred people. I erased them. Now they're home. I see them in the streets every day.
  col_e3_isolde: I go to each one. I tell them my name and what I did. Some of them spit at me. It goes right through me. I stand there and let them.
  col_e3_isolde: So far forty-one have said: all right. They haven't forgiven me. But they said all right. I'm keeping count.
  col_e3_isolde: My mother is dead. The monks read her name. But now their book says she had a daughter. They went back and corrected it. Corwin took me to hear it. Isolde Kerr. It's on the rolls again, with no line through it.

[npc col_e3_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  col_e3_saffi: Three things. One: the Blank Stacks aren't blank any more! If you hold a page up to a lamp, you can see the old words under the new ones. Every book is two books now. My aunt has to do the whole catalogue again. She's so happy she can't sleep.
  col_e3_saffi: Two: I teach at the Athenaeum now. My subject is books with other books underneath. I invented it, and I'm the only one who teaches it. So I'm the best in the world!
  col_e3_saffi: Three: Hesper's over there. She won't come any closer. I've saved her a chair. I've been saving it since three o'clock.

[npc col_e3_hesper]
name = Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  "Hesper Lune": {wren}. You don't have to talk to me. I would understand.
  "Hesper Lune": I gave him the Plumes. My husband and my son were dead, and he said he could write a world where they weren't. So I handed the Plumes over. Now they stand at my gate every evening, pale as paper, and ask me if I've eaten.
  "Hesper Lune": The Queen has me teaching her the law. She says I know all about breaking it.
  "Hesper Lune": Osric says I should stop saying sorry to you and come to supper.

[npc col_e3_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  * Elowen's sleeve is rolled up. She holds out her arm to you. She shows it to everyone now. The Sylvar never do that, but she does.
  col_e3_elowen: Look. The bare place is not bare any more. The writing has come back, in pale ghost-ink. But I did not write it. These are the words you said to me at the fire, when you told me the part that was gone.
  col_e3_elowen: Now there are two kinds of writing on my arm. One is what I remember. The other is what a friend remembered for me. The Reeve says no Sylvar has ever had that before. She tells me so every time we meet.
  if jars_kept
    col_e3_elowen: My mother woke, and you did not even need to break the jars. What she gave away came back to her, as ghost-ink. She is sad again, but she says it is easier to carry now. She knows my name.
  col_e3_elowen: I think I will stay here for a hundred years or so. Your buns are better than ours.

[npc col_e3_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  col_e3_brakka: Mind the scaffold! I'm carving a new city gate, with two rows of writing. One's for us. The other's for Asterane, and it only shows at dusk. It took me a month to work out how!
  col_e3_brakka: The laws are back on the Wall of Law! They're pale, but you can read them. And every Dvarrin whose tag was blank has got the oath back. Uncle Dorrin cried in the Moot. In front of EVERYONE. I made the clerk write it down twice.
  col_e3_brakka: Ink runs, stone stays. We'll need a new saying now, because it turns out ink stays too. I'm working on one. It'll be LOUD.
  col_e3_brakka: Your name's still on my hammer. And I hear there's one in the Margin now as well. It's a bit pale. One of us must have written it there. It wasn't me. I'd have used CAPITALS.

[npc col_e3_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  col_e3_nib: {wren}! Nib has come all the way from the fen for the anniversary, and Nib has stolen NOTHING. You can check Nib's pockets. Not that one.
  col_e3_nib: There are forty lily-houses on the Lower Lilies again. And a bell. At noon you can see through them a bit. At dusk they look quite real, with lights in the windows. There is a wrong-green door.
  col_e3_nib: A large frog lives there. She sings. She is see-through, and she cannot hold a spoon. She says Nib is too thin and Nib's rhymes are terrible.
  col_e3_nib: The song says the houses are gone. That is wrong now. So Nib is writing verse forty-one. It rhymes "home" with "home". Nib could not find a better word.

[npc col_e3_tom]
name = A Man with a Name
sprite = char.tom
face = face.tom
script:
  "A man with a name": Evening! Have we met? Yes, we have. You're the one who helped me. I'd know you anywhere.
  "A man with a name": I won't tell you my name. You know it. You gave it back to me. But I tell everyone else, twice. I stop them in the road and tell them.
  "A man with a name": People ASK me now. A man at the inn said, "And what's your name?" I had to sit down. Nobody had asked me that for longer than three kings.

[npc col_e3_oblivar]
name = A Reader on a Bench
sprite = char.oblivar
face = face.oblivar
script:
  * A very tall person in a plain robe is sitting on a bench, reading a cheap song-sheet. There is a pen in one sleeve, with its cap on. The face is a blank circle.
  "The reader": Hush. I am at the part where the miller's third daughter comes back. For a while there were only two. That verse was lost, and last spring it came back.
  "The reader": The second line is too long. Whoever wrote it loved her, and did not want to leave anything out.
  "The reader": I am not going to fix it. I have read it four times.
  "The reader": I read for pleasure now, little blank. It is very difficult. I keep wanting to correct things. But I read this whole song and did not write one note. And I did not know how it would end.

[npc col_e3_rosalind]
name = Queen Rosalind
sprite = char.rosalind
face = face.rosalind
script:
  col_e3_rosalind: I've lit my candle. And Father's is burning again beside it, very small and pale. He comes to Council. He can't sign anything, because the pen falls through his hand. He sits behind me and says "hm" when I'm about to do something silly. It helps.
  col_e3_rosalind: I'm queen of two cities in one place now. The erased have seats in Parliament. They can't vote yet, but I'm working on it. The Princess-Scribe of Asterane sits across from me and corrects my Latin.
  col_e3_rosalind: Everyone has a different name for what you did. The scholars say "the Palimpsest". The Dvarrin say "the Second Reading". I just call it the year the lamplighter held the page up to the light.

[npc col_e3_vael]
name = Vaughn Vael
sprite = char.vael
face = face.vael
script:
  col_e3_vael: I am writing down every name I erased, and who each person was. The Queen ordered it, and she is right. It will take the rest of my life.
  col_e3_vael: I work here on the steps, so that anyone can come and tell me what I got wrong. They come every day. I write down what they say.
  col_e3_vael: She is nine. She will always be nine. I shall be an old man, and she will still be nine, and correcting my spelling.
  col_e3_vael: And you. I never gave you a name. I have thought of forty, and none of them fits you. You already had one. ... Would you sit down a minute? I have only the step.

[npc col_e3_liesel]
name = Liesel Vael
sprite = char.child_f
face = face.folk.child_f.2
script:
  "Liesel": You're them! You're my name-day present! You're twelve years LATE, and you're older than me. That is NOT what I asked for.
  "Liesel": Papa says I have to be polite, because you saved the world. But I asked for someone to be older THAN. He should have listened properly.
  * She is pale, and you can see the archive steps through her. She has ink on her chin. She looks you up and down. She is very pleased with you.
  "Liesel": I've decided it's all right. You can be the older one. But I'm in charge. Papa's spelt "palimpsest" wrong again. Come and look.

[npc col_e3_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if !mari_joined
    * A young woman in an old-fashioned court dress is standing at the top of the hill, looking up. She is ghost-text, but she is quite solid.
  * Mari is standing on the old terrace with her head tipped back. She is looking at a cloud.
  col_e3_mari: {wren}. Hush. Something is about to happen. I have waited two thousand and one years for it.
  col_e3_mari: The Warden said there would be weather. Elowen said the air was right. Brakka said her knee hurt, and I am told that is a sure sign.
  scene hero 8,2
  scene face hero 8,0
  * Someone is singing a very silly song with forty-one verses. A child is correcting her father.
  * Something lands on Mari's face, and she jumps. Then something else lands.
  scene sky rain
  * You can smell wet stone.
  col_e3_mari: Oh.
  col_e3_mari: It is not like snow at all. We wrote eleven books about it, and none of them said it had a SMELL.
  * The rain does not go through her. It runs down her face and off her chin. She holds out both hands and watches them fill.
  col_e3_mari: It is on both of us. The same rain! It has gone down my neck. Is it meant to go down one's neck?
  choice
    "It always does."
      col_e3_mari: Good. Stay here with me for a while.
    "You'll catch cold. It's a thing we have."
      col_e3_mari: A cold! We wrote about those. I should be honoured. Do they also have a smell?
    "(Say nothing. Hold out your hands too.)"
      * You hold out your hands. They fill, like hers.
  * The rain falls on Highcalder and on Asterane, on the living and on the pale. It falls on a lamplighter whom nobody wrote. You have a name in the Margin now. It is very faint. Someone who loves you wrote it there.
  * It falls on the lamps, and they do not go out.
  * Let both sides be read.
  ending 3

# ------------------------------------------------------- who is there and only looks

[npc col_l_liesel]
name = Liesel
sprite = char.child_f
face = face.folk.child_f.2
white = 1

[npc col_l_a]
name = Somebody who was lost
sprite = char.villager_f
face = face.folk.villager_f.4
white = 1
script:
  * She is saying a name.

[npc col_l_b]
name = Somebody who was lost
sprite = char.guard
face = face.folk.guard.4
white = 1
script:
  * He is saying a name.

[npc col_l_c]
name = Somebody who was lost
sprite = char.child_m
face = face.folk.child_m.4
white = 1
script:
  * He is saying a name.

[npc col_l_d]
name = Somebody who was lost
sprite = char.farmer
face = face.folk.farmer.1
white = 1
script:
  * He looks up at you.

[npc col_l_e]
name = Somebody who was lost
sprite = char.elder_f
face = face.folk.elder_f.4
white = 1
script:
  * She looks up at you.

[npc col_l_visit_a]
name = A Visitor
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  col_l_visit_a: Bread, and a letter from the children. He'll want to hear it twice.

[npc col_l_visit_b]
name = A Visitor
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  col_l_visit_b: Forty-one years I told him to wear a hat. I've brought him the hat.

[npc col_s_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  "Osric": Have you eaten?

[npc col_s_vael]
name = Vaughn Vael
sprite = char.vael
face = face.vael
script:
  col_s_vael: Not now. I am holding the ladder.

[npc col_s_liesel]
name = Liesel
sprite = char.child_f
face = face.folk.child_f.2
script:
  "Liesel": He holds it all WRONG.

[npc col_s_woman]
name = A Woman at a Door
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  "A woman": Liesel? No. I'm sorry. Try by the well.
