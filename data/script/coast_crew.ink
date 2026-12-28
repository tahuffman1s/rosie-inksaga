# Those of the party who step out from behind the leader in the scenes of Qasreth and the coast
# (`scene beside`), and people who are only seen in a scene.

[npc crew_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  crew_saffi: Coming!

[npc crew_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  crew_nib: Nib is right behind the lamp-person.

[npc qas_censer_man]
name = A man in white
sprite = char.priest
face = face.folk.priest.4
script:
  qas_censer_man: Hush.

[npc qas_censer_boy]
name = A man in white
sprite = char.monk
face = face.folk.monk.1
script:
  qas_censer_boy: Hush.

[npc qas_exile_guard]
name = An exile
sprite = char.serrak
face = face.folk.serrak.1
script:
  qas_exile_guard: Speak to Zhirr.

[npc qas_watch_guard]
name = Inkguard
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.3
script:
  qas_watch_guard: She walked. All of us walked.

[npc psb_watch_grey_a]
name = A Traveller in Grey
sprite = char.redactor
face = face.folk.redactor.0
script:
  psb_watch_grey_a: A frog. About so high.

[npc psb_watch_grey_b]
name = A Traveller in Grey
sprite = char.redactor
face = face.folk.redactor.1
script:
  psb_watch_grey_b: He speaks in rhyme.

[npc isl_watch_jem]
name = Jem Harrow
sprite = char.sailor
face = face.folk.sailor.5
script:
  isl_watch_jem: Nine breaths, and round she comes. I've logged every one of them since you lit her.

[npc isl_hale]
name = Bosun Hale
sprite = char.pirate
face = face.folk.pirate.3
script:
  if isl_hale_beaten
    isl_hale: You'll do. Go on up. No, leave the soup, it's cold.
  else
    isl_hale: Finish your soup first, lads.

[npc isl_watch_dinner]
name = One of the afternoon watch
sprite = char.pirate
face = face.folk.pirate.6
script:
  isl_watch_dinner: He's in my soup.
