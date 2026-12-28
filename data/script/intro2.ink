# The first time for three more things, each seen done by somebody else before it is there to
# be done oneself: a notice board, somebody courting, a house. (The others are in intro.ink; who
# stands where is in data/maps/intro2.map; src/game/intro.rs, jobs.rs and heart.rs have the rest.)
#
# When they are met by one who follows the tale:
#   Hollowmere   on the way from the mill up to the well (q.mq00 60): the Reeve puts up a board
#                    again: Pip reads it out (if the board is touched later on); Wenna at the
#                    board of Brindleford, Goodwife Tansy at that of Highcalder (intro.ink)
#   Brindleford  the first bed at the Hen: no room, and what a house costs over the bridge
#                at the fair: Long Dickon proposes to a cow
#                    again: an old couple before the chandler's in Highcalder
#                the Hen, on coming in with Ser Corwin: Dickon and Tilly. By night: their lamp
#                over the bridge: a table that will not go through a door, and a house for sale
#                    again: Hobb, a note on the board, Horace Wax in Highcalder
#   later        the first evening in a house of one's own
#                the first present and the first evening with one of the eight who can be
#                courted, whoever that is: it is they who begin
#
# Flags: taught_board taught_court taught_house taught_give taught_hour.

# ================================================================ Hollowmere: a board

[script intro2_board_near]
script:
  if day
    run intro2_board_hlm_village

# Also when the board is touched before that, or after.
[script intro2_board_hlm_village]
script:
  if q.mq00 >= 70
    run intro2_board_pip
  else
    scene hero 20,9
    scene walk hlm_reeve 19,8
    scene face hlm_reeve 20,7
    scene face hero 20,7
    scene shake
    * The Reeve is at the new board with a hammer. He has a piece of paper in one hand and four nails in his mouth. He has just hit his thumb.
    scene walk hlm_ames 21,8
    hlm_ames: What's wrong with standing on the step and shouting, Aldous?
    hlm_reeve: Nobody LISTENS, Goody. This is for people who can read.
    hlm_ames: There's nine of us.
    hlm_reeve: It hung in the Moot House for thirty years, and nobody went in. So I put it out here. And I went to fetch my hammer, and they'd ALL got there before me!
    choice
      "What does it say?"
        hlm_reeve: That's private. ...No, it isn't. That's what it's FOR. Read it!
      "You've got a nail in your beard."
        * He looks for it. He finds two.
      "Where's your hat, Reeve?"
        hlm_reeve: Read the BOARD!
    set taught_board
    set intro2_hat
    board read
    scene face hlm_ames 26,6
    hlm_ames: I'd ask that hen, dear. She's been sitting very straight all morning.

# While he stands beside it.
[script intro2_reeve]
script:
  if q.mq00 == 60 and taught_board
    if intro2_hat == 1
      hlm_reeve: I had it on when I left the house. I know that, because Goody Ames said good morning to it.
    else
      hlm_reeve: Eleven people have looked at it since breakfast. That's more than ever came to the Moot.
    end

# After the well.
[script intro2_board_pip]
script:
  scene come hlm_pip 19,8
  scene face hlm_pip 20,7
  * Pip has his finger on the new board.
  hlm_pip: LOST. ONE... HAM. BROWN. Who'd lose a HAM?
  choice
    "Hat. It says hat."
      hlm_pip: Oh. That's much worse. ...Whoever finds it will be PAINTED?
    "Go on. What's next?"
      hlm_pip: Whoever finds it will be... PAINTED? What colour?
  * You look over his shoulder. It says "paid".
  hlm_pip: They give you MONEY? For doing what it says? I can't even get a penny for doing what Mam says!
  set taught_board
  set intro2_hat
  board read
  hlm_pip: I bet it's under a hen. Everything's under a hen.

