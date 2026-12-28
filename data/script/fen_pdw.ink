# Puddlewick: arrival, the Jump, the Mayor and his hat.

[script pdw_enter]
script:
  if !pdw_seen
    set pdw_seen
    * The road gives up half a mile out and the planks take over. Puddlewick stands on four hundred legs in black water, every roof a different idea of a roof, the whole town leaning slightly towards the sunset as if to hear it better.
    * Somewhere a great many frogs are disagreeing about a tune.
    if party nib
      nib: Smell that? Mud, eel-smoke, somebody's washing. Nib has not smelled a proper town since... Nib has not smelled a proper town.
      nib: Big folk, some advice, and the advice is free, which with Nib is rare. Step where the planks are grey. The green ones are opinions.
    if party corwin
      corwin: A town on stilts. Thirty years a soldier and I'd not know how to besiege it. You'd have to wait for it to fall over.
    if party brakka
      brakka: No foundations! Not ONE! It's a town built on an argument with gravity, and by Thale's knot I'd like to know who's winning!
  if q.mq06 == 0
    if plume_leaf or plume_stone or plume_dawn or plume_tides
      run pdw_arrival

[script pdw_arrival]
script:
  title "Chapter Six" "The Moon Reads You"
  set chapter 6
  * Hesper Lune's list had five names on it. This is the quiet one: the Plume of Dusk, given to the Ashen Monks, who keep the lists of the dead on an island in the Gloamfen and have never once been robbed.
  * Nobody robs the Ashen Monks. It would be like picking the pocket of the tide.
  if party saffi
    saffi: Three things about the Gloamfen. One: the Moon Abbey is on an island and there is exactly one road, made of lilies, and that is not a figure of speech. Two: the Murkin decide who may use it. Three: I read all this in a book whose author drowned.
  if party elowen
    elowen: Morrow's house. My people do not come here. We grieve for a century at a time, and the monks finish in an afternoon. It has always seemed to us indecently quick.
  if party nib
    nib: The Abbey! Oh, Nib knows the Abbey. Nib sold the monks a relic once. A toe of Saint Somebody. They read the toe. Turned out it had belonged to a goat, and the goat had led a blameless life, and Nib was asked not to come back.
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
    * A Murkin the colour of old bronze stands at the water's edge in a hat too big for him, looking at the lilies the way a host looks at a table laid for more guests than are coming.
    pdw_glub: Big-folk on the Green, on Jump Day! Glub is honoured. Glub is hat-in-hand. Well. Hat on head. The hat stays on. There are things in it.
    pdw_glub: Glub the Ninth, Mayor of Puddlewick by right of having jumped further than anybody else nine years together, which is eight more than Glub ever meant.
    pdw_glub: Here is the trouble, set to a rhyme, as is proper. "A Jump wants three to jump against the Mayor: / two have come, and one more is... not there."
    pdw_glub: It doesn't scan. Nothing scans lately. It has been Jump Day for eleven days. A Jump with too few jumpers cannot be finished, and a Mayor who cannot be finished cannot be started, so nobody in Puddlewick may sign so much as an eel-licence.
    if q.mq06 >= 10
      pdw_glub: And you want the Abbey. You have the face. The lily-road wants a Mayor's token, the token wants a Mayor, and all the town has got is eleven days of Glub.
    pdw_glub: The rule is older than the mud. Anyone standing on the Green on Jump Day may jump. Anyone. It does not say "frog". Glub has read it twice, with his finger.
    if q.mq06 == 10
      quest mq06 20
  else
    pdw_glub: The lilies are still there. Glub checked. Glub keeps checking. Will the big-folk jump?
  choice
    "I'll jump."
      set pdw_jumper 1
      run pdw_contest
    "Nib will jump." if party nib
      nib: Nib WILL? Nib was not consulted! Nib accepts. Stand back, everyone, and somebody hold Nib's sparkles. Not you. You have a look.
      set pdw_jumper 2
      run pdw_contest
    "Forty lilies. Three jumpers?"
      pdw_glub: Forty lilies, yes. Always forty. One each.
      pdw_glub: ...
      pdw_glub: Glub set them out himself, the morning of the Jump, like every year. Glub's hands knew how many. Glub got to the end and stood there holding nothing and thought: well, that's the lilies out.
      pdw_glub: Then three of us came down to jump. And nobody said anything. That is the part Glub cannot get past, big-folk. Nobody said anything. We are a people who say something about soup.
    "Who am I up against?"
      pdw_glub: Dame Plinth, a hundred and two, who entered out of manners and jumps like a dropped pudding. Young Tadwick, who is eleven and jumps like a flea in a hot pan and lands like one too.
      pdw_glub: And Glub. Who would take it kindly, very kindly, if somebody beat him. Do not say Glub said so.
    "Not yet."
      pdw_glub: No hurry. It has been Jump Day for eleven days. The bunting has gone soft.

