# Quire 0: The Blank Morning. Hollowmere, its people, and the beginning of the game.

[quest mq00]
name = The Blank Morning
past = In Hollowmere the well turned white, and Tobin Reed vanished. Only you remembered him. That night the Redactors took Osric, who raised you.
kind = main
region = Tamsin Vale
level = 1
stage 10 = Find Osric. He is trimming the lamps on the green, east along the lane.
stage 20 = Osric is short of oil. Fetch a can from Marta's store, next door to home.
stage 30 = Light the three lamps on the green. Osric tests them by day, so that people can get home at night.
stage 40 = All three lamps burn. Tell Osric.
stage 50 = A quillboar is in the miller's garden, beside the mill on the south lane. Chase it away.
stage 60 = Edda wants a bucket of water from the well on the green, for the trampled beans.
stage 70 = The well has turned white. Tobin Reed's cottage has vanished, and nobody remembers him. Tell Osric.
stage 80 = Osric wants you to go home and wait for him. Don't talk to anyone about Tobin.
stage 90 = Nobody in Hollowmere remembers Osric Vane. Take his letter and leave by the mill road, east, for Highcalder.

[quest hlm_sow]
name = The Old Sow
kind = side
region = Tamsin Vale
level = 4
stage 10 = The mother of the boar in Edda's garden lives in the copse south of the mill road. Edda has wanted her gone for six years. She is much stronger than the young one.
stage 20 = The Old Sow is dead, and you drove her piglets east over the stream. Tell Edda at the mill.
stage 30 = The Old Sow is dead. You left her piglets in the copse. Decide what to tell Edda at the mill.

[quest hlm_button]
name = Sixty Years of Water
kind = side
region = Tamsin Vale
level = 1
stage 10 = A dog called Button sits beside the well, next to a square of white ground. He won't leave, and nobody knows whose dog he is. Find someone in Hollowmere who will take him in. Marta keeps a cat, and Pip has always wanted a dog.

# ------------------------------------------------------------------ the beginning

[script start]
script:
  title "Inksaga" "The Palimpsest Crown"
  * Long ago, six gods found a pen and used it to write the world.
  * They did not like the first world, so they erased it. They were afraid of the second, and erased that too.
  * But erased things are not gone. They are still there, on the other side of the page.
  * This is the third world. For a long time nobody tried to erase it.
  * Now it is the spring of 1199. In the north, whole villages have vanished and left only white ground. Nobody can remember their names.
  * In the south, in a village called Hollowmere, a lamplighter's apprentice has overslept.
  name wren
  set chapter 0
  set intro_on
  set intro2_on
  warp hlm_home A
  title "Prologue" "The Blank Morning"
  * It is late. The sun is already up.
  * Osric's bed is empty and the kettle is still warm. There is bread, cheese and a note on the table.
  "The note": {wren}, I've gone to see to the lamps on the green. I knocked twice. Eat something, then come and help. Osric.
  "The note": P.S. Don't eat ALL of it.
  * There is a chalk arrow on the door. Osric has drawn you one every day since you were six, when you went to look for him in Netherby.
  * You are {wren}, nineteen years old. Osric Vane, the lamplighter of Hollowmere, found you as a baby and raised you. You are his apprentice.
  quest mq00 10
  save

[script hlm_cupboard_look]
script:
  if osric_taken
    * The oil cupboard. The door is open and one can is gone. The coil of wick you slept on as a baby is still there.
  else
    * The oil cupboard. Nineteen years ago Osric opened it to get some lamp oil, and found a baby asleep on a coil of wick. That was you.

[script hlm_chair]
script:
  if osric_taken
    * Osric's stool. The floor is worn where he always tipped it back. Jessamy Fenner thinks nobody ever used it.
  elif q.mq00 == 80
    * Osric's stool. He is not sitting on it.
  else
    * Osric's stool. He tips it back when he is thinking. He has fallen off it twice.

# ------------------------------------------------------------------ Osric

