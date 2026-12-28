# Puddlewick: arrival, the Jump, the Mayor and his hat.

[script pdw_enter]
script:
  if !pdw_seen
    set pdw_seen
    * The road ends half a mile out and a walkway of planks begins. Puddlewick stands on four hundred legs in black water. Every house is a little crooked, and the whole town leans to the west.
    * Somewhere a great many frogs are singing, all slightly different tunes.
    if party nib
      nib: Smell that? Mud, eel-smoke, somebody's washing. Nib has not smelled a proper town like this for years.
      nib: Some advice, and it's free. Step on the grey planks. The green ones are rotten.
    if party corwin
      corwin: A town on stilts. Thirty years a soldier, and I wouldn't know how to besiege it. I'd wait for it to fall over.
    if party brakka
      brakka: No foundations! Not ONE! By Thale's knot, how is it still standing?
  if q.mq06 == 0
    if plume_leaf or plume_stone or plume_dawn or plume_tides
      run pdw_arrival

[script pdw_arrival]
script:
  title "Chapter Six" "The Moon Reads You"
  set chapter 6
  * There were five names on Hesper Lune's list. The next is the Plume of Dusk, another feather pen of the gods. The Ashen Monks have it, on an island in the Gloamfen, where they keep the lists of the dead.
  * People say nobody has ever dared to rob them.
  if party saffi
    saffi: I've read about the Gloamfen. The Moon Abbey is on an island, and the only road to it is made of lilies. Real ones. And the Murkin decide who may use it.
  if party elowen
    elowen: That is Morrow's house. My people do not come here. We mourn our dead for a hundred years. The monks read a life once and put it away. It has always seemed too quick to us.
  if party nib
    nib: The Abbey! Oh, Nib knows the Abbey. Nib sold the monks a relic once, the toe of Saint Somebody. It turned out to be from a goat. Nib was asked not to come back.
  if pdw_jump_done
    quest mq06 30
  else
    quest mq06 10

[npc pdw_glub]
name = Mayor Glub the Ninth
sprite = char.glub
face = face.glub
script:
  if !pdw_jump_done
    run pdw_glub_before
  elif q.pdw_hat == 20
    run pdw_hat_end
  else
    run pdw_glub_after

[script pdw_glub_before]
script:
  if !pdw_met_glub
    set pdw_met_glub
    * An old bronze-coloured Murkin stands at the water's edge in a hat too big for him. He is looking at the lilies and seems worried.
    pdw_glub: Big-folk on the Green, on Jump Day! Glub is honoured. Glub would take his hat off to you, but the hat stays on. There are things in it.
    pdw_glub: Glub the Ninth, Mayor of Puddlewick. Whoever jumps furthest is Mayor, and Glub has won nine years in a row. Glub only meant to do it once.
    pdw_glub: Here is the trouble, in a rhyme, as is proper. "A Jump wants three to jump against the Mayor: / two have come, and one more is... not there."
    pdw_glub: It doesn't quite rhyme. It has been Jump Day for eleven days now. We need one more jumper to finish. Until then there is no Mayor, and nobody in Puddlewick can sign anything, not even an eel-licence.
    if q.mq06 >= 10
      pdw_glub: And you want to go to the Abbey, Glub can see it. For that you need the Mayor's token to walk the lily-road. And there is no Mayor to give it until the Jump is done.
    pdw_glub: But there is an old rule. Anyone standing on the Green on Jump Day may jump. Anyone. It does not say "frog". Glub has read it twice.
    if q.mq06 == 10
      quest mq06 20
  else
    pdw_glub: Still one jumper short. Will the big-folk jump?
  choice
    "I'll jump."
      set pdw_jumper 1
      run pdw_contest
    "Nib will jump." if party nib
      nib: Nib WILL? Nobody asked Nib! Nib accepts. Stand back, everyone, and somebody hold Nib's sparkles. Not you.
      set pdw_jumper 2
      run pdw_contest
    "Forty lilies. Three jumpers?"
      pdw_glub: Forty lilies, yes. Always forty. One each.
      pdw_glub: ...
      pdw_glub: Glub put them out himself this morning, like every year. Glub didn't count. Glub's hands just knew it was forty.
      pdw_glub: Then only three of us came down to jump. And nobody said anything about it. That is what worries Glub. We are people who talk about everything.
    "Who am I up against?"
      pdw_glub: Dame Plinth, who is a hundred and two and only entered to be polite. Young Tadwick, who is eleven and jumps like a flea, but can't land.
      pdw_glub: And Glub. Glub would be very glad if somebody beat him. Do not say Glub said so.
    "Not yet."
      pdw_glub: No hurry. It has been Jump Day for eleven days already.