[npc intro2_hen]
name = A Proud Hen
sprite = char.chicken
face = face.folk.chicken.0
script:
  if intro2_hat == 1
    * The hen is sitting on something brown. It has a brim.
    choice
      "Excuse me."
        * You put one hand under her. She pecks the other one.
      "Shoo!"
        * She stands up, turns round, and sits down again.
        * This time you are quicker.
      "Look! A beetle!"
        * She looks. It is all the time you need.
    scene leave intro2_hen
    * You have the Reeve's hat. It is warm. There is an egg in it.
    board take intro2_hat hlm_reeve
    board cheered intro2_hat
    set intro2_hat_got
  else
    * A hen in the grass. She is sitting very straight, on something brown. She does not get up for you.

# He pays (src/game/jobs.rs gives the money afterwards).
[script intro2_hat_back]
script:
  hlm_reeve: My HAT! Where was it? No. Don't tell me in front of Goody Ames.
  choice
    "There's an egg in it."
      hlm_reeve: In my hat?
      * He takes the egg out and looks at it. Then he puts it in his back pocket, very carefully, and leans against the board.
    "Reeve, wait, there's an..."
      * He puts it on. There is a small noise.
      hlm_reeve: ...What was that?
      * Something runs down behind his ear.
    "It suits you."
      hlm_reeve: It's warm.
      * He pulls it down hard over his ears. There is a small noise. He stands quite still.
  if !hlm_night
    scene walk hlm_reeve 19,8
    scene face hlm_reeve 20,7
  * He tears his note off the board, folds it, and keeps the nail.
  hlm_reeve: That's done, then. Hold out your hand. One. Two. Three. ...Don't talk to me while I'm counting. One. Two.
  set intro2_hat 2

# The other two boards, for who touches one before anybody has shown them.
[script intro2_board_brf_town]
script:
  scene come brf_piper 5,7
  run intro_board

[script intro2_board_hcl_city]
script:
  scene come hcl_goodwife 38,7
  run intro_board_eggs

# ================================================================ Brindleford: no room at the Hen

[script intro2_hen_full]
script:
  if !intro2_hen_full and !pryce_exposed
    set intro2_hen_full
    scene come brf_fairgoer 7,4
    brf_fairgoer: Here's your key, Hobb. I've cleared out the chest.
    * Drover Hask has a shirt over his arm, half a cheese, and one boot.
    brf_hobb: You paid thirty gold for that chest. You could have gone on using it.
    brf_fairgoer: I've got nothing left to put IN it.
    scene walk brf_fairgoer 8,8
    scene fall brf_fairgoer
    * He lies down in the middle of the floor and puts the cheese under his head.
    brf_hobb: Four beds and nineteen drovers. That's what a shut bridge does. You can have half of Master Ambry's. Take the side by the wall. He kicks.
    choice
      "Doesn't anybody here have a bed of their own?"
        brf_hobb: Len Harbin has, over the bridge. He's selling the house round it. Three hundred and fifty gold, and it's got a hole in the roof. But nobody kicks.
      "What about the man on the stool?" if !corwin_joined
        brf_hobb: Ser Corwin? He never asked for a bed. Nine years on that stool. My wife puts a blanket on him. He thinks it's the dog.
        brf_hobb: If you want better, Len Harbin's selling his house, over the bridge. Three hundred and fifty gold.
      "Ten gold, for half a bed?"
        brf_hobb: For three hundred and fifty you can have old Harbin's house, over the bridge. Then you can lie across it.

# In the evening, wherever they sleep. (A name that comes early: these are tried in order.)
[chat a00_same_stool]
where = inn
when = corwin_joined and !home_own_brf and !home_own_hcl
script:
  corwin: This one's too soft. The last one was too short.
  choice
    "Did you like the stool better?"
      corwin: It was always the same stool.
    "You could sleep on the floor."
      corwin: I did, on Tuesday. You stepped on me.
  * He turns his pillow over, and looks at that side.
  corwin: Hobb says the carter's cottage is for sale. Over the bridge. I only mention it.

# ================================================================ Brindleford: over the bridge

# They have gone when one comes to the town again.
[script intro2_enter_brf]
script:
  if taught_house or home_len_met or home_own_brf
    set intro2_nan_off

