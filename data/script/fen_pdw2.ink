# Puddlewick: indoors. The inn, the shops, the Lily Hall, the school, the poet.

[npc pdw_innkeeper]
name = Mam Lull
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if !pdw_lull_met
    set pdw_lull_met
    pdw_innkeeper: The Sinking Feeling. It is an inn. It is also sinking, a thumb a year, so the rooms that were upstairs in Lull's mother's day are the cellar now. We build a new top floor when the old one gets damp. Lull's family has kept the same inn for six floors.
  elif pdw_mayor == 1
    pdw_innkeeper: Your Dampness! The Mayor's bed is aired. It is the same as the other beds but Lull has put a lily on it.
  else
    pdw_innkeeper: Back again. Mind the third stair, it is under the fourth.
  choice
    "A bed for the night." if pdw_mayor != 1
      inn 40
    "The Mayor's bed, then." if pdw_mayor == 1
      pdw_innkeeper: Five gold for the washing. Lull honours the office. Lull does not launder it free.
      inn 5
    "What's the talk?"
      if !pdw_jump_done
        pdw_innkeeper: Jump Day, Jump Day, eleven days of Jump Day. Lull has sold more ale to people waiting than she ever sold to people celebrating. If you can jump, do not hurry on Lull's account.
      elif q.mq06 < 100
        pdw_innkeeper: The Abbey sent for more candles than ever this season, the chandler's boy says, and read fewer dead by them. Lull does not know what to make of that. Lull puts it in the pile with the other things.
      else
        pdw_innkeeper: Carters say the road east is all soldiers going one way and nobody coming back the other. Lull has laid in flour. When Lull does not understand a thing, Lull lays in flour.
      pdw_innkeeper: And we have forty mugs on the rail, each with a regular's mark on the handle, and Lull washes all forty every night and about a dozen get drunk out of. Lull's mother did the same, so. It is how the mugs are done.
    "Nothing."
  if party nib
    nib: Is there still a loose board behind the third barrel? Asking as a historian.
    pdw_innkeeper: Lull nailed it down. Then Lull found four spoons and a mayoral seal under it and un-nailed it, to see what would turn up next. It is like a rock pool.

[npc pdw_croon]
name = Croon the Balladeer
sprite = char.bard
face = face.folk.bard.3
script:
  pdw_croon: Croon sings for his supper, and when the supper is eel, Croon sings quite short.
  choice
    "Sing something."
      pdw_croon: "The Ballad of the Forty Jumpers." Every tadpole knows it.
      pdw_croon: "First came Glub with his legs of green, / the longest leap that the fen had seen. / Then came..."
      pdw_croon: "Then came..."
      * He stops. His fingers go on with the tune; it runs a long way without any words on it, verse after verse, the crowd in the inn humming along to nothing, quite content. Then:
      pdw_croon: "...and last came Plinth, as slow as tar, / and that is who the jumpers are!"
      pdw_croon: Thirty-seven verses in the middle are an instrumental. They always have been. It is thought very daring.
      if party nib
        nib: Nib knows a verse of that. Nib knows the twenty-third. "Then came Old Marl of the Lower Lilies, / who jumped in two of his brother's..." It's not a clean verse. It's a good one.
        pdw_croon: That scans. That scans exactly. Where did you get it?
        nib: Off a frog who jumped in his brother's trousers. Write it down, singer. Nib is not always going to be passing.
    "Do you take requests?"
      pdw_croon: Croon takes coin and calls it a request.
    "Another time."

