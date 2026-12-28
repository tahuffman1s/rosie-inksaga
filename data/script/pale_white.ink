# Mount Colophon, Quire 10: every place in the book once more, in white (data/maps/pale_white.map).
# A trigger on the stairs leads into each of them.

# ------------------------------------------------------------ 1. the village

[script col_echo_1]
script:
  warp col_w_hlm A
  * A village green, a well and three lamp-posts. All of it is white, like a drawing that nobody has coloured in. It is Hollowmere.
  * The mountain is showing you every place you have been, from the beginning.
  scene hero 5,10
  scene face col_e_lamp 5,10
  "The white figure": Run, {wren}, and don't
  scene wait 6
  "The white figure": Run, {wren}, and don't
  scene friends 4,11 6,11 4,12
  if party corwin
    corwin: Don't answer it, lamplighter. That's not him. It's a trick, and a cheap one.
  if party mari
    mari: Vael is erasing your whole journey, from the first place to the last. He began with Hollowmere, because you began there.
  * The stair goes on at the top of the green. The three lamps are out.
  scene friends in

[npc col_e_lamp]
name = The white figure
sprite = char.osric
face = face.osric
white = 1
script:
  if col_w1_done or col_w_lits >= 3
    * It does not speak. It is looking at the lamps.
  else
    "The white figure": Run, {wren}, and don't

[script col_w_lamp1]
script:
  if col_w_lit1
    * It is burning.
  else
    * The north-west lamp. The wick is white too.
    run kindle_lamp
    tile col_w_hlm 3,4 l
    set col_w_lit1
    run col_w_lamps

[script col_w_lamp2]
script:
  if col_w_lit2
    * It is burning.
  else
    * The leaning lamp. Here it stands straight.
    run kindle_lamp
    tile col_w_hlm 12,4 l
    set col_w_lit2
    run col_w_lamps

[script col_w_lamp3]
script:
  if col_w_lit3
    * It is burning.
  else
    * The south lamp. There is no heart on the post.
    run kindle_lamp
    tile col_w_hlm 7,10 l
    set col_w_lit3
    run col_w_lamps

[script col_w_lamps]
script:
  add col_w_lits 1
  scene face col_e_lamp ~0,0
  if col_w_lits == 1
    * The lamp has its colours back. It is the only thing here that has any. The white figure turns its head.
  elif col_w_lits >= 3
    * That is all three. The white figure looks from one to the next. It has stopped talking.
    set col_lit_lamps

[script col_w_knights]
script:
  * Somebody is coming up the mill road behind you.
  scene come col_e_mask_a 8,4 col_e_mask_b 10,4 col_e_mask_c 9,5
  scene face hero 9,5
  * Blank masks, just as on that night. This time you can fight them.
  battle white_knight white_knight errata_shade noflee
  scene hide col_e_mask_a
  scene hide col_e_mask_b
  scene hide col_e_mask_c
  set col_w1_done
  if col_lit_lamps
    * The green is quiet. Down by the well-lane the white figure lifts one hand to you.
  else
    * The green is quiet.
  xp 3000

[npc col_e_mask_a]
name = A Blank Mask
sprite = char.redactor
face = face.folk.redactor.2
white = 1

[npc col_e_mask_b]
name = A Blank Mask
sprite = char.redactor
face = face.folk.redactor.2
white = 1

[npc col_e_mask_c]
name = A Blank Mask
sprite = char.redactor
face = face.folk.redactor.2
white = 1

# ------------------------------------------------------------- 2. the bridge

[script col_echo_2]
script:
  warp col_w_brf A
  * The toll bridge at Brindleford. Behind the inn, where there should be fields, stands Greywatch keep. The real places are days apart.
  scene hero 8,11
  "The white sergeant": No writ, no crossing.
  scene friends 7,12 9,12 6,11
  if party corwin
    corwin: Look in at the window of the Hen. There's a big man asleep on the table. ... That's me. Nobody told me about the dribble.
  "The white sergeant": No writ, no crossing.
  * You walk on. There is nobody there to stop you.
  scene fade col_e_sergeant
  set col_w2_past
  * Something is sitting on the stair behind the inn, swinging its legs.
  scene friends in

[npc col_e_sergeant]
name = The white sergeant
sprite = char.guard
face = face.folk.guard.0
white = 1
script:
  "The white sergeant": No writ, no crossing.

