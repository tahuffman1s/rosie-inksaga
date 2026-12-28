# The First Giant and the Proofreader: late, optional, and worth the walk.

[quest gld_giant]
name = Not a Mountain
kind = bounty
region = Deepholds
level = 60
stage 10 = Something from the first world is awake under the high cairn in northern Brannoch. It is on the fourth level.

[script gld_cairn_rub1]
script:
  if q.gld_giant == 0
    quest gld_giant 10
  * The cave wall has lines in it, like the palm of a hand. It is a hand. You have been walking along the inside of it.
  * There is writing in the lines, older than any letters you know. Somehow you can still read it: I WAS FIRST. I WAS NOT WRONG. I WAS FIRST.

[script gld_cairn_rub2]
script:
  * There is a Dvarrin survey mark here, four hundred years old. Under it a prospector has cut a note: "I knocked on the rock and it knocked back. It asked what I was for. I said iron. It laughed. I have closed this gallery."
  * Below that is more of the old writing: THE GODS MADE MY BROTHERS INTO MOUNTAINS. THEY SLEEP. I WOULD NOT SLEEP. I LAY DOWN UNDER THE STONES, AND I HAVE BEEN ANGRY EVER SINCE.

[script gld_giant_fight]
script:
  if gld_giant_done
    end
  if q.gld_giant == 0
    quest gld_giant 10
  scene visit gld_room_giant A
  scene hide gld_giant
  * The cairn is hollow. In front of you is a heap of rock.
  scene shake
  scene here gld_giant 8,8
  scene shake
  * The heap of rock has stood up. It has two grey eyes as big as mill-wheels.
  "The First Giant": YOU ARE SMALL. EVERYONE IS SMALL NOW. THE GODS USED TO MAKE BIG THINGS. THEY USED TO MAKE GIANTS.
  "The First Giant": I AM THE FIRST THING THEY EVER MADE. THEY SAID I WAS CRUDE. THEY TURNED MY BROTHERS INTO MOUNTAINS. I HAVE WAITED HERE FOR ONE OF THEM TO SAY IT TO MY FACE.
  * The giant looks at you and narrows its eyes.
  "The First Giant": THE GODS DID NOT MAKE YOU. WHO DID?
  choice
    "Nobody. I'm sorry they called you crude."
      "The First Giant": SORRY? NOBODY EVER SAID THAT TO ME. SAY IT AGAIN LATER, IF YOU ARE STILL ALIVE.
    "Nobody. I'm just a lamplighter."
      "The First Giant": YOU CARRY LIGHT. WHEN I WAS YOUNG THERE WAS NO LIGHT AND NO DARK. THE GODS HAD NOT MADE THEM YET.
    "Nobody. And nobody is going to erase me. Sit back down."
      "The First Giant": HA! YOU TALK LIKE A GIANT. GOOD. THEN WE WILL FIGHT LIKE GIANTS.
  if party brakka
    if q.cmp_suit >= 30
      brakka: HA! That's the mountain's brother, wide awake and angry! He said not to serve this one any papers. Fine. I brought the maul!
    else
      brakka: HA! Look at the SIZE of it! And I never brought any papers. Fine. I brought the maul!
  "The First Giant": SHOW ME HOW STRONG THE NEW PEOPLE ARE.
  battle first_giant noflee
  if won
    set gld_giant_done
    scene shake
    * The giant sits down, and dust falls from the roof. It looks at you. You are still standing.
    "The First Giant": HM. YOU ARE SMALL, BUT YOU ARE STRONG. THE GODS LEARNED SOMETHING AFTER ME. I AM GLAD TO KNOW IT.
    "The First Giant": I WILL SLEEP NOW. NOBODY ORDERED ME TO. I WANT TO. TAKE THE THINGS THE DVARRIN LEFT HERE. TAKE THIS STONE TOO. IT IS A PIECE OF ME.
    give gld_giants_knuckle
    give maul_10
    give heavy_10
    give sword_10
    give seed_might 2
    give seed_life 2
    gold 6000
    xp 30000
    quest gld_giant 100
    "The First Giant": LAMP-CARRIER. YOU WILL MEET THE ONE WITH THE BLANK FACE, WHO READS EVERYTHING. TELL HIM I WAS CRUDE, AS HE SAID. BUT HE SHOULD NOT HAVE SAID IT. HE WILL KNOW WHO I AM.
  scene back