[script pdw_contest]
script:
  set pdw_margin 0
  if pdw_jumper == 2
    scene hero 25,7
    scene here pdw_nib_jumps 22,7
  else
    scene hero 22,7
  * The news goes round Puddlewick fast. Doors bang. Two hundred pairs of webbed feet come running over the planks.
  scene here pdw_crowd_1 20,6
  scene here pdw_crowd_2 22,6
  scene here pdw_crowd_3 25,6
  scene here pdw_crowd_4 28,6
  scene here pdw_crowd_5 21,5
  scene here pdw_crowd_6 23,5
  scene here pdw_crowd_7 26,5
  scene here pdw_crowd_8 28,5
  scene here pdw_brolly 21,13
  scene come pdw_dredge 26,13
  pdw_mogg: JUMP DAY! Jump Day at LAST! Mogg has the book, Mogg has the bell, and Mogg has a sore throat from eleven days of saying "any moment now"!
  pdw_mogg: The roll of jumpers! Answer to your lily! Lily one: GLUB, the Ninth of that name!
  pdw_glub: Here.
  pdw_mogg: Lily two!
  * Nobody answers. Mogg waits a moment. Then he turns the page.
  pdw_mogg: Lily three! ... Lily four! ... Lily five: DAME PLINTH!
  pdw_plinth: Here, and wishing she wasn't.
  * It takes a long time. There are forty lilies, and for most of them nobody answers. Mogg waits every time. The crowd stands with their hats off, and nobody seems to know why.
  if pdw_jumper == 2
    pdw_mogg: ...Lily thirty-nine! ... And lily forty goes to a stranger, by the old rule of the Green! Your name and where you're from, stranger!
    nib: NIB! Thief, singer, and Greatest Jumper of the Lower Lilies!
    pdw_mogg: The Lower Lilies. Is that a place?
    * It is very quiet on the bank.
    nib: ...It's a figure of speech. Ring your bell, bell-frog.
  else
    pdw_mogg: ...Lily thirty-nine! ... And lily forty goes to a stranger, by the old rule of the Green! Your name and trade, stranger!
    choice
      "{wren}. Lamplighter."
        pdw_mogg: A LAMPLIGHTER! Long legs and no webs! Mogg is giving nine to one against, and that is Mogg being kind!
      "{wren}. I've never jumped for office before."
        pdw_mogg: There's a first time for everyone! Nine to one against, and a dry towel for after!
      "Just ring the bell."
        pdw_mogg: A jumper of few words! Very well!
    if party corwin
      corwin: Lamplighter. If you drown in an election for Mayor, I'm not the one explaining it to the Princess.
    if party saffi
      saffi: Bend your knees. Swing your arms. Jump at an angle of forty-five degrees. I've never jumped over anything in my life, but the mathematics is perfectly clear.
    if party elowen
      elowen: Do not look at the far lily. Look at a spot just past it. That is how I aim an arrow.
    if party brakka
      brakka: Give it some WELLY! If you sink, sink like you MEANT it!
    if party nib
      nib: Nib could have done this for you. Nib is only saying. Nib will be over here, on the bank.
  * The bell rings. ROUND ONE: the Hop. There are three lilies to choose from. The near one is as broad as a table. One is far away. The small one on the left seems to have eyes.
  choice
    "The near lily. That's the safe one."
      if pdw_jumper == 2 or rand < 95
        add pdw_margin 1
        run pdw_to_near
        * A dry landing. The crowd claps politely.
      else
        run pdw_to_near
        run pdw_splash
        * The near lily has tipped over.
        pdw_mogg: IN! In off the near lily! Mogg has not seen that since Mogg's own wedding!
    "The far lily."
      if pdw_jumper == 2 and rand < 85 or pdw_jumper != 2 and rand < 65
        add pdw_margin 2
        run pdw_to_far
        * The far lily dips, but it holds. The crowd cheers.
        pdw_plinth: Hm! Good knees. Like a heron.
      else
        run pdw_to_short
        run pdw_splash
        * The water of Puddlewick is very cold.
        pdw_mogg: SHORT! Just short! Fish the jumper out! There are two rounds to go!
    "The small lily with the eyes."
      if pdw_jumper == 2 and rand < 65 or pdw_jumper != 2 and rand < 40
        add pdw_margin 3
        run pdw_to_small
        * The small lily does not even rock. The crowd goes silent, and then it goes mad.
        pdw_mogg: THE WIDOW'S LILY! On the FIRST HOP! Mogg is ruined! Mogg is DELIGHTED and RUINED!
      else
        run pdw_to_small
        run pdw_splash
        * That was not a lily. It was a turtle, and it swims away.
        pdw_mogg: IN! Oh, in to the ears! Never trust a lily with a face, stranger! We teach the tadpoles that first!
  add pdw_margin -1
  run pdw_to_bank
  scene leap pdw_glub 23,9
  scene leap pdw_plinth 20,9
  * Glub is neat and tired. Dame Plinth takes her time.
  scene leap pdw_tadwick 32,2
  scene hide pdw_tadwick
  * Tadwick has jumped over all three lilies and the bank. He has to be fetched down from the roof of the Pie-House.
  if pdw_jumper == 2
    nib: Eleven years old and can't stop. Nib was just like that.
  scene leap pdw_plinth 20,7
  scene leap pdw_glub 23,7
  scene here pdw_tadwick 28,7
  * The bell rings. ROUND TWO: the Long Leap, from bank to bank across the Green. The run-up matters most.
  choice
    "Crouch, count to three, go."
      if pdw_jumper == 2 or rand < 95
        add pdw_margin 1
        run pdw_to_over
        * Done by the book.
      else
        run pdw_to_side
        run pdw_splash
        * On "three" a dragonfly landed on the jumper's nose.
    "Run at it and jump hard."
      if pdw_jumper == 2 and rand < 85 or pdw_jumper != 2 and rand < 65
        add pdw_margin 2
        run pdw_to_over
        * A hard landing, but it is the far bank.
        pdw_mogg: A LEAP! A proper leap! Mogg is changing the odds!
      else
        run pdw_to_near
        run pdw_splash
        * The legs got tangled. The splash wets the first three rows, who love it.
    "Shut your eyes and think of home."
      if pdw_jumper == 2 and rand < 65 or pdw_jumper != 2 and rand < 40
        add pdw_margin 3
        if pdw_jumper == 2
          * Nib shuts his eyes and thinks of home.
          run pdw_to_over
          * He lands in somebody's washing. He keeps his eyes shut for a moment longer.
        else
          * Eyes shut. {wren} thinks of a lamp on a village green, and a cupboard that smelled of oil.
          run pdw_to_over
          * Nobody on the Green has ever seen anyone without webbed feet leap that far.
      else
        run pdw_to_crowd
        pdw_mogg: Wrong way! A good try, but the wrong way! Somebody help my cousin up!
  run pdw_to_bank
  if rand < 55
    add pdw_margin -2
    scene leap pdw_glub 23,13
    * Glub lands where he has landed for nine years. There is a worn place on the bank.
  else
    add pdw_margin -1
    scene leap pdw_glub 23,12
    * Glub's leap is a full hand short of the worn place on the bank where he has landed for nine years. He looks at the gap. Nobody else seems to have noticed.
  scene leap pdw_glub 23,7
  * The bell rings. ROUND THREE: the High Croak. Half the points are for height. The other half are for what the jumper shouts at the top.
  choice
    "Shout: FOR PUDDLEWICK!"
      if pdw_jumper == 2 or rand < 95
        add pdw_margin 1
        run pdw_to_up
        * Every tadpole on the bank would have shouted the same. They shout it back, very loudly.
      else
        run pdw_to_near
        * The shout is good, but it uses up all the breath. The leap was about as high as a bucket.
    "Shout something that rhymes."
      if pdw_jumper == 2 and rand < 85 or pdw_jumper != 2 and rand < 65
        add pdw_margin 2
        if pdw_jumper == 2
          run pdw_to_up
          nib: "NIB GOES UP AS THE LARK GOES UP / AND NIB COMES DOWN IN... A BUTTERCUP!"
          run pdw_to_near
          * There is no buttercup. Nib bows on his lily all the same. Everyone agrees it is the worst rhyme that has ever won points on the Green.
        else
          run pdw_to_up
          * It is something about a lamp and a swamp. It is a terrible rhyme. On the bank an old poet bursts into tears of joy.
      else
        run pdw_to_up
        * The first line goes well.
        run pdw_to_short
        run pdw_splash
        pdw_mogg: NO RHYME! Went looking for a rhyme and found the pond! It happens to our poets every day!
    "Say nothing. Just go higher than anyone."
      if pdw_jumper == 2 and rand < 65 or pdw_jumper != 2 and rand < 40
        add pdw_margin 3
        run pdw_to_up
        * Up and up, past the reeds and the bunting. From the top the whole fen can be seen, with the Abbey small and grey on the lake. Nobody in the crowd makes a sound.
        pdw_plinth: Well! Look at that.
      else
        run pdw_to_up
        * Up and up, and then a look down. That was a mistake.
        run pdw_to_near
        run pdw_splash
  run pdw_to_bank
  scene leap pdw_glub 23,7
  if rand < 55
    add pdw_margin -2
    pdw_glub: "GLUB IS OLD AND GLUB IS GREY, / GLUB WOULD LIKE TO GO AWAY!"
    * All the same, it is a good high leap.
  else
    add pdw_margin -1
    pdw_glub: "GLUB IS OLD AND GLUB IS GREY, / GLUB WOULD LIKE TO GO AWAY!"
    * The leap is low, for Glub. He lands holding his hat on with one hand. He looks as if he hopes he has lost. {wren} looks away.
  set pdw_won 0
  if pdw_margin > 0
    set pdw_won 1
  elif pdw_margin == 0
    pdw_mogg: LEVEL! A draw! Mogg's book says one more hop each, and the best hop wins!
    if pdw_jumper == 2 and rand < 75 or pdw_jumper != 2 and rand < 50
      set pdw_won 1
      scene leap pdw_glub 23,8
      run pdw_to_far
      * One hop each. Glub's is good. The stranger's is better, by the width of one webbed foot.
    else
      run pdw_to_near
      scene leap pdw_glub 23,9
      * One hop each. The stranger's is good. Glub's is better, by the width of one webbed foot. He looks down at his feet and sighs.
  set pdw_jump_done
  run pdw_result