[npc col_e_soldier_a]
name = A white soldier
sprite = char.ghost
face = face.folk.guard.0
move = wander
script:
  * It walks its round. It does not see you.

[npc col_e_soldier_b]
name = A white soldier
sprite = char.ghost
face = face.folk.guard.0
move = wander
script:
  * It walks its round. It does not see you.

[npc col_e_dele]
name = The shade of Mister Dele
sprite = char.dele
face = face.dele
white = 1
script:
  * It wears motley and holds a quill as long as a scythe. It has a grin but no face.
  "The shade of Mister Dele": Stet, stet, stet... no.
  scene friends ~-1,1 ~1,1 ~0,1
  if dele_dead
    * It is not really him. He is dead. You saw it happen. This is only his shape.
  if party nib
    nib: Nib killed you. Nib was THERE. Nib will do it again, as many times as the mountain likes!
  "The shade of Mister Dele": Dele.
  battle errata_shade last_line last_line noflee
  scene shake
  scene fade col_e_dele
  set col_w2_done
  * A small tin bell from a jester's cap is left on the stair. It is real. It does not ring.
  xp 3200
  scene friends in

# --------------------------------------------------------------- 3. the wood

[script col_echo_3]
script:
  warp col_w_glade A
  * White trunks and white leaves. The Glade, and the cottage in it. Somewhere a kettle is boiling.
  scene hero 7,8
  "The shade of Mother Lacuna": Oh, don't look at me like that, duck. They ASKED me to.
  scene friends 6,9 8,9 7,10
  if party elowen
    elowen: That is not really Lacuna. The real one would have offered us tea.
  * She is standing in the only door. Her shadow is a hole.
  scene friends in

[npc col_e_lacuna]
name = The shade of Mother Lacuna
sprite = char.lacuna
face = face.lacuna
white = 1
script:
  if jars_smashed
    * The jars by the wall are empty, because you smashed the real ones. The shade keeps counting them.
  else
    * The jars by the wall are empty. Far to the south the real ones are still full. The shade pats one as it comes towards you.
  scene friends ~-1,1 ~1,1 ~0,1
  if pal_ally_sylvar
    scene shake
    * An arrow hits the door-post beside it. Then another. They have grey feathers. From far down the mountain comes a Sylvar horn, three notes. The shade is afraid.
    battle errata_shade noflee
  else
    battle errata_shade unwritten_beast noflee
  scene fade col_e_lacuna
  set col_w3_done
  * The kettle has stopped.
  xp 3400
  scene friends in

# --------------------------------------------------------------- 4. the hall

[script col_echo_4]
script:
  warp col_w_grv A
  scene put mon.forgewyrm 12,8 4 down
  * Gravenhold, the hall below the Wall of Law. There is a pattern on the Wall, but there are no words.
  scene hero 8,11
  scene friends 7,12 9,12 6,11
  if party brakka
    brakka: That's the Wall. That's OUR Wall, and all the laws are gone! Don't tell Uncle. No. DO tell Uncle. I want to see his face.
  * Something huge lies beside the way, drawn in one long line. It is a wyrm from the first world, and it is asleep.
  if pal_ally_dvarrin
    * Words are cut deep into the floor in front of you, in Dvarrin runes, over and over. WE ARE STILL HERE. WE ARE STILL HERE.
    * The Hammers came up here in the night and carved them. No monster will come near that. The wyrm does not wake.
    if party brakka
      brakka: They CARVED the mountain! They carved HIS mountain! HA! Now THAT is what I call a rebuttal!
  scene friends in

[script col_w_wyrm]
script:
  if !pal_ally_dvarrin
    scene take mon.forgewyrm
    scene put mon.forgewyrm 12,8 4
    scene shake
    scene put icon.page 6,5 0.8
    scene put icon.page 10,5 0.8
    scene wait 3
    scene take icon.page
    scene put mon.paper_golem 6,5 1.6
    scene put mon.paper_golem 10,5 1.6
    * The wyrm is awake. Pages have come off the Wall and folded themselves into golems.
    battle page_golem page_golem white_knight noflee
    scene take mon.paper_golem
    scene take mon.forgewyrm
    scene put icon.page 6,5 0.6
    scene put icon.page 10,5 0.6
    * The pages lie on the floor. Each one has four faint words on it: WE ARE STILL HERE.
  set col_w4_done
  xp 3600
  * Daylight comes down the stair. You can smell a fire, and hear somebody swearing at a mule.

