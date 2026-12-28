# Quire 7, The Candle Gutters: the Athenaeum, the vault, the betrayal.

[npc fal_porter]
name = Porter (on punishment)
sprite = char.scholar
face = face.folk.scholar.2
script:
  fal_porter: Name and business, please. And no flames, no spirits, and no soup. ... Oh, it's you! Go straight down. She's waiting for you.
  if party saffi
    fal_porter: Al-Zahir! They gave me your desk. And your punishment! All I did was ask Magister Crake what you'd done.
    saffi: The stool wobbles. Put the Third Almanac under the short leg. That book is no good for anything else.
  fal_porter: The stairs are behind the long shelves. Mind the cat. It bites.

[npc fal_scholar_a]
name = Magister Crake
sprite = char.mage
face = face.folk.mage.3
script:
  fal_scholar_a: To seal five Plumes you need five mages, one at each point, and a sixth to check the words. It can't be done with fewer.
  fal_scholar_a: She has sent us all home and means to do it alone. I said, "Hesper, one person can't hold five lines." She said, "Then I'll hold them one at a time, Edwin," and patted my arm.
  fal_scholar_a: I've known her forty years. She has never patted my arm before.

[npc fal_scholar_b]
name = Archivist Pym
sprite = char.scholar
face = face.folk.scholar.0
script:
  fal_scholar_b: I keep the reading-room ledger. I write down who took what, and when it came back.
  fal_scholar_b: Since midwinter the Archmagister has had all of Vael's papers. He was the Royal Archivist. These are the notebooks he left behind when he ... went away. She signed for them properly.
  fal_scholar_b: But she always used to bring things back.

[npc fal_magister]
name = Magister Oonagh
sprite = char.mage
face = face.folk.mage.4
script:
  fal_magister: The stairs are over there. I've been told to let you pass and then go home. I'll let you pass, but I'm not going home.
  fal_magister: I'll be on the bottom step in the hall with a lamp and a book, in case I'm needed. Something isn't right.

[npc fal_cat_folio]
name = Folio
sprite = char.cat
face = face.folk.cat.2
script:
  * The Athenaeum's cat, Folio, watches you from a shelf marked DO NOT SHELVE CAT.
  if party nib
    * Folio looks at Nib for a long time. Nib looks at Folio.
    nib: Nib and the cat have a deal. Neither of them saw the other.
  else
    * It yawns and goes back to sleep on a pile of very old books.

[script fal_rub_athenaeum]
script:
  * There are older letters under the whitewash. This is ghost-text: words that were erased long ago and are showing through again.
  * "...and the Princess-Scribe said: if the gods will not let us keep it, they shall not find it either. And she took the Crown down by the stair that has no top, and we did not see her after."
  if !fal_rub_ath_done
    set fal_rub_ath_done
    add fal_rubbings 1
    xp 200
    if party saffi
      saffi: That's Late Asteranean. "The stair that has no top." So it went DOWN from here. But there's nothing under the Athenaeum except the vault and the old well-shafts.

[npc fal_hesper]
name = Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  fal_hesper: Come down, {wren}. Come into the light.

[npc fal_vael]
name = Vael
sprite = char.vael
face = face.vael
script:
  fal_vael: Not here. Not yet.

[script fal_vault_enter]
script:
  if q.mq07 < 40
    scene face fal_hesper 8,1