# Where the jumper lands: {wren}, or Nib.
[script pdw_to_near]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 22,8
  else
    scene leap hero 22,8

[script pdw_to_far]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 21,10
  else
    scene leap hero 21,10

[script pdw_to_short]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 22,9
  else
    scene leap hero 22,9

[script pdw_to_small]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 20,9
  else
    scene leap hero 20,9

[script pdw_to_side]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 19,9
  else
    scene leap hero 19,9

[script pdw_to_over]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 22,13
  else
    scene leap hero 22,13

[script pdw_to_crowd]
script:
  scene fall pdw_crowd_2
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 22,5
  else
    scene leap hero 22,5
  scene rise pdw_crowd_2

[script pdw_to_up]
script:
  if pdw_jumper == 2
    scene leap pdw_nib_jumps 22,7
  else
    scene leap hero 22,7

[script pdw_splash]
script:
  scene shake
  if pdw_jumper == 2
    scene fall pdw_nib_jumps
  else
    scene fall hero

[script pdw_to_bank]
script:
  if pdw_jumper == 2
    scene rise pdw_nib_jumps
  else
    scene rise hero
  run pdw_to_up

[script pdw_result]
script:
  if pdw_won
    pdw_mogg: IT IS DONE! Jump Day is JUMPED! The Ninth is beaten, and the eel-licences can be signed! Puddlewick has a MAYOR, and the Mayor is... tall!
    * Two hundred Murkin cheer. Somebody hands up a bucket. It is a very nice bucket.
    if pdw_jumper == 2
      nib: Mayor Nib. Mayor NIB! "His Dampness Nib the First, long may he... burst." No. "Long may he thirst." Nib will work on it.
      nib: First law! All sparkles found lying about in town belong to the Mayor. Second law! Glub does the work. All of it. For ever.
      pdw_glub: ...Glub is Deputy?
      nib: Glub is "Mayor While Nib Is Busy". Nib is extremely busy. Nib expects to be busy for about sixty years.
      set pdw_mayor 2
    else
      pdw_glub: Mayor {wren} the First. Here is the bucket of office, and the boots of office, and eleven days of unsigned eel-licences. Glub is very glad to be rid of them, big-folk.
      choice
        "It's your town, Glub. I only needed the road."
          pdw_glub: ...Ah.
          pdw_glub: No, no, Glub understands. You have somewhere else to be. Glub will hold the bucket for you.
          set pdw_mayor 0
        "I'll keep the title. You keep the work."
          pdw_glub: Mayor in name, and Glub does the work. Ha! Glub hears that is how the big-folk kings do it.
          pdw_mogg: Mayor {wren}, and Glub the Ninth, Deputy for Everything! Mogg will have the boards carved again! Mogg will charge for it!
          set pdw_mayor 1
        "I need the token. Nothing else."
          pdw_glub: Glub likes plain speaking. You shall have the token. Glub will look after the bucket until someone wants it.
          set pdw_mayor 0
    give pdw_galoshes
    xp 900
  else
    pdw_mogg: IT IS DONE! Jump Day is JUMPED! Three have leapt against the Mayor, and the Mayor has leapt further! GLUB! Glub again! Glub the... what is it now?
    pdw_glub: The Ninth.
    pdw_mogg: Tenth, surely! That's ten!
    pdw_glub: Glub became the Ninth against thirty-nine others. Today there were only three. That does not count. Glub stays the Ninth.
    * The crowd cheers anyway. It has been eleven days.
    if pdw_jumper == 2
      nib: Beaten! Nib! By a frog in a hat! ...It is a good hat, though.
    pdw_glub: The stranger jumped, so the Jump is finished, and Puddlewick may sign its eel-licences. Second prize is eels. Here you are.
    give pdw_smoked_eel 3
    set pdw_mayor 0
    xp 600
  time 60
  scene hide pdw_brolly
  scene hide pdw_dredge
  scene hide pdw_nib_jumps
  scene hide pdw_crowd_1
  scene hide pdw_crowd_2
  scene hide pdw_crowd_3
  scene hide pdw_crowd_4
  scene hide pdw_crowd_5
  scene hide pdw_crowd_6
  scene hide pdw_crowd_7
  scene hide pdw_crowd_8
  * An hour later the bunting is coming down, and the crowd has gone home. Glub waves {wren} over to the far bank.
  scene walk pdw_glub 25,13
  scene hero 24,13
  scene face pdw_glub 24,13
  pdw_glub: The token. It is bog-oak, carved by... Glub can't remember who. Show it to Sedge on the lily-road. He will let you pass.
  give pdw_lily_token
  pdw_glub: And one thing more, since you are going to the Abbey. When Glub jumped, you saw that he wanted to lose, and you did not laugh. So Glub will show you something.
  * He takes off the hat. He has never done that where anyone could see. Inside is a folded strip of eel-skin, soft from handling.
  pdw_glub: Twenty-nine names. It is Glub's own writing. But Glub does not know one of them. Not one face. Glub must have written them in a hurry. The ink is splashed.
  pdw_glub: Nine years ago the Lantern Cousins came to the lake. That is what we call the wisps, the little lights. Glub counted them once, on a clear night. There are twenty-nine.
  pdw_glub: Glub does not say out loud what he thinks that means. Glub puts supper out for them.
  if party nib
    * Nib has gone very still. He is looking at the hat.
    nib: Nib knows about that. You feel you are forgetting them. So you write the names down fast, and you put them where you will never lose them.
    nib: Nib used a song.
    pdw_glub: ...Lower Lilies. You said it at the roll, and Mogg asked if it was a place.
    nib: And Nib said it was a figure of speech. It was a place. It had forty houses. Leave it, Glub. Nib has a fly in his throat.
  pdw_glub: The monks keep the lists of the dead. Ask them, big-folk. If the names are in the lists, then they are dead. Then Glub can mourn them, and carve them on the boards.
  choice
    "And if they're not in the lists?"
      pdw_glub: Then Glub will go on putting supper out.
    "I'll ask. You don't have to do this alone."
      pdw_glub: Thank you, big-folk. Glub has told nobody for nine years.
    "Give me the list."
      pdw_glub: Careful with it. It is the only copy.
  give pdw_hat_names
  quest pdw_hat 10
  if q.mq06 >= 10
    quest mq06 30
    * The lily-road leaves Puddlewick from the south pier. The Abbey is south-west, on the lake.

