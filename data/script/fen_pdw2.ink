# Puddlewick: indoors. The inn, the shops, the Lily Hall, the school, the poet.

[npc pdw_innkeeper]
name = Mam Lull
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if !pdw_lull_met
    set pdw_lull_met
    pdw_innkeeper: This is the Sinking Feeling. It is an inn. It is also sinking, a thumb a year. The rooms that were upstairs in Lull's mother's day are the cellar now. When the bottom floor gets wet, we build a new one on top.
  elif pdw_mayor == 1
    pdw_innkeeper: Your Dampness! The Mayor's bed is ready. It is the same as the other beds, but Lull has put a lily on it.
  else
    pdw_innkeeper: Back again. Mind the third stair, it is loose.
  choice
    "A bed for the night." if pdw_mayor != 1
      inn 40
    "Does anyone play cards?"
      pdw_innkeeper: Mother Lily plays Blot on the big lily-pad. She eats while she plays.
      cards lily
    "The Mayor's bed, then." if pdw_mayor == 1
      pdw_innkeeper: Five gold for the washing.
      inn 5
    "What's the talk?"
      if !pdw_jump_done
        pdw_innkeeper: Eleven days of Jump Day. Lull has sold a lot of ale to people waiting. If you can jump, do not hurry on Lull's account.
      elif q.mq06 < 100
        pdw_innkeeper: The Abbey bought more candles than ever this season, the chandler's boy says, but they read fewer dead. Lull does not know what to make of that.
      else
        pdw_innkeeper: Carters say the road east is full of soldiers, and none of them come back. Lull has bought extra flour, just in case.
      pdw_innkeeper: We have forty mugs on the rail, each with somebody's mark on the handle. Lull washes all forty every night, but only about a dozen are ever used. Lull's mother did the same.
    "Nothing."
  if party nib
    nib: Is there still a loose board behind the third barrel? Nib is only curious.
    pdw_innkeeper: Lull nailed it down. Then Lull found four spoons and the Mayor's seal under it. So now Lull leaves it loose, to see what turns up next.

[npc pdw_croon]
name = Croon the Balladeer
sprite = char.bard
face = face.folk.bard.3
script:
  pdw_croon: Croon sings for his supper. When the supper is eel, Croon sings a short one.
  choice
    "Sing something."
      pdw_croon: "The Ballad of the Forty Jumpers." Every tadpole knows it.
      pdw_croon: "First came Glub with his legs of green, / the longest leap that the fen had seen. / Then came..."
      pdw_croon: "Then came..."
      * He stops singing, but his fingers play on, verse after verse. The crowd in the inn hums along happily, without any words. Then:
      pdw_croon: "...and last came Plinth, as slow as tar, / and that is who the jumpers are!"
      pdw_croon: Thirty-seven verses in the middle have no words. They never have. Croon does not know why.
      if party nib
        nib: Nib knows a verse of that. Nib knows the twenty-third. "Then came Old Marl of the Lower Lilies, / who jumped in two of his brother's..." It's a bit rude.
        pdw_croon: That fits. That fits exactly. Where did you get it?
        nib: From a frog who jumped in his brother's trousers. Write it down, singer, before it is lost.
    "Do you take requests?"
      pdw_croon: Croon does, if you pay him.
    "Another time."

[npc pdw_bask]
name = Hesk Arrowood
sprite = char.guard
face = face.folk.guard.0
script:
  pdw_bask: I'm Hesk, from the Wayfarers' Lodge in Port Sable. I'm here to hunt mire hydras. Right now I'm having a rest.
  choice
    "What should I know about the fen?"
      pdw_bask: Don't trade blows with the toad knights. Break their guard, or use magic. Bog mothers heal the monsters next to them, so kill the mother first.
      pdw_bask: Will-o'-lanterns put you to sleep, and then their friends attack. Give a wakeful pin to whoever does your healing. And the hydra has three heads. Use frost on it.
    "And the Sunken Library?"
      pdw_bask: The Lodge doesn't post bounties there. The things inside aren't beasts. They're made from people's regrets.
      pdw_bask: A lad from our chapter went down there for a dare. He came up next morning without a scratch. Then he went straight home to Gullsworth to say sorry to his brother, for something that happened when they were nine.
    "Rest well."
      pdw_bask: I plan to.