[npc hlm_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  if q.mq00 == 80
    run hlm_evening
  elif q.mq00 <= 10
    hlm_osric: There you are! Good afternoon, {wren}.
    choice
      "It's only nine o'clock."
        hlm_osric: It's nearly ten. I've trimmed two lamps, argued with the Reeve, and been bitten by a hen.
      "You could have woken me."
        hlm_osric: I knocked twice. I even sang to you.
      "Sorry, Osric."
        hlm_osric: Never mind. You're here now.
    hlm_osric: The three lamps on the green need filling before dark, and I'm short of oil. Marta has a can for me in her store. It's right next door to home.
    hlm_osric: Tell her I'll pay later. She'll complain. She always does.
    quest mq00 20
  elif q.mq00 == 20
    if has hlm_lamp_oil
      run hlm_osric_oil
    else
      hlm_osric: I need that oil, {wren}. Marta's store is next door to home.
  elif q.mq00 == 30
    hlm_osric: One lamp at a time. Go right up to the post, fill it, pinch the wick. Up, and down.
    if hlm_lamps >= 1
      hlm_osric: That one's burning nicely. Well done.
  elif q.mq00 == 40
    run hlm_osric_boar
  elif q.mq00 == 50
    hlm_osric: The mill is south, down the lane. Look for the garden with the broken fence. You'll hear Edda shouting.
  elif q.mq00 == 60
    hlm_osric: You need water for Edda's beans? Then ask Tobin at the well. He's looked after it for sixty years, and he'll tell you all about it. You may be there a while.
  elif q.mq00 == 70
    run hlm_osric_tobin
  else
    hlm_osric: Go home, {wren}. Now.

[script hlm_osric_oil]
script:
  hlm_osric: There's my can. Did she say anything about the money?
  choice
    "She said you owe her for a lot of oil."
      hlm_osric: She's right. I do.
    "She wants paying by midsummer."
      hlm_osric: Ah. This midsummer? I was afraid of that.
    "She was kind about it."
      hlm_osric: She always is. I really must pay her.
  run intro_kindle
  hlm_osric: Now the three on the green. Fill it, pinch the wick, and then the same again. We always test them by day. People need them to get home at night.
  take hlm_lamp_oil
  quest mq00 30

[script hlm_lamp1]
script:
  if q.mq00 == 30 and !hlm_lamp1
    * The north-west lamp. You fill it with oil and pinch the wick.
    set lamp_at 1
    run intro_lamp
    add hlm_lamps 1
    run hlm_lamp_count
  elif hlm_night
    * The lamp is burning. There is nobody else about.
  elif osric_taken and !hlm_again1 and !hlm_lit_for_osric
    * The north-west lamp. You fill it from Osric's can.
    set lamp_at 4
    run kindle_lamp
    add hlm_agains 1
    run hlm_again_count
  elif osric_taken
    * The north-west lamp. It is filled and trimmed. Osric taught you how to do that.
  elif hlm_lamp1
    * The lamp is burning well.
  else
    * The north-west lamp of the green. It is empty.

[script hlm_lamp2]
script:
  if q.mq00 == 30 and !hlm_lamp2
    * The north-east lamp, the one that leans toward the well. You fill it and pinch the wick.
    set lamp_at 2
    run intro_lamp
    add hlm_lamps 1
    run hlm_lamp_count
  elif hlm_night
    * The leaning lamp is burning. Its light does not reach the place where the oak was.
  elif osric_taken and !hlm_again2 and !hlm_lit_for_osric
    * The leaning lamp. You have to stand on the well-side of it, the way he did.
    set lamp_at 5
    run kindle_lamp
    add hlm_agains 1
    run hlm_again_count
  elif osric_taken
    * The leaning lamp. It leans toward the well. Tobin Reed used to stand there.
  elif hlm_lamp2
    * The leaning lamp is burning well.
  else
    * The north-east lamp. It has always leaned toward the well.

[script hlm_lamp3]
script:
  if q.mq00 == 30 and !hlm_lamp3
    * The south lamp, by the lane. Somebody has scratched a heart on the post, and somebody else has crossed it out. You fill the lamp and pinch the wick.
    set lamp_at 3
    run intro_lamp
    add hlm_lamps 1
    run hlm_lamp_count
  elif hlm_night
    * The lamp by the lane is burning.
  elif osric_taken and !hlm_again3 and !hlm_lit_for_osric
    * The south lamp, with the heart on the post.
    set lamp_at 6
    run kindle_lamp
    add hlm_agains 1
    run hlm_again_count
  elif osric_taken
    * The south lamp. The heart on the post is crossed out. You wonder how many other people have been erased, and whether anyone noticed.
  elif hlm_lamp3
    * The lamp is burning well.
  else
    * The south lamp of the green, by the lane.

[script hlm_again_count]
script:
  if hlm_agains >= 3
    if q.mq00 < 100
      * All three are burning, and the sun is up. Pip asks you what they're for.
      choice
        "For somebody I know."
          hlm_pip: Can't he see?
        "It's a test."
          hlm_pip: They work.
        "Goodbye, Osric."
          hlm_pip: Who's Osric?
    else
      * All three are burning.
    set hlm_lit_for_osric
    xp 30

[script hlm_lamp_count]
script:
  if hlm_lamps >= 3
    * All three lamps are lit. Osric waves to you from across the green.
    quest mq00 40
  elif hlm_lamps == 2
    * Two lamps are lit. One to go.
  else
    * One lamp is lit. Two to go.

[script hlm_osric_boar]
script:
  hlm_osric: All three, and the village is still standing! I've known magisters who couldn't do that.
  choice
    "You know magisters? Real mages?"
      hlm_osric: I used to. It was a long time ago. Don't change the subject. I was praising you.
    "It's only Kindle."
      hlm_osric: They say it was the first spell anyone ever wrote. Somebody was sitting in the dark and wanted a light.
    "Can I learn another?"
      hlm_osric: When you're older. Magic gets people into trouble.
  * You hear a crash and a squeal from the south, beyond the lane. Then a woman starts to swear.
  hlm_osric: Ah. That's Edda. The quillboar must be in her garden again. It likes her beans.
  hlm_osric: Go and chase it off, before she tries to do it herself. You've got your knife.
  hlm_osric: And Kindle, if you must. It's harder with a pig looking at you. I lost the second eyebrow to a goose.
  quest mq00 50

[script hlm_garden]
script:
  if q.mq00 == 50
    * The bean-rows are flat. A quillboar is digging in the middle of them. It is a big pig covered in goose-quills with sharp black tips.
    hlm_miller: Don't just look at it! It's eaten all the early peas! Get it across the NOSE!
    scene hero 19,18
    scene walk hlm_miller 20,18
    * She swings a baker's peel, a big wooden shovel, from left to right, right across the pig.
    scene walk hlm_boar 22,17
    hlm_miller: Like that! Or set fire to it! But NOT near my beans!
    battle quillboar nolose
    if won
      * The quillboar has had enough.
      run hlm_boar_runs
      xp 12
    else
      * The quillboar knocks you down and stands on you. Then Edda swings the peel again, and this time she does not miss.
      run hlm_boar_runs
      hlm_miller: There! We did it. Well, mostly me.
      heal
    hlm_miller: I've grown beans here for six years, and those pigs always eat them. That was a young one. Its mother lives in the copse, south of the road. She's as big as my oven.
    hlm_miller: Never mind her now. Look at my beans! They're all trampled. They need water, or they'll die.
    hlm_miller: Would you run up to the well for me, {wren}? One bucket will do.
    quest mq00 60
    quest hlm_sow 10
  elif q.mq00 < 50
    * Edda Millward's garden. She grows peas and beans. There is a big hole in the fence.
  else
    * Edda's garden. The beans are growing back.

# Out by its hole in the fence, over the road and home to its mother.
[script hlm_boar_runs]
script:
  scene walk hlm_boar 24,24
  scene hide hlm_boar

# ------------------------------------------------------------------ the well

[script hlm_tobin_door]
script:
  if q.mq00 < 60
    * Tobin Reed's cottage. The door is not locked. He must be at the well, as always.
  else
    * Tobin Reed's door.

[script hlm_well]
script:
  if q.mq00 == 60
    * The well on the green. You let the bucket down. When you pull it up, it is very heavy.
    * The water is white.
    * It is as white as paper, and you cannot see your face in it. You tip it out.
    scene erase hlm_village 28,10 1x1
    * The grass turns white too.
    * Tobin Reed is always at the well. Now he is not here. You look across to his cottage to call him.
    scene erase hlm_village 28,11 3x2
    * The cottage is gone. There is only a square of white ground. A dog sits at the edge of it.
    * You walked past that house this morning.
    hlm_ames: Mind where you tip that, dear. Is there chalk in the water again?
    choice
      "Goody Ames, where's Tobin?"
        hlm_ames: Who, dear?
      "Where is Tobin Reed's house?"
        hlm_ames: Whose, dear?
      "What happened to the cottage?"
        hlm_ames: What cottage is that, dear?
    choice
      "Tobin Reed. The well-keeper."
        hlm_ames: The well-keeper? We've never had one, dear.
      "The old man! He's looked after this well for sixty years!"
        hlm_ames: Sixty years? I'd remember that. I'm sixty-two.
    hlm_ames: You've gone pale, dear. Sit down a minute. That patch has always been bare. Nothing grows there.
    * She is not lying. She really does not remember him.
    * The dog whines at the white ground.
    quest mq00 70
  elif q.mq00 > 60 and !osric_taken
    * The well. The water is white. Tobin's best bucket still hangs on its nail. Nobody but you knows whose it is.
  elif osric_taken
    * The well on the green. The water is white. The Reeve has put a board over it. He says there is chalk in it.
  else
    * The well on the green. The water is clean and sweet. Tobin Reed looks after it.

[script hlm_osric_tobin]
script:
  hlm_osric: That took a long time. Was Tobin telling you stories again?
  choice
    "Osric, the well's gone white."
      hlm_osric: White? What do you mean?
    "Tobin's gone. His house is gone."
      hlm_osric: Gone? Gone where? He never leaves the green.
    "Nobody knows who Tobin is."
      hlm_osric: Don't be silly, everybody knows who...
  * You tell him about the white water, the empty square of ground, and Goody Ames, who remembered nothing.
  * Osric stands very still. You have never seen him look so frightened.
  hlm_osric: You remember him.
  choice
    "Of course I remember him."
      hlm_osric: It isn't "of course", {wren}. Nobody else does.
    "Don't you?"
      hlm_osric: I do. I know a trick for it. But you shouldn't be able to.
    "Everybody should!"
      hlm_osric: They should. But they won't. I only do because I know a trick for it.
  hlm_osric: {wren}, listen to me. You remember him.
  hlm_osric: I hoped we would never have to talk about this.
  * He looks round at the Moot Oak, the three lamps, and the white patch by the well.
  hlm_osric: Go home. Walk, don't run. Don't say a word about Tobin to anyone. I'll finish here and follow you.
  hlm_osric: And {wren}. You know the story I always tell, how I found you in a cupboard?
  hlm_osric: It's true, but there is more to it. I'll tell you at home. Go on.
  quest mq00 80

# ------------------------------------------------------------------ the evening

[script hlm_home_enter]
script:
  if q.mq00 == 80 and !hlm_waited and !osric_taken
    scene hide hlm_osric
    scene hero 10,8
    * You put the kettle on and wait. It boils dry. You put it on again.
    scene come hlm_osric 8,8
    set hlm_waited

[script hlm_evening]
script:
  * Osric bars the door and checks it twice.
  scene walk hlm_osric 6,5
  * He reaches behind the last can in the oil cupboard and takes out a small piece of folded cloth.
  scene walk hlm_osric 8,8
  hlm_osric: That knife on your belt. I gave it to you when you were twelve. I told you it was a quill-knife, for trimming wicks.
  hlm_osric: I didn't tell you where it came from.
  hlm_osric: It was in the cupboard with you when I found you, wrapped in this cloth. It has always been yours. I hid the cloth because there is a message on it.
  * He unfolds the cloth on the table. There is a seal on it, an open book with a lamp above it. Under the seal someone has written one line in brown ink.
  "The oilcloth": Keep it warm.
  choice
    "Keep what warm? The knife?"
      hlm_osric: I used to think so. Now I think it meant you.
    "That's the seal of the Athenaeum."
      hlm_osric: Yes. The school of magic in Highcalder. I must have told you about it once.
    "Who left me there?"
      hlm_osric: I don't know. That is the truth, {wren}.
  hlm_osric: I was a magister there once, a master of magic. Don't look so surprised. I asked too many questions, and they didn't like it.
  hlm_osric: Something is wrong with the world. Things vanish. A well, a man, a whole village. And then everyone forgets them, so nobody even misses them. The Order calls it the Fading. They think it's a kind of sickness.
  hlm_osric: It isn't. Somebody is erasing them on purpose. I said so, and the Order asked me to leave. Those people cannot erase everyone, though. And if they find someone they can't erase, they will come for that person.
  choice
    "What people?"
      hlm_osric: They call themselves the Order of the Clean Page. Most people call them Redactors. They wear white masks.
    "They can't erase me?"
      hlm_osric: I don't think so. You remembered Tobin, and nobody else did. There's a name for people like you. Hesper can explain it better than I can.
    "You should have told me."
      hlm_osric: I should have. I'm sorry. You were happy here, and I didn't want to spoil it.
  * He takes a pen and paper and writes a letter. He seals it with lamp-wax and presses his thumb into it.
  hlm_osric: This is for Archmagister Hesper Lune, at the Athenaeum, in Highcalder. Give it to her and nobody else. If I...
  * A dog starts to bark outside, on the mill road. It is Button. Then he stops.
  hlm_osric: ...They're here already.
  hlm_osric: Stay behind me. If I say run, take the mill road and don't stop. Not for me, not for anyone. Do you understand?
  choice
    "I'm not leaving you."
      hlm_osric: If I say run, you run. Promise me.
    "I light lamps. I'm not really trained for this."
      hlm_osric: Nor am I. We'll manage.
    "Who's out there?"
      hlm_osric: Redactors. They've come for you, I think.
  * He takes his lantern from its hook and lights it with Kindle. He is so quick that you hardly see his hand move.
  set hlm_night
  fx dark
  warp hlm_village N
  * The three lamps you lit this morning are burning. Nobody is about.
  set hlm_out1
  scene wait 4
  set hlm_out2
  scene wait 4
  set hlm_out3
  scene wait 4
  set hlm_night 2
  * The green, at night. Osric's lantern is the only light.
  * People in grey robes stand under the Moot Oak. They wear smooth white masks with no eyes and no mouth.
  * A thin man walks in front of them, dressed like a jester in black and white. He carries a quill as long as a scythe. He taps each cottage door with it as he passes.
  hlm_dele: Stet... stet... stet. That means "let it stay", you know. What a dull little place!
  hlm_dele: And HERE they are! The lamplighter and the apprentice. Good evening! We called on the old man by the well, but he's gone now. Quite gone!
  hlm_osric_night: Leave this village alone. There's nothing here for you.
  hlm_dele: Oh, but there is! There's a funny little knife. And there's somebody who remembered the old man. We felt it.
  hlm_dele: It wasn't you, lamplighter. You only know a trick. So was it the young one?
  choice
    "It was me. Leave him alone."
      hlm_dele: How honest! We'll soon put a stop to that.
    "I've never seen you before in my life."
      hlm_dele: No, you haven't! I'm Mister Dele. How do you do?
    "What did you do to Tobin Reed?"
      hlm_dele: It said the NAME! Did you hear that, brothers? It really does remember!
  hlm_dele: Now, let me show you what I can do. Let's pick something this place would miss...
  * He turns round and looks over the green.
  hlm_dele: Stet, stet, stet... no.
  hlm_dele: Dele. That means "take it out".
  * He draws one line in the air with the huge quill.
  scene erase hlm_village 24,5 2x2 quill
  * The Moot Oak is gone.
  * It stood there for four hundred years, with the bench round it and the Reeves' marks in its bark. Now there is only a white patch on the green.
  hlm_dele: There! Much tidier. Take the young one and take the knife. The old man can watch.
  scene walk hlm_acolyte 22,10
  * It is a head taller than you. It has a stone knife in its hand, and it does not hurry.
  battle redactor_acolyte noflee nolose
  if won
    scene slay hlm_acolyte
    * You do not know how you did it. The knife in your hand is warm. When you cut, a line of light hung in the air. Osric never taught you that.
    hlm_dele: Oh! It BITES! Brothers, did you see? One of ours is down, and he's not getting up! I love it! All of you, now!
    xp 60
  else
    * You fall on your back in the grass. The stone knife cuts a line across you...
    fx blank
    * ...and nothing happens. The mask tries again. Still nothing.
    hlm_dele: Well, ERASE it! ...What do you mean, you can't? It works on everything! Let me see. Out of the way.
    scene walk hlm_acolyte 23,7
    heal
  scene walk hlm_osric_night 22,9
  * Osric puts his lantern down carefully in the lane.
  hlm_osric_night: Jester. You know what I used to be.
  hlm_dele: A magister, once. Not a very good one, I heard.
  hlm_osric_night: No. I only ever learned one symbol properly.
  * He starts to draw. It is Kindle, but he does not stop after one. He writes it again and again, joined together, right across the lane. Every stroke catches fire.
  scene fire 18,8 10
  * A wall of flame fills the lane. The masks cannot get through it.
  hlm_osric_night: {wren}, the letter is in your coat. Take the mill road. Go!
  choice
    "Osric..."
      hlm_osric_night: I know. I love you too. Go.
    "Come with me!"
      hlm_osric_night: I can't. I have to stay and hold them back. Go on!
    "I'll come back for you."
      hlm_osric_night: Remember to eat something on the way. You always forget.
  hlm_dele: Oh, how sweet! Lamplighter, I can see your trick. You've written yourself a little note inside your cuff, so that you don't forget.
  hlm_dele: So you can remember people. But nobody will remember YOU.
  hlm_osric_night: I know. I've known for twenty years. {wren}, the lamps on the green need lighting at dusk, whoever is here to...
  hlm_dele: Dele.
  scene out
  * The wall of fire goes out.
  scene erase who hlm_osric_night quill
  * Osric is gone. His lantern stands in the lane where he put it down. Then it falls over.
  fx dark
  * You run. Behind you Mister Dele calls out cheerfully: "Find it! We can't erase it, but we can certainly catch it!"
  * They do not find you. You hide in the oil cupboard, on the old coil of wick, with Osric's dented lantern in your arms. They walk past twice.
  set hlm_night 0
  set hlm_out1 0
  set hlm_out2 0
  set hlm_out3 0
  set osric_taken
  give hlm_lantern
  give cal_osric_letter
  time 600
  warp hlm_home A
  fx light
  * Morning. The house looks the same, but there is only one bed that anyone has slept in, and one cup on the shelf.
  warp hlm_village 21,6
  scene come hlm_jess 20,6
  * You go outside. Jessamy Fenner says good morning. She asks who will hold the ladder for you, now that you do the lamps alone, as you always have.
  * Nobody in Hollowmere has ever heard of Osric Vane. The Reeve stands on the green and stares at the white patch where the oak was.
  warp hlm_village 5,6
  * There is no arrow on the door. You find the end of his chalk in your pocket and draw one yourself. It points east, to the mill road and Highcalder.
  warp hlm_home A
  * You have your quill-knife, a dented lantern, and Osric's letter. His box is still under the window, locked.
  quest mq00 90
  save

[npc hlm_osric_night]
name = Osric
sprite = char.osric
face = face.osric
script:
  hlm_osric_night: Stay behind me, {wren}.

[npc hlm_dele]
name = Mister Dele
sprite = char.dele
face = face.dele
script:
  hlm_dele: Stet.

[npc hlm_acolyte]
name = Redactor
sprite = char.redactor
face = face.folk.redactor.0
script:
  * A smooth white mask with no face. It does not look at you.

[npc hlm_acolyte_b]
name = Redactor
sprite = char.redactor
face = face.folk.redactor.0
script:
  * A smooth white mask with no face. It does not look at you.

# ------------------------------------------------------------------ leaving

[script hlm_leave]
script:
  if !osric_taken
    if q.mq00 >= 80
      * Not that way. Osric told you to go home.
    else
      * The mill road goes east to Brindleford. You can't leave now. There is work to do on the green.
    warp hlm_village K
  elif q.mq00 < 100
    * The mill road. You have never gone further than the third milestone.
    * You look back once. You see smoke from the Fenners' chimney, the mill-wheel, and the three lamps on the green.
    if hlm_lit_for_osric
      * They are lit, all three, in broad daylight.
    else
      * They are not lit.
      choice
        "Go back and light them first. For him."
          set hlm_relight
          warp hlm_village K
          end
        "Go. He said not to stop."
          * You keep walking. It was the last thing he asked you to do.
    * You pass the third milestone. You have never been this far from home.
    quest mq00 100
    xp 40
    set chapter 1
    title "Chapter One" "The King's Peace"
    warp @world hollowmere
    * The Tamsin Vale opens out into the wide green hills of Caldermark. The market town of Brindleford is a day's walk east, where the High Road crosses the river Brindle.
    * A carter comes the other way. One of his sleeves is torn off. "Stay on the road," he says. "I only went into the grass for a minute."
    quest mq01 10
    save

# ------------------------------------------------------------------ the village

[npc hlm_marta]
name = Marta Lowe
sprite = char.merchant
face = face.folk.merchant.5
script:
  if q.mq00 == 20 and hlm_got_oil
    hlm_marta: Go on, he's waiting on the green. And tell him: THIS midsummer!
  elif q.mq00 == 20
    hlm_marta: {wren}! Up at last! I was starting to think you'd sleep all day.
    hlm_marta: Here's Osric's oil. Tell him he owes me for a lot of cans now. I want my money by midsummer. THIS midsummer.
    give hlm_lamp_oil
    set hlm_got_oil
    hlm_marta: And take some bread. You look hungry. No, you don't have to pay for it.
    give travel_bread
  elif hlm_button_ask == 1 and !hlm_button_home
    run hlm_button_marta
  elif osric_taken and has intro_envelope
    run intro_marta_envelope
  elif osric_taken and intro_box_open
    hlm_marta: I've still got that slate up. PAID, it says, three times. I'd like to have seen his face.
    hlm_marta: What can I get you?
    shop hlm_store
  elif osric_taken
    hlm_marta: Morning, {wren}. Lamp oil? It's odd. Somebody owes me for nineteen years of oil, and I can't read the name on the slate. It's gone white.
    hlm_marta: You're the lamplighter, so it must be you. Oh, don't look so sad. There's no hurry. What can I get you?
    shop hlm_store
  else
    hlm_marta: What would you like? I have bread, tinctures for cuts, and antidotes for poison.
    shop hlm_store

[npc hlm_cat]
name = Marta's Cat
sprite = char.cat
face = face.folk.cat.3
script:
  * Marta's cat. It looks at you and goes back to washing its paw.

[npc hlm_miller]
name = Edda Millward
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if q.hlm_sow == 20
    hlm_miller: The Old Sow is dead? And you chased her piglets over the stream?
    hlm_miller: She's eaten my beans for six years. Six YEARS! Here, take this. I saved it up for whoever got rid of her.
    gold 80
    hlm_miller: You look half dead yourself. Sit down. I've just baked a loaf.
    heal
    quest hlm_sow 100
    xp 80
  elif q.hlm_sow == 30
    hlm_miller: The Old Sow is dead? Then that's the end of... why are you looking at your boots, {wren}?
    choice
      "She had piglets. I left them there."
        hlm_miller: You left them. In the copse. Now they'll grow up and eat my beans too.
        hlm_miller: ...Pip's been feeding one of them through the fence, hasn't he? I know my own son.
        hlm_miller: Then you get half the money. And Pip can mend that fence himself.
        gold 40
        set hlm_piglets_spared
      "She's dead. That's all."
        hlm_miller: Hm. You're not telling me something. But she's dead, and that's what matters.
        gold 60
    quest hlm_sow 100
    xp 80
  elif q.mq00 == 50
    hlm_miller: It's in the GARDEN, {wren}, not out here! Go and scare it off!
  elif q.mq00 == 60
    hlm_miller: The well, love. One bucket. Tobin will draw it for you.
  elif q.mq00 == 70 or q.mq00 == 80
    hlm_miller: Where's my bucket? ...What's the matter with you? Tobin who? Is he from Netherby?
  elif osric_taken
    hlm_miller: {wren}! You're going away, aren't you? To Highcalder? Good. Tell them there's something wrong with our well.
    hlm_miller: Remember to eat something on the way. You always forget. ...Now, who used to say that?
  else
    hlm_miller: Morning, {wren}. If you see a pig with feathers, tell me. I'm going to hit it.

[npc hlm_miller_man]
name = Wat Millward
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if osric_taken
    hlm_miller_man: There's a white patch on the green this morning. The Reeve says it's lime. I've worked with lime all my life, and that isn't lime.
  else
    hlm_miller_man: Edda grinds the flour and I carry the sacks. Mind the trapdoor by the stair. There are huge rats in the cellar.
    hlm_miller_man: If you want some practice with that knife, you could go down there.

[npc hlm_garrick]
name = Old Garrick
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if osric_taken
    hlm_garrick: I was telling Pip about the big oak on the green. It was very old, even when I was a boy.
    hlm_garrick: Pip said, "What oak, Grandda?" So I went to show him. ...It wasn't there. I must be thinking of Netherby.
  else
    hlm_garrick: I've heard that mill-wheel turn every day for eighty years. I couldn't sleep without it.

[npc hlm_pip]
name = Pip
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  if q.hq_spoon == 20
    hlm_pip: How did you... did the HEN tell you?
    choice
      "I heard you. Marta has been looking for it."
        hlm_pip: I was only keeping it safe. I'll give it back. I'll say sorry, too.
      "Good hiding place. But it isn't yours."
        hlm_pip: It WAS a good hiding place. Fine. I'll take it back.
    take hq_spoon
    hlm_pip: Here. You can have my real treasure. I found it in the stream.
    give tincture 3
    gold 40
    xp 30
    quest hq_spoon 100
    end
  if hlm_button_ask == 1 and !hlm_button_home
    run hlm_button_pip
  elif hlm_button_home == 2
    hlm_pip: He sleeps on my feet! Mam says he has to sleep in the mill, and I say yes, Mam. Then he sleeps on my feet.
  elif hlm_piglets_spared
    hlm_pip: You didn't tell Mam which piglet is mine! It's the one with the white quill. He's called Bishop.
  elif osric_taken
    hlm_pip: {wren}, there's a dog by the well who won't play. I threw a stick, and he just looked at the white patch.
  elif q.mq00 >= 70
    hlm_pip: Goody Ames says you were shouting. Were you shouting? Mam wouldn't let me come and see.
  elif q.mq00 == 30
    hlm_pip: Do the fire thing! Do it on the lamp! Osric says I can learn it when I'm tall. I'm nearly tall!
  else
    hlm_pip: Mam says there's a pig with quills, and I mustn't go near it. Is it big?

[npc hlm_ames]
name = Goody Ames
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  if osric_taken
    hlm_ames: You look tired, dear. You have to do all the lamps by yourself. You need an apprentice. Lamplighters always have one. ...Don't they?
  elif q.mq00 >= 70
    hlm_ames: I've been thinking about your well-keeper, dear. I really tried. I can't remember anyone like that.
  else
    hlm_ames: Tobin's just gone in for his pipe, dear. He was telling me about the drought of '71 again.

[npc hlm_reeve]
name = Reeve Aldous Thackeray
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  if osric_taken
    hlm_reeve: {wren}. Good. You're a sensible young person. Look at this white patch. What do you think it is?
    choice
      "The Moot Oak stood there."
        hlm_reeve: An oak? Yes, a village ought to have one. The Moot is supposed to meet under it. We meet in the Moot House, because... because we have no oak. I think that's why.
      "A white patch, Reeve."
        hlm_reeve: Yes. That's what I thought too. I shall write down "a white patch".
      "Something was taken."
        hlm_reeve: Taken? But nothing is missing. I counted everything twice. And I still feel as if I've been robbed.
    hlm_reeve: And why do I have this knife in my pocket? I was going to cut a mark in something. I can't think what.
  elif q.mq00 >= 70
    hlm_reeve: Goody Ames is upset. She says you told her about a well-keeper. Hollowmere has never had a well-keeper.
  else
    run intro2_reeve
    hlm_reeve: This oak is four hundred years old. Every Reeve cuts his mark in it. That one is mine, and that one is my father's.

[npc hlm_fenner_field]
name = Tam Fenner
sprite = char.farmer
face = face.folk.farmer.1
script:
  if osric_taken
    hlm_fenner_field: Nobody lit the lamps on the green last night. That's never happened before. I'm not blaming you, {wren}. You're all on your own.
    hlm_fenner_field: It's funny. I thought there were always two of you with that ladder.
  elif q.mq00 >= 70
    hlm_fenner_field: I don't know anyone called Reed. There were some Reeds in Netherby, I think. Or were there?
  else
    hlm_fenner_field: The barley's doing well. I just hope that quillboar stays in Edda's garden. Don't tell her I said that.

[npc hlm_jess]
name = Jessamy Fenner
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if osric_taken
    hlm_jess: You're going away, aren't you? Who'll do the lamps? No, never mind. We'll manage. We managed before... before...
    if !hlm_jess_gift
      hlm_jess: Here, take this with you. Don't argue, {wren}.
      give tincture 2
      set hlm_jess_gift
  else
    hlm_jess: Shh! The baby's just gone to sleep.

[npc hlm_wynn]
name = Wynn
sprite = char.child_f
face = face.folk.child_f.3
script:
  if osric_taken
    hlm_wynn: I drew the green for Mam. She says there's no tree there. But I remember drawing it. It's right there in the picture.
  else
    * Wynn has a sheet of paper on the floor. It is black all over with charcoal, and there are white letters in the black.
    hlm_wynn: I put it on the big gravestone and scribbled. As hard as I could! And words came out! It says HERE LIES, and then it tore.
    hlm_wynn: I have to be quiet because of the baby. So I'm whispering.

[npc hlm_pell]
name = Widow Pell
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  if osric_taken
    hlm_pell: I put out two cups this morning. One for me, and one for the person who brings my lamp oil on Thursdays and stays for a chat.
    hlm_pell: But that isn't you, dear. You never stay. So who is it?
  elif q.mq00 >= 70
    hlm_pell: They say the well's gone white. My mother always said that meant somebody would die.
  else
    hlm_pell: Tell Osric he promised me a board game in March. I'm still waiting.

[npc hlm_cat_pell]
name = Mouser
sprite = char.cat
face = face.folk.cat.0
script:
  * A tabby cat asleep in the sun. It opens one eye, looks at you, and closes it again.

[npc hlm_clerk]
name = Dunstan Wick
sprite = char.scholar
face = face.folk.scholar.3
script:
  if osric_taken
    hlm_clerk: Something's wrong with the village roll this morning. Two of the lines have gone white. The names are just gone.
    hlm_clerk: I have you here, {wren}, "apprenticed to"... and then it's white. Who were you apprenticed to?
    hlm_clerk: I'll have to write "self-taught". It doesn't feel right.
  else
    hlm_clerk: I write down the births and deaths, and who owes money to the village. There are eighty-one people on the roll. I check it four times a year.

[npc hlm_gaffer]
name = Gaffer Tull
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if osric_taken
    hlm_gaffer: I dreamed there was fire in the lane last night, a whole wall of it. A man was standing in front of it. I woke up crying, and I don't know why.
  else
    hlm_gaffer: I come in here to get warm. The Reeve doesn't like it, but it's cold at home.

[npc hlm_hen]
name = A Hen
sprite = char.chicken
face = face.folk.chicken.0
move = wander
script:
  * The hen that bit Osric. It looks as if it might do it again.

# ------------------------------------------------------------------ Button

[npc hlm_button]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  if !osric_taken
    if q.mq00 >= 70
      * Tobin's dog. He is sitting where the doorstep used to be. He looks at you, and then at the white ground.
    else
      * Button, Tobin Reed's dog, is guarding the step. He wags his tail.
  elif q.hlm_button == 0
    * The dog is still there. He has not moved since yesterday. There is a brass tag on his collar. It says BUTTON. There was another name on the back, but it is gone.
    * Nobody will feed him, because nobody knows whose dog he is. He needs a new home.
    choice
      "Come on, Button. He's not coming back."
        * He hears his name and wags his tail once. He does not get up.
      "I remember him too."
        * You sit down beside him for a while. You are the only two in Hollowmere who miss Tobin Reed.
    quest hlm_button 10
    set hlm_button_ask
  else
    * Button will not leave the white square. Someone has to take him home.

[script hlm_button_marta]
script:
  hlm_marta: The dog by the well? Whose is he?
  choice
    "Nobody's. He needs a home."
      hlm_marta: He must belong to somebody. He has a collar.
    "He belonged to the well-keeper."
      hlm_marta: We've never had a... Never mind. You look upset, dear. I won't ask.
  hlm_marta: I don't keep dogs. The cat wouldn't like it.
  hlm_marta: ...He'd keep the rats away from the flour, though. Is he a quiet dog?
  choice
    "He's the quietest dog in the Vale."
      hlm_marta: Then bring him in. The cat will just have to get used to him.
      * You go and fetch him. It takes some bread, and a long time.
      scene come hlm_button_store 7,9
      * He lies down with his nose on the step.
      set hlm_button_home 1
      run hlm_button_done
    "Let me ask Pip first."
      hlm_marta: The miller's boy? Edda will say no. But go and ask. You can always come back to me.

[script hlm_button_pip]
script:
  hlm_pip: The sad dog? Can I have him? CAN I? What's he called?
  choice
    "Button."
      hlm_pip: Button! That's a good name!
    "He'll tell you, if you're patient."
      hlm_pip: I can be patient! ...Oh, it's on his collar. Button!
  hlm_pip: Mam says no dogs. But Mam always says no first. Then she changes her mind.
  choice
    "Then he's yours. Be gentle. He's lost someone."
      hlm_pip: I'll be gentle. Who did he lose?
      * You tell Pip a little about Tobin, the old man at the well. Pip listens carefully. He will forget the name. But he will know that somebody loved this dog before him.
      scene walk hlm_button 25,11
      * Button looks back once.
      scene walk hlm_button 20,9
      set hlm_button_home 2
      run hlm_button_done
    "Let me think about it."
      hlm_pip: That's what Mam says when it's no.

[script hlm_button_done]
script:
  * You take off Button's old collar. He lets you. The back of the tag is worn smooth. There was a name there once.
  give hlm_button_collar
  quest hlm_button 100
  xp 40
  rep monks 1

[npc hlm_button_store]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  * Button lies inside Marta's door with his nose on the step. The cat is watching him from the shelf.

[npc hlm_button_pip]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  * Pip is teaching Button to shake hands. Now and then Button looks toward the well.

# ------------------------------------------------------------------ the copse

[script hlm_copse]
script:
  if q.hlm_sow == 10
    * The copse south of the mill road. Something very big has pushed a path through the bushes. The tree trunks are scratched and stained with black ink.
    choice
      "Go in."
        scene hero 24,25
        * The Old Sow. There is an old spear-head stuck in her shoulder, and a hunting horn lies flat in the mud. She has not got up yet. The path behind you is still clear.
        battle quillboar_sow
        if won
          scene slay hlm_old_sow
          * It is very quiet in the copse.
          give hlm_sow_tusk
          set hlm_piglets
          scene wait 4
          * Four piglets. They were under the brambles. Their quills are still soft. One has a single white quill.
          choice
            "Drive them off east, over the stream."
              scene hero 24,27
              * You clap and shout.
              scene walk hlm_piglet_d 24,23
              scene hide hlm_piglet_d
              scene walk hlm_piglet_a 24,23
              set hlm_piglets 0
              * The other two go after them. You can hear them all the way to the stream.
              quest hlm_sow 20
            "Leave them. They've done nothing wrong."
              scene hero 24,22
              scene walk hlm_piglet_a 24,24
              * It looks at your hands. Someone must have fed it.
              scene walk hlm_piglet_a 24,26
              quest hlm_sow 30
        else
          scene hero 24,22
          * You run. Behind you the Old Sow lies down again.
      "Not today."
        * Not today.
  elif q.hlm_sow >= 20 and hlm_piglets
    * The piglets look up. Then they go on digging.
  elif q.hlm_sow >= 20
    * The copse is quiet. The scratches on the trees are starting to heal.
  else
    * A copse of hazel and thorn. Something big has pushed a path through it.

# ------------------------------------------------------------------ rubbings

[script hlm_rub_grave]
script:
  * You rub the back of an old headstone with charcoal. Under the lichen there are small letters:
  "The stone": HERE LIES WHAT WE COULD REMEMBER OF HER.
  * The date is two hundred years ago. So the Fading is older than people think.
  if !hlm_rub_grave_done
    xp 15
    set hlm_rub_grave_done

[script hlm_rub_roll]
script:
  * There is a bare place on the wall where a notice-board once hung. You rub it with charcoal. A list in old writing shows up under the whitewash:
  "The wall": KEPERS OF THE WELLE. Jno Reed. Wm Reed. Tobias Reed the elder. Tob...
  * The last name is cut off in the middle.
  if !hlm_rub_roll_done
    xp 15
    set hlm_rub_roll_done

[script hlm_rub_cellar]
script:
  * Behind the flour bins, a child has scratched something into the cellar wall with a nail. It was you, long ago:
  "The wall": OSRIC IS A BIG LIAR HE SAID RATS CANT COUNT
  * Under it, in much neater writing: "They can't. But they can read. Go to bed, {wren}."
  if osric_taken
    * Osric's writing is still here. You look at it for a long time.
  if !hlm_rub_cellar_done
    xp 20
    set hlm_rub_cellar_done