[npc pdw_bask]
name = Hesk Arrowood
sprite = char.guard
face = face.folk.guard.0
script:
  pdw_bask: Hesk. Wayfarers' Lodge, Port Sable chapter, on a bounty for mire hydras and currently on a bounty for sitting down.
  choice
    "What should I know about the fen?"
      pdw_bask: One. The toad knights are all shield and no hurry: don't trade blows, break their guard or go round with magic. Two. Bog mothers heal the things next to them, so the mother dies first, however sorry she looks.
      pdw_bask: Three. A will-o'-lantern puts you to sleep and its friends do the rest. Keep a wakeful pin on whoever does your healing. Four, the hydra. Three heads. Hit it with frost, and don't stop to count.
    "And the Sunken Library?"
      pdw_bask: Lodge won't post bounties there. The things inside aren't beasts, they're regrets, and you can't collect on a regret; there's no ear to bring back.
      pdw_bask: A lad from our chapter went down for a dare. Came up next morning, perfectly sound. Went straight home to Gullsworth and apologised to his brother for something that happened when they were nine. I'd call that the most dangerous place in the fen.
    "Rest well."
      pdw_bask: I intend to be excellent at it.

[npc pdw_dab]
name = Dab
sprite = char.merchant
face = face.folk.merchant.0
script:
  pdw_dab: Dab's Dry Goods. Mostly. Dab had to add the "Mostly". There was a complaint, and then there was a flood, and the complaint was upheld.
  choice
    "Let's see the goods."
      shop pdw_general
    "Why 'mostly'?"
      pdw_dab: Everything here was dry when it came in the door. Dab guarantees that. After the door, Dab guarantees nothing. Dab sells a great deal of tea that has already made itself.
    "Nothing today."
  if q.mq06 >= 50 and q.mq06 < 80
    pdw_dab: For the Library, is it? Take salts and take ink. And take something for the heart, though Dab does not stock it. Folk come back from down there wanting to write letters.

[npc pdw_dab_son]
name = Little Dab
sprite = char.child_m
face = face.folk.child_m.3
script:
  pdw_dab_son: Little Dab is doing the stock. Da says count everything twice. Little Dab counts it once and says the number twice. It comes out the same.
  pdw_dab_son: We have forty hooks for customers' coats. Da says a shop should have a hook for everybody in the town. Little Dab asked why forty. Da said "because that's everybody" and then he went and sat in the back.

[npc pdw_hook]
name = Hook
sprite = char.smith
face = face.folk.smith.3
script:
  pdw_hook: Hook. Edges, points, and anything you would swing. The other half of the shop is Scale's and the other half of the argument too.
  choice
    "Weapons."
      shop pdw_weapons
    "What argument?"
      pdw_hook: Whether it is better to hit a thing or not be hit by it. Thirty years married. Hook says: hit it first and the second question does not come up. Scale has a different view and is wrong.
    "Just looking."
  if party brakka
    brakka: You forge on a FLOATING floor? What do you do when the anvil rings, bail?
    pdw_hook: The anvil hangs on chains from the roof-tree. It swings a bit. You learn to hit where it is going to be. Same as herons.
    brakka: Ha! That's either genius or a hanging offence. I'll take two of whatever you made that way.

[npc pdw_scale]
name = Scale
sprite = char.murkin_a
face = face.folk.murkin_a.0
script:
  pdw_scale: Scale. Coats, plate, and wards against weather. Hook will have told you his side. Hook's side has been to the bone-setter eleven times.
  choice
    "Armour."
      shop pdw_armour
    "What wards do you recommend?"
      pdw_scale: For the fen at night, Dusk. The lanterns and the ghost-scribblers all work in it. And if you are for the Library, something against Rime: the deep rooms are cold in a way that is not weather.
    "Just looking."

[npc pdw_clerk]
name = Clerk Quillet
sprite = char.murkin_b
face = face.folk.murkin_b.1
script:
  if !pdw_jump_done
    pdw_clerk: Eleven days! Quillet has four hundred licences, nine disputes and a wedding, and every one wants the Mayor's mark, and there is no Mayor, there is a Glub standing on a bank looking at vegetables!
    pdw_clerk: If you are here to complain, the queue is that pile. It is not a queue of people. Quillet stopped letting people in.
  elif pdw_mayor == 1
    pdw_clerk: Your Dampness. Sign here. And here. And here. No, Deputy Glub cannot sign this one, it is a complaint about Deputy Glub. It is from Deputy Glub. He feels he is overworked.
  else
    pdw_clerk: Signed, sealed, and filed under mud. Puddlewick is governed again. Quillet may sleep. Quillet has forgotten how; he will look it up.
  pdw_clerk: The rolls? Forty households on the rate-book. Quillet collects from eleven. The other lines are blank and yet the totals come out right, every year, to the penny. Quillet does not look at it directly. A clerk learns not to pull at a thread like that.