[npc pdw_dab]
name = Dab
sprite = char.merchant
face = face.folk.merchant.0
script:
  pdw_dab: Dab's Dry Goods. Mostly. Dab had to add the "Mostly" after the flood.
  choice
    "Let's see the goods."
      shop pdw_general
    "Why 'mostly'?"
      pdw_dab: Everything here was dry when it came in. Then it gets damp. Dab sells a lot of tea that has already made itself.
    "Nothing today."
  if q.mq06 >= 50 and q.mq06 < 80
    pdw_dab: Going to the Library? Take smelling salts and take ink. People come back from there very upset. Dab has nothing for that.

[npc pdw_dab_son]
name = Little Dab
sprite = char.child_m
face = face.folk.child_m.3
script:
  pdw_dab_son: Little Dab is counting the stock. Da says count everything twice. Little Dab counts it once and says the number twice.
  pdw_dab_son: We have forty hooks for customers' coats. Little Dab asked why forty. Da said "because that's everybody in town". But it isn't. Then he went and sat in the back.

[npc pdw_hook]
name = Hook
sprite = char.smith
face = face.folk.smith.3
script:
  pdw_hook: I'm Hook. Hook sells weapons. Scale sells armour on the other side, and she likes to argue.
  choice
    "Weapons."
      shop pdw_weapons
    "What argument?"
      pdw_hook: Whether it is better to hit first or not get hit. We have been married thirty years. Hook says hit first. Scale is wrong.
    "Just looking."
  if party brakka
    brakka: You have a forge on a FLOATING floor? What do you do when it rocks?
    pdw_hook: The anvil hangs on chains from the roof. It swings a bit. You learn to hit where it is going to be.
    brakka: Ha! That's either genius or madness. I'll take two of whatever you made that way.

[npc pdw_scale]
name = Scale
sprite = char.murkin_a
face = face.folk.murkin_a.0
script:
  pdw_scale: I'm Scale. Scale sells coats, plate and wards. Hook will have told you to hit first. Hook has been to the bone-setter eleven times.
  choice
    "Armour."
      shop pdw_armour
    "What wards do you recommend?"
      pdw_scale: For the fen at night, a Dusk ward. The lanterns and the ghosts all use Dusk magic. For the Library, take something against Rime. It is very cold in the deep rooms.
    "Just looking."

[npc pdw_clerk]
name = Clerk Quillet
sprite = char.murkin_b
face = face.folk.murkin_b.1
script:
  if !pdw_jump_done
    pdw_clerk: Eleven days! Quillet has four hundred licences, nine disputes and a wedding, and they all need the Mayor to sign. And there is no Mayor! There is only Glub, standing on a bank looking at lilies!
    pdw_clerk: If you want to complain, write it down and put it on that pile. Quillet has stopped letting people in.
  elif pdw_mayor == 1
    pdw_clerk: Your Dampness. Sign here. And here. And here. No, Deputy Glub cannot sign this one. It is a complaint about how much work Deputy Glub has. It is from Deputy Glub.
  else
    pdw_clerk: Everything is signed and filed. Puddlewick has a Mayor again, and Quillet can sleep.
  pdw_clerk: The rolls? They say forty households. Quillet collects tax from eleven. The other lines are blank, but the total is right every year, to the penny. Quillet does not like to think about it.

[npc pdw_archivist]
name = Old Mumble
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  pdw_archivist: Mumble looks after the boards. Every Mayor since the first Jump is on them. See there: Brackwater the Leaper. And Lady Ooze, who won by drowning the others. There was no rule against it then.
  choice
    "Why is Glub 'the Ninth'?"
      pdw_archivist: A Mayor gets a number for every Jump he wins. Glub the First was a lively frog. He had a fine leap, and a big supper for everyone after.
      pdw_archivist: Around Glub the Third the suppers got smaller. Mumble has the bills. Forty plates, then forty plates, then twelve. But Mumble remembers the hall being full that year too. It makes no sense.
    "Has a stranger ever won?"
      if pdw_won
        pdw_archivist: Once. Mumble is looking at them. Mumble has already carved the board. It is a bit crooked, because Mumble was laughing.
      else
        pdw_archivist: Never. A heron won once, by accident, in the year of the high water. It was Mayor for a whole year. It was not the worst we have had.
    "I'll let you work."

