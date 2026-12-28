# The White Road and the Frozen Sentence: what happens on the way.

[script pal_rub_milestone]
script:
  * A milestone with snow on top. The front looks smooth. You rub it with your glove, and grey letters come up.
  "The milestone": FARROWDEAN 2. HALLET'S CROSS 5. NORTHMARCH FAIR 9. Below that, someone has scratched with a nail: none of these. turn back. A.V.
  if !pal_rubbed_mile
    set pal_rubbed_mile
    xp 700
    * Three places. You have never heard of any of them. They have all been erased.

[script pal_road_ambush]
script:
  if pal_ally_sylvar
    scene put mon.blank_hound ~2,0 1.2 down
    scene put mon.blank_hound ~-2,1 1.2 down
    scene put mon.blank_hound ~1,2 1.2 down
    * This is the second league. A ditch runs beside the Road. There are white hounds in it with no faces, six of them, all dead. Each has a grey-feathered arrow in it.
    * Someone has tied a strip of green cloth to the lamp-post. It is a Sylvar sign. It means: friends have been here, and the way is safe.
    if party elowen
      elowen: Those are Ithiel's arrows. Six shots, six hounds. She will talk about it for a hundred years.
    scene take mon.blank_hound
    xp 1500
  else
    * This is the second league. A ditch runs beside the Road. The snow in the ditch is moving.
    scene put mon.blank_hound ~2,0 1.4
    scene put mon.blank_hound ~-2,0 1.4
    scene put mon.blank_hound ~1,-2 1.4
    scene put mon.blank_hound ~-1,2 1.4
    * They have stood up out of it, all round you. They look like hounds, but they are white all through and have no faces.
    if party elowen
      elowen: My people should have been here to guard this ground. But I let them forget how. ... Shoot when I shoot.
    battle pale_stalker pale_stalker pale_stalker noflee
    battle pale_stalker pale_stalker white_thing noflee
    scene take mon.blank_hound
    scene put tile.pale.lamp ~1,-1 1.2
    * The ditch is empty now. The lamp-post beside it has gone out.
    run kindle_lamp
    scene take tile.pale.lamp
    xp 2500

[npc pal_dog]
name = Old Nothing
sprite = char.dog
face = face.folk.dog.0
script:
  scene put mon.blank_hound ~2,-2 1.2
  scene put mon.blank_hound ~-2,-2 1.2
  * This is the third league. A dog as big as a calf stands in the Road. It is white like the others, but it is grey round the edges. If you look hard, you can see it has a face.
  * It does not growl. It looks at you as if it is trying to remember you. Behind it the pack waits in the snow.
  if has lst_collar
    * The collar in your pack feels warm. You look at the tag again: MERIT.
    choice
      "Merit. Here, boy. Merit."
        * Both ears come up. They are turning grey. One of them is torn, from an old fight with a badger.
        * The dog comes forward slowly, one step at a time. It puts its nose against the collar and whines.
        if party mari
          mari: He knows his name. Look! He knows it.
        if party nib
          nib: Nib likes this dog. Do not tell the dog.
        scene take mon.blank_hound
        * You buckle the collar on. The rest of the pack has gone away north.
        scene leave pal_dog
        * The grey dog trots off home, to Lastlight.
        take lst_collar
        set pal_dog_saved
        set pal_dog_done
        xp 4000
        quest pal_hunt 20
      "It's a monster with a dog's shape. End it."
        run pal_dog_fight
      "(Back away.)"
        * It watches you go. It does not follow. It turns its head once and looks south, toward the town.
        scene take mon.blank_hound
  else
    choice
      "End it."
        run pal_dog_fight
      "(Back away. Something about it.)"
        * It watches you go. It turns its head once and looks south, toward the town. You remember the small brown dog there, who lies beside a white square all day.
        scene take mon.blank_hound

[script pal_dog_fight]
script:
  battle pale_stalker pale_stalker pale_stalker white_thing noflee
  scene take mon.blank_hound
  scene fall pal_dog
  * The big one goes down last. Just before it turns to snow, you see that it has a torn ear and brown eyes. It was somebody's dog once.
  set pal_dog_done
  xp 3000
  quest pal_hunt 20

[npc pal_paladin]
name = White paladin
sprite = char.knight
face = face.folk.knight.3
white = 1

[npc pal_hiero_a]
name = A Hierophant
sprite = char.redactor
face = face.folk.redactor.2

[npc pal_hiero_b]
name = A Hierophant
sprite = char.redactor
face = face.folk.redactor.2

[script pal_rub_cart]
script:
  * A carter's wagon lies on its side. Half of it has been swallowed by the white. You rub the board at the back.
  "The tail-board": J. HALLET & SON, CARRIERS. Under it, in chalk: & DAUGHTER, THANK YOU VERY MUCH.
  if !pal_rubbed_cart
    set pal_rubbed_cart
    xp 700
    give old_coin