[script pdw_glub_after]
script:
  if q.mq06 >= 100
    if q.pdw_hat >= 100 and !pdw_hat_lied
      pdw_glub: Thirty bowls, every dusk. The Minder says they come closer now. One sat on the rim of the well. Glub read it the list, and it stayed for nine names. Nine! Glub is going to try for ten.
    else
      pdw_glub: You have been in the Library that reads people. Sedge saw you come back over the lilies. He says you looked better for it.
    pdw_glub: Something bad is coming, big-folk. Glub can feel it, like weather. If you need Puddlewick, we will be here.
  elif pdw_mayor == 1
    pdw_glub: Your Dampness. Glub signed fourteen eel-licences in your name this morning, and settled a dispute about a duck. The duck won. Glub hopes that is all right.
    pdw_glub: The Abbey is south-west on the lily-road. Sedge has orders to bow to you. He won't.
  elif pdw_mayor == 2
    pdw_glub: Glub the Ninth, Mayor While Nib Is Busy. It is on the boards. Mogg charged by the letter.
    if party nib
      nib: Report, Deputy!
      pdw_glub: The town is damp and the eels are fat.
      nib: Excellent. Carry on. Nib governs best from far away.
  else
    pdw_glub: Still the Ninth. Glub does not mind so much now. Next Jump Day he will try harder to lose.
    pdw_glub: The lily-road, big-folk. South pier, then south-west. Show Sedge the token.
  if q.pdw_hat == 10
    pdw_glub: You still have the names? Please ask at the Abbey. The keeper of the lists is Sister Vesper. She is very dry, but she will know.

[script pdw_hat_end]
script:
  pdw_glub: You have been to see the lists. Glub can tell from your face.
  pdw_glub: Say it, then. Glub has his hat off.
  choice
    "They aren't dead, Glub. They aren't in the lists at all. There are blank lines where they should be."
      run pdw_hat_truth
    "They're dead, and at rest. The monks read them well."
      if fullmoon
        * The moon is full tonight. Glub looks up at the sky, and then at {wren}.
        pdw_glub: You mean to be kind, and Glub thanks you. But the moon is full, big-folk. Nobody lies under a full moon here. Morrow is reading, and she sees it.
        pdw_glub: Now tell Glub the truth.
        run pdw_hat_truth
      else
        set pdw_hat_lied
        pdw_glub: ...At rest.
        pdw_glub: Read, and shelved, and at rest. All twenty-nine. Then Glub can carve them on the boards. Glub can stop wondering. Oh, big-folk. Thank you.
        * He folds the eel-skin very small. For the first time in nine years he puts it in his pocket and not in his hat.
        pdw_glub: Now the Minder can stop washing all those bowls. Here. It is not much, but the town is grateful.
        gold 500
        xp 500
        take pdw_hat_names
        quest pdw_hat 100
        if party nib
          * Nib says nothing until they are away from the bank.
          nib: Twenty-nine lights will come to the pier tonight, and there will be no supper for them. You meant well. But Nib would rather know the truth.
        if party elowen
          elowen: You gave him an ending, and it was not the true one. I hope he never finds out, {wren}. My people were told kind lies too.
    "Not yet. I need a moment."
      pdw_glub: Take your time. Glub has waited nine years.

[script pdw_hat_truth]
script:
  pdw_glub: Not dead.
  pdw_glub: Not dead, and not here. A blank line. ...Yes. That is how it feels. For nine years Glub has felt that something was missing, and could not say what.
  scene face pdw_glub 23,20
  * He looks out over the lake for a while. When he speaks again, he no longer tries to rhyme.
  pdw_glub: Then they are the Lantern Cousins. They are our own neighbours. Glub has been leaving food out for them like stray cats, and never dared to say why.
  pdw_glub: Well. They shall have better suppers. Thirty bowls from tonight, the good bowls. Glub will sit out with them and read them their names, every night, until one of them answers. Glub is patient.
  if party nib
    nib: Thirty? There are twenty-nine names in the hat.
    pdw_glub: One is for a frog of the Lower Lilies. Glub does not know the place, but Glub believes you. There will always be a bowl for it.
    * Nib opens his mouth, but nothing comes out. He nods, twice, very fast.
  if party corwin
    corwin: I've seen the same at Greywatch. Grey men walking their rounds. ...You feed yours. That's more than we did for ours.
  pdw_glub: Glub will keep the list. But you take this. It was Glub's lucky coin. Glub's neighbours are not dead, so Glub has had luck enough today.
  give lucky_coin
  xp 800
  rep monks 3
  take pdw_hat_names
  quest pdw_hat 100

[script pdw_lily_lower]
script:
  if party nib
    * Nib has stopped at a lily near the middle of the Green. Every lily has a name painted on it, the home of its jumper. The paint on this one is nine years old.
    nib: "Lower Lilies."
    nib: Somebody kept a lily for us. Nobody here knows the name any more. But they still put it on the water every year, with the others.
    nib: Nib is not crying. This is pond. Frogs are mostly pond.
  else
    * One lily near the middle of the Green is painted with a name, like the rest: LOWER LILIES. The paint is nine years old. There is no village of that name on any map.