[script pdw_contest]
script:
  set pdw_margin 0
  * The word goes round Puddlewick faster than a dropped pie. By the time the lilies have stopped rocking, the whole town is on the bank: two hundred Murkin, one deaf toad, and a monk who came to buy eels and has been here a week.
  pdw_mogg: JUMP DAY! Jump Day at LAST! Mogg has the book, Mogg has the bell, Mogg has a sore throat from eleven days of saying "any moment now"!
  pdw_mogg: The roll of jumpers! Answer to your lily! Lily one: GLUB, the Ninth of that name!
  pdw_glub: Here.
  pdw_mogg: Lily two!
  * Nobody answers. Mogg waits exactly as long as it would take somebody to say "here". Then he turns the page.
  pdw_mogg: Lily three! ... Lily four! ... Lily five: DAME PLINTH!
  pdw_plinth: Present, and regretting it.
  * It takes a long time. Forty lilies, and after most of them a silence of the same careful length. The crowd stands through every one with their hats off, as if the silences were a hymn they had all been taught and none of them could remember learning.
  if pdw_jumper == 2
    pdw_mogg: ...Lily thirty-nine! ... And lily forty, by the old rule of the Green: a stranger! Name and water, stranger!
    nib: NIB! Thief-errant, ballad-monger, and Greatest Jumper of the Lower Lilies!
    pdw_mogg: The Lower Lilies. Is that a place?
    * It is very quiet on the bank.
    nib: ...It's a figure of speech. Ring your bell, bell-frog.
  else
    pdw_mogg: ...Lily thirty-nine! ... And lily forty, by the old rule of the Green: a stranger! Name and trade, stranger!
    choice
      "{wren}. Lamplighter."
        pdw_mogg: A LAMPLIGHTER! Long in the leg and short in the web! Mogg is giving nine to one against, and that is Mogg being fond!
      "{wren}. I've never jumped for office before."
        pdw_mogg: Nobody has, the first time! That's what "first" means! Nine to one against, and a dry towel for after!
      "Just ring the bell."
        pdw_mogg: A jumper of few words! The crowd likes that! The crowd is lying, the crowd likes words, but the crowd is polite!
    if party corwin
      corwin: Lamplighter. For the record, if you drown in a mayoral election I am not explaining it to the Princess.
    if party saffi
      saffi: Bend your knees. Swing your arms. Angle of forty-five degrees. I have never jumped over anything in my life but the mathematics is perfectly clear.
    if party elowen
      elowen: Do not look at the far lily. Look at the place just past it. That is where an arrow goes, and you are only a slow arrow.
    if party brakka
      brakka: Give it some WELLY! If you sink, sink like you MEANT it!
    if party nib
      nib: Nib could have done this for you. Nib is only saying. Nib will be here, on the bank, being better at it, quietly.
  * The bell. ROUND THE FIRST: the Hop. Three lilies lie in reach: a near one, broad as a table; a far one; and one off to the left that is smaller than the others and appears to be watching.
  choice
    "The near lily. Sensible."
      if pdw_jumper == 2 or rand < 95
        add pdw_margin 1
        * A clean hop, a dry landing. The crowd applauds the way one applauds a sensible hat.
      else
        * The sensible lily turns out to have views. It tips. There is a noise like a wet handshake.
        pdw_mogg: IN! In off the near lily! Mogg has not seen that since Mogg's own wedding!
    "The far lily."
      if pdw_jumper == 2 and rand < 85 or pdw_jumper != 2 and rand < 65
        add pdw_margin 2
        * Air, a long moment of it, and then the far lily, dipping and holding. A proper cheer goes up.
        pdw_plinth: Hm! Knees like a heron. Wasted on a mammal.
      else
        * Air, a long moment of it, and then no lily at all. The water of Puddlewick is exactly as cold as it looks.
        pdw_mogg: SHORT! Short by a whisker! Fish the jumper out, the jumper has two rounds yet!
    "The lily that is watching."
      if pdw_jumper == 2 and rand < 65 or pdw_jumper != 2 and rand < 40
        add pdw_margin 3
        * The small lily does not so much as rock. The bank goes silent, and then it goes mad.
        pdw_mogg: THE WIDOW'S LILY! On the FIRST HOP! Mogg is ruined! Mogg is DELIGHTED and RUINED!
      else
        * The small lily was not a lily. It was a terrapin, and it leaves.
        pdw_mogg: IN! Oh, in to the ears! Never trust a lily with a face, stranger, that's the first thing we teach the tadpoles!
  add pdw_margin -1
  * Glub takes the near lily with the weary neatness of a frog signing his name. Dame Plinth takes it too, eventually. Tadwick clears all three, and the bank, and is retrieved from the roof of the Pie-House.
  if pdw_jumper == 2
    nib: Eleven years old and no brakes. Nib was that tadpole. Nib IS that tadpole, in a bigger coat.
  * The bell. ROUND THE SECOND: the Long Leap, bank to bank across the Green, as far as the jumper dares to call it. It is all in the run-up.
  choice
    "Crouch, count three, go."
      if pdw_jumper == 2 or rand < 95
        add pdw_margin 1
        * By the book. A fair leap, called honestly, landed square.
      else
        * On "three" a dragonfly lands on the jumper's nose. The leap that follows is mostly sideways.
    "Run at it and trust the legs."
      if pdw_jumper == 2 and rand < 85 or pdw_jumper != 2 and rand < 65
        add pdw_margin 2
        * The planks drum, the bank ends, and for a breath the whole of Puddlewick is underneath. Then the far bank arrives at speed, and stays arrived.
        pdw_mogg: A LEAP! A legitimate leap! Mogg is shortening the odds! Mogg is shortening them with a KNIFE!
      else
        * The planks drum, the bank ends, and it turns out the legs had not been consulted. The splash wets the first three rows, who are thrilled.
    "Shut your eyes and think of home."
      if pdw_jumper == 2 and rand < 65 or pdw_jumper != 2 and rand < 40
        add pdw_margin 3
        if pdw_jumper == 2
          * Nib shuts his eyes. Whatever he thinks of, it has a great deal of spring in it. He lands a full lily past the far bank, in somebody's washing, and does not open his eyes for a moment longer than he needs to.
        else
          * Eyes shut. A lamp on a green, a cupboard that smelled of oil. The far bank comes up under {wren}'s feet as gently as a step in a known house, and nobody on the Green has ever seen a leap that long by anything without webbing.
      else
        * Eyes shut. Home, as it turns out, is some way in the other direction, and the body knows it. The jumper lands in the eel-trough.
        pdw_mogg: A DETOUR! An honest attempt and a detour! Somebody take the eel off the jumper!
  if rand < 55
    add pdw_margin -2
    * Glub's leap is long and grey and exact. He lands where he has landed for nine years; there is a worn place on the bank.
  else
    add pdw_margin -1
    * Glub's leap comes down a full hand short of the worn place on the bank where he has landed for nine years. He looks at the gap. Nobody else seems to have noticed it.
  * The bell. ROUND THE THIRD: the High Croak. Height is half of it. The other half is what the jumper has to say at the top, for a Murkin holds that a leap with nothing to say for itself is only falling in a hopeful direction.
  choice
    "Shout: FOR PUDDLEWICK!"
      if pdw_jumper == 2 or rand < 95
        add pdw_margin 1
        * It is not original, but it is loud, and it is what every tadpole on the bank would have shouted. They shout it back.
      else
        * The shout is fine. It is the breath it took that was the mistake. The leap peaks at about the height of a bucket.
    "Shout something that rhymes."
      if pdw_jumper == 2 and rand < 85 or pdw_jumper != 2 and rand < 65
        add pdw_margin 2
        if pdw_jumper == 2
          nib: "NIB GOES UP AS THE LARK GOES UP / AND NIB COMES DOWN IN... A BUTTERCUP!"
          * There is no buttercup. There is a lily, and Nib is on it, bowing. The rhyme is agreed to be the worst that has ever won points on the Green, which is a category, and he has topped it.
        else
          * Something about a lamp and a swamp. It is a terrible rhyme. On the bank an old poet bursts into tears of professional recognition.
      else
        * The first line goes up well enough. The second line is still being looked for when the water arrives.
        pdw_mogg: NO RHYME! Jumper went looking for a rhyme and found the pond! Happens to our poets daily!
    "Say nothing. Just go higher than anyone."
      if pdw_jumper == 2 and rand < 65 or pdw_jumper != 2 and rand < 40
        add pdw_margin 3
        * Up, and up, past the reed-tops, past the bunting, to where the whole fen lies flat and gold to the edge of the world and the Abbey is a grey thumb on the mere. Silence at the top. The crowd holds it too.
        pdw_plinth: Well. That's told us.
      else
        * Up, and up, and then the awful discovery every silent jumper makes: with nothing to say, there is nothing to do at the top but look down.
  if rand < 55
    add pdw_margin -2
    pdw_glub: "GLUB IS OLD AND GLUB IS GREY, / GLUB WOULD LIKE TO GO AWAY!"
    * It is a good high leap all the same. His legs have not been told what the rest of him wants.
  else
    add pdw_margin -1
    pdw_glub: "GLUB IS OLD AND GLUB IS GREY, / GLUB WOULD LIKE TO GO AWAY!"
    * The leap is low, for Glub. He lands with his hat held on by one hand, and a look of hope so plain that {wren} looks away from it.
  set pdw_won 0
  if pdw_margin > 0
    set pdw_won 1
  elif pdw_margin == 0
    pdw_mogg: LEVEL! Level on the lilies! Mogg's book says a WET HEAT: one hop each, sudden death, death meaning damp!
    if pdw_jumper == 2 and rand < 75 or pdw_jumper != 2 and rand < 50
      set pdw_won 1
      * One hop each. Glub's is good. The stranger's is a web's width better, and there is no arguing with a web's width; the Murkin measure with it.
    else
      * One hop each. The stranger's is good. Glub's is a web's width better. He stands on the lily and regards his own feet like a pair of old friends who have let him down.
  set pdw_jump_done
  run pdw_result