[script pal_road_toll]
script:
  scene come pal_paladin ~0,-2 pal_hiero_a ~-1,-3 pal_hiero_b ~1,-3
  * This is the fourth league. A white bar lies across the Road. A knight in white armour with a blank mask has come out to it, with two Hierophants. They are Redactors, the people who erase things for Vael.
  "White paladin": The Road is closed by order of the Lord Redactor. Nobody may pass.
  if lst_passphrase
    choice
      "Stet nihil."
        * It means "let nothing stand". The paladin tilts his head. He has never heard a stranger say it.
        "White paladin": ... Pass, friend.
        scene hide pal_paladin
        scene hide pal_hiero_a
        scene hide pal_hiero_b
        * They lift the bar and you walk through. You are forty yards away before one of the Hierophants says, slowly, "That one had a lamp."
        if party nib
          nib: Nib has talked past many doors, but never with the other fellow's own password. That was BEAUTIFUL. Walk faster.
        xp 3500
        end
      "I'd rather not say it. Stand aside."
        "White paladin": Then you are an error, and I will correct you.
  else
    "White paladin": You carry a light. Put it out, kneel, and we will take your memories away. If you keep it, you are an error, and I will correct you.
    if party corwin
      corwin: Look at the shoulder-plate. That's Caldermark armour, painted white. He used to be one of ours, so he'll know how to fight. Be careful.
  battle redactor_paladin redactor_hierophant redactor_hierophant noflee
  scene hide pal_hiero_a
  scene hide pal_hiero_b
  scene fall pal_paladin
  * The white bar lies in two pieces. Under the paladin's mask is a man of about forty with a soldier's haircut. Inside the mask he has scratched his own name: HOLT. SO I KNOW.
  scene hide pal_paladin
  xp 3500

# -------------------------------------------------------- the Frozen Sentence

[script pal_fs_gate]
script:
  set pal_fs_entered
  * The glacier comes down between two shoulders of rock. It is blue inside, and full of dark lines and loops. They are letters, some of them as tall as a tower.
  if pal_ally_dvarrin
    scene put mon.wyrmling ~-2,-1 2.2 down
    scene put mon.wyrmling ~2,-1 2.2 down
    * The Dvarrin have cut a square doorway in the ice and braced it with four timbers. Over it is carved: MIND YOUR HEAD. T. EMBERJAW.
    * Beside the door lie two frost wyrms, still steaming. The Dvarrin have killed them for you.
    if party brakka
      brakka: Braced, pinned AND signed. And he's used a king-post! On ICE! Oh, I'm going to have to say something nice to Thurn. I'll hate that.
    scene take mon.wyrmling
    xp 2000
  else
    scene put mon.wyrmling ~-1,-2 2.4
    scene put mon.wyrmling ~2,-2 2.4
    * There is no door, only a wall of ice with a crack in it as wide as a person. Two frost wyrms have come out of the crack, and they have seen you.
    if party brakka
      brakka: I'd want explosives and a week for this. We've got me and an afternoon. FINE. Stand back from the overhang!
    battle frost_wyrm frost_wyrm frozen_word noflee
    scene take mon.wyrmling
    scene shake
    * Part of the ice wall has come down with them. Now there is a way in. The ice creaks above it.
    xp 3000
  * Inside, it is very quiet and very cold.

[script pal_rub_capital]
script:
  * You see a dark curve in the ice wall, taller than a house. You rub off the frost as high as you can reach. It is the bottom of a letter.
  "The ice": A capital letter, the first one of the first word. Whoever began this sentence meant to finish it.
  if !pal_rubbed_cap
    set pal_rubbed_cap
    xp 700

[script pal_fs_clause]
script:
  * This is the second cavern. The ice is clear here, and there are whole words in it. You do not know the alphabet, but you can read them.
  "The ice": IT WAS NOT THAT WE
  "The ice": IF THERE HAD BEEN ANOTHER
  "The ice": WE ONLY WANTED IT TO BE
  * None of the sentences are finished. The writer stopped each time and started again.
  if party saffi
    saffi: "It was not that", "if there had been", "we only wanted". It never gets to the point. It's a mile of excuses.
  if party mari
    mari: I know this writing. I once saw them sign an order, from a tower in Asterane. It was the gods who wrote this.
  if party elowen
    elowen: Someone is trying to say sorry and cannot do it. I have written letters like that. I never sent them.

[script pal_rub_comma]
script:
  * A small hooked mark at knee height, under the frost. You clear it with your sleeve.
  "The ice": A comma. After it there is nothing for forty feet.
  if !pal_rubbed_comma
    set pal_rubbed_comma
    xp 700
    give frost_flask