[npc pdw_mogg]
name = Odds-and-Evens Mogg
sprite = char.murkin_b
face = face.folk.murkin_b.2
script:
  if !pdw_jump_done
    pdw_mogg: Mogg takes the bets for the Jump. Mogg has been taking them for eleven days. Everyone bets on Glub, so Mogg can't make any money.
    pdw_mogg: "Put your penny on the frog you like, / Mogg will... keep it, more than like." Mogg is trying to be honest this year. Trade is down.
  elif pdw_mayor == 1
    pdw_mogg: Your Dampness! Mogg lost his shirt on you, and Mogg has never been happier! A stranger! At nine to one! They will tell this story for years!
  elif pdw_mayor == 2
    pdw_mogg: Mayor NIB. Mogg had to carve it. Three letters, and he argued about the price of each.
  elif pdw_won
    pdw_mogg: You beat the Ninth and then gave the bucket back. Mogg does not understand you, stranger.
  else
    pdw_mogg: A fair jump, stranger, a fair wet jump. You didn't win, but you finished the Jump. The whole town is grateful.
  if q.mq06 >= 100
    pdw_mogg: Mogg will tell you something for nothing. Something is wrong in the east. The eel-buyers from Caldermark did not come this month. They always come.

[npc pdw_plinth]
name = Dame Plinth
sprite = char.murkin_a
face = face.folk.murkin_a.1
script:
  if !pdw_jump_done
    pdw_plinth: Plinth is a hundred and two, and she is jumping. She entered so Glub would not have to stand out there alone with all those empty lilies.
    pdw_plinth: Plinth jumped against his grandfather, you know. And against... oh, a great many others. Plinth can remember their legs, but not one of their faces.
  else
    pdw_plinth: Plinth cleared the near lily. At a hundred and two! Plinth calls that a win.
    if pdw_won
      pdw_plinth: And you beat him. Good. He has been trying to lose for years, and there was hardly anyone left to lose to.
    else
      pdw_plinth: You jumped well, for someone whose knees only bend one way.
  if night
    pdw_plinth: Do not stand about on the bank after dark, dear, unless you have a bowl to put down. The lights do not hurt anybody. But it is sad to see them stand there.

[npc pdw_tadwick]
name = Tadwick
sprite = char.child_m
face = face.folk.child_m.2
script:
  if !pdw_jump_done
    pdw_tadwick: Tadwick is going to be Mayor! Tadwick has a plan! First law: no school. Second law: Tadwick's sister has to be nice. Third law: Tadwick has not thought of a third law.
  else
    pdw_tadwick: Tadwick jumped the furthest of ANYBODY. They said it did not count, because he landed on the Pie-House roof. That is not fair!
    if pdw_mayor == 1
      pdw_tadwick: Is it true you are Mayor? You do not look like a Mayor. You look like a ladder.
  if party nib
    nib: Tadpole. Some advice from an expert. Jumping is easy. Look where you're going to land.
    pdw_tadwick: Tadwick ALWAYS knows where he is going to land. It is where the shouting comes from.

[npc pdw_pip]
name = Pip
sprite = char.child_f
face = face.folk.child_f.1
move = wander
script:
  if night
    pdw_pip: Pip is not supposed to be out. Pip is counting the lanterns. There are twenty-nine. There are always twenty-nine. Mam says it is rude to count them.
  elif pdw_jump_done
    pdw_pip: Tadwick landed on the Pie-House! Mother Gullet came out with a spoon! It was the best Jump Day ever, and it was eleven days long!
  else
    pdw_pip: Pip is Tadwick's sister. Pip is not jumping. Mam says Pip is the sensible one.
  pdw_pip: Why do big-folk say "I"? Miss Wade says it is because you think you are all alone. That is sad.

[npc pdw_greeter]
name = Fisher Lob
sprite = char.murkin_a
face = face.folk.murkin_a.3
script:
  if !pdw_lob_met
    set pdw_lob_met
    pdw_greeter: "Welcome, big-folk, to Puddlewick town, / where the planks go up and the... planks go down."
    pdw_greeter: Lob greets the strangers. It is Lob's job, because Lob was already sitting here. There is no charge for the rhyme.
  else
    pdw_greeter: The fish are still not biting. Lob has been here since breakfast, and all he has caught is the same boot twice.
  choice
    "What's worth seeing?"
      pdw_greeter: The Jumping Green, east along the planks, where we pick the Mayor. The Sinking Feeling, behind you, which is the inn. Dab's for dry goods, and Hook and Scale for weapons and armour.
      pdw_greeter: And the sunset. It is free, and it is the best thing we have. All the houses face it.
    "How do I get to the Moon Abbey?"
      pdw_greeter: South pier, then the lily-road. Old Sedge stands guard there, and he wants to see the Mayor's token. He is friendly, but you won't get past him without it.
    "What are you fishing for?"
      pdw_greeter: Lob is not fussy.
      if party nib
        nib: You have not got a worm on it. You have not got a hook on it.
        pdw_greeter: Lob does not like to bother the fish.
    "Goodbye."
  if aldric_dead
    pdw_greeter: They say the big-folk King has died, up Caldermark way. Lob is sorry. Lob never met a King, but it is sad all the same.

[npc pdw_pike]
name = Josune Pike
sprite = char.merchant
face = face.folk.merchant.5
script:
  if !pdw_jump_done
    pdw_pike: I'm Pike, from Brindleford. I sell goods and news. I've sold sixty yards of sailcloth to the eel-smokers, and I can't be paid, because a Mayor has to sign the bill. This town hasn't had a Mayor for eleven days.
    pdw_pike: If you can jump, then please, jump.
  else
    pdw_pike: Signed at last! In green ink, with a frog's thumbprint! I'd frame it if I didn't have to hand it in.
  pdw_pike: Here's an odd thing, though. I've sold in Puddlewick for twenty years, and I'm sure it was a bigger town. My ledger says forty households, in my own writing. I've counted the doors twice this week, and there are only about a dozen.
  if q.mq06 >= 100
    pdw_pike: I'm going home tomorrow, by Hollowmere.
    if q.mq07 >= 10 and q.mq07 < 40
      pdw_pike: The carters on the High Road say Highcalder is full of bunting just now. I don't trust it. What have they got to celebrate?

[npc pdw_lumen]
name = Brother Lumen
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq06 < 40
    pdw_lumen: I'm Brother Lumen, of the Moon Abbey. I came to buy eels. It should have taken one morning. But the licence needs a Mayor to sign it, so I am still here, eating pie.
    pdw_lumen: You will want to see the Abbot, if you are who I think. He told the porter a month ago: "A lamplighter is coming. Do not let them stand in the rain." Abbot Ferrun has been blind for forty years. I don't know how he knows these things.
  elif q.mq06 < 100
    pdw_lumen: So you have met him. Did he turn his head before you spoke? He does that. The novices think it is a miracle. I think he just listens very well.
  else
    pdw_lumen: The pen is gone from the Abbot's desk. Sister Vesper writes the lists with a goose quill now. She says it is "perfectly adequate". She hates it.
  pdw_lumen: We read the dead, you know. That is what our Order does. Every life comes to us as a book. We read it aloud once, from start to finish, so that somebody has heard it. Then we shelve it. Some of them are very funny.