[npc pdw_archivist]
name = Old Mumble
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  pdw_archivist: Mumble keeps the boards. Every Mayor since the first Jump. See there: Brackwater the Leaper. Lady Ooze, who won by drowning her rivals, and it was allowed, because nobody had thought to forbid it.
  choice
    "Why is Glub 'the Ninth'?"
      pdw_archivist: A Mayor takes a number for every Jump he wins, so the board need only be carved once. Glub the First was a lively frog. Had a fine leap and a finer supper after.
      pdw_archivist: Round about Glub the Third the suppers got smaller. Mumble has the bills. Forty covers, then forty covers, then twelve. Same hall. Mumble remembers it full, and remembers it with room to dance, and both are the same supper.
    "Has a stranger ever won?"
      if pdw_won
        pdw_archivist: Once. Mumble is looking at them. Mumble has already cut the board. It has gone on a bit of a slant; Mumble's hand shook. From laughing.
      else
        pdw_archivist: Never. A heron won once, by accident, in the year of the high water. It served a full term. It was not the worst we have had.
    "I'll let you work."

[script pdw_ode_read]
script:
  * ODES, MOSTLY DAMP, by Ode-to-Mud. The first page:
  * "O Moon! Thou art so very round. / Thou hangest there without a sound. / If thou wert cheese, as some suppose, / the mice would... reach thee, I suppose."
  * The second page is a list of words that rhyme with "eel". There are sixty. He has used all of them, further on.
  * On the last page, in a different ink and with no attempt at a rhyme: "There was a reading at my house every Rest-day. I put out twelve chairs. I do not know who sat in them. I am sure they were kind about the poems."

[npc pdw_teacher]
name = Miss Wade
sprite = char.murkin_a
face = face.folk.murkin_a.1
script:
  pdw_teacher: Miss Wade keeps the Tadpole School. Letters, numbers, leaping, and manners, by which Miss Wade means: we do not say "I".
  choice
    "Why not?"
      pdw_teacher: Because it is a small hard word that shuts like a box. "Wade is cold" leaves room: someone may fetch Wade a shawl. "I am cold" is only a fact about weather. The big-folk go about shut in their boxes and wonder that they are lonely.
      pdw_teacher: A Murkin says "I" perhaps three times in a life. At a wedding. At a grave. And once more, that nobody plans for. You will know it if you hear it. Do not make a joke. It is the only time one is not wanted.
    "How many pupils?"
      pdw_teacher: Three. And thirty-seven desks in the loft, which Wade dusts. A school should be ready.
      pdw_teacher: Wade calls the register every morning. All forty lines. It teaches the tadpoles patience, and it is the correct length for a register. Wade is quite sure of that. Wade is not sure of very much else, before her tea.
    "Carry on."
  if party saffi
    saffi: Your grammar is fascinating. A whole people that declines to use the first person. What do you do in the subjunctive?
    pdw_teacher: We hope, dear, like everyone else.

[npc pdw_tad_a]
name = Squirt
sprite = char.child_m
face = face.folk.child_m.1
script:
  pdw_tad_a: Squirt knows his numbers! One, two, three, four, lots, forty. Miss Wade says there are some in between. Squirt has not needed them yet.