[script pdw_result]
script:
  if pdw_won
    pdw_mogg: IT IS DONE! Jump Day is JUMPED! The Ninth is out-leapt, the book is shut, the eel-licences may be signed! Puddlewick has a MAYOR, and the Mayor is... tall!
    * Two hundred Murkin make a noise like rain on a tin roof. Somebody hands up a bucket. It is a very nice bucket.
    if pdw_jumper == 2
      nib: Mayor Nib. Mayor NIB! "His Dampness Nib the First, long may he... burst." No. "Long may he thirst." Nib will work on it.
      nib: First decree! All sparkles found unattended within the town limits are the property of the Mayor. Second decree! Glub does the job. All of it. For ever. Nib is a figurehead. Nib has always wanted to be a figurehead, they get to be at the front and do nothing.
      pdw_glub: ...Glub is Deputy?
      nib: Glub is "Mayor While Nib Is Busy". Nib is extremely busy. Nib expects to be busy for about sixty years.
      set pdw_mayor 2
    else
      pdw_glub: Mayor {wren} the First. Glub hands over the bucket of office, and the galoshes of office, and eleven days of unsigned eel-licences, and he does it gladly, big-folk. You cannot know how gladly.
      choice
        "It's your town, Glub. I only needed the road."
          pdw_glub: ...Ah.
          pdw_glub: No, no, Glub sees it. A Mayor with somewhere else to be. Glub will hold the bucket for you. Glub is used to the weight.
          set pdw_mayor 0
        "I'll keep the title. You keep the work."
          pdw_glub: Mayor in name, and Glub in the bucket. Ha! That is how the big-folk kingdoms do it, Glub hears, and look how well they are getting on.
          pdw_mogg: Mayor {wren}, and Glub the Ninth, Deputy for Everything! Mogg will have the boards re-carved! Mogg will charge for it!
          set pdw_mayor 1
        "I need the token. Nothing else."
          pdw_glub: Plain speaking. Glub likes it. It is like cold water, you would not want it every day. The token you shall have, and the bucket Glub will mind until someone wants it.
          set pdw_mayor 0
    give pdw_galoshes
    xp 900
  else
    pdw_mogg: IT IS DONE! Jump Day is JUMPED! Three have leapt against the Mayor and the Mayor has leapt further! GLUB! Glub again! Glub the... what is it now?
    pdw_glub: The Ninth.
    pdw_mogg: Tenth, surely! That's ten!
    pdw_glub: Glub the Ninth won against thirty-nine. Glub today won against a pudding, a flea and a stranger. That is not a Tenth. That is a Ninth with moss on.
    * The crowd cheers anyway. It is a kind crowd, and it has been eleven days.
    if pdw_jumper == 2
      nib: Beaten! Nib! By a frog in a hat! ...It was a good hat. Nib concedes to the hat.
    pdw_glub: The stranger jumped, and that finished the Jump, and Puddlewick may sign its eel-licences. Runner-up takes the eels. It is not much. It is eels.
    give pdw_smoked_eel 3
    set pdw_mayor 0
    xp 600
  * Later, when the bunting is coming down, Glub draws {wren} off along the bank to where the lilies are thickest.
  pdw_glub: The token. Bog-oak, carved by... carved by someone. Sedge on the lily-road will know it. He knows it better than he knows Glub.
  give pdw_lily_token
  pdw_glub: And one thing more, since you are going to the Abbey, and since you looked away when Glub jumped short. Glub saw you look away. It was decently done.
  * He takes off the hat. It is the first time anyone on the bank has seen him do it. Folded in the crown is a strip of eel-skin, soft with handling.
  pdw_glub: Twenty-nine names. Glub's own writing, look, Glub makes his G like a hook. Glub does not know one of them. Not one face. Glub wrote them in a hurry, by the look. The ink is splashed.
  pdw_glub: And nine years ago the Lantern Cousins came to the mere. The wisps. Glub counted them once, on a clear night. Glub is a counting frog.
  pdw_glub: Glub does not say what Glub thinks. Glub puts supper out and does not say it.
  if party nib
    * Nib has gone very still. He is not looking at the list. He is looking at the hat.
    nib: Nib knows that hat. Not that one. The kind. You write it down fast, while your hand still has it, and you put it where you will always know where it is.
    nib: Nib uses a song. Same hat.
    pdw_glub: ...Lower Lilies. You said it at the roll and Mogg asked was it a place.
    nib: And Nib said it was a figure of speech. It is. It's the figure forty. Ring your bell, Glub. Nib has a fly in his throat.
  pdw_glub: The monks keep the lists of the dead. Ask them, big-folk. If the names are in the lists, then they are dead, and Glub may cry, and carve them on the boards, and be done.
  choice
    "And if they're not in the lists?"
      pdw_glub: Then Glub will go on putting supper out.
    "I'll ask. You don't have to carry that alone."
      pdw_glub: Glub has carried it in a hat. It is not heavy. That is what is wrong with it.
    "Give me the list."
      pdw_glub: Careful with it. It is the only copy. Glub does not trust himself to make another.
  give pdw_hat_names
  quest pdw_hat 10
  if q.mq06 >= 10
    quest mq06 30
    * The lily-road leaves Puddlewick from the south pier. The Abbey lies south-west, on the mere.

[script pdw_glub_after]
script:
  if q.mq06 >= 100
    if q.pdw_hat >= 100 and !pdw_hat_lied
      pdw_glub: Thirty bowls, every dusk. The Minder says they come closer now. One sat on the rim of the well. Glub read it the list, and it stayed for nine names. Nine! Glub is going to try for ten.
    else
      pdw_glub: You have been in the Library that reads people. Sedge saw you come back over the lilies. He says you walked like someone who has put something down.
    pdw_glub: Whatever is coming, big-folk, and Glub is a frog who can smell weather, Puddlewick will be here. On four hundred legs. Leaning.
  elif pdw_mayor == 1
    pdw_glub: Your Dampness. Fourteen eel-licences signed in your name this morning, and a dispute about a duck. Glub ruled for the duck. Glub hopes that was your policy.
    pdw_glub: The Abbey is south-west on the lily-road. Sedge has orders to bow. He will not, but he has the orders.
  elif pdw_mayor == 2
    pdw_glub: Glub the Ninth, Mayor While Nib Is Busy. It is on the boards. Mogg charged by the letter.
    if party nib
      nib: Report, Deputy!
      pdw_glub: The town is damp and the eels are fat.
      nib: Excellent. Carry on. Nib governs best from a distance. Preferably a distance with a locked door.
  else
    pdw_glub: Still the Ninth. Glub has decided to be at peace with it until next Jump Day, when he will try to lose harder.
    pdw_glub: The lily-road, big-folk. South pier, then south-west. Show Sedge the token and try not to look heavy.
  if q.pdw_hat == 10
    pdw_glub: The names. You will ask at the Abbey? The keeper of the lists is a Sister Vesper. Dry as a biscuit. She will know.