[script pdw_ode_read]
script:
  * ODES, MOSTLY DAMP, by Ode-to-Mud. The first page:
  * "O Moon! Thou art so very round. / Thou hangest there without a sound. / If thou wert cheese, as some suppose, / the mice would... reach thee, I suppose."
  * The second page is a list of sixty words that rhyme with "eel". He uses all of them later in the book.
  * On the last page, in a different ink, it says: "There was a reading at my house every Rest-day. I put out twelve chairs. I do not know who sat in them. I am sure they were kind about the poems."

[npc pdw_teacher]
name = Miss Wade
sprite = char.murkin_a
face = face.folk.murkin_a.1
script:
  pdw_teacher: Miss Wade keeps the Tadpole School. We teach letters, numbers, leaping, and manners. Good manners means we do not say "I".
  choice
    "Why not?"
      pdw_teacher: Because it is a lonely word. If you say "Wade is cold", you sound like one of many, and someone may fetch Wade a shawl. The big-folk say "I" all day long, and then they wonder why they are lonely.
      pdw_teacher: A Murkin says "I" perhaps three times in a life. At a wedding. At a grave. And one more time, that nobody plans. If you ever hear it, do not make a joke.
    "How many pupils?"
      pdw_teacher: Three. And there are thirty-seven more desks in the loft. Wade dusts them.
      pdw_teacher: Wade calls the register every morning. All forty lines. Only three answer. But forty is the right length for it. Wade is quite sure of that, and does not know why.
    "Carry on."
  if party saffi
    saffi: Your grammar is fascinating. You never use the first person at all! What do you do when you want to make a wish?
    pdw_teacher: We wish for everyone, dear.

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
  pdw_tad_b: Minnow knows a song! A pedlar taught it to Minnow's da, and a funny frog in a coat taught it to the pedlar. It goes:
  pdw_tad_b: "Forty houses on the lily, / every one of them was silly! / One had a door that would not shut, / one had a goat, one had a... but-"
  pdw_tad_b: Then you clap, and then there is a bell. DONG. Minnow likes the bell best.
  if party nib
    * Nib stands very still. A small frog is singing the song about his village. She has two things wrong, but she sings it with all her heart.
    nib: ...It's "one had a goose". Not a goat. Goose, then "loose", then you clap.
    pdw_tad_b: Goose! That is BETTER! Does the funny frog know more?
    nib: Thirty-nine verses more. Sit down. Nib is going to teach you the one about the house with the bell. And you must teach it to everybody you ever meet. That is an order, from a friend of the Mayor.
    if !pdw_song_taught
      set pdw_song_taught
      * It takes a while, and nobody hurries him. By the end three tadpoles and a schoolmistress know all the houses of the Lower Lilies by name. They think it is only a silly song. That is what he wants.
      xp 300

[npc pdw_tad_c]
name = Bubble
sprite = char.child_m
face = face.folk.child_m.3
script:
  if night
    pdw_tad_c: Bubble is not allowed out. Bubble followed a lantern last week, right to the end of the pier. It was not scary. It went slowly so Bubble could keep up. Bubble thinks it had children once.
  else
    pdw_tad_c: Is it true big-folk cannot breathe through their skin? Not even a bit? Then how do you know when it is going to rain?