[npc pdw_fennick]
name = Fennick
sprite = char.murkin_b
face = face.folk.murkin_b.3
script:
  if q.pdw_dice == 0
    pdw_fennick: Psst. Big-folk. Fennick has a cup and two dice. The game is Blot. Fifty gold a throw. Your spots against Fennick's, and the higher takes the pot. But a pair of ones is a Blot, and then you lose everything.
    pdw_fennick: "Throw the bones and trust your luck, / Fennick never... passed the buck." That means Fennick is honest.
    quest pdw_dice 10
  elif q.pdw_dice == 20
    pdw_fennick: No more dice till Nix has had his share. A hundred gold, in the well, and Granny Sump must see you do it. Fennick did not make the rule.
    end
  elif pdw_dice_kept
    pdw_fennick: You kept Nix's share. Fennick will still throw with you. But Nix is the god of luck, big-folk, and he will remember. Expect to lose more.
  choice
    "Throw. (50 gold)" if gold >= 50
      gold -50
      * The dice rattle in the cup. Fennick breathes on them for luck.
      if pdw_dice_kept and rand < 30 or !pdw_dice_kept and rand < 47
        * {wren}'s spots are high. Fennick's are a two and a three. He glares at them.
        pdw_fennick: You win! Fair and square. Fennick pays. Fennick always pays.
        gold 100
        add pdw_dice_wins 1
        if pdw_dice_wins == 3 and q.pdw_dice == 10
          pdw_fennick: And that is three. Now there is a custom. After a third win you owe Nix his share: a hundred, into the well in the square. Granny Sump minds the well. You could cheat Nix. Some people do. Fennick would not.
          quest pdw_dice 20
      elif rand < 12
        * A pair of ones.
        pdw_fennick: BLOT! Nix laughs, and Fennick collects.
      else
        * Fennick's spots are high. He was already reaching for the pot.
        pdw_fennick: Bad luck, big-folk. Try again?
    "Are those dice honest?"
      pdw_fennick: No, they are loaded. Fennick says so openly. They are loaded both ways, on every other throw, and Fennick has lost count of which throw it is. So it comes out fair.
      if party nib
        nib: He is telling the truth. Nib checked his cup while he was talking. Nib also has his cup now. Nib will give it back. Probably.
    "No."
      pdw_fennick: A careful big-folk. Fair enough.

[npc pdw_sump]
name = Granny Sump
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.pdw_dice == 20
    pdw_sump: You must be the one with Nix's share. Sump minds the well. Drop in a hundred, and say "for the Blot, who started it". Or do not. Sump is old, she cannot chase you.
    choice
      "Here. For the Blot, who started it." if gold >= 100
        gold -100
        * The coins fall into the dark with a splash. Granny Sump picks up a long net from beside her stool, fishes the gold out of the well, tips it into her apron and counts it.
        pdw_sump: What? Fennick is Sump's boy. This is how Sump gets his losses back. You did not think the gold went to the fish?
        pdw_sump: But you paid, and nobody could have made you. Nix likes that. So here is something for you. Hold out your hand.
        give lucky_coin
        rep marginals 3
        xp 300
        quest pdw_dice 100
      "I won it. I'm keeping it."
        pdw_sump: Then keep it. Nix will not send anyone after you. But he remembers, and he is the god of luck.
        pdw_sump: Sump will tell Fennick. Do not expect good dice from him.
        set pdw_dice_kept
        rep marginals -2
        quest pdw_dice 100
      "Later."
        pdw_sump: The well is not going anywhere.
    end
  if !pdw_sump_met
    set pdw_sump_met
    pdw_sump: Sit, big-folk, you are blocking Sump's sun. Sump minds the well. It is not much work, but Sump likes it here.
  choice
    "Tell me about the moon."
      pdw_sump: The moon is Morrow's lamp. She is the goddess who reads our lives, and she needs the light to read by. When the moon is full she is reading closely. So nobody here tells a lie under a full moon.
      pdw_sump: When it is a new moon, the lamp is out, and she rests her eyes. Then you may say what you like. Sump got married on a new moon.
      if fullmoon
        pdw_sump: Tonight it is full. Be careful what you say. And go and look at the lake. The Lantern Cousins come nearly to the planks when the moon is bright.
      elif newmoon
        pdw_sump: Tonight there is no moon at all. A good night for secrets. There is a monk at the Abbey who has not spoken in nineteen years, except, they say, on nights like this.
    "Tell me about the wisps."
      pdw_sump: The Lantern Cousins. They came nine years ago. Before that the lake was dark at night.
      pdw_sump: We call them cousins because they feel like family. But nobody can say whose family.
    "Tell me about the Sunken Library."
      pdw_sump: The people before us built it, tall and pale, when the fen was a garden. Then it sank. Sump's granny said that at the bottom there is a book with everybody in it, and you must never look yourself up.
      pdw_sump: She did not say what happens if you do. Perhaps you find you are not in it.
    "Just passing."
      pdw_sump: Everyone is. Sump has watched them go by for ninety years.

[npc pdw_dredge]
name = Dredge the Rope-Mender
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if q.hq_mug == 20
    * You put the bell on the bench. It rings once, though nobody has touched it.
    pdw_dredge: That is not Dredge's bell. That is... it was for calling somebody to lunch.
    pdw_dredge: Dredge does not remember who. But Dredge will hang it here, and ring it at noon.
    take hq_bell
    pdw_dredge: Take this rope money, big-folk. All of it. It is a good day.
    gold 700
    xp 900
    quest hq_mug 100
    end
  * He is splicing rope with two bone needles. There are two stools at his bench, and two mugs. He keeps passing the finished rope to his left, but nobody is there to take it. It has piled up on the planks.
  pdw_dredge: Dredge mends rope. All kinds. "A rope is like a friend, they say: / it holds until it... frays away." It is carved on the bench. Dredge does not know who wrote it.
  if pdw_jump_done
    pdw_dredge: Jump Day is done, and somebody has to take down the bunting. That is Dredge's job. His and... just his.
  choice
    "Who's the other stool for?"
      pdw_dredge: The other stool? That is where the rope goes.
      pdw_dredge: ...That was a strange thing to say. Why would a rope need a stool? And a mug?
      pdw_dredge: Dredge is going to go on splicing now, big-folk. Dredge does not like to stop.
    "Good rope."
      pdw_dredge: The best in the fen. It takes two to make it properly, one to twist and one to walk it back. Dredge does both. He must be very fast.

[npc pdw_frog]
name = A Frog
sprite = char.frog
face = face.folk.frog.2
move = wander
script:
  * It is an ordinary frog, the size of a fist. It looks at {wren}.
  if party nib
    nib: Do NOT ask if it is a relation. Every big-folk asks. That is a frog. Nib is a Murkin. Nib does not point at monkeys and ask about your mother.
    nib: ...His name is Gerald and he owes Nib money, but never mind that.
  elif party saffi
    saffi: Before anyone asks: no, they are not related to the Murkin. I looked it up. The Murkin think the question is very funny.