[script pdw_hat_end]
script:
  pdw_glub: You have been to the lists. Glub can tell. People come back from that hall walking quietly, like out of a room with a baby asleep in it.
  pdw_glub: Say it, then. Glub has his hat off.
  choice
    "They aren't dead, Glub. They aren't in the lists at all. There are blank lines where they should be."
      run pdw_hat_truth
    "They're at rest. The monks read them well."
      if fullmoon
        * The moon is full over the mere tonight, wherever it is in the sky, and Glub looks up at the place where it would be, and then at {wren}.
        pdw_glub: That was kindly meant. Glub thanks you for it. But the moon is at the full, big-folk, and in the fen we do not say soft false things under it; she is reading, and she marks them.
        pdw_glub: Now tell Glub true.
        run pdw_hat_truth
      else
        set pdw_hat_lied
        pdw_glub: ...At rest.
        pdw_glub: Read, and shelved, and at rest. Twenty-nine. Then Glub may carve them on the boards. Glub may stop wondering. Oh, big-folk. Oh, that is a weight off the hat.
        * He folds the eel-skin very small, and for the first time in nine years puts it in his pocket instead.
        pdw_glub: The Minder will be glad to stop washing all those bowls. Here. The Mayor's purse is thin but it is grateful.
        gold 500
        xp 500
        take pdw_hat_names
        quest pdw_hat 100
        if party nib
          * Nib says nothing until the bank is behind them.
          nib: Twenty-nine lanterns will come to the pier tonight, and there'll be no bowls. Nib is not saying it was wrong. Nib is saying Nib would rather know.
        if party elowen
          elowen: You gave him an ending. It was not the true one. I hope that it holds, {wren}. I have seen what a comfortable forgetting costs, and who is sent the bill.
    "Not yet. I need a moment."
      pdw_glub: Glub has waited nine years. Glub can wait while you find your feet.

[script pdw_hat_truth]
script:
  pdw_glub: Not dead.
  pdw_glub: Not dead, and not here. A line with nothing on it. ...Yes. Yes, that is what it feels like. That is exactly the shape of it. Glub has had a blank line in his chest for nine years and thought it was indigestion.
  * He looks out over the mere. It is a while before he speaks, and when he does he has stopped trying to rhyme.
  pdw_glub: Then they are the Cousins. Glub has been feeding his own neighbours off the back step like stray cats and telling himself it was a custom.
  pdw_glub: Well. They shall eat better. Thirty bowls from tonight, the good bowls, and Glub will sit out with them and read them their names until one of them answers to one. Frogs are patient. We sit on things until they hatch.
  if party nib
    nib: Thirty? There's twenty-nine on the hat.
    pdw_glub: One for a frog of the Lower Lilies. Glub does not know the place. Glub believes in it anyway. You may tell your song there is a bowl.
    * Nib opens his mouth. For once nothing comes out of it, not even a rhyme. He nods, twice, very fast.
  if party corwin
    corwin: I've seen them. Greywatch. Grey men walking their rounds. ...Feeding them is more than we did. We just counted them.
  pdw_glub: Keep the list, big-folk. No: Glub will keep the list. But you take this. It was the Ninth's luck, and the Ninth has just been told his neighbours are not dead, so he has luck to spare.
  give lucky_coin
  xp 800
  rep monks 3
  take pdw_hat_names
  quest pdw_hat 100

[script pdw_lily_lower]
script:
  if party nib
    * Nib has stopped on a lily near the middle of the Green. It is painted, like all the lilies, with the name of the water its jumper came from. The paint is nine years old.
    nib: "Lower Lilies."
    nib: Somebody kept a lily for us. Nobody here knows the name, and nobody painted it out. They just... set it on the water every year, with the others, because their hands knew how many.
    nib: Nib would like it noted that he is not crying. This is pond. Nib is a frog. Frogs are mostly pond.
  else
    * One lily near the middle of the Green is painted with a name, like the rest: LOWER LILIES. The paint is nine years old. No village of that name is on any map {wren} has seen.

[npc pdw_mogg]
name = Odds-and-Evens Mogg
sprite = char.murkin_b
face = face.folk.murkin_b.2
script:
  if !pdw_jump_done
    pdw_mogg: Mogg makes the book for the Jump. Mogg has been making it for eleven days. The odds on Glub are so short you could not get a flea under them.
    pdw_mogg: "Put your penny on the frog you like, / Mogg will... keep it, more than like." That is the honest version. Mogg is trying honesty this year. Trade is down.
  elif pdw_mayor == 1
    pdw_mogg: Your Dampness! Mogg lost his shirt on you and has never been happier to be cold. A stranger! At nine to one! The tadpoles will be telling it when they have tadpoles!
  elif pdw_mayor == 2
    pdw_mogg: Mayor NIB. Mogg had to carve it. Three letters, and he argued about the price of each.
  elif pdw_won
    pdw_mogg: You out-leapt the Ninth and gave the bucket back. Mogg does not understand you, stranger. Mogg has made a note of the odds against it happening again, and they are long.
  else
    pdw_mogg: A fair jump, stranger, a fair wet jump. You finished the Jump, and that is worth more to this town than winning it. Mogg does not say that to the ones who win.
  if q.mq06 >= 100
    pdw_mogg: Mogg will give you a tip for nothing: something is wrong in the east. The eel-buyers from Caldermark did not come this month. Eel-buyers always come. They are like rain.

[npc pdw_plinth]
name = Dame Plinth
sprite = char.murkin_a
face = face.folk.murkin_a.1
script:
  if !pdw_jump_done
    pdw_plinth: A hundred and two, and on the roll of jumpers. Plinth entered so the Ninth would not have to stand out there alone with all those lilies. One does not leave a frog alone with a thing like that.
    pdw_plinth: Plinth jumped against his grandfather, you know. And against... oh, a great many. Plinth can see the legs. Cannot put a head on one of them.
  else
    pdw_plinth: Plinth cleared the near lily. At a hundred and two that is not a jump, it is a legal victory.
    if pdw_won
      pdw_plinth: And you beat him. Good. He has been trying to lose for years and had nobody left to lose to. It is a hard thing, to be the best of three.
    else
      pdw_plinth: You jumped well for a thing with knees that only go the one way.
  if night
    pdw_plinth: Do not stand about on the bank after dark, dear, unless you have a bowl to put down. They do not hurt anybody. They only stand there, and it is the standing that gets into a person.