[script intro2_len_far]
script:
  tile brf_town 29,26 m
  scene look 29,26
  "Somebody": LEFT, Dad! Your OTHER left!
  * There is a crash, farther down the bank.

[npc intro2_nan]
name = Nan Harbin
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if !taught_house
    run intro2_len
    end
  intro2_nan: The horse has to eat first. She thinks I don't know that she's got hay under that mattress.

[npc intro2_cart_horse]
name = Nan's Horse
sprite = char.horse
face = face.folk.horse.0
script:
  * The horse has a mattress on her back, and six saucepans. When she breathes, they ring.

[script intro2_len_near]
script:
  run intro2_len

[script intro2_len]
script:
  tile brf_town 29,26 m
  scene hero 28,27
  scene face hero 29,26
  * There is a kitchen table in the door of the cottage. Half of it is outside.
  intro2_nan: You! Have you got arms? Take that corner.
  choice
    "How did it get in?"
      home_len: I've been asking myself that for forty years.
    "On three?"
      intro2_nan: Don't say three. He goes on two.
    "I'm only passing."
      intro2_nan: Nobody's passing. There's nothing behind us but a hedge.
  home_len: One. Two...
  scene shake
  * You pull. A piece of the door frame comes off. The table stays where it is.
  home_len: Leave it, Nan. Your mother liked it there.
  intro2_nan: In the DOOR?
  * She puts her foot against the table and pushes. It slides back into the kitchen. It goes that way quite easily.
  tile brf_town 29,26 +
  scene shake
  intro2_nan: Fine! It's sold with the house. Three hundred and fifty gold, with the table, and that's THAT.
  home_len: She wants me to come and live with them in Netherby. Three boys, and one spare bed. I'm told I snore.
  intro2_nan: Where do you live, then?
  choice
    "At inns, mostly."
      intro2_nan: For ten gold a night? Dad. How many nights is that?
      home_len: Thirty-five.
      intro2_nan: There you are. In thirty-five nights you'd have had a house.
    "I had half a room. The other half was oil cans."
      home_len: Berta would have liked that. She always said we had too much space.
    "I've got a bag."
      intro2_nan: Does it keep the rain out? No? Nor does this. But there's a bucket.
  set taught_house
  set home_len_met
  home_len: You can go in and look, if you want. It's swept.
  choice
    "Show me."
      run intro2_len_in
    "Another time."
      home_len: I'm in no hurry. It's Nan who's in a hurry.

# He is moving out as well (home.ink).
[script intro2_wax]
script:
  set taught_house

# Through the empty room.
[script intro2_len_in]
script:
  tile brf_town 29,26 +
  tile home_brf 8,7 m
  tile home_brf 4,7 p
  warp home_brf A
  scene hero 9,9
  scene come home_len 7,8
  * One room. By the left wall there is a bucket. A drop falls into it.
  home_len: Mind the table. The bed stood over there. You can see where its feet were.
  scene walk home_len 10,6
  scene face home_len 10,5
  home_len: And that was Berta's chair, by the window. She could see who was coming, and be out.
  choice
    "What's that noise?"
      home_len: That's the river. After a year you don't hear it. Then you stay a night with your daughter, and you can't sleep.
    "How bad is the roof?"
      home_len: One bucket. In a wet year, a bucket and a half.
    "It's empty."
      home_len: It is now. It used to be so full that I went out and sat in the cart.
  scene walk home_len 8,8
  scene face home_len 8,7
  * He wipes the table with his sleeve. It was clean.
  home_len: Well. That's all of it. I paid eleven gold.
  # (No crowd on the square just now.)
  if !intro_law_seen
    set intro_law_seen
    set intro2_law_kept
  set intro2_nan_off
  warp brf_town 28,27
  if intro2_law_kept
    set intro2_law_kept 0
    set intro_law_seen 0