[npc pdw_ode]
name = Ode-to-Mud
sprite = char.bard
face = face.folk.bard.1
script:
  if q.pdw_poem == 0
    * A Murkin in an ink-stained scarf is lying on his back in a heap of paper, with one arm over his eyes.
    pdw_ode: Go away. Ode is writing. Ode is the Poet of Puddlewick, and he must finish his ode for the new Mayor. Ode has the first line, and it is a GOOD line. He has nothing after it.
    pdw_ode: Wait. You have ears. Ode will read, and you will help him choose the next line. If it is bad, Ode will say it was your idea.
    quest pdw_poem 10
  if q.pdw_poem == 10
    set pdw_ode_score 0
    pdw_ode: The first line! "O Puddlewick, O Puddlewick..." And then?
    choice
      "'...thy mud is deep, thy mud is thick.'"
        pdw_ode: True. A tadpole could have written it. But it will do for the chorus.
      "'...thy houses lean, thy eels are quick.'"
        add pdw_ode_score 1
        pdw_ode: Oh, that has two things in it! The leaning houses AND the eels! Ode would never have dared to put two things in one line. Ode loves it.
      "'...thy poet's feeling rather sick.'"
        add pdw_ode_score 1
        pdw_ode: ...That is honest, at least. Ode is keeping it.
    pdw_ode: Now the Mayor. "All hail the frog who wears the bucket..."
    choice
      "'...who saw the lily-pad and... took it.'"
        pdw_ode: It nearly rhymes. That is good enough for Puddlewick.
      "'...he had his chance to quit, and stuck it.'"
        add pdw_ode_score 1
        pdw_ode: Stuck it. Yes. Glub did not want the job, and he did it for nine years. That is very good.
      "'...I'd finish this, but frankly...' and stop there."
        pdw_ode: Ode sees what you are doing. There will be tadpoles listening. No. We will take the first one.
    pdw_ode: And the ending. Ode wants to end with the lilies. "Forty lilies on the water..." and there Ode always gets stuck. Forty lilies went out, and only three of us came to jump. That is sad, and an ode should be happy.
    choice
      "Leave the empty lilies out. It's a celebration."
        pdw_ode: "Forty lilies on the water, / bright as any... Mayor's daughter." It is happy, and it doesn't mean anything. They will clap.
        pdw_ode: Thank you. It is a perfectly good ode. Ode will have forgotten it by supper.
        gold 300
        xp 300
        quest pdw_poem 100
      "Put them in. All thirty-seven empty ones."
        set pdw_ode_true
        pdw_ode: Put them...
        * He sits up and writes for some time. Then he reads it aloud, quietly.
        pdw_ode: "Forty lilies on the water. / Three of us came down to stand. / Whoever you were, we laid your places. / We do it every year, and don't know why. / We think that we must miss you."
        pdw_ode: It doesn't rhyme.
        pdw_ode: Ode has written sixty poems about eels. This one is better. They will not clap, will they? They will stand there with their hats off.
        if party nib
          nib: Yes. And then one of the tadpoles will ask who it's about, and somebody will have to say "we don't know", out loud, in front of everyone. That's good. Read it slowly.
        pdw_ode: Take this. It is Ode's thinking-ring. It has never worked for Ode.
        give ring_wit
        xp 500
        quest pdw_poem 100
      "Let me think about it."
        pdw_ode: Think quickly. Ode can only think of "daughter", and he does not like it.
  elif pdw_ode_true
    pdw_ode: Ode read it at the Green. Nobody clapped. Then Dame Plinth said three names. Nobody knew them. She cried, and could not say why. Glub wrote them down in his hat.
    pdw_ode: Ode is writing another. It takes longer, this way.
  else
    pdw_ode: They clapped. "Bright as any Mayor's daughter." The Mayor has no daughter, but nobody minded.

[npc pdw_nettle]
name = Nettle
sprite = char.murkin_a
face = face.folk.murkin_a.3
script:
  pdw_nettle: Nettle smokes the eels that Brolly herds. It is smelly work.
  if q.pdw_heron >= 20 and !pdw_heron_killed
    pdw_nettle: You sent Stiltshanks off without killing him. Good. Nettle once saw that bird eat a marsh lurker whole. He keeps them away from here.
  elif pdw_heron_killed
    pdw_nettle: Stiltshanks is dead, Brolly says. Brolly is pleased. But last night the lurkers came to the pens. Brolly was asleep. Nettle was not.
  choice
    "Whose is the second apron?"
      pdw_nettle: The... on the hook? That is the spare.
      pdw_nettle: No. The spare is in the chest. That one is somebody's. It is worn through at the left pocket, where a left-handed frog would keep a knife. Nettle is right-handed, and Brolly never helps with the gutting.
      pdw_nettle: Nettle washes it every washday and hangs it back up. Nettle never asked herself why.
    "How's trade?"
      if !pdw_jump_done
        pdw_nettle: Nothing may leave the town without the Mayor's signature, and there is no Mayor. A monk came for three barrels, and he has been eating at Gullet's ever since. He is getting fat.
      else
        pdw_nettle: Moving again. Three barrels to the Abbey, six to Port Sable. The monks always pay on time.
    "Good day."