[npc pdw_sedge]
name = Old Sedge
sprite = char.murkin_b
face = face.folk.murkin_b.1
script:
  if q.mq06 >= 40
    pdw_sedge: Over and back, over and back. The lilies are used to you now.
    if q.mq06 >= 100
      pdw_sedge: You look better than when you first went over. Sedge has stood on this pier for forty years, and he can tell.
  elif has pdw_lily_token
    pdw_sedge: That is the token. Bog-oak, forty frogs round the rim. Go on over, then.
    pdw_sedge: Step on the white lilies. Not the yellow ones, they sink. And if a little light follows you out there, let it. They only walk people home.
    if party nib
      nib: Nib is on the lily-road with a token, all legal, for the first time in his life. It feels terrible.
  else
    pdw_sedge: This is the lily-road. You need the Mayor's token to pass. Sedge does not make the rule. Sedge only stands here.
    if !pdw_jump_done
      pdw_sedge: And there is no Mayor to give you a token until the Jump is done. Eleven days now. Sedge has had monks waiting on this pier all week.
      if q.mq06 == 10
        quest mq06 20
    else
      pdw_sedge: The Jump is done, Sedge heard the bell. Go and see Glub at the Green. He will give you a token.
  pdw_sedge: You could get to the Abbey without the lilies, round by the reed-flats, wet to the knee. But the porter there turns back anyone without a token.

[npc pdw_brolly]
name = Brolly the Eel-Herd
sprite = char.murkin_a
face = face.folk.murkin_a.2
script:
  if q.pdw_heron == 0
    pdw_brolly: Brolly herds eels. Do not laugh. You need a lantern and a lot of swearing. "The eel goes left, the eel goes right, / the eel goes... where it likes, all night."
    pdw_brolly: But then Stiltshanks comes. He is a heron as tall as the Lily Hall, and he eats Brolly's eels. Sixty this month. And on Jump Day morning he took the Mayor's chain right off its peg, because it was shiny.
    pdw_brolly: His nest is east, in the Heronry. There is a boat at the east pier. Brolly would go himself, but Brolly has seen him eat.
    choice
      "I'll see to the heron."
        pdw_brolly: You will? Oh, mind his beak. It goes through a boat.
        if !pdw_toad_done
          pdw_brolly: And mind the toad. There is a toad knight on the east pier who lets nobody by. He has been there six years. We row round him, but you big-folk are too big.
        quest pdw_heron 10
      "What would you want done with him?"
        pdw_brolly: Brolly wants his eels left alone, and the chain back before the ceremony. How you do it is up to you.
      "Not my trouble."
        pdw_brolly: No. It is Brolly's.
  elif q.pdw_heron == 10
    pdw_brolly: Take the boat at the east pier, and go to the far end of the Heronry. The nest is made of things he has stolen.
  elif q.pdw_heron == 20
    if pdw_heron_killed
      pdw_brolly: Dead? Stiltshanks? Brolly did not think anything could kill him. Well. Brolly is a little sorry. He was a handsome bird.
      pdw_brolly: Here is the bounty, and some smoked eel. There will be plenty now.
      gold 450
      give pdw_smoked_eel 3
    else
      pdw_brolly: Gone off east with his chick, and he hates the whistle? HA! Brolly will put one of those whistles on every post!
      pdw_brolly: Here is the bounty. Nettle says herons keep the lurkers away from the pens, so she is pleased you let him live. She baked you some pies.
      gold 350
      give pdw_fly_pie 3
      rep lodge 2
    * The Mayor's chain goes back on its peg in the Lily Hall. All forty links are there.
    take pdw_chain
    xp 700
    quest pdw_heron 100
  elif pdw_heron_killed
    pdw_brolly: There were two lurkers in the pens last night, with eyes like saucers. Stiltshanks never let a lurker come near. Brolly begins to think he needed that bird.
  else
    pdw_brolly: Quiet pens, fat eels, and the heron keeps his distance. Brolly is happy.

[npc pdw_bulwarp]
name = Ser Bulwarp of the Reed Lance
sprite = char.frog
face = face.folk.frog.0
script:
  if q.pdw_toad == 0
    * It is a very large toad. His helmet is made from a kettle, and his lance is a bulrush. Moss has grown on one side of him.
    pdw_bulwarp: HALT. Nobody passes the East Pier unless they defeat Ser Bulwarp of the Reed Lance in honourable combat. That is my vow. And yes, I say "I". I am a toad, not a frog.
    pdw_bulwarp: I have held this pier for six years. In all that time nobody has challenged me. They row around me. One of them waves.
    quest pdw_toad 10
  else
    pdw_bulwarp: I still guard the pier. I still keep my vow. Have you come to fight, or will you row around me like the rest?
  choice
    "Then I challenge you."
      pdw_bulwarp: You DO? Oh! Oh, at last. Wait, I had a speech. "Have at thee" was in it. HAVE AT THEE!
      battle toad_knight nolose
      if won
        pdw_bulwarp: Beaten! At last! Did you see? Of course you saw, you did it. Oh, I feel so much better. It is lonely being undefeated.
        pdw_bulwarp: The pier is yours, and so is this. It was going to be my prize when I won. I would rather you had it.
        give stone_ward
        run pdw_toad_freed
      else
        pdw_bulwarp: I... won? Oh. Oh dear. Are you hurt? I am so sorry. Rest a moment. We can go again whenever you like. Please do come again.
        heal
    "What exactly did you vow?" if party corwin
      pdw_bulwarp: To hold the East Pier of Puddlewick and let nobody pass, until someone beats me.
      corwin: Who took the vow from you?
      pdw_bulwarp: ...Nobody. I made it alone, at dawn. I thought that was what knights did.
      corwin: Then listen. I once held a line long after there was nothing left behind it. A vow is a promise to someone, and you never promised this to anyone. Nobody needs you to stand here, ser.
      pdw_bulwarp: ...
      pdw_bulwarp: They wave, you know. One of them waves. I thought they were making fun of me. Do you think they were only being friendly?
      corwin: I'm sure of it. Stand down, Ser Bulwarp. You held the pier. I relieve you.
      * The toad lowers the bulrush. It takes him a moment, because his arm is stiff.
      pdw_bulwarp: Relieved. By a knight. Properly. Take this, ser. I was saving it for whoever beat me, and I think you have.
      give ring_guard
      rep crown 1
      run pdw_toad_freed
    "Six years is a long time to wait for a fight."
      pdw_bulwarp: It is. I thought more people would come.
      pdw_bulwarp: But I made a vow. If I just step aside now, then I stood here six years for nothing. I could not bear that. Somebody has to beat me first.
    "I'll come back."
      pdw_bulwarp: I shall be here. I am always here.