[script fal_vault_scene]
script:
  if q.mq07 >= 40
    end
  * Hesper Lune has her back to the stairs. The chalk circles on the floor are empty.
  scene hero 8,6
  scene face fal_hesper hero
  * She has grown thin since the spring.
  fal_hesper: {wren}. You look older. I expect that's my fault. I sent you out as a lamplighter, and look at all you've done since.
  if party saffi
    saffi: Archmagister, where are the other mages? You need five people for this. I can take Dawn! I know the Dawn line, I've practised it ...
    fal_hesper: Safiya. No. Stand by the stairs, dear. Please. Just this once, do as you're told.
    saffi: ... Yes, Archmagister.
  fal_hesper: I suppose Aldric says I work too late.
  choice
    "He does. He said to tell you."
      fal_hesper: I know.
    "Something's wrong. What is it?"
      fal_hesper: Yes. Something is wrong. Give me a moment and I'll show you.
    "Let's get this done."
      fal_hesper: Yes. Let's.
  fal_hesper: The Plumes, {wren}. Put them in my hands, please. Leaf first, in the order they were given.
  scene hero 8,4
  * You hand them over one by one. Leaf is cool. Stone is heavy. Dawn shines on your palm. Tides won't keep still. Dusk is last, and it is hard to let go.
  * She holds all five. She does not put them in the circles. She closes her eyes.
  fx dark
  fal_hesper: I buried my husband, {wren}. And my son. He showed me a world where they are still alive.
  fal_hesper: I am so sorry. But I am not sorry enough to stop.
  scene here fal_vael 9,2
  fx light
  * A man stands behind the lectern, where there is no door. He is tall, with grey at his temples, and dressed like a clerk. His left sleeve is buttoned to the wrist.
  fal_vael: Archmagister. Thank you.
  scene walk fal_vael 9,3
  * He takes the Plumes out of her hands. She lets him.
  if party corwin
    corwin: Vael. Vaughn Vael. You kept the King's records. You held the book when I was made a knight.
    fal_vael: Ser Corwin. I struck your name out of that book nine years ago, because you asked me to. You were drunk, but your signature was very neat.
  fal_vael: So this is the one nobody can read.
  fal_vael: I looked for you for nine years. Every time I looked, there was only a gap where your name should be.
  choice
    "Give them back. Please."
      fal_vael: You say "please". Osric taught you that. He was always polite. No. I am sorry.
    "You must be the Editor everyone's so afraid of."
      fal_vael: No, I am only the archivist. The Editor is someone else, and far more patient than I am. But you have a sense of humour. I'm glad. I shall make sure you keep it in the new world.
    "Put them down."
      fal_vael: No. I am sorry. I truly am.
  if party elowen
    elowen: So you are the one who is erasing my people. I thought you would look like a monster.
    fal_vael: I know. I only look like a man who keeps records. That is what I am.
  if party brakka
    brakka: There's five of us, and he's a clerk! {wren}! Say the word and I'll flatten him.
    fal_vael: Runesmith Ironvow. Your uncle carves "we are still here" on the inside of a closed door. Who does he think will read it?
  if party nib
    nib: Nib has stolen from the motley one, and lived. Nib would not steal from this one. Nib is afraid of him.
  fal_vael: You will think I bribed Hesper. I did not. I showed her a page of the world I am going to write. In it, her boy is thirty. He has a beard, and he comes to supper on Tuesdays. I only left out the fever that killed him.
  fal_vael: That is all I want to do. I will write the world again, and leave out the fevers and the Fading. Nobody will lose a child.
  fal_vael: I am not going to hurt you.
  * He looks at {wren} a moment longer and frowns, as if he knows that face but cannot place it. Then he steps back behind the lectern.
  scene walk fal_vael 9,1
  scene hide fal_vael
  * He is gone, and the five Plumes are gone with him.
  set plumes_lost
  * You hear boots on the stairs.
  scene here fal_redactor_a 8,11
  scene here fal_redactor_b 8,12
  scene here fal_redactor_c 8,13
  scene face hero 8,13
  scene troop fal_redactor_a 8,7 fal_redactor_b 7,8 fal_redactor_c 9,8
  if party saffi
    saffi: She let them IN. Archmagister! You taught me the seals on that door! You taught me!
  fal_hesper: Run, {wren}. I can't ... I can't move my hands. What have I done?
  battle redactor_eraser redactor_scraper redactor_scraper redactor_expurgator noflee
  scene hide fal_redactor_a fal_redactor_b fal_redactor_c
  * The last mask cracks on the floor. Then, high above you, a great bell begins to ring. It is the bell of Calder Keep. Nobody has heard it for forty-one years.
  run fal_candle_out
  set aldric_dead
  if party corwin
    corwin: ... That's the bell for the King. He's dead.
    corwin: Up the stairs, everybody. We'll grieve for him later.
  fal_hesper: Aldric. Oh, Aldric. I should have been with you ... Go. GO! Vael will start erasing now. He'll start with the city, to see if the five Plumes are enough.
  scene hero 8,12
  scene face hero 8,3
  scene face fal_hesper hero
  * She does not come with you. She is still holding out her empty hands.
  quest mq07 40
  warp fal_struck H

# In the Keep, at the same moment: nobody of the party is there.
[script fal_candle_out]
script:
  warp fal_kings_chamber 6,12
  scene hide hero
  scene here fal_rosalind 6,3
  scene face fal_rosalind 7,3
  fal_aldric: What's that bell?
  fal_rosalind: It's for the Plumes, Father. They've come home.
  fal_aldric: Liar. ... Good girl.
  scene lamps off
  scene wait 6
  * The candle has gone out.
  warp fal_vault 8,4
  scene face fal_hesper 8,4