[npc pdw_tadwick]
name = Tadwick
sprite = char.child_m
face = face.folk.child_m.2
script:
  if !pdw_jump_done
    pdw_tadwick: Tadwick is going to be Mayor! Tadwick has a plan! First law: no school. Second law: Tadwick's sister has to be nice. Third law: Tadwick has not thought of a third law.
  else
    pdw_tadwick: Tadwick jumped the furthest of ANYBODY. They said it did not count because of the Pie-House roof. Tadwick says roofs are part of the world.
    if pdw_mayor == 1
      pdw_tadwick: Is it true you are Mayor? You do not look like a Mayor. You look like a ladder.
  if party nib
    nib: Tadpole. A word from a professional. It is not the jumping that's hard. It's knowing which way is down before you get there.
    pdw_tadwick: Tadwick ALWAYS knows which way is down. It's the way the shouting comes from.

[npc pdw_pip]
name = Pip
sprite = char.child_f
face = face.folk.child_f.1
move = wander
script:
  if night
    pdw_pip: Pip is not supposed to be out. Pip is counting the lanterns. There are twenty-nine. There are always twenty-nine. Mam says do not count them, it is like counting somebody's teeth.
  elif pdw_jump_done
    pdw_pip: Tadwick landed on the Pie-House! Mother Gullet came out with a spoon! It was the best Jump Day in the whole world and it was eleven days long!
  else
    pdw_pip: Pip is Tadwick's sister. Pip is not jumping. Pip is the only one in the family with any sense, Mam says so, and Mam is the other one.
  pdw_pip: Why do big-folk say "I"? Miss Wade says it is because you each think there is only one of you. That is sad. Pip is lots.

[npc pdw_greeter]
name = Fisher Lob
sprite = char.murkin_a
face = face.folk.murkin_a.3
script:
  if !pdw_lob_met
    set pdw_lob_met
    pdw_greeter: "Welcome, big-folk, to Puddlewick town, / where the planks go up and the... planks go down."
    pdw_greeter: Lob greets the strangers. It is Lob's job, on account of Lob was already sitting here. The rhyme is extra. No charge for the rhyme. You could not charge for that rhyme.
  else
    pdw_greeter: Still biting badly. Lob has had this line in since breakfast and all he has caught is the same boot twice.
  choice
    "What's worth seeing?"
      pdw_greeter: The Jumping Green, east along the planks, where we pick the Mayor. The Sinking Feeling, behind you, which is an inn and also a fact. Dab's for dry goods, Hook and Scale for anything with an edge.
      pdw_greeter: And the sunset. It is free and it is the best thing we have. We face the houses at it.
    "How do I get to the Moon Abbey?"
      pdw_greeter: South pier, the lily-road, and old Sedge to get past. Sedge wants the Mayor's token. He is not a hard frog but he is a heavy one, and he stands in the way like furniture.
    "What are you fishing for?"
      pdw_greeter: Lob does not like to limit himself.
      if party nib
        nib: Try a worm on it. Nib notices you have not got a worm on it. You have not got a hook on it.
        pdw_greeter: Lob does not like to bother the fish.
    "Goodbye."
  if aldric_dead
    pdw_greeter: They say the big-folk King's candle has gone out, up Caldermark way. Lob is sorry. Lob does not know what a King is for, but a candle going out is a candle going out.

[npc pdw_pike]
name = Josune Pike
sprite = char.merchant
face = face.folk.merchant.5
script:
  if !pdw_jump_done
    pdw_pike: Pike, of Brindleford. Dry goods, wet goods and news. I've sixty yards of sailcloth sold to the eel-smokers and I can't be paid, because the bill wants countersigning by a Mayor, and for eleven days this town hasn't had one. It has had bunting.
    pdw_pike: If you can jump, for pity's sake, jump.
  else
    pdw_pike: Countersigned! In green ink, with a frog's thumbprint! I shall frame it. I shall bank it first and then frame it.
  pdw_pike: Queer thing, though. I've sold in Puddlewick twenty years and I'd have sworn it was a bigger town. I keep a ledger. Forty households, it says, in my own hand. I've counted the doors twice this week and I can't make it come to more than a dozen.
  if q.mq06 >= 100
    pdw_pike: I'm for home tomorrow, by Hollowmere. Though the carters on the High Road say Highcalder's all bunting too, just now. Bunting everywhere. I never trust a place that's put the bunting out. It means they want you looking up.

[npc pdw_lumen]
name = Brother Lumen
sprite = char.monk
face = face.folk.monk.2
script:
  if q.mq06 < 40
    pdw_lumen: Brother Lumen, of the Moon Abbey. I came for eels. One morning's errand. The eel-licence wanted a Mayor's hand on it, and here I have been ever since, in a state of holy patience, eating pie.
    pdw_lumen: You will want the Abbot, if you are who I think. He told the porter a month ago: "A lamplighter is coming. Do not let them stand in the rain." Abbot Ferrun has been blind for forty years. I have stopped asking how he knows things.
  elif q.mq06 < 100
    pdw_lumen: So you have met him. Did he turn his head before you spoke? He does that. The novices think it is holiness. I think he simply listens harder than the rest of us have ever had to.
  else
    pdw_lumen: The pen is gone from the Abbot's desk. Sister Vesper is writing the lists with a goose quill and says it is "perfectly adequate" in the voice she uses for funerals.
  pdw_lumen: We read the dead, you know. That is all the Order is. Every life comes to us as a book, and we read it aloud, once, start to finish, so that it has been heard. Then we shelve it. You would be surprised how many people were funnier than their neighbours knew.

[npc pdw_fennick]
name = Fennick
sprite = char.murkin_b
face = face.folk.murkin_b.3
script:
  if q.pdw_dice == 0
    pdw_fennick: Psst. Big-folk. Fennick has a cup, two bones and a philosophy. The game is Blot. Fifty gold a throw. Your spots against Fennick's, high takes the pot, and a pair of ones is a Blot, which is Nix laughing, and takes everything.
    pdw_fennick: "Throw the bones and trust your luck, / Fennick never... passed the buck." It is about honesty. It rhymes, so it must be true.
    quest pdw_dice 10
  elif q.pdw_dice == 20
    pdw_fennick: No more bones till Nix has had his share. A hundred gold, in the well, Granny Sump to witness. Fennick did not make the rule. Fennick only mentions it, every time, loudly.
    end
  elif pdw_dice_kept
    pdw_fennick: You kept Nix's share. Fennick will still throw with you. But the bones heard, big-folk. Bones have very small ears and they are all over.
  choice
    "Throw. (50 gold)" if gold >= 50
      gold -50
      * The bones rattle in the cup. Fennick breathes on them, which cannot be helping anybody.
      if pdw_dice_kept and rand < 30 or !pdw_dice_kept and rand < 47
        * {wren}'s spots are high. Fennick's are a two and a three, and he looks at them as at a pair of ungrateful children.
        pdw_fennick: Taken! Fairly taken. Fennick pays. Fennick's mother raised a frog who pays.
        gold 100
        add pdw_dice_wins 1
        if pdw_dice_wins == 3 and q.pdw_dice == 10
          pdw_fennick: And that is three. Now, custom. A third win off the same frog owes Nix his share: a hundred, into the well in the square. Granny Sump minds the well. Cheat Nix if you like. People do. Fennick has their names somewhere; they come in useful as bad examples.
          quest pdw_dice 20
      elif rand < 12
        * A pair of ones. The bones lie there looking up like two eyes.
        pdw_fennick: BLOT! Nix laughs, and when Nix laughs, Fennick collects. That is not greed. That is theology.
      else
        * Fennick's spots are high. He was already reaching for the pot, to save time.
        pdw_fennick: Ah, the bones are fickle. So is Fennick, but the bones are fickle first.
    "Are those bones honest?"
      pdw_fennick: They are loaded. Fennick says it openly. They are loaded both ways, on alternate throws, and Fennick has lost track of which throw it is. That is the game. That is why it is called Blot.
      if party nib
        nib: He is telling the truth. Nib checked his cup while he was talking. Nib also has his cup now. Nib will give it back. Probably.
    "No."
      pdw_fennick: A cautious big-folk. They live long and nobody sings about them.