# ------------------------------------------------------------- 5. the shelves

[script col_w_stacks_enter]
script:
  if !col_w5_done
    scene put tile.fire 5,3 2.6
    scene put tile.fire 9,3 2.6
    scene put tile.fire 11,3 2.6

[script col_echo_5]
script:
  warp col_w_stacks A
  * The Blank Stacks, below the Athenaeum. You take a book off the nearest shelf and open it. All the pages are blank.
  scene hero 8,9
  scene friends 7,10 9,10 8,11
  if party saffi
    saffi: Look, he's even kept the books in the right order. Of course he has. He was the Royal Archivist. He isn't just burning them. He's filing them away.
  * At the end of the shelves the books are burning. The fire gives no heat. A thin man with gloved hands stands there and watches.
  scene friends in

[npc col_e_sallow]
name = The shade of Brother Sallow
sprite = char.sallow
face = face.sallow
white = 1
script:
  "The shade of Brother Sallow": There, now. Doesn't that feel lighter?
  scene friends ~-1,1 ~1,1 ~0,2
  if pal_ally_qasreth
    * A line of red Qasrethi writing appears across the shade's forehead: COUNTER-SIGNED. VOID. Down the mountain, four hundred scribes have crossed out his orders.
    battle errata_shade proof_reader noflee
  else
    battle errata_shade proof_reader proof_reader noflee
  scene fade col_e_sallow
  scene take tile.fire
  set col_w5_done
  if library_saved
    * The fire is out. You put the book back on its shelf. The real book is safe in the real Library, because you were fast enough.
  else
    * The fire is out. You put the book back on its shelf. The real one burned a year ago.
    if party saffi
      saffi: I know every book we lost. When this is over I'm going to write down all the titles from memory. I've got as far as C.
  xp 3800
  scene friends in

# ---------------------------------------------------------------- 6. the ship

[script col_w_deck_enter]
script:
  if !col_w6_done
    scene put tile.fire 8,8 1.8

[script col_echo_6]
script:
  warp col_w_deck A
  * A white ship on a white sea. The waves stand still. The flag on the mast is blank, and the mast is burning.
  scene friends 6,11 9,11 10,12
  if party nib
    nib: The Marginal Gains! All in white! Nib wonders if there is a white Nib in the apple barrel, stealing white apples.
  scene face col_e_dele2 14,6
  * A shape in motley stands up in the bow, laughing without a sound. It points out over the sea, at an empty place. Forty houses used to stand there.
  scene friends in

[npc col_e_dele2]
name = The shape in motley
sprite = char.dele
face = face.dele
white = 1
script:
  scene friends ~-1,1 ~1,1 ~0,1
  if pal_ally_flag
    scene shake
    * Far below, somebody fires a whaling-gun, just for fun. The bang comes all the way up the mountain. The shape jumps.
    battle errata_shade last_line noflee
  else
    battle errata_shade last_line last_line noflee
  scene fade col_e_dele2
  scene take tile.fire
  tile col_w_deck 15,7 r
  tile col_w_deck 15,8 v
  set col_w6_done
  * On the white sea, where the shade was pointing, there is a little house with a roof.
  if party nib
    nib: One house! One has come back, because Nib was looking. Thirty-nine to go. Nib can look VERY hard.
  xp 4000
  scene friends in

# ------------------------------------------------------------- 7. the cloister

[script col_echo_7]
script:
  warp col_w_abbey A
  * A white lake with a lily-road across it, and the Moon Abbey. The water shows no reflections.
  scene hero 8,9
  * This is where you learned that the gods erased Asterane. In the last room, a monster made of your regrets stood up and fought you.