# ---------------------------------------------------------------- the struck city

[script fal_struck_enter]
script:
  if !fal_struck_seen
    set fal_struck_seen
    if day
      time until 20
    scene here fal_passer 12,8
    * The door of the Athenaeum is gone.
    scene erase fal_struck 10,1 5x5
    * The flags are still up. A woman stops in the street, tries to say a name, and can't.
    scene hide fal_passer
    scene here fal_grey_a 12,8
    scene wait 3
    * She has turned grey.
    scene walk fal_grey_a 15,7
    * Nobody is screaming.
    if party elowen
      elowen: This is how it was in the Glade. But there it was slower.
    if party brakka
      brakka: There was a candle shop there. There WAS. It had a candle shaped like a pig in the window. Don't tell me there wasn't!
    if party nib
      nib: Nib knows this. This is what happened to Nib's village. ... Nib would like to be carried, please. Just for one street.
    * Princess Rosalind is still up at the Keep. You have to get her out.

[npc fal_keep_guard]
name = Keep Guard
sprite = char.guard
face = face.folk.guard.1
script:
  if q.mq07 < 50
    fal_keep_guard: The gate's shut, and I never shut it. I had the bar in my hands, and then it was gone.
    fal_keep_guard: Her Highness is just there. She came down the stairs alone. She won't sit down.
  else
    fal_keep_guard: I'm staying at the gate. Somebody may still need it. You go on with her, and don't look back.

[script fal_rosalind_scene]
script:
  * Princess Rosalind is wearing somebody else's grey cloak. She is holding an empty candlestick.
  fal_rosalind: {wren}. You're alive. Good. I was with him when he died. It was very quick.
  fal_rosalind: Then the west tower vanished. The steward was talking to me, and he vanished too. I've known him since I could walk, and I can't remember his name.
  choice
    "The Plumes are gone. Hesper gave them to Vael."
      fal_rosalind: ... Hesper? She taught me to read. I can't think about that now. I'll think about it tomorrow.
    "I'm sorry. About your father."
      fal_rosalind: Thank you. But don't be kind to me until we're over the river, or I'll sit down on this step and cry. Please.
    "We have to move. Now."
      fal_rosalind: Yes. Thank you. Everyone else just keeps bowing.
  fal_rosalind: The upper gates are gone, and so is the south road. That leaves the Low Wards. Under them are the old sewers, the Under-Calder, and those come out at the Old Bridge. Pryce had maps of them in his desk. I learned them by heart.
  if pryce_exposed
    fal_rosalind: I never asked why a Chancellor would want to know every way out of the city. I should have.
  if party corwin
    corwin: Highness. Your father took back my sword nine years ago, and he was kind about it. I have no right to offer it to you.
    fal_rosalind: Ser Corwin, I'm Queen of four streets and a candlestick. I'd be glad to have you. Walk on my left. That's my first order.
    corwin: ... Majesty.
  fal_rosalind: There are still people in the Low Wards who can't find their own doors. We'll take everyone who can walk. I won't leave without them.
  quest mq07 50
  xp 400
  * The Princess walks beside you. She is still holding the candlestick.

[npc fal_ward_sergeant]
name = Watch-serjeant Dunn
sprite = char.guard
face = face.folk.guard.2
script:
  if q.mq07 < 50
    fal_ward_sergeant: This is the Low Wards alley. I'm holding it for Her Highness. Isn't she with you? Then go and FETCH her!
    fal_ward_sergeant: She's at the Keep gate, straight up the road. If the road's still there.
  else
    fal_ward_sergeant: Majesty. Through here. Keep to the middle of the alley. If you see an open door with a white room behind it, don't look in. Tam looked in.
    fal_ward_sergeant: The Gutter Lamp is at the bottom of the Wards. Hob's got the cellar open. He waters his ale, but he's a good man tonight.

[script fal_struck_mob]
script:
  if !fal_mob_done
    set fal_mob_done
    scene here fal_grey_a 24,11
    scene here fal_grey_b 24,12
    scene here fal_grey_c 24,13
    scene here fal_grey_d 25,12
    scene troop fal_grey_a 19,11 fal_grey_b 19,12 fal_grey_c 19,13 fal_grey_d 20,12
    * They are in their festival clothes, with ribbons in their hair, and all grey. They are the Faded, who have forgotten who they are.
    * They do not know you, and they do not mean any harm. But they block the way, and they will not stop.
    if party elowen
      elowen: Do not kill them. Knock them down and step over. They may yet remember who they are.
    battle faded_citizen faded_citizen faded_citizen faded_knight
    scene fall fal_grey_a fal_grey_b fal_grey_c fal_grey_d
    * They lie in the road, breathing. One still has her ribbon.