[npc pdw_sump]
name = Granny Sump
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.pdw_dice == 20
    pdw_sump: You will be the one with Nix's share. Sump minds the well. A hundred, dropped in, and say "for the Blot, who started it". Or do not. Sump is old, she cannot chase you.
    choice
      "Here. For the Blot, who started it." if gold >= 100
        gold -100
        * The coins go down into the dark. There is a splash. Then there is a second, smaller splash, and Granny Sump brings up a long-handled net from beside her stool, tips the gold into her apron, and counts it.
        pdw_sump: What? Nix has a great many hands. This one is Sump's. Fennick is Sump's boy, and the well is how his losses come home for supper. You did not think it went to the fish.
        pdw_sump: But you paid when nobody could have made you, and that is the whole of Nix's religion, such as it is. The well gives change. Hold out your hand.
        give lucky_coin
        rep marginals 3
        xp 300
        quest pdw_dice 100
      "I won it. I'm keeping it."
        pdw_sump: Then keep it. Nix does not send the bailiffs. He only remembers, and he is the god of things going differently than you planned.
        pdw_sump: Sump will tell Fennick. The bones will hear of it. Bones are terrible gossips.
        set pdw_dice_kept
        rep marginals -2
        quest pdw_dice 100
      "Later."
        pdw_sump: The well is not going anywhere. That is the main thing about a well.
    end
  if !pdw_sump_met
    set pdw_sump_met
    pdw_sump: Sit, big-folk, you are blocking Sump's sun. Sump minds the well. It does not need minding. It is company.
  choice
    "Tell me about the moon."
      pdw_sump: The moon is the Reader's lamp. Morrow holds it up to see the page by, and the page is us. When it is full she is reading close. That is why you do not lie under a full moon: she is on your line that very minute, and a lie makes a blot.
      pdw_sump: When it is new, the lamp is out, and she rests her eyes. Then you may say what you like. Sump got married on a new moon. She said a number of things.
      if fullmoon
        pdw_sump: Tonight she is full. Mind your tongue, and go and look at the mere, if you never have. The Cousins come nearly to the planks when the lamp is bright. As if they could nearly read by it.
      elif newmoon
        pdw_sump: Tonight there is no lamp at all. Good night for secrets. There is a monk at the Abbey who has not spoken in nineteen years, except, they say, on nights like this.
    "Tell me about the wisps."
      pdw_sump: The Lantern Cousins. They came nine years back. Before that the mere was dark at night, like a decent mere.
      pdw_sump: We call them cousins because that is what you call a body who turns up at your door looking like the family and you cannot for your life say whose they are.
    "Tell me about the Sunken Library."
      pdw_sump: Tall-folk built it, the pale tall-folk from before, when the fen was a garden. Then it sank, or the world rose. Sump's granny said that at the bottom there is a book with everybody in it, and that you must never go and look yourself up.
      pdw_sump: She did not say what happens. Sump thinks nothing happens. Sump thinks you are not in it, and that is the trouble.
    "Just passing."
      pdw_sump: Everyone is. Sump has watched them do it for ninety years.

[npc pdw_dredge]
name = Dredge the Rope-Mender
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  * He is splicing rope with a pair of bone needles. There are two stools at his bench, and two mugs, and his hands keep passing the finished rope to his left, where nobody takes it, so that it has piled up on the planks.
  pdw_dredge: Dredge mends rope. Mooring, netting, bell and best. "A rope is like a friend, they say: / it holds until it... frays away." Dredge did not write that. Dredge does not know who did. It is carved on the bench.
  if pdw_jump_done
    pdw_dredge: Jump Day done, and the bunting to come down, and who do you think splices bunting? You are looking at him. Him and... him.
  choice
    "Who's the other stool for?"
      pdw_dredge: The other stool? That is where the rope goes.
      pdw_dredge: ...That is a strange thing to have said. Dredge heard it come out. A stool, for rope. With a mug.
      pdw_dredge: Dredge is going to go on splicing now, big-folk, if it is all the same to you. Dredge finds that if he stops, his hands do not know where to be.
    "Good rope."
      pdw_dredge: The best in the fen. It takes two to lay it properly, one to twist and one to walk it back. Dredge does both. He is very fast. He must be.

[npc pdw_frog]
name = A Frog
sprite = char.frog
face = face.folk.frog.2
move = wander
script:
  * It is a frog. An ordinary one, the size of a fist. It looks at {wren} with the calm of a creature that has never once been asked its opinion and holds several.
  if party nib
    nib: Do not. Do NOT ask if it is a relation. Every big-folk asks. That is a frog. Nib is a Murkin. It is like Nib pointing at a monkey and asking after your mother.
    nib: ...His name is Gerald and he owes Nib money, but that is beside the point.
  elif party saffi
    saffi: Before anyone says anything: no. A different order entirely. I looked it up. The Murkin find the comparison very funny, which is worse than if they minded.

[npc pdw_sedge]
name = Old Sedge
sprite = char.murkin_b
face = face.folk.murkin_b.1
script:
  if q.mq06 >= 40
    pdw_sedge: Over and back, over and back. The lilies have got used to you. They do not get used to many.
    if q.mq06 >= 100
      pdw_sedge: You are lighter than when you first went over. Sedge would know. Forty years on this pier weighing people with his eyes. Something has been taken off you, or put down.
  elif has pdw_lily_token
    pdw_sedge: That is the token. Bog-oak, forty frogs round the rim, Sedge has counted them with his thumb in the dark. Go on over, then.
    pdw_sedge: Step on the white lilies. Not the yellow. The yellow are thinking about it. And if a lantern keeps pace with you out on the mere, let it. They only walk people home.
    if party nib
      nib: Nib would like the record to show he is on the lily-road lawfully, with a token, by the front way, for the first time in his life. It feels terrible. No wonder honest people look like that.
  else
    pdw_sedge: Lily-road. Mayor's token, or no road. Sedge does not make the rule, Sedge is only very large and standing here.
    if !pdw_jump_done
      pdw_sedge: And there is no Mayor to give a token, not till the Jump is jumped. Eleven days. Sedge has had monks backing up on that pier like eels in a weir.
      if q.mq06 == 10
        quest mq06 20
    else
      pdw_sedge: The Jump is jumped, Sedge heard the bell. Go and see Glub at the Green. He will have a token for you; he gives them to anyone with a sad enough face.
  pdw_sedge: You can walk to the Abbey without the lilies, mind. Round by the reed-flats, wet to the knee. But the porter turns back anyone the marsh has not sent properly. He is worse than Sedge. Sedge at least will chat.