[script pdw_toad_freed]
script:
  pdw_bulwarp: I shall find a new post. Somewhere without a pier, so that I am not in anyone's way. Farewell, and thank you. Truly.
  scene leap pdw_bulwarp 28,21
  scene walk pdw_bulwarp 30,28
  set pdw_toad_done
  xp 500
  quest pdw_toad 100

[npc pdw_bulwarp_free]
name = Ser Bulwarp, Retired
sprite = char.frog
face = face.folk.frog.1
script:
  pdw_bulwarp_free: I guard this corner now. There is nothing in it, so I am in nobody's way. It is very restful.
  if pdw_jump_done
    pdw_bulwarp_free: They have asked me to judge the Long Leap next year. They say a toad will be fair to every frog. I said yes!
  if night
    pdw_bulwarp_free: The lights on the lake came to the pier every night I stood there. Six years. I used to salute them. They looked like soldiers on guard, too.

[npc pdw_wisp]
name = A Lantern Cousin
sprite = char.ghost
face = face.folk.ghost.6
script:
  * There is a shape inside the light, small and grey, crouching like a Murkin. Its mouth is moving, but there is no sound.
  if has pdw_hat_names
    choice
      "Read it the names from Glub's hat."
        * {wren} unfolds the eel-skin and slowly reads the names. For eleven names the light does nothing.
        * At the twelfth it leans in.
        if fullmoon
          * The moon is full on the black water. For a moment the grey shape has a face, an old and startled one. It has heard its own name.
          "The Lantern Cousin": ...Dredge? Is the rope walked back?
          * Then it is only a light again. But it stays at the planks for a long time. It is looking up the pier, towards the rope-mender's bench with the two stools.
          if !pdw_wisp_read
            set pdw_wisp_read
            * Something small lies on the last plank where the light stood. It is a seed-pod of the black lily, a very rare flower.
            give seed_luck
            xp 400
        else
          * It brightens and flickers. For a moment it almost seems to know the name. Then it is only a light again. The Murkin say the moon reads closest when it is full. Perhaps it would work then.
        if party nib
          nib: Do not stop at twelve. Read them all. Nib will hold the lantern. Nib has lost people too. Somebody should read to the end of the list.
      "Stand with it a while."
        * {wren} stands at the end of the pier for a while, and the light stays close by. Nothing happens. It is quite peaceful.
      "Leave it be."
  else
    if party elowen
      elowen: This is not the ghost of someone who died. This is someone who has been erased, and part of them is still here.
    if party corwin
      corwin: Same as Greywatch. But these ones are smaller.

[npc pdw_moth]
name = Mothwing Quill
sprite = char.murkin_b
face = face.folk.murkin_b.4
script:
  pdw_moth: The Moth Market, open from dusk to dawn. Do not ask where the goods came from. "What the day-stalls will not sell, / Quill has got, and... priced as well."
  if party nib
    pdw_moth: Is that NIB? Quill thought you were dead. Quill told several people you were dead. One of them paid Quill for the news.
    nib: Then Nib wants half.
    pdw_moth: Quill will take it off the price of the smoke bombs. You always used a lot of smoke bombs.
  choice
    "Show me."
      shop pdw_moth
    "Why only at night?"
      pdw_moth: Day customers want receipts. And the Lantern Cousins come by at night. Nobody steals with twenty-nine lights watching.
    "No."

[script pdw_rub_well]
script:
  * Under the scribble, pale letters show on the stone rim of the well. They are tall and thin, the writing of Asterane, and much older than Puddlewick.
  "Ghost-text": THIS IS THE GARDEN'S THIRD FOUNTAIN. DRINK, AND BE ANY AGE YOU LIKE.
  * Below it, much later, someone has scratched in Murkin: IT IS JUST WATER. WE CHECKED.
  if !pdw_rub_well_done
    set pdw_rub_well_done
    xp 150

[script pdw_rub_heron]
script:
  * The stone under the reeds is cut square, and too white for the fen. The rubbing shows one line in the tall writing of Asterane, cut deep.
  "Ghost-text": HERONRY OF THE PRINCESS-SCRIBE. DO NOT EDIT THE BIRDS. LET SOMETHING HERE STAY AS IT WAS MADE.
  if !pdw_rub_heron_done
    set pdw_rub_heron_done
    xp 150
  if party elowen
    elowen: So one of them, at least, saw that something was wrong.

[script pdw_heron_nest]
script:
  if q.pdw_heron >= 20
    * The great nest is empty. Only hats, oars and other lost things are left.
    end
  * The nest is made of everything Puddlewick has lost in ten years: oars, hats, a weathercock, somebody's left boot. Stiltshanks is looking at you.
  * Round his neck hangs a chain of green bronze. The small grey chick beside him is calling for food.
  if q.pdw_heron == 0
    * A heron this size must be causing trouble for somebody nearby.
  choice
    "Fight him for the chain."
      battle giant_heron giant_heron
      if won
        scene here pdw_stiltshanks 30,3
        scene here pdw_chick 31,4
        scene fall pdw_stiltshanks
        * The chain slides off into the reeds. The chick has gone quiet. Then it starts to call again, more softly.
        set pdw_heron_killed
        give pdw_chain
        if party elowen
          elowen: The chick will not live a week alone. I do not say you were wrong. I will stay behind a moment and see to it. Please do not watch.
        if party nib
          nib: He only took a shiny thing when nobody was looking. Nib does that too. Nib would like to go now, please.
        run pdw_heron_done
      else
        * Stiltshanks shakes out his feathers and settles back over the chick.
    "Blow the reed whistle." if has pdw_reed_whistle
      * The whistle makes a terrible noise. Stiltshanks' neck goes stiff. He claps his beak twice, angrily.
      scene hide pdw_chick
      * He gently picks up the grey chick in his beak.
      scene leap pdw_stiltshanks 33,1
      scene hide pdw_stiltshanks
      * They are away over the trees, to the east. The chain has caught on a broken oar, and stays behind.
      give pdw_chain
      if party saffi
        saffi: Fascinating. Herons must hear much higher sounds than we do. That note must be agony! And a cheap whistle did it, without any swords.
      if party nib
        nib: He took the little one and left the sparkle. Good bird.
      run pdw_heron_done
    "Leave him. Come back with a better idea."
      * Stiltshanks watches {wren} back away down the reed-path.

[script pdw_heron_done]
script:
  if q.pdw_heron == 0
    * This is a Mayor's chain. Someone in Puddlewick will be missing it. The nest is full of eel bones, so try the eel-herd by the pens in the south-west of the town.
  quest pdw_heron 20
  xp 400