[script pal_fs_camp]
script:
  scene put tile.obj.lamp ~1,-1 1
  * This is the fourth cavern. There is a monk's camp by the wall: a brazier, a folded robe, and a book of lists with a ribbon in it. Nobody is here.
  * There is wood in the brazier, ready to burn. Under the kindling there is a note.
  "The note": For whoever comes next. I went on to look at the eye. I should not have. If you are reading this, I looked too long. Rest here. Say your names. If you must look at it, never look for longer than a count of ten. Brother Pause.
  run kindle_lamp
  heal
  save
  * The fire warms you slowly. You say everyone's name aloud, once, as the monks do.
  if party corwin
    corwin: Good man, Pause. He was going to die, and he laid a fire for strangers.

[script pal_white_thing]
script:
  warp pal_eye A
  scene put mon.great_white_thing 8,4 4.5
  * You have reached the middle of the ice. The cavern is so high that your lamp does not light the roof. The writing in the walls stops here, in the middle of a word.
  scene hero 8,10
  scene friends 6,11 10,11 8,12
  * The far end of the cavern is filled with something white that is not ice. In the middle of it is a round eye with no lid, as big as a mill-wheel. This is the White Thing.
  scene put mon.white_thing 4,7 1.8
  scene put mon.white_thing 8,7 1.8
  scene put mon.white_thing 12,7 1.8
  if pal_ally_flag
    * Three white shapes have come out of the floor. Then you hear harpoon guns, high up on the right, where there is a hole in the roof.
    scene shake
    scene take mon.white_thing
    * Three long irons stand in the ice where the three shapes were.
    "A voice from the ridge": That's the little ones done, loves! The big one's yours! Don't look at the eye too long!
    if party nib
      nib: Jory! Jory can SHOOT! Jory does not owe Nib the hat now. Jory still owes Nib four crowns.
  else
    * Three white shapes with teeth have come out of the floor, between you and the eye.
    battle white_thing white_thing white_thing noflee
    scene take mon.white_thing
    * The eye is still looking at you.
  * The eye turns on you, and everyone with you stops moving. It shows each of them the world as it would be if they had never lived.
  if party corwin
    corwin: Greywatch. The village is still standing. I'm not there, so nobody gave the order. They're all alive. God. They're all alive.
  if party saffi
    saffi: The porter's lodge at the Athenaeum. Someone else is carrying the buckets, and she's better at it. Nobody asks where Saffi is. Nobody's ever heard of... stop it. Stop it, I'm RIGHT HERE.
  if party elowen
    elowen: My bow is on a peg in the wardens' hall. It has always hung there, and no one knows whose it is. No one even wonders.
  if party brakka
    brakka: My uncle's beard-tag. There's a blank where his niece's name goes, and he keeps scratching at it. You THING. You put that back!
  if party nib
    nib: Reeds. Just reeds. No houses, no bell, and no frog. Nobody to sing the song. Nib does not like this picture. Nib would like a different picture.
  if party mari
    mari: My mother, with the Crown in her hands, and no daughter to give it to. So she uses it herself, and Asterane goes on for ever and never changes. ... She looks well.
  if party isolde
    isolde: I've seen this already. I chose it. You can't scare me with that.
  * Then it is your turn. You look into the eye.
  * There is nothing to see. The eye is looking for your True Name, so it can take you out of the world. You have no True Name. It looks again and again, and finds only an empty space.
  * This has never happened to the White Thing before. It does not like it.
  choice
    "(Say everyone's names. Aloud. All of them.)"
      * You say them one by one. As each of them hears their name, they look up.
    "Lost for words? You're in the right cave."
      * Somebody behind you laughs out loud. Everyone can move again.
    "Eyes on me. Not on it. NOW."
      * They all turn round and look at you. The eye has lost its hold on them.
  battle the_white_thing noflee
  fx flash
  scene take mon.great_white_thing
  scene put mon.great_white_thing 8,4 3
  scene wait 4
  scene take mon.great_white_thing
  scene put mon.great_white_thing 8,4 1.5
  scene wait 4
  scene take mon.great_white_thing
  * The eye has closed.
  scene lay pal_eye 1,1 15x3 .
  * The white has drained out of the cavern. Behind it there is only ordinary blue ice. In the ice, small and clear, is the rest of the unfinished word.
  * You cannot read it yet. But it was not there before.
  if party mari
    mari: It was the hole that was left when they cut Liesel out of the world. It has been open for twelve years.
  scene sky snow
  * Something falls on your face through the hole in the roof. It is cold and wet, and it melts. It is ordinary snow, from an ordinary sky.
  xp 12000
  give sovereign_remedy
  scene friends in
  quest mq09 90