# What he does when it is sold.
[script intro2_len_goes]
script:
  set intro2_nan_off
  tile brf_town 29,26 +
  * He takes a small bag, and goes.
  scene walk home_len 32,24
  scene wait 5
  scene walk home_len 31,26
  home_len: My hat.
  * It is on his head. He goes again.
  scene walk home_len 32,23

# ================================================================ the first evening

[item home_stool_hen]
name = Stool from the Hen
kind = home
class = seat
price = 12
icon = tile.obj.stool
desc = It is new, Hobb says. Nobody has ever sat on it. There are two dents in it, and the mark of a spur.

[piece home_stool_hen]
as = q
sprite = tile.obj.stool
tags = seat

[script intro2_home_brf]
script:
  if home_own_brf and !intro2_evening_brf
    if night
      run intro2_evening_brf
    elif !intro2_first_brf
      set intro2_first_brf
      * Your boots are loud in here. There is a hearth, and a drip by the left wall, and that is all.
      choice
        "Sit down on the floor for a bit."
          time until 20
          run intro2_evening_brf
        "Go and get some things first."

[script intro2_evening_brf]
script:
  set intro2_evening_brf
  scene hero 7,8
  * It is dark outside. You can hear the river. You sit on the floor and eat bread out of the paper.
  if party corwin
    corwin: Nobody's snoring.
    * It is Ser Corwin who usually snores.
  * Somebody kicks the door. They have their hands full.
  scene come brf_hobb 9,8
  scene face brf_hobb 7,8
  brf_hobb: I was just passing.
  * The Speckled Hen is on the other side of the river. He puts down a stool.
  brf_hobb: For the house. It's new. Nobody's ever sat on it.
  * There are two deep dents in it. A spur is stuck in one of the legs.
  if party corwin
    corwin: That's my stool.
    brf_hobb: It's a very similar stool.
  choice
    "Nine years of nobody?"
      brf_hobb: He never paid for it, so it doesn't count.
    "It's a good stool. Thank you."
      brf_hobb: It's oak. You can't get him off it. It. You can't get IT off... Good night.
    "Do you want to sit down?"
      * He sits down on it. He stays for an hour and tells you what everybody in Brindleford paid for their roof.
  give home_stool_hen
  scene walk brf_hobb 9,9
  brf_hobb: It's quiet over here. I don't think I'd like it.
  scene leave brf_hobb

[script intro2_home_hcl]
script:
  if home_own_hcl and !intro2_evening_hcl
    if night
      run intro2_evening_hcl
    elif !intro2_first_hcl
      set intro2_first_hcl
      * Two rooms, and nothing in either of them. You say something, to hear what it sounds like. It sounds as if there were two of you.
      choice
        "Sit down on the floor for a bit."
          time until 20
          run intro2_evening_hcl
        "Go and get some things first."

[script intro2_evening_hcl]
script:
  set intro2_evening_hcl
  scene hero 10,7
  * It gets dark. There are lamps all the way up King's Hill. The floor is warm, and it smells of roses and tallow.
  scene come hcl_wicke 12,8
  scene face hero 12,7
  scene face hcl_wicke 10,8
  * Mistress Wicke comes up the stairs with a chair. She steps over the third one from the top without looking.
  hcl_wicke: This is left over. It doesn't creak.
  * She puts it down. It creaks.
  choice
    "Whose is it?"
      hcl_wicke: Nobody's.
      "Horace, downstairs": HAS ANYBODY SEEN MY CHAIR?
      hcl_wicke: Nobody who matters.
    "Thank you. It's lovely."
      "Horace, downstairs": HAS ANYBODY SEEN MY CHAIR?
      hcl_wicke: Good night.
  give home_chair
  scene leave hcl_wicke

# ================================================================ Brindleford: somebody else's courtship

[npc intro2_cow]
name = Duchess
sprite = char.duchess
face = face.folk.duchess.0
script:
  if intro2_tilly == 1
    * Duchess has a corner of paper in her mouth.
  elif intro2_tilly >= 2
    * Duchess has a blue ribbon round one horn. She has eaten the one from the other horn.
  else
    * A cow. She looks as if somebody had just asked her something.