[npc pdw_tad_b]
name = Minnow
sprite = char.child_f
face = face.folk.child_f.1
script:
  pdw_tad_b: Minnow knows a song! A pedlar taught it Minnow's da, and a funny frog in a coat taught it the pedlar. It goes:
  pdw_tad_b: "Forty houses on the lily, / every one of them was silly! / One had a door that would not shut, / one had a goat, one had a... but-"
  pdw_tad_b: Then you clap, and then there is a bell. DONG. Minnow likes the bell best.
  if party nib
    * Nib does not move. A very small frog is singing his village at him, wrong in two places, with her whole heart.
    nib: ...It's "one had a goose". Goat doesn't rhyme with anything, tadpole, everyone knows that. Goose, then "loose", then you clap.
    pdw_tad_b: Goose! That is BETTER! Does the funny frog know more?
    nib: Thirty-nine verses more. Sit down. Nib is going to teach you the one about the house with the bell, and you are going to teach it to everybody you ever meet, and that is a decree from... from a friend of the Mayor.
    if !pdw_song_taught
      set pdw_song_taught
      * It takes a while. Nobody in the company hurries him. By the end of it three tadpoles and a schoolmistress know all the houses of the Lower Lilies by name, and think they are learning nonsense, which is how he wants it.
      xp 300

[npc pdw_tad_c]
name = Bubble
sprite = char.child_m
face = face.folk.child_m.3
script:
  if night
    pdw_tad_c: Bubble is kept in. Bubble followed a lantern last week, right to the end of the pier. It was not scary. It walked slow so Bubble could keep up. Bubble thinks it has had tadpoles.
  else
    pdw_tad_c: Is it true big-folk cannot breathe through your skin? Not even a bit? Then how do you know when it is going to rain?

[npc pdw_ode]
name = Ode-to-Mud
sprite = char.bard
face = face.folk.bard.1
script:
  if q.pdw_poem == 0
    * A Murkin in an ink-stained scarf is lying on his back in a drift of paper, one arm over his eyes.
    pdw_ode: Go away. Ode is composing. Ode is the Poet of Puddlewick and the Investiture Ode is due, and Ode has the first line, and it is a GOOD line, and after it there is only the sound of the sea.
    pdw_ode: Unless. You have ears. Two of them, on the sides, very showy. Ode will read; you will choose. A poet may take suggestions from the public. It is called "the oral tradition" and it means the blame is shared.
    quest pdw_poem 10
  if q.pdw_poem == 10
    set pdw_ode_score 0
    pdw_ode: The first line! "O Puddlewick, O Puddlewick..." And then?
    choice
      "'...thy mud is deep, thy mud is thick.'"
        pdw_ode: True. Undeniably true. A tadpole could have had it. But there is a place in verse for what a tadpole could have had. It is called the chorus.
      "'...thy houses lean, thy eels are quick.'"
        add pdw_ode_score 1
        pdw_ode: Oh, that has two things in it! The leaning AND the eels! Ode would never have put two things in one line. It felt like showing off. It IS showing off. Ode loves it.
      "'...thy poet's feeling rather sick.'"
        add pdw_ode_score 1
        pdw_ode: ...That is the first honest line in a civic ode in four hundred years. Ode is keeping it. They will think it is modesty.
    pdw_ode: Now the Mayor. "All hail the frog who wears the bucket..."
    choice
      "'...who saw the lily-pad and... took it.'"
        pdw_ode: It nearly rhymes. In Puddlewick that is a full rhyme; we round up.
      "'...he had his chance to quit, and stuck it.'"
        add pdw_ode_score 1
        pdw_ode: Stuck it. Yes. That is Glub entire, if it is Glub: nine years of sticking it. Ode feels something. It might be the eel from lunch, but Ode thinks it is art.
      "'...I'd finish this, but frankly...' and stop there."
        pdw_ode: Ode sees what you are doing, and Mother Gullet's tadpoles will be at the investiture. No. The first one. We round up.
    pdw_ode: And the ending. Ode had meant to close on the Green. The lilies. "Forty lilies on the water..." and there Ode stops every time, big-folk, because forty went down and three came to stand on them, and an ode is meant to be glad.
    choice
      "Leave the empty lilies out. It's a celebration."
        pdw_ode: "Forty lilies on the water, / bright as any... Mayor's daughter." Glad. Round. It says nothing at all, and it will be over quickly, and they will clap.
        pdw_ode: Thank you. It is a perfectly good ode. Ode will be able to forget it by supper, which is the mark of the form.
        gold 300
        xp 300
        quest pdw_poem 100
      "Put them in. All thirty-seven."
        set pdw_ode_true
        pdw_ode: Put them...
        * He sits up. He writes for some time, crossing nothing out. When he reads it, he does not use his reciting voice.
        pdw_ode: "Forty lilies on the water. / Three of us came down to stand. / Whoever you were, we laid your places. / We did it without thinking. We do it every year. / That is how you know that you were dear."
        pdw_ode: It doesn't rhyme. Well, "year" and "dear", at the end, by accident.
        pdw_ode: Ode has written sixty poems about eels. This is the first one that is about something. They will not clap, will they. They will stand there with their hats off.
        if party nib
          nib: They'll stand there. And then one of the tadpoles will ask who it's about, and somebody will have to say "we don't know", out loud, in front of everyone. That is worth more than clapping. Read it slow.
        pdw_ode: Take this. Ode's thinking-ring. It has never worked for Ode. Perhaps it wants a wearer who already thinks.
        give ring_wit
        xp 500
        quest pdw_poem 100
      "Let me think about it."
        pdw_ode: Think quickly. Ode can feel a rhyme for "daughter" coming on and he is afraid of it.
  elif pdw_ode_true
    pdw_ode: Ode read it at the Green. Nobody clapped. Dame Plinth said three names, big-folk. Out of nowhere. Three names nobody knew, and then she cried and could not say why, and Glub wrote them in his hat.
    pdw_ode: Ode is writing another. It is slower, this way. You have to mean it, and meaning it takes all day.
  else
    pdw_ode: They clapped. "Bright as any Mayor's daughter." The Mayor has no daughter. Nobody minded. Ode is told it was very suitable.