[script fal_struck_patrol]
script:
  if !fal_patrol_done
    set fal_patrol_done
    scene here fal_redactor_a 29,17
    scene here fal_redactor_b 30,18
    scene here fal_engine 30,20
    * Redactors in white masks block the alley. They have long brushes.
    scene erase fal_struck 28,14 5x3 quill
    * There was a house there.
    scene face fal_redactor_a 28,17
    scene face fal_redactor_b 28,18
    "Redactor": Survivors, with a lamp. Erase them, brothers, and the lamp too.
    battle redactor_scraper redactor_scraper redactor_eraser censor_engine
    scene hide fal_redactor_a fal_redactor_b fal_engine

[npc fal_crier_faded]
name = Town Crier
sprite = char.faded
face = face.folk.faded.1
script:
  fal_crier_faded: Oyez. By grace of ... by grace of ... Ninth of the Name, called the ... Oyez. The Five ... return this week to ...
  fal_crier_faded: What comes next? ... Oyez.
  * He has lost his bell, but his hand still moves up and down.

[npc fal_flag_child_s]
name = Robin
sprite = char.child_m
face = face.folk.child_m.1
script:
  fal_flag_child_s: I'm the Plume of Tides. I'm waiting for Stone. He has to stand still, that's the game. So he'll be where I left him.
  fal_flag_child_s: I can't remember who Stone is. But I'll find him.
  choice
    "Come with us, Robin. We'll look together."
      fal_flag_child_s: All right. But if we find him, tell him I didn't move first.
      * Robin takes hold of your coat.
      set fal_robin_saved
    "Stay by the fountain. Don't go near the white."
      fal_flag_child_s: I know THAT. I'm not little.

[npc fal_student_s]
name = Lamplit Student
sprite = char.scholar
face = face.folk.scholar.2
script:
  fal_student_s: I saved one book. Out of the whole library, I grabbed the Third Almanac! I don't know why. It's wrong about everything.
  fal_student_s: The Archmagister was down there. I heard her through the floor. She said she was sorry, but not sorry enough. What did she mean?

[npc fal_candle_monk_s]
name = Brother Ansel
sprite = char.monk
face = face.folk.monk.3
script:
  fal_candle_monk_s: I am reading out the names of the dead. A monk of Morrow reads each name once. That is our work.
  fal_candle_monk_s: But the names are going faster than I can read them. And these people did not die. They were erased. When I reach for the next name, it is gone.
  fal_candle_monk_s: I have read the King's name, at least. Aldric the Ninth. He died before Vael struck the city, so his name is safe.

[npc fal_maud_s]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  fal_maud_s: Don't stand there, love. Take the Low Wards alley on the east side, past the watch-serjeant. At the bottom of the Wards there's a tavern called the Gutter Lamp. Go down to the cellar. Tell Hob that Maud sent you.
  fal_maud_s: I've sent forty people through already.
  if q.mq07 < 50
    fal_maud_s: The Princess is at the Keep gate, all alone. Somebody ought to go to her.

[npc fal_lamplighter_s]
name = Lamplighter Coll
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  fal_lamplighter_s: Eighty-nine. Ninety. ... Ninety. ... I go to light the next one, and it isn't there.
  fal_lamplighter_s: You're a lamplighter too. Tell me. What do we do when the whole street is gone?
  choice
    "You trim it, you light it, you go home. The work's the same."
      fal_lamplighter_s: Aye. That's right. ... Home's ninety-four. I think there's still a ninety-four. Give me your arm as far as the alley.
      set fal_coll_saved
    "We light the next one."
      fal_lamplighter_s: Aye. Aye, so we do. I'll light the lamps in the Wards, then. People will need to see their way down.
      scene leave fal_lamplighter_s
      set fal_coll_saved
    "I don't know."
      fal_lamplighter_s: No. Nor do I. Eighty-nine. Ninety.

[npc fal_faded_citizen]
name = A citizen, Faded
sprite = char.faded
face = face.folk.faded.3
move = wander
script:
  if rand < 34
    * A woman in a festival bonnet, all grey. She is looking for her door, but the wall has no doors.
    "Faded woman": I only went out for thread.
  elif rand < 50
    * A grey man with two cups of ale. He offers you one. Then he looks puzzled and pours it out on the road.
  else
    * A grey man with a paper feather pinned to his coat. He keeps touching it.
    "Faded man": Was there something on today? I think there was something on.

