# Those who only come on in the scenes of the fall and of the Verso (`scene here`), and the
# crowd that stands about. Who has nothing to say here speaks in the scene itself.

[npc fal_redactor_a]
name = Redactor
sprite = char.redactor
face = face.folk.redactor.0

[npc fal_redactor_b]
name = Redactor
sprite = char.redactor
face = face.folk.redactor.1

[npc fal_redactor_c]
name = Redactor
sprite = char.redactor
face = face.folk.redactor.2

[npc fal_engine]
name = Censor-engine
sprite = mon.censor_engine
face = face.folk.redactor.0

[npc fal_hound_a]
name = White hound
sprite = mon.blank_hound
face = face.folk.dog.1

[npc fal_hound_b]
name = White hound
sprite = mon.blank_hound
face = face.folk.dog.1

[npc fal_aldous]
name = Ser Aldous
sprite = char.faded
face = face.folk.faded.1

[npc fal_passer]
name = A woman in a bonnet
sprite = char.villager_f
face = face.folk.villager_f.3

[npc fal_grey_a]
name = Faded woman
sprite = char.faded
face = face.folk.faded.3

[npc fal_grey_b]
name = Faded man
sprite = char.faded
face = face.folk.faded.0

[npc fal_grey_c]
name = Faded man
sprite = char.faded
face = face.folk.faded.2

[npc fal_grey_d]
name = A knight, Faded
sprite = char.faded
face = face.folk.faded.1

[npc fal_dele]
name = Mister Dele
sprite = char.dele
face = face.dele

[npc fal_nib]
name = Nib
sprite = char.nib
face = face.nib

[npc vrs_clerk]
name = The Dead-letter Clerk
sprite = mon.angel
face = face.folk.ghost.0

[npc vrs_warden]
name = The Warden of the Margin
sprite = mon.margin_warden
face = face.folk.ghost.3

[npc fal_coach_horse]
name = Coach horse
sprite = char.horse
face = face.folk.horse.0
script:
  * One of the six coach horses. It is asleep standing up.

# ---------------------------------------------------------------- those who got out

[npc fal_crowd_a]
name = Seamstress
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if rand < 50
    fal_crowd_a: I've still got a thimble on. I was hemming a flag.
  else
    fal_crowd_a: Is that you, Bet? ... No. Sorry.

[npc fal_crowd_b]
name = Drayman
sprite = char.farmer
face = face.folk.farmer.2
script:
  if rand < 50
    fal_crowd_b: I let the horses go. They went over the wall like nothing.
  else
    fal_crowd_b: I had a brother-in-law this morning. I owe him money. That's how I know.

[npc fal_crowd_c]
name = Boy with a bundle
sprite = char.child_m
face = face.folk.child_m.3
script:
  fal_crowd_c: Mam said take what matters. I took the cheese.

[npc fal_crowd_d]
name = Old man in his nightshirt
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if rand < 50
    fal_crowd_d: I was in bed. Nobody tells you to put your boots on.
  else
    fal_crowd_d: I'm not cold. Stop asking me. ... Is there another blanket?

[npc fal_robin_cellar]
name = Robin
sprite = char.child_m
face = face.folk.child_m.1
script:
  fal_robin_cellar: Stone isn't down here. I looked behind all the barrels.
  fal_robin_cellar: I'm staying by the steps. Then he'll see me when he comes in.

[npc fal_coll_cellar]
name = Lamplighter Coll
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  fal_coll_cellar: There are four lamps down here. I've done them all twice.
  fal_coll_cellar: Hob says I'm wearing out the wicks.