[npc pdw_nettle]
name = Nettle
sprite = char.murkin_a
face = face.folk.murkin_a.3
script:
  pdw_nettle: Nettle smokes the eels Brolly herds. Brolly has the romance of it. Nettle has the smell.
  if q.pdw_heron >= 20 and !pdw_heron_killed
    pdw_nettle: You sent Stiltshanks off without killing him. Good. That bird ate a marsh lurker whole in front of Nettle once, and looked round for another. You do not shoot your watchdog for stealing sausages.
  elif pdw_heron_killed
    pdw_nettle: Stiltshanks is dead, Brolly says. Brolly is pleased. Brolly was asleep last night when the lurkers came nosing at the pens. Nettle was not.
  choice
    "Whose is the second apron?"
      pdw_nettle: The... on the hook? That is the spare.
      pdw_nettle: No. It is not the spare; the spare is in the chest. That one is somebody's. It is worn through at the left pocket, where a left-handed frog would keep the gutting-knife. Nettle is right-handed. Brolly could not gut a herring.
      pdw_nettle: Nettle hangs it back up every washday. Fancy that. Nettle had never once looked at what her hands were doing.
    "How's trade?"
      if !pdw_jump_done
        pdw_nettle: Stopped dead. Nothing may leave the town without the Mayor's mark, and there is no Mayor. There is a monk who came for three barrels and has been eating at Gullet's ever since. He has gone up a robe.
      else
        pdw_nettle: Moving again. Three barrels to the Abbey, six to Port Sable. The monks pay prompt. They say it is because they know exactly how long everyone has.
    "Good day."