[npc fal_faded_guard]
name = A guard, Faded
sprite = char.faded
face = face.folk.faded.1
script:
  * A grey guard stands in front of a patch of white ground. His guard-post used to be there.
  if party corwin
    corwin: Stand easy, lad.
    * The grey guard lowers his shoulders a little. He heard that.

[npc fal_dog_s]
name = A dog in a ribbon
sprite = char.dog
face = face.folk.dog.1
script:
  * The dog in the violet ribbon sits in front of a white patch on the road. It is waiting for somebody.

# ---------------------------------------------------------------- the Low Wards

[script fal_rub_wards]
script:
  * Words are scratched into the wall under the soot. The top line is in a child's writing. The next is older. The lowest is in very old letters.
  * "we were here. we were here. WE WERE HERE."
  * The lowest line is Asteranean, and two thousand years old. All three say the same thing.
  if !fal_rub_wards_done
    set fal_rub_wards_done
    add fal_rubbings 1
    xp 200

[script fal_wards_boss]
script:
  if !fal_wards_cleared
    scene here fal_engine 9,23
    scene here fal_redactor_a 10,22
    scene here fal_redactor_b 10,24
    * The bottom of the Wards. A brass machine on four legs stands in the lane, dripping ink.
    "Eraser": You have brought us the heir. Good. We were going to look for her tomorrow.
    if party brakka
      brakka: That machine has Dvarrin gears in it. Somebody SOLD them that! When I find out who, I'm taking them to court.
    battle censor_engine redactor_eraser redactor_scraper noflee
    set fal_wards_cleared
    scene hide fal_engine fal_redactor_a fal_redactor_b
    * Where the machine stood there are steps down to a cellar door. It is open, and there is light inside. Somebody has painted a lamp on it.
    xp 600

[npc fal_comma]
name = Comma
sprite = char.cat
face = face.folk.cat.2
script:
  * A small black cat with one white foot sits on a doorstep. The house behind it is gone. There is only white.
  * The cat stares into the white, as if somebody will come out.
  if party elowen
    elowen: Someone in that house used to let it in.
  choice
    "Come on, Comma. Tess is asking for you."
      * The cat turns an ear at the name "Tess". It thinks for a moment, then lets you pick it up. It purrs loudly.
      quest fal_cat 20
    "Leave the cat here."
      * The cat goes on waiting.

[quest fal_cat]
name = Comma
kind = side
region = Highcalder
level = 27
stage 10 = Tess, in the cellar of the Gutter Lamp, has lost her cat in the Low Wards. Comma is black with one white foot.
stage 20 = Comma was sitting on the doorstep of a house that is gone. Carry her down to Tess.

[script fal_bell_scene]
script:
  scene lift bell
  scene put bell 14,5
  if q.fal_bell == 10
    * The bell of the Low Wards. Its name used to be written round the rim, but it has been erased.
    choice
      "Ring it."
        scene hero 14,6
        scene face hero 14,5
        scene shake
        * The bell is out of tune and very loud.
        scene here fal_grey_a 16,4
        scene here fal_grey_b 16,8
        scene here fal_grey_d 13,8
        scene troop fal_grey_a 15,5 fal_grey_b 15,7 fal_grey_d 14,7
        battle faded_citizen faded_citizen faded_knight faded_citizen faded_knight
        scene hide fal_grey_a fal_grey_b fal_grey_d
        scene here fal_grey_a 11,6
        scene here fal_grey_c 10,6
        scene here fal_passer 9,6
        scene troop fal_grey_a 16,7 fal_grey_c 16,5 fal_passer 15,6
        * These don't want to fight. They remember the bell. They used to follow it home every evening.
        scene hide fal_grey_a fal_grey_c fal_passer
        * They have gone on down, toward the light of the cellar.
        set fal_bell_rung
        quest fal_bell 20
      "It's too loud. Leave it."
        * You leave the rope alone. The Wards stay quiet. Anyone still out there will have to find the way alone.
        set fal_bell_silent
        quest fal_bell 20
      "Not yet."

[quest fal_bell]
name = The Ward Bell
kind = side
region = Highcalder
level = 27
stage 10 = Hal the ringer wants the Low Wards' bell rung, so that people who are lost can find the cellar. The bell hangs at the crossing, in the middle of the Wards.
stage 20 = Tell Hal what you did at the bell.