[script intro2_dickon]
script:
  if intro2_tilly == 1
    brf_drover: I'm going in there. I'm going in there any minute.
    end
  elif intro2_tilly >= 2
    brf_drover: She says it's crooked. I say it's the lamp that's crooked. We've been at it since breakfast.
    * He looks very happy about it.
  elif !taught_court
    run intro2_cow
    end

[script intro2_cow]
script:
  scene face brf_drover 14,18
  * Long Dickon has his back to you. He is holding a paper lampshade behind it. He is talking to a cow.
  brf_drover: ...and I'm away from home eight months of the year. But I'd think of you. Mostly in the evenings.
  * The cow chews.
  brf_drover: That's how SHE'LL look, too.
  scene face brf_drover 15,17
  brf_drover: ...How long have you been standing there?
  choice
    "Long enough. Who's it for?"
      brf_drover: Tilly, at the Hen. Duchess is only helping out.
    "I think she'll say yes."
      brf_drover: She says yes to everybody, she's a cow. It's Tilly at the Hen I'm worried about.
    "I haven't seen anything."
      brf_drover: Good. ...Could you see a bit more? I need somebody who can talk.
  brf_drover: You be Tilly. Stand here. Duchess, shove up.
  scene walk intro2_cow 13,18
  scene hero 14,18
  scene face hero 15,18
  scene face brf_drover 14,18
  brf_drover: Tilly. I've been sitting by your door for three weeks, and I don't even like beer.
  choice
    "What's wrong with the beer?"
      brf_drover: That's just what she'll say! What do I say THEN?
    "Moo."
      brf_drover: Don't. I'm nervous enough.
    "What have you got behind your back?"
      brf_drover: You're not to see it yet!
  * He holds the lampshade out in both hands. There are two names on it in charcoal. The top one is DICKON. The one under it is TILY.
  brf_drover: My mother and father had theirs up for thirty years. He'd gone brown. But you could read her right across the yard.
  choice
    "There are two L's in Tilly."
      * He looks at it for a long time.
      brf_drover: I can squeeze one in.
      set intro2_two_l
    "It's a good shade."
      brf_drover: It's the only one Nell had that nobody had sat on.
    "What if she says no?"
      brf_drover: Then I've got a lampshade.
  * Duchess eats a corner of it.
  set taught_court
  set intro2_tilly 1

# He does go in there.
[script intro2_enter_inn]
script:
  if intro2_tilly == 1 and corwin_joined
    run intro2_tilly

[script intro2_tilly]
script:
  scene hero 7,10
  scene come brf_drover 9,8
  scene face hero 9,8
  * The door bangs. It is Long Dickon. He has combed his hair with water.
  brf_drover: TILLY!
  scene walk brf_maid 10,8
  scene face brf_drover 10,8
  scene face brf_maid 9,8
  brf_maid: You needn't shout. What's happened?
  brf_drover: Duchess, will you marry me?
  * The piper stops in the middle of a verse.
  brf_maid: Who's Duchess?
  brf_drinker: That's his COW!
  brf_drover: I only practised on her. And on that one there.
  * Everybody looks at you.
  brf_maid: And what did you say?
  choice
    "Moo."
      brf_maid: That's more than I've had out of him in three weeks.
    "I asked about the beer."
      brf_maid: Did he like it?
      brf_drover: No.
    "He's better when you don't look at him."
      * She looks at the floor. He gets a bit better.
  * Dickon holds out the lampshade. There is a corner missing.
  if intro2_two_l
    brf_maid: You've squeezed in an L.
    brf_drover: I was told there were two.
  else
    brf_maid: Who's Tily?
    brf_drover: ...Isn't that it?
    * She takes the charcoal from behind her ear, where she keeps it for the slate, and puts in an L.
  brf_maid: Three weeks I've swept round your boots, and you never once lifted them. ...Yes. Of course, yes.
  scene fall brf_drover
  * He sits down. There is no chair there.
  scene rise brf_drover
  set intro2_lamp
  scene hero 12,5
  scene face hero 12,4
  * Hobb takes three jugs out of the window and puts a lamp there. Tilly hangs the shade on it. Then nobody does anything, and after a while you see that they are all waiting for the lamplighter.
  run kindle_lamp
  scene shake
  * They clap and stamp on the floor. You can read it from the bar: DICKON, and TILLY.
  brf_hobb: It burns till the wedding. Who's paying for the oil?
  set intro2_tilly 2
  xp 20

