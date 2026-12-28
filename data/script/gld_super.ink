# The First Giant and the Proofreader: late, optional, and worth the walk.

[quest gld_giant]
name = Not a Mountain
kind = bounty
region = Deepholds
level = 60
stage 10 = Under the high cairn in northern Brannoch something of the First Writing is awake and has been for three ages. It is on the fourth level.

[script gld_cairn_rub1]
script:
  if q.gld_giant == 0
    quest gld_giant 10
  * The cave wall is not a wall. Under the charcoal it has a grain, like the lines of a palm. You have been walking, for some time, along the inside of a hand.
  * There is writing in the lines. Not letters: older. Your rubbing shows it as pressure, the way a page keeps what was written on the page above. It says, as nearly as paper can: I WAS FIRST. I WAS NOT WRONG. I WAS FIRST.

[script gld_cairn_rub2]
script:
  * A Dvarrin survey-mark, four hundred years old, and under it a prospector's note cut with a shaking chisel: "Sounded the rock. It sounded back. It asked what I was FOR. I said iron. It laughed. I have closed this gallery."
  * And under that, the palm-lines again, patient as weather: THEY SCRAPED MY BROTHERS INTO MOUNTAINS. THEY SLEEP. I WOULD NOT SLEEP. I LAY DOWN UNDER STONES AND I HAVE BEEN ANGRY EVER SINCE.

[script gld_giant_fight]
script:
  if gld_giant_done
    end
  if q.gld_giant == 0
    quest gld_giant 10
  * The cairn is hollow, and what it is heaped over stands up. It takes a long time, the way a landslide takes a long time. A shoulder. A jaw like a quarry face. Two eyes the colour of wet slate, each the size of a mill-wheel, with a kind of rough-drawn look, as if whoever made them had not yet learned to make eyes.
  "The First Giant": SMALL. WRITTEN SMALL. THE NEW HAND IS A CRAMPED HAND. THEY USED TO WRITE LARGE. THEY USED TO WRITE ME.
  "The First Giant": I AM THE FIRST DRAFT. THEY LOOKED AT ME AND SAID: CRUDE. THEY TOOK THE KNIFE TO MY BROTHERS AND MADE THEM INTO SCENERY. I SAT DOWN UNDER A HILL OF STONES AND I HAVE WAITED FOR ONE OF THEM TO COME AND SAY IT TO MY FACE.
  * The eyes find you, and stop, and narrow like a man reading without his spectacles.
  "The First Giant": YOU ARE NOT IN THEIR HAND. YOU ARE NOT IN ANY HAND. WHO DRAFTED YOU?
  choice
    "Nobody. I'm sorry they called you crude."
      "The First Giant": SORRY. THAT IS A THIRD-WRITING WORD. SMALL AND SOFT. ... SAY IT AGAIN LATER. IF THERE IS A LATER.
    "I'm a lamplighter. Nobody drafts lamplighters. We just turn up at dusk."
      "The First Giant": A LIGHT-CARRIER. WE HAD NO LIGHTS. WE HAD NO DARK. THEY HAD NOT INVENTED IT YET. YOU HAVE NO IDEA HOW MUCH OF YOUR WORLD IS CORRECTIONS.
    "Nobody. And nobody is scraping me. Sit back down."
      "The First Giant": HA. THAT IS THE FIRST THING IN THREE AGES THAT SOUNDED LIKE MY OWN KIND. GOOD. THEN WE WILL DO THIS IN THE OLD STYLE.
  if party brakka
    brakka: Respondent is awake, hostile, and about nine hundred feet of standing. HA! I'm not serving this one. I'm appealing directly.
  "The First Giant": SHOW ME WHAT THE LATER DRAFTS ARE MADE OF. I WILL TRY NOT TO BE IMPRESSED.
  battle first_giant noflee
  if won
    set gld_giant_done
    fx shake
    * It sits. The cairn comes down round it like a coat being put back on. For a long moment the slate eyes look at the four small figures who are, astonishingly, still standing on its palm.
    "The First Giant": HM. CRAMPED. BUT A STRONG LINE. THEY LEARNED SOMETHING, THEN, BETWEEN ME AND YOU. I HAD WONDERED IF I WAS SCRAPED FOR NOTHING.
    "The First Giant": I WILL SLEEP NOW. NOT BECAUSE THEY TOLD ME. BECAUSE I HAVE SEEN HOW IT CAME OUT. TAKE WHAT THE SMALL IRON ONES LEFT IN MY HAND. AND THIS. IT IS A PIECE OF ME. I HAVE PLENTY.
    give gld_giants_knuckle
    give maul_10
    give heavy_10
    give sword_10
    give seed_might 2
    give seed_life 2
    gold 6000
    xp 30000
    quest gld_giant 100
    "The First Giant": LAMP-CARRIER. WHEN YOU SEE THE ONE WITH THE BLANK FACE, WHO READS. TELL HIM THE FIRST DRAFT SAYS: HE WAS RIGHT ABOUT ME. AND WRONG TO SAY SO. HE WILL KNOW.