[npc pdw_brolly]
name = Brolly the Eel-Herd
sprite = char.murkin_a
face = face.folk.murkin_a.2
script:
  if q.pdw_heron == 0
    pdw_brolly: Brolly herds eels. Do not laugh. You herd them with a lantern and a great deal of swearing. "The eel goes left, the eel goes right, / the eel goes... where it likes, all night."
    pdw_brolly: And then comes Stiltshanks. A heron as tall as the Lily Hall. He stands in Brolly's pens like a lord at a buffet. Sixty eels this month. And on Jump Day morning he took the Mayor's chain right off its peg, because it shone.
    pdw_brolly: His roost is east, in the Heronry. There is a boat at the east pier. Brolly would go himself, only Brolly has seen him eat.
    choice
      "I'll see to the heron."
        pdw_brolly: You will? Oh, mind his beak. It goes through a punt.
        if !pdw_toad_done
          pdw_brolly: And mind the toad. There is a toad knight on the east pier who lets nobody by. He has been there six years. We row round him. You big-folk will not fit round.
        quest pdw_heron 10
      "What would you want done with him?"
        pdw_brolly: Done? Brolly wants his eels left alone and the chain back before the investiture. How is your business. Brolly is an eel-herd, not a judge.
      "Not my trouble."
        pdw_brolly: No. It is Brolly's. It has a six-foot neck.
  elif q.pdw_heron == 10
    pdw_brolly: East pier, the boat, and the far end of the Heronry. You will know the nest. It is the one made of other people's things.
  elif q.pdw_heron == 20
    if pdw_heron_killed
      pdw_brolly: Dead? Stiltshanks? Brolly did not think anything could. Well. Brolly will not say he is sorry. Brolly will say it quietly that he is a little sorry. He was a handsome brute.
      pdw_brolly: Here is the bounty, and smoked eel, since there will be eel to spare now.
      gold 450
      give pdw_smoked_eel 3
    else
      pdw_brolly: Gone off east with his chick, you say, and not coming back for the whistle? HA! Brolly will have one of those whistles on every post!
      pdw_brolly: Here is the bounty. And Nettle says the herons keep the lurkers out of the pens, so she is pleased with you too, and when Nettle is pleased there is pie.
      gold 350
      give pdw_fly_pie 3
      rep lodge 2
    * The Mayor's chain goes back on its peg in the Lily Hall. Forty links.
    take pdw_chain
    xp 700
    quest pdw_heron 100
  elif pdw_heron_killed
    pdw_brolly: Lurkers in the pens last night. Two of them, eyes like saucers. Stiltshanks never let a lurker within a furlong. Brolly is beginning to think he was paying that bird in eels and did not know it was wages.
  else
    pdw_brolly: Quiet pens, fat eels, and a heron on the skyline keeping his distance like a gentleman. Brolly could not ask more.

[npc pdw_bulwarp]
name = Ser Bulwarp of the Reed Lance
sprite = char.frog
face = face.folk.frog.0
script:
  if q.pdw_toad == 0
    * A toad the size of a wheelbarrow stands square across the pier in a helmet made from a kettle, holding a bulrush at the salute. Moss has grown on his north side.
    pdw_bulwarp: HALT. None pass the East Pier save by defeating Ser Bulwarp of the Reed Lance in honourable combat. So I vowed. I, you will notice. I am a toad. We say "I". We are not frogs, whatever you have heard.
    pdw_bulwarp: Six years I have held this pier. In six years, no challenger. They row around me. One of them waves.
    quest pdw_toad 10
  else
    pdw_bulwarp: The pier stands. I stand. The vow stands. Have you come to fight, or to row around me like the rest?
  choice
    "Then I challenge you."
      pdw_bulwarp: You DO? Oh! Oh, at last. Wait, I had a speech. "Have at thee" was in it. HAVE AT THEE!
      battle toad_knight nolose
      if won
        pdw_bulwarp: Beaten! Soundly! Did you see? Of course you saw, you did it. Oh, that is a weight off the helmet. Six years of undefeated is a terrible thing to carry about. Nobody can relax near you.
        pdw_bulwarp: The pier is yours, and this. It was to be my trophy when I won. I find I like it better as a prize for losing.
        give stone_ward
        run pdw_toad_freed
      else
        pdw_bulwarp: I... won? Oh. Oh dear. That is not how I pictured it. Are you hurt? I am so sorry. Get your breath, and we can go again whenever you like. Please do come again.
        heal
    "What exactly did you vow?" if party corwin
      pdw_bulwarp: To hold the East Pier of Puddlewick against all comers, that none might pass, until bested.
      corwin: Who took the vow from you?
      pdw_bulwarp: ...Nobody. I made it alone, at dawn. It seemed the sort of thing one did.
      corwin: Then hear it from a man who held a line long after there was nothing behind it. A vow's a promise to someone. Yours has nobody on the other end. You've not been keeping an oath for six years, ser. You've been keeping a pier company.
      pdw_bulwarp: ...
      pdw_bulwarp: They wave, you know. One of them waves. I thought it was mockery. Do you suppose it was only waving?
      corwin: I'd lay money on it. Stand down, Ser Bulwarp. The pier's held. I relieve you.
      * The toad lowers the bulrush. It takes him a moment; the arm has set.
      pdw_bulwarp: Relieved. By a knight. Properly. Take this, ser. I was saving it for whoever beat me, and I think on the whole you have.
      give ring_guard
      rep crown 1
      run pdw_toad_freed
    "Six years is a long time to wait for a fight."
      pdw_bulwarp: It is. I had expected, I think, more of a queue.
      pdw_bulwarp: But a vow is a vow. If I simply stepped aside I should have stood here six years for nothing, and I could not bear that. If I am beaten, I stood here six years for something. You see the difference. It is the only thing I have.
    "I'll come back."
      pdw_bulwarp: I shall be here. That is rather the point of me.

[script pdw_toad_freed]
script:
  set pdw_toad_done
  xp 500
  quest pdw_toad 100
  pdw_bulwarp: I shall find a new post. Somewhere with no pier at all, so that nobody need go round. Farewell, and thank you. Truly.
  warp pdw_town J