[script thing_lampshade]
script:
  * DICKON, and TILLY. One corner of the shade is gone.

[script intro2_window]
script:
  if !intro2_window
    set intro2_window
    * There is a lamp in the window of the Hen. The shade has two names on it, the wrong way round from out here. One corner has been eaten.
    if party corwin
      corwin: I sat under that window for nine years. There was never a light in it.

[bark intro2_court_street]
who = brf_cheesewife brf_washer brf_carter brf_pedlar
with = folk
where = brf
when = intro2_tilly == 2
script:
  He asked the cow first! / The cow said no.
  She's got him to lift his boots. / Never!
  They argue about which way the shade hangs. / So did we, and look at us.

# ================================================================ Highcalder: for who missed the cow

[npc intro2_ida]
name = Ida Crumb
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  run intro2_crumb

[npc intro2_walter]
name = Walter Crumb
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  run intro2_crumb

[bark intro2_crumb_near]
who = intro2_ida
with = intro2_walter
where = hcl_city
how = near
when = !intro2_crumb
script:
  That's an E. / That's a SPIDER, Ida.
  WATER. It says WATER. / It says Walter!

[script intro2_crumb]
script:
  if intro2_crumb == 1
    intro2_ida: It hangs very nicely. You can read mine from the bridge.
    intro2_walter: You can read hers from GULLSWORTH.
  else
    scene hero 6,21
    scene face hero 7,21
    scene face intro2_ida 6,21
    scene face intro2_walter 7,21
    * An old couple are standing in front of the candle shop. They have an old paper lampshade between them. It has gone as brown as a loaf.
    intro2_ida: You've got young eyes. What does that say?
    * There are two names on it. One is IDA. The other one has run.
    choice
      "Water?"
        intro2_ida: HA! Forty-four years I've been married to Water!
      "Walter. It's quite clear."
        intro2_ida: That's only kindness, Walter. Look at that FACE.
      "I'm staying out of this."
        intro2_walter: Wise. I got into it in 1155.
    intro2_walter: It was raining! I asked her on the town wall, and I held it over her head!
    intro2_ida: He did. So I never got wet, and he never got spelled.
    intro2_walter: We're buying a new one. Mistress Wicke won't do the writing. She says it doesn't count unless you do it yourselves.
    intro2_ida: And he's not touching it. He writes like a hen.
    choice
      "Then each write the other one's."
        * They look at each other. It takes them some time, and both put their tongues out to do it.
        * Hers says WALTE. She ran out of lampshade. His says IDA, very large.
      "Then you write both."
        intro2_ida: And have people think I married myself?
        * He takes the charcoal. She holds his elbow. It says WALTER. It almost says IDA.
      "Keep the old one."
        intro2_ida: ...It does still keep the light off.
        intro2_walter: That's what I SAID. I said it at breakfast.
    intro2_ida: My sister's girl has been looking at the same baker for two years. I told her, ask him! What can happen? You're left with a lampshade.
    set intro2_crumb
    set taught_court

# ================================================================ the first present

# With whoever of the eight comes to know the hero first: only one of these is ever met.
# (src/game/heart.rs: heart_first)

[script hrt_aldith_give1]
script:
  * There is an iron bar on the counter. Aldith pushes it over to you with one finger.
  brf_smith: That's yours. It's a good bit. I kept putting it back, and then I thought, no, who am I keeping it for?
  give iron_ingot 1
  * She wipes her hands. She looks at your bag, and then at the rafters.
  brf_smith: My gran had rules for this. If somebody gives you something, you're meant to... I forget. It was her or the other one.
  choice
    "Hold on. I've got something too."
      heart aldith gift
    "Thank you, Aldith."
      brf_smith: That was it. That'll do.
  set taught_give