[npc pdw_gullet]
name = Mother Gullet
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  pdw_gullet: Pies! Fly, eel, fly-and-eel, and the Mystery, which is fly. Gullet has fed this town for sixty years and buried none of it.
  if pdw_jump_done
    pdw_gullet: A tadpole came through Gullet's roof on Jump Day. Gullet has left the hole. It lets the steam out and it is a talking point.
  choice
    "I'll buy."
      shop pdw_pies
    "What goes in the fly pie?"
      pdw_gullet: Love.
      pdw_gullet: And flies. Mostly flies. But Gullet catches each one personally and is sorry about it, which is more than a butcher can say.
    "Not hungry."
      pdw_gullet: Nobody is, until the lid comes off.
  if party nib
    nib: Mother Gullet. It is Nib. Nib owes you for... several pies.
    pdw_gullet: Forty-one pies, a dish, and the dish's lid. Gullet kept the tally. Gullet also kept your supper warm, the first year, in case. Sit down. You are thin. You were always thin, but you used to be thin on purpose.
    nib: Nib has been travelling.
    pdw_gullet: Gullet did not ask. Eat.
    if !pdw_gullet_fed
      set pdw_gullet_fed
      give pdw_fly_pie 2

[npc pdw_pie_eater]
name = Gulp
sprite = char.murkin_b
face = face.folk.murkin_b.0
script:
  pdw_pie_eater: Gulp is in training. The Pie-Eating is the day after Jump Day, and Jump Day has lasted eleven days, so Gulp has been in training for eleven days.
  if pdw_jump_done
    pdw_pie_eater: And now it is tomorrow! The Pie-Eating! Gulp cannot face it. Gulp has peaked. An athlete knows.
  else
    pdw_pie_eater: Gulp may have overtrained. Gulp cannot see his own feet. Gulp is not certain they are still his.

[npc pdw_minder]
name = Old Wick, the Lantern-Minder
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if !pdw_wick_met
    set pdw_wick_met
    * The hut is dim, and warm, and smells of lamp-oil. An old Murkin is trimming a wick with a pair of scissors made for a smaller hand than his.
    pdw_minder: A lamplighter. Wick can tell. You looked at the lamp before you looked at Wick. Sit. We are the same trade, you and Wick, only your lamps stay where you put them.
  pdw_minder: Wick minds the Lantern Cousins. Twenty-nine bowls on the west pier at dusk, washed at dawn. They do not eat. The bowls are empty in the morning all the same.
  if pdw_hat_lied and q.pdw_hat >= 100
    pdw_minder: Glub says to stop the bowls. Says the monks have read them, they are at rest. Wick put out no bowls last night.
    pdw_minder: They came anyway. They stood where the bowls go. All night, big-folk, in a row, like tadpoles kept in after school. Wick does not know who told Glub what. Wick is putting the bowls out again and Glub may fine him.
  choice
    "What are they, really?"
      pdw_minder: Wick has minded lights for seventy years. A flame is a thing that is going out and has not finished. That is what they are. Wick does not need a harder word.
      if party nib
        nib: Wick. Did one ever come from the south water? Past the heron-flats. From a place with a bell.
        pdw_minder: The Cousins are twenty-nine and they are all Puddlewick; Wick knows their gait. But some nights there are lights far out south, a great many, where no village is. They do not come in. Wick puts a bowl on the south post for them anyway. It is a long way to walk for nothing.
        nib: ...Nib will pay for that bowl. From now on. Nib will send it. Tell nobody.
    "Do you have any wisp-wax?" if q.mab_candle == 10
      pdw_minder: Wax? Aye. They leave it on the rims of the bowls. Wick has a crock of it. Wick always thought of it as... well. When a guest cannot pay, a decent guest leaves something.
      pdw_minder: What does a big-folk want it for?
      choice
        "The monks want it for reading-candles."
          pdw_minder: To read the dead by. By the light of them that are not dead and not read. Hm.
          pdw_minder: Wick will give it. It is not Wick's to keep; it was left, and left things are for passing on. But tell the chandler what he is burning. A frog should know what is in his lamp.
        "A chandler asked. I don't know that he should have it."
          pdw_minder: Then you have thought further than he has. Take it, and take your doubt along with it; let him look at both.
      give fen_wisp_wax 3
      quest mab_candle 20
    "Good night, Wick."
      pdw_minder: Mind the step. It is lit, but it is lit for people shorter than you.
