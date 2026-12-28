# Beasts and people of Caldermark who are only there to be seen in a scene.

[npc hlm_boar]
name = A Quillboar
sprite = mon.quillboar
face = face.folk.pig.0
script:
  run hlm_garden

[npc hlm_old_sow]
name = The Old Sow
sprite = mon.quillboar_sow
face = face.folk.pig.0
script:
  run hlm_copse

[npc hlm_piglet_a]
name = A Piglet
sprite = char.piglet
face = face.folk.pig.0
script:
  if hlm_piglets_spared
    * The piglet with the white quill. It smells your boots. Then it looks behind you, for Pip.
  else
    * The piglet with the white quill. It smells your boots.

[npc hlm_piglet_b]
name = A Piglet
sprite = char.piglet
face = face.folk.pig.0
script:
  * It is digging. There is nothing there, but it is digging.

[npc hlm_piglet_c]
name = A Piglet
sprite = char.piglet
face = face.folk.pig.0
script:
  * It looks at you and sits down.

[npc hlm_piglet_d]
name = A Piglet
sprite = char.piglet
face = face.folk.pig.0
script:
  * It squeals and hides behind the others.

[npc brf_heifer]
name = A Red Heifer
sprite = char.cow
face = face.folk.cow.0
script:
  * She has her back to the middle of the pen.

[npc brf_ox]
name = A Plough Ox
sprite = char.cow
face = face.folk.cow.0
script:
  * One careful owner, says the auctioneer. The ox has a bald patch the shape of a boot.

[npc brf_crow]
name = A Crow
sprite = char.crow
face = face.folk.crow.0
script:
  if q.brf_rings == 10
    run brf_crowfield
  else
    * It looks at your buttons, one after the other.

[npc brf_bully_b]
name = Toll Bully
sprite = char.thief
face = face.folk.thief.0
script:
  run brf_corwin_scene

[npc brf_wat]
name = Wat the Drover
sprite = char.farmer
face = face.folk.farmer.1
script:
  if intro_blot_seen
    brf_wat: Sit down. It's only pennies.
    cards drover
  else
    run intro_blot_hand

[npc hcl_fur]
name = A Gentleman
sprite = char.noble_m
face = face.folk.noble_m.3
script:
  hcl_fur: And that one is BROWN.

[npc hcl_blot_a]
name = A Blot
sprite = mon.blot
face = face.folk.ink.0
script:
  * It drips.

[npc hcl_blot_b]
name = A Blot
sprite = mon.blot
face = face.folk.ink.0
script:
  * It drips.

[npc hcl_row_hound]
name = An Inkhound
sprite = mon.inkhound
face = face.folk.ink.0
script:
  * It has no eyes to shut.

[npc gry_captain]
name = The Faded Captain
sprite = char.faded
face = face.folk.faded.3
script:
  * He looks past you, at the place where the gate would be.

[npc gry_soldier_a]
name = Faded Soldier
sprite = char.faded
face = face.folk.faded.1
script:
  * He does not look at you.

[npc gry_soldier_b]
name = Faded Soldier
sprite = char.faded
face = face.folk.faded.1
script:
  * He does not look at you.

[npc bar_knight]
name = The Palimpsest Knight
sprite = mon.ghost_knight
face = face.folk.ghost.0
script:
  * He does not move.

[npc bar_wight_a]
name = A Barrow Wight
sprite = mon.wight
face = face.folk.ghost.3
script:
  * It does not move.

[npc bar_wight_b]
name = A Barrow Wight
sprite = mon.wight
face = face.folk.ghost.3
script:
  * It does not move.

[npc cal_first_prior]
name = The First Prior
sprite = mon.wight
face = face.folk.ghost.3
script:
  * It does not move.

[npc cal_dead_monk_a]
name = A Dead Monk
sprite = char.ghost
face = face.folk.ghost.5
script:
  * It does not move.

[npc cal_dead_monk_b]
name = A Dead Monk
sprite = char.ghost
face = face.folk.ghost.5
script:
  * It does not move.

[npc cal_dead_monk_c]
name = A Dead Monk
sprite = char.ghost
face = face.folk.ghost.5
script:
  * It does not move.

[npc intro_crabber]
name = A Man with a Crab-pot
sprite = char.sailor
face = face.folk.sailor.2
script:
  * He has a crab-pot. There is a crab missing.

[npc hcl_inn_student]
name = A Tired Student
sprite = char.scholar
face = face.folk.scholar.3
script:
  hcl_inn_student: I have an exam at nine. Do you play Blot?
  choice
    "Deal."
      cards student
    "Go to bed."
      hcl_inn_student: I'm not allowed. The top floor's shut to us.