[script hrt_barnaby_give1]
script:
  hcl_stall_fish: I saved you a page! It was round a haddock. It's the one where she goes back for her glove!
  give vellum_scrap 1
  * He is still holding on to one corner of it.
  hcl_stall_fish: In chapter nine he brings her something, too. Not that you... It's only that he does. In chapter nine.
  choice
    "Wait. There's something in my bag."
      heart barnaby gift
    "What does she do with the glove?"
      hcl_stall_fish: She THROWS it at him! ...Oh. Now I've told you.
  set taught_give

[script hrt_tobias_give1]
script:
  * There is a scrap of paper under your hand. It was not there before. It says: FOR YOU IF YOU LIKE. ITS ONLEY INK.
  * There is a small bottle standing on it. Tobias is looking out of the window. His ears are red.
  give ink_vial 1
  psb_chart_clerk: I had one over. People do that, don't they? They have one over, and the other one has something over...
  choice
    "I have, as it happens."
      heart tobias gift
    "It's good ink."
      psb_chart_clerk: It is! It's the sort that doesn't run. I like that sort.
  set taught_give

[script hrt_thyra_give1]
script:
  grv_advocate: Exhibit one. A lozenge. It's for your throat. You've been agreeing with people all day, I can hear it.
  give lozenge 1
  * She folds her arms.
  grv_advocate: You're in my debt now. I don't say you have to settle it. I only say that a court would notice.
  choice
    "Then I'll settle it."
      heart thyra gift
    "I dispute the lozenge."
      grv_advocate: Do you? On what GROUNDS?
      * She has not looked so pleased all day.
  set taught_give

[script hrt_hazel_give1]
script:
  ilv_hazel: I have baked a cake. It was for Bernard, but then I remembered that he is a bow.
  give honey_cake 1
  ilv_hazel: I have read that among humans the other one then has something as well. I do not know how you arrange it beforehand.
  choice
    "We don't. Let me look in my bag."
      heart hazel gift
    "It's a very good cake."
      * Her ears go up. She does not seem to know about it.
  set taught_give

[script hrt_kessh_give1]
script:
  * Kessh puts a date on the stone. He pushes it over to you with one claw.
  tmr_serrak: Yours.
  give dates 1
  * That is all he says. He is looking at your bag. So is the dog.
  choice
    "Let me see what I've got."
      heart kessh gift
    "Have one yourself."
      * He has one himself. You both sit and suck the stones.
  set taught_give

[script hrt_hesk_give1]
script:
  pdw_bask: Hold out your hand. No, the other one. You need that one for your knife.
  * It is a small bottle. He has tied a label to it. It says ANTIDOTE. NOT A DRINK.
  give antidote 1
  pdw_bask: I'd sleep better if you had that on you. I'd sleep better if I had something of yours, too. In case we get split up.
  choice
    "I'll find you something."
      heart hesk gift
    "We're in a village, Hesk."
      pdw_bask: That's what they all say! That's the last thing they EVER say!
  set taught_give

[script hrt_soraya_give1]
script:
  zah_spicer: Hold this.
  * It is a twist of pepper. You wait for the price.
  give pepper 1
  zah_spicer: Nothing! It costs nothing. Don't look at me like that, the tea-seller can see us.
  choice
    "Then you get something from me."
      heart soraya gift
    "What's wrong with it?"
      zah_spicer: There's nothing wrong with it! ...It's a bit old.
  set taught_give

# ================================================================ the first evening together

[script hrt_aldith_hour1]
script:
  * Aldith has her boots off. There is a pack of cards beside her on the wall, with a stone on it because of the wind.
  brf_smith: Wat paid for a hinge with those. I don't know what I'm meant to do with them on my own.
  * The duck gets down to make room.
  set taught_hour
  choice
    "Shove up, then."
      cards hrt_aldith
      heart aldith played
      brf_smith: I didn't think about work once. ...I'm thinking about it now.
    "I can't stay."
      brf_smith: No. Well. They'll be here, and so will I. My boots are wet.