[quest gld_proof]
name = Final Proofs
kind = bounty
region = The Pale
level = 62
stage 10 = Something in a spire on the snow marches has been correcting the world since it began. It thinks you are a mistake. It is on the fifth level of its study.

[script gld_study_rub1]
script:
  if q.gld_proof == 0
    quest gld_proof 10
  * The shelves hold long sheets of paper with one line for every thing in the world. You rub the wood where one of them has left a print:
  * "Sparrow: change blue to brown. River Calder: wrong way round, make it flow east. King Aldric VIII: remove second chin. Mister Dele, my apprentice: far too keen. Must talk to him."

[script gld_study_rub2]
script:
  * A desk stands in a pool of dried red ink. The last page written on it has left marks in the blotter. You rub it.
  * "Hollowmere, the lamp-oil cupboard: one baby. Nobody made it. No name for it anywhere. Is it a mistake if nobody made it? Why? Why? Why?"
  * The word "why" goes on, hundreds of times, to the edge of the blotter. The last ones have torn the paper.

[script gld_proof_fight]
script:
  if gld_proof_done
    end
  if q.gld_proof == 0
    quest gld_proof 10
  scene visit gld_room_proof A
  scene hero 8,10
  * The room at the top of the spire has no walls. Pages hang all round it on lines. Whoever that is, the pencil is as long as a lance.
  "The Proofreader": There you are! I have been looking for you for nineteen years. I check the world for mistakes. You are a mark that nobody made. You should not be here.
  "The Proofreader": I do not hate you. Mister Dele enjoyed erasing people, so I sent him away. I am not like him. But I cannot leave a mistake alone.
  choice
    "It's all right not to know where something came from."
      "The Proofreader": It is NOT all right. My whole work is to know. I have to know.
    "You took away a king's second chin. Haven't you done enough?"
      "The Proofreader": That chin was a mistake. ... And I enjoyed it a little.
    "The Editor has met me. He let me stay." if met_oblivar
      "The Proofreader": The Editor has grown soft, down there in the dark. I have not. Somebody must do the work properly.
  if party mari
    mari: I know you. You came to Asterane in our last year. You told the Senate that our empire had gone on too long. We laughed. We should have asked who sent you.
    "The Proofreader": The Princess-Scribe. There was very little to correct in you. I took no pleasure in what was done. ... Perhaps a little.
  if party saffi
    saffi: One: not knowing where {wren} came from isn't {wren}'s mistake, it's YOURS. Two: you're holding that pencil wrong. Three: I've waited my whole life to say this to a teacher. You are wrong.
  "The Proofreader": Hold still. I will cross you out with one stroke, and then my work is finished.
  battle the_proofreader proof_reader proof_reader noflee
  if won
    set gld_proof_done
    * The Proofreader sits down slowly. Its pencil has broken in two. It tries to fit the halves together, but they will not hold.
    "The Proofreader": I tried to cross you out eleven times, and it did not work. You are like the paper itself, before anyone has written on it. ... So you are not a mistake.
    "The Proofreader": I have checked every word since the world began, and I never once looked at the paper. ... Stay as you are. Take the pencil. It is no use to me now. Take these as well. I was saving them for a perfect world, but there will never be one.
    give gld_red_pencil
    give staff_10
    give robe_10
    give knife_10
    give bow_10
    give light_10
    give seed_wit 2
    give seed_will 2
    give seed_ink 2
    gold 8000
    xp 40000
    quest gld_proof 100
    * It goes back to its pages. It takes one down, reads it, and hangs it up again without changing anything.
  scene back

[npc gld_proofreader]
name = The Proofreader
sprite = mon.proofreader_boss
size = 1.6
face = face.folk.scholar.3
script:
  if gld_proof_done
    * The Proofreader is reading a page with its hands behind its back. It does not look up.
    "The Proofreader": "Sparrow: brown." Hm. ... It was blue at first. I changed it, and I think I was only showing off. Let it stay. Let everything stay.
  else
    run gld_proof_fight