[script col_w_regrets]
script:
  scene hero 8,5
  scene face hero 8,2
  scene put mon.unfinished 8,3 1.5
  scene wait 2
  scene take mon.unfinished
  scene put mon.unfinished 8,3 3
  scene shake
  * Now it stands up again. It has new regrets to use.
  "The Unfinished": You had a year. Look what you did with it. Look who is not here.
  scene friends ~-1,1 ~1,1 ~0,1
  if hesper_erased
    * It has Hesper's hands. It has the toll-sergeant's bent back, and the gate-captain's frosty eyebrows. It is made of all the people you did not save in time.
  if party mari
    mari: It is only a list of things that went wrong. I have a longer list than that, and I am still walking.
  if party isolde
    isolde: Nine hundred people. I know what I did. It can't tell me anything new.
  battle unwritten_beast blank_seraph noflee
  scene take mon.unfinished
  scene emerge col_e_whole 8,3
  * Its missing pieces have filled in. It is a whole knight. It salutes you.
  scene wait 4
  scene sink col_e_whole
  set col_w7_done
  * You hear a dry voice that you know: "It was a blank sheet, and it was warm."
  xp 4200
  scene friends in

[npc col_e_whole]
name = A whole knight
sprite = char.knight
face = face.folk.knight.3
white = 1

# --------------------------------------------------- 8. the vault and the bridge

[script col_echo_8]
script:
  warp col_w_vault A
  * The vault under the Athenaeum. The five stands are empty. A white woman is holding out her hands, as if she is giving something away.
  scene hero 8,6
  "The white figure": I am so sorry. I am not sorry enough.
  * It is Hesper.
  scene fade col_e_hesper
  set col_w8_vault
  warp col_w_bridge A
  * And this is Highcalder, on the night the King's candle went out. Somebody is standing in the middle of the bridge with a long sword.

[npc col_e_hesper]
name = The white figure
sprite = char.hesper
face = face.hesper
white = 1
script:
  "The white figure": I am so sorry. I am not sorry enough.

[npc col_e_strike]
name = The shade of the Strikethrough
sprite = char.isolde
face = face.isolde
white = 1
script:
  * It wears dark armour, and its crest is crossed out.