[script hrt_barnaby_hour1]
script:
  * Barnaby is sitting a good way back from the canal. There is a clean handkerchief spread out next to him.
  hcl_stall_fish: That's not for anybody! I mean, it's for whoever comes. It's been there since five.
  * He takes some cards out of his apron. They smell of herring.
  hcl_stall_fish: They play in chapter six. I thought we could try it without the stabbing.
  set taught_hour
  choice
    "Deal."
      cards hrt_barnaby
      heart barnaby played
      hcl_stall_fish: That was much better than chapter six!
    "Not tonight."
      hcl_stall_fish: No, of course! I'll just... I'll fold it up again.

[script hrt_tobias_hour1]
script:
  * Tobias moves his ink over, so that there is room on the pier.
  psb_chart_clerk: I've got some cards. I did them myself. The king looks a bit like you. It wasn't on purpose.
  set taught_hour
  choice
    "Show me."
      cards hrt_tobias
      heart tobias played
      * It has got dark. He has not written down a single ship.
    "I have to go."
      psb_chart_clerk: Oh. All right. I'll put you down for another day.

[script hrt_thyra_hour1]
script:
  * There are two mugs on the table in front of Thyra. One of them has been waiting for some time.
  grv_advocate: You're late. We had no appointment, I grant you that.
  * She puts a pack of cards down between the mugs.
  set taught_hour
  choice
    "What are we arguing about?"
      grv_advocate: Whose deal it is. I've prepared a statement.
      cards hrt_thyra
      heart thyra played
      grv_advocate: I'll want a second hearing.
    "I only came to say good evening."
      grv_advocate: And you've said it. You could have said it sitting down.

[script hrt_hazel_hour1]
script:
  ilv_hazel: I was early. I tell you so that you will not think that you are late.
  * There is a moth asleep on her sleeve. She holds that arm very still. In the other hand she has a pack of cards.
  ilv_hazel: A sailor sold me these. One holds them so that the other person cannot see. I find it a little rude. I should like to try it.
  set taught_hour
  choice
    "Let me show you."
      cards hrt_hazel
      heart hazel played
      ilv_hazel: I have been rude for an hour. It was lovely.
    "Another evening."
      ilv_hazel: Yes. There is one tomorrow.

[script hrt_kessh_hour1]
script:
  * Kessh moves over on the flat stone. The half he was sitting on is warm.
  tmr_serrak: Halima's cards.
  * He deals. He has not asked whether you play.
  set taught_hour
  choice
    "All right."
      cards hrt_kessh
      heart kessh played
      tmr_serrak: Again. Not today.
    "I'd rather just sit."
      * You just sit. After a while you can hear the water.
      tmr_serrak: Yes.

[script hrt_hesk_hour1]
script:
  pdw_bask: I've been all round the green. There's one frog. He's all right, I know him.
  * He pats the bench on his left. On his right he has a net, a lantern and a long stick.
  pdw_bask: Do you want to sit down for a bit? I've got cards. They're waterproof. Don't ask how I found out.
  set taught_hour
  choice
    "Go on, then."
      cards hrt_hesk
      heart hesk played
      pdw_bask: Nothing happened! A whole hour, and NOTHING HAPPENED!
    "Not tonight."
      pdw_bask: Right. Good. I'll keep the bench clear.

[script hrt_soraya_hour1]
script:
  * Soraya has put her feet through the railing of the bridge. She has a pack of cards in her hand, and she is acting surprised.
  zah_spicer: Look what was in my sleeve! Do you play? We needn't play for much. We could stop whenever you're winning.
  set taught_hour
  choice
    "I'd like to see that."
      cards hrt_soraya
      heart soraya played
      zah_spicer: That was nice. I'm not even going to say what an hour of mine costs.
    "I know that face. No."
      zah_spicer: What face? I've only got the one. I've had offers for it.