[npc pdw_gullet]
name = Mother Gullet
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  pdw_gullet: Pies! Fly, eel, fly-and-eel, and the Mystery, which is fly. Gullet has fed this town for sixty years, and nobody has died of it.
  if pdw_jump_done
    pdw_gullet: A tadpole came through Gullet's roof on Jump Day. Gullet has left the hole. It lets the steam out.
  choice
    "I'll buy."
      shop pdw_pies
    "What goes in the fly pie?"
      pdw_gullet: Love.
      pdw_gullet: And flies. Mostly flies.
    "Not hungry."
      pdw_gullet: Come back when you are.
  if party nib
    nib: Mother Gullet. It is Nib. Nib owes you for... several pies.
    pdw_gullet: Forty-one pies, a dish, and the lid of the dish. Gullet kept count. The first year, Gullet kept your supper warm too, in case you came. Sit down. You are too thin.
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
  pdw_pie_eater: Gulp is in training. The Pie-Eating is the day after Jump Day. Jump Day has lasted eleven days, so Gulp has been in training for eleven days.
  if pdw_jump_done
    pdw_pie_eater: And now the Pie-Eating is here! Gulp cannot face it. Gulp is full.
  else
    pdw_pie_eater: Gulp may have trained too much. Gulp cannot see his own feet.

[npc pdw_minder]
name = Old Wick, the Lantern-Minder
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if !pdw_wick_met
    set pdw_wick_met
    * The hut is dim and warm, and smells of lamp-oil. An old Murkin is trimming a wick with a small pair of scissors.
    pdw_minder: A lamplighter. Wick can tell, because you looked at the lamp first. Sit. Wick looks after lights too, but his move about.
  pdw_minder: Wick looks after the Lantern Cousins, the lights on the lake. He puts out twenty-nine bowls on the west pier at dusk, and washes them at dawn. Nobody sees them eat, but the bowls are always empty in the morning.
  if pdw_hat_lied and q.pdw_hat >= 100
    pdw_minder: Glub says to stop the bowls. He says the monks have read the names, and they are at rest. So Wick put out no bowls last night.
    pdw_minder: They came anyway. They stood in a row where the bowls should be, all night. Wick does not know who told Glub that story. It isn't true. Wick is putting the bowls out again, whatever Glub says.
  choice
    "What are they, really?"
      pdw_minder: Wick thinks they are people. Something has happened to them, and they are nearly gone. But not quite.
      if party nib
        nib: Wick. Did one ever come from the south water? Past the heron-flats. From a place with a bell.
        pdw_minder: No. There are twenty-nine Cousins, and they are all from Puddlewick. Wick knows how they walk. But some nights there are lights far out south, a great many, where there is no village. They never come in. Wick puts a bowl on the south post for them anyway.
        nib: ...Nib will pay for that bowl. From now on. Nib will send the money. Tell nobody.
    "Do you have any wisp-wax?" if q.mab_candle == 10
      pdw_minder: Wax? Aye. They leave it on the rims of the bowls. Wick has a pot full of it. Wick always thought it was their way of saying thank you.
      pdw_minder: What does a big-folk want it for?
      choice
        "The monks want it for reading-candles."
          pdw_minder: To read the dead by. But the Cousins are not dead, and nobody can read for them. Hm.
          pdw_minder: Wick will give it to you. But tell the chandler where it comes from. He should know what he is burning.
        "A chandler wants it. I'm not sure he should have it."
          pdw_minder: Wick is not sure either. Take it, and tell him where it comes from. Then he can decide.
      give fen_wisp_wax 3
      quest mab_candle 20
    "Good night, Wick."
      pdw_minder: Mind the step. It is lit, but the lamp is hung for people shorter than you.