[quest gld_proof]
name = Final Proofs
kind = bounty
region = The Pale
level = 62
stage 10 = In a spire on the snow marches, something has been correcting the Third Writing since its first line. It has found one mark it cannot account for: you. It works on the fifth level of its study.

[script gld_study_rub1]
script:
  if q.gld_proof == 0
    quest gld_proof 10
  * The shelves here hold proofs: long galleys of the world, a line to a thing. Your rubbing lifts one column off the wood where it has printed itself:
  * "sparrow: for 'blue' read 'brown'. — river Calder: transposed; now flows east. — K. Aldric VIII: delete second chin. — Mister Dele: apprentice. Enthusiastic. TOO enthusiastic. See me."

[script gld_study_rub2]
script:
  * A desk, fused to the floor with spilt red ink gone black. The blotter keeps the last page written on it. You rub.
  * "Hollowmere, the lamp-oil cupboard: one infant, UNATTRIBUTED. No author's mark. No entry in the Margin. Query: whose hand? Query: is it an error if nobody made it? Query. Query. Query."
  * The same word, eleven hundred times, down the blotter and off the edge. The last ones have gone through the paper.

[script gld_proof_fight]
script:
  if gld_proof_done
    end
  if q.gld_proof == 0
    quest gld_proof 10
  * The top of the spire is a single room with no walls: only pages, hung on lines like washing, every one a galley of the world. Among them moves something tall and thin, spectacles the size of windows, a pencil the length of a lance. Round it the air is thick with marks: carets, daggers, little loops that mean TAKE OUT.
  "The Proofreader": There. THERE you are. Nineteen years I have had you flagged. Do you know what you are? You are a mark on the proof that is not the author's and not mine. You are a FLY on the page.
  "The Proofreader": I do not hate you. Understand that. I am not that vulgar boy with the bells; he ENJOYED deletion, I had to let him go. I simply cannot pass a sheet with an unattributed mark on it. It is not in my nature. I have no other nature.
  choice
    "It's all right not to know where something came from."
      "The Proofreader": It is NOT all right. It is the precise opposite of all right. It is what I am FOR it not to be.
    "You gave King Aldric's grandfather one chin. I'd say you've had your fun."
      "The Proofreader": That was a legitimate correction. The second chin was a slip of the pen. ... It was a small pleasure. One is permitted small pleasures.
    "You answer to the Editor. He's read me. He let me stand."
      "The Proofreader": The Editor reads for SENSE. I read for ERROR. He has grown sentimental down there in the dark. Someone must keep standards.
  if party mari
    mari: I know you. You came to Asterane in our last year. You stood in the Senate and said the whole empire was "a run-on sentence". We laughed. We should have asked who had sent you to look.
    "The Proofreader": The Princess-Scribe. You were a very clean text. It gave me no pleasure. ... It gave me a little pleasure.
  if party saffi
    saffi: One: "unattributed" is not an error class, it is a cataloguing failure, and it is YOURS. Two: your caret is upside down. Three: I have waited my entire life to say this to someone. You have made a mistake.
  "The Proofreader": Hold still. This will be a single clean stroke, and then the sheet can go to press.
  battle the_proofreader proof_reader proof_reader noflee
  if won
    set gld_proof_done
    fx page
    * The marks fall out of the air like dead flies. The tall thing folds, joint by joint, onto its stool. Its pencil is broken. It picks up the two halves and tries, with great care, to fit them together.
    "The Proofreader": You would not come out. I struck you eleven times. You are not ON the page. You are IN it. You are what the page is made of when nobody has written on it yet. ... That is not an error. That is stock.
    "The Proofreader": I have been reading proofs since the first line of the first draft and I have never once looked at the paper. ... Stet. Let it stand. Take the pencil; it is no use to me in two pieces, and you will find it knows a great deal. And those: author's copies. The good bindings. I was saving them for a clean edition. I see now there will not be one. I find I mind less than I expected.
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
    * It turns back to its galleys. After a while it takes one down, looks at it, and for the first time since the world began, hangs it up again without making a mark.

[npc gld_proofreader]
name = The Proofreader
sprite = char.scholar
face = face.folk.scholar.3
script:
  if gld_proof_done
    * It does not look up. It is reading a galley of the world, slowly, with its hands behind its back, like a visitor in a gallery who has been told not to touch.
    "The Proofreader": "Sparrow: brown." Hm. ... It was blue, in the first draft. I changed it. I think now that I may have been showing off. Stet. Stet. Let it all stand.
  else
    run gld_proof_fight