[npc pdw_bulwarp_free]
name = Ser Bulwarp, Retired
sprite = char.frog
face = face.folk.frog.1
script:
  pdw_bulwarp_free: I guard this corner now. There is nothing in it. I chose it for that. Nobody wishes to pass, and so I have failed no one all day.
  if pdw_jump_done
    pdw_bulwarp_free: They have asked me to judge the Long Leap next year. A toad's eye is impartial; we think all frogs jump absurdly. I said yes. I have a great deal of saying yes to catch up on.
  if night
    pdw_bulwarp_free: The lights on the mere came to the pier every night I stood there. Six years. I used to give them the salute. One feels one should. They have the look of people on duty.

[npc pdw_wisp]
name = A Lantern Cousin
sprite = char.ghost
face = face.folk.ghost.6
script:
  * A light the size of a held candle stands at the end of the planks, just over the water. Close to, there is a shape in it: small, grey, crouched the way a Murkin crouches to be polite. Its mouth is moving. Nothing comes out.
  if has pdw_hat_names
    choice
      "Read it the names from Glub's hat."
        * {wren} unfolds the eel-skin and reads, slowly, one name and then the next. The light does nothing for eleven names.
        * At the twelfth it leans in.
        if fullmoon
          * The moon is full on the black water, and by that lamp, for the length of a breath, the grey shape has a face: an old one, and startled, like someone woken by their own name called in the street.
          "The Lantern Cousin": ...Dredge? Is the rope walked back?
          * Then the moon is only the moon, and the light is only a light. But it stays at the planks a long time, looking up the pier towards a rope-mender's bench with two stools.
          if !pdw_wisp_read
            set pdw_wisp_read
            * Something small lies on the last plank where the light stood: a seed-pod of the black lily, which the Murkin say flowers once, under one moon, for one person.
            give seed_luck
            xp 400
        else
          * It brightens, and wavers, and for a moment seems about to know something. Then it settles back into being a light. The name was almost enough. A brighter lamp might do it: the Murkin say the moon reads closest when she is full.
        if party nib
          nib: Do not stop at twelve. Read them all. Nib will hold the lantern. Nib has stood on the wrong side of this, calling, and it matters that somebody goes to the end of the list.
      "Stand with it a while."
        * {wren} stands at the end of the pier. The light stands just past it. Nobody says anything. After a time it does not feel like silence; it feels like two people waiting for the same boat.
      "Leave it be."
  else
    * It keeps pace when {wren} moves along the planks, a step behind, the way a child follows who has not been told it may not.
    if party elowen
      elowen: It is not a spirit. A spirit is someone who has gone on. This is someone who has been taken out of the middle of the sentence, and the sentence does not know how to close.
    if party corwin
      corwin: Same as Greywatch. Smaller. It's always worse when they're smaller.

[npc pdw_moth]
name = Mothwing Quill
sprite = char.murkin_b
face = face.folk.murkin_b.4
script:
  pdw_moth: The Moth Market, open dusk to dawn, closed if you ask where anything came from. "What the day-stalls will not sell, / Quill has got, and... priced as well."
  if party nib
    pdw_moth: Is that NIB? Quill thought you were dead. Quill told several people you were dead. One of them paid Quill for the news.
    nib: Then Nib wants half.
    pdw_moth: Quill will take it off the price of the smoke bombs. You always did go through smoke bombs.
  choice
    "Show me."
      shop pdw_moth
    "Why only at night?"
      pdw_moth: Day customers want receipts. Also the Cousins come by at night, and Quill finds they keep the browsers honest. Nobody lifts a thing with twenty-nine lanterns looking on.
    "No."

[script pdw_rub_well]
script:
  * Under the scribble, pale letters come up on the well-coping, in a hand that was old when Puddlewick was reeds. Not Murkin scratch-marks. The tall thin script of the people before.
  "Ghost-text": HERE THE GARDEN'S THIRD FOUNTAIN. DRINK, AND BE THE AGE YOU LIKE BEST.
  * Below it, much later, in Murkin scratch: IT IS JUST WATER. WE CHECKED.
  if !pdw_rub_well_done
    set pdw_rub_well_done
    xp 150

[script pdw_rub_heron]
script:
  * The stone under the reeds is dressed, and too white for the fen. The rubbing brings up a single line in the tall script of Asterane, cut deep, as if the cutter had wanted it to last.
  "Ghost-text": HERONRY OF THE PRINCESS-SCRIBE. THE BIRDS ARE NOT TO BE EDITED. LET SOMETHING HERE STAY AS IT WAS MADE.
  if !pdw_rub_heron_done
    set pdw_rub_heron_done
    xp 150
  if party elowen
    elowen: Someone among them knew, then. One at least. It is a lonely thing to be right in a city that is happy.

[script pdw_heron_nest]
script:
  if q.pdw_heron >= 20
    * The great nest stands empty, a hill of hats and oars and bright rubbish. The wind turns over a teaspoon.
    end
  * The nest is the size of a hayrick and made of everything Puddlewick has lost in ten years: oars, hats, a weathercock, somebody's left boot. On top of it stands Stiltshanks, as tall as a house, one yellow eye turned down.
  * Round his neck, like a lady's necklace, hangs a chain of green bronze. Under his breast feathers something small and grey and ugly is shouting to be fed.
  if q.pdw_heron == 0
    * Whatever this is, it is somebody's trouble. A heron this size does not go short of enemies.
  choice
    "Draw steel. The chain comes back."
      battle giant_heron giant_heron
      if won
        * The great bird goes down across his own nest like a fallen mast. The chain slides off into the reeds. Under the wreck of him the small grey shouting has stopped, and then starts again, quieter, not understanding.
        set pdw_heron_killed
        give pdw_chain
        if party elowen
          elowen: The chick will not live a week alone. I will not say that you were wrong. I will say that I am going to stay behind a moment, and I would ask you not to watch.
        if party nib
          nib: He was only doing what Nib does. Shiny thing, nobody looking. Nib would like us to move along now, please.
        run pdw_heron_done
      else
        * Stiltshanks shakes out his feathers and settles back over the chick, unoffended. He has seen off punts.
    "Blow the reed whistle." if has pdw_reed_whistle
      * The whistle makes a noise like a kettle with a grievance. Stiltshanks' whole neck goes rigid. He claps his beak, twice, in what is plainly the heron for "there is no need for that".
      * Then he stoops, lifts the grey chick in his bill as gently as an egg, and goes up off the nest in three beats that flatten the reeds. The chain, snagged on a broken oar, stays behind. He does not look back for it. East, and gone.
      give pdw_chain
      if party saffi
        saffi: Fascinating. One: herons hear much higher than we do. Two: that note must be agony. Three: I would like it recorded that the cheap whistle solved what the expensive swords were about to.
      if party nib
        nib: Took the little one and left the sparkle. Well. Nib has been shown up by a bird.
      run pdw_heron_done
    "Leave him. Come back with a better idea."
      * Stiltshanks watches {wren} back away down the reed-path with the patience of something that has never once been in a hurry.

[script pdw_heron_done]
script:
  if q.pdw_heron == 0
    * A Mayor's chain. Someone in Puddlewick will be missing this: the eel-herd by the pens in the south-west, perhaps, whose eels are all over this nest in bones.
  quest pdw_heron 20
  xp 400