[npc col_e_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  "Dame Isolde": Come on, then.

[script col_w_sword]
script:
  scene hero 10,5
  scene friends 8,4 8,6 9,5
  if isolde_spared
    scene face col_e_strike 10,5
    * It wears dark armour, and its crest is crossed out. It is not Isolde. It is only the shape of who she used to be, and it still holds the sword that cuts names.
    if party isolde
      isolde: That's mine. Stand back. I made it. I'll end it.
      isolde: You. Strikethrough. I have a name. It's Kerr. I'm taking it back.
      * The shade does not answer.
    if party corwin
      corwin: She wore that armour for nine years, and I never saw who was under it. There's nobody in this one.
    battle errata_shade white_knight noflee
    scene fade col_e_strike
    * The crossed-out crest lies on the bridge. Someone has drawn a mark beside it. It is the mark an editor uses to say: put this back.
  else
    scene face col_e_isolde 10,5
    * It is Dame Isolde. She is no shade. She did not die in the river. She has walked here alone.
    "Dame Isolde": Vael said you'd come this way. I asked him to let me guard the bridge.
    if party corwin
      corwin: Isolde. You went into the water.
      "Dame Isolde": I came out. No one saw me. Draw, Corwin. I'm tired, and I want it to be you.
      corwin: I spoke at your funeral once. I won't do it again. Yield.
      "Dame Isolde": There's nobody here to yield. I erased her. Draw.
    else
      "Dame Isolde": I had hoped Hale would be with you. It doesn't matter. Draw.
    battle isolde_2 white_knight white_knight noflee
    scene kneel col_e_isolde
    scene put icon.sword 11,4 0.7
    * The sword lies on the bridge between you. She does not reach for it.
    "Dame Isolde": Don't say it. It's too late for me. Go up. He's waiting. He'll be very polite.
    scene rise col_e_isolde
    scene walk col_e_isolde 5,5
    if party corwin
      corwin: Kerr. Isolde Kerr. Knight-Captain.
    scene leave col_e_isolde
    if party corwin
      corwin: She didn't turn round.
    else
      * You do not see her again.
  set col_w8_done
  * There are fires and tents beyond the bridge, and above them the top of the mountain.
  xp 4500
  scene friends in

# --------------------------------------------------------------- 9. the street

[script col_w_vrs_enter]
script:
  scene lamps off

[npc col_e_lamp2]
name = The white lamplighter
sprite = char.osric
face = face.osric
white = 1
script:
  * It nods to you and goes on with its work.

[script col_echo_9]
script:
  warp col_w_vrs A
  * Lamptown, on the other side of the page, where the erased live. Vael has got this far. There is not much of the world left to erase.
  scene friends 3,11 1,11 2,12
  if party mari
    mari: That is where I lived. He has drawn it very well. It makes me miss it.
  scene walk col_e_lamp2 7,7
  scene face col_e_lamp2 7,8
  tile col_w_vrs 7,8 l
  * The white lamplighter does not speak either. It goes from lamp to lamp and lights them.
  "A voice under everything": I read every world the gods wrote. I am the only one who did. Do you know what I found in every one of them, little blank?
  choice
    "The crying. You told me."
      "A voice under everything": I did. And you listened. Nobody ever listens to the editor.
    "In each one, somebody kept the lamps lit."
      "A voice under everything": ... That is not in my notes.
      "A voice under everything": But it is there. I see it now. I thought it was not important. I shall look at it again.
    "Get out of my head."
      "A voice under everything": I am not in your head. I cannot read you at all. I find that restful.
  "A voice under everything": Vael is nearly finished. You will beat him, I think. Then the Crown will be empty, and I shall come up and take it. I am telling you now, so that it will be fair.
  scene put mon.angel 5,11 2.2
  scene put mon.angel 9,11 2.2
  scene shake
  * Two creatures have unfolded out of the white. They have too many wings.
  battle blank_seraph blank_seraph noflee
  scene take mon.angel
  scene walk col_e_lamp2 14,9
  scene face col_e_lamp2 14,11
  tile col_w_vrs 14,11 l
  * The white lamplighter has reached the end of the street. It looks back once at its lit lamps.
  scene face col_e_lamp2 7,8
  scene fade col_e_lamp2
  set col_w9_done
  xp 5000
  scene friends in

# ----------------------------------------------------------------- 10. the camp

[script col_echo_10]
script:
  warp col_w_camp A
  scene put tile.fire 8,6 1.4
  * Snow, a wooden wall and a ring of logs. This was last night. Your friends are all there, drawn in white, sitting in their usual places.
  scene friends 7,11 9,11 10,10
  if party corwin
    corwin: There's one log empty. ... So that's it. He's got the whole world on his page except for you. He's going to hate that. Good.
  elif party saffi
    saffi: There's one log empty. He's written down the entire world, and you're the only thing missing. He must be so annoyed. I would be.
  else
    * One log is empty. It is yours. The mountain has drawn every place and every person you have met, but it could not draw you.
  if party brakka
    brakka: Sit on it. Go on. It's YOUR log. Show him you're here!
  scene friends in

[npc col_e_f_corwin]
name = The white knight
sprite = char.corwin
face = face.corwin
white = 1
script:
  * He looks up from his strap and says a name. You cannot hear it. You know it is yours.

[npc col_e_f_saffi]
name = The white scholar
sprite = char.saffi
face = face.saffi
white = 1
script:
  * She is holding a pen over a white sheet of paper. It says "Dear".

[npc col_e_f_elowen]
name = The white archer
sprite = char.elowen
face = face.elowen
white = 1
script:
  * She has her sleeve rolled up to the shoulder. You can still read the writing on her arm.

[npc col_e_f_brakka]
name = The white smith
sprite = char.brakka
face = face.brakka
white = 1
script:
  * She is cutting a name into the side of her hammer.

[npc col_e_f_nib]
name = A small white shape
sprite = char.nib
face = face.nib
white = 1
script:
  * He is counting on his fingers: thirty-one, thirty-two.

[npc col_e_f_mari]
name = The faintest one
sprite = char.mari
face = face.mari
white = 1
script:
  * She is holding a piece of bread up to the fire. You can see the light through her hand.

[script col_w_log]
script:
  * There is a stair behind the fire. Your log is still empty.
  scene hero 9,8
  scene hero 8,9
  run col_w_sit

[script col_w_sit]
script:
  tile col_w_camp 8,9 q
  tile col_w_camp 8,6 l
  scene take tile.fire
  scene face hero 8,6
  set col_w10_sat
  * You sit down on the log. You remember last night: the smell of birch, the ham, the silly song.
  scene wait 6
  * Then you get up. The stair behind the fire goes to the top.
  heal
  xp 5000
