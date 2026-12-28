# Quire 7, The Candle Gutters: the Athenaeum, the vault, the betrayal.

[npc fal_porter]
name = Porter (on punishment)
sprite = char.scholar
face = face.folk.scholar.2
script:
  fal_porter: Name, business, and are you carrying any open flame, familiar spirit, or soup. ... Oh. It's you. It's THEM. Go down, go down, she said to send you straight down.
  if party saffi
    fal_porter: Al-Zahir! They gave me your desk. And your punishment. I didn't even do anything, I just asked what you'd done and Magister Crake said "that'll do".
    saffi: The stool wobbles. Fold the Third Almanac under the short leg. It's the only use anyone has found for it.
  fal_porter: The stair's behind the long shelves. Mind the cat. It bites people it considers under-read.

[npc fal_scholar_a]
name = Magister Crake
sprite = char.mage
face = face.folk.mage.3
script:
  fal_scholar_a: A five-fold warding wants five scriveners at the points and a sixth to read back. That is not a custom. That is the arithmetic of the thing.
  fal_scholar_a: She has dismissed all of us and means to do it alone. I said, Hesper, one hand cannot hold five lines. She said, "Then it will have to hold them one at a time, Edwin, won't it," and patted my arm.
  fal_scholar_a: Forty years I've known her. She has never once patted my arm.

[npc fal_scholar_b]
name = Archivist Pym
sprite = char.scholar
face = face.folk.scholar.0
script:
  fal_scholar_b: I keep the reading-room ledger. Who took what, and when it came back.
  fal_scholar_b: The Archmagister has had the Vael bequest out since midwinter. All of it. The Royal Archivist's own notebooks, the ones he left when he ... left. She signed for them properly. She always does.
  fal_scholar_b: It's only that she used to return things.

[npc fal_magister]
name = Magister Oonagh
sprite = char.mage
face = face.folk.mage.4
script:
  fal_magister: The stair is there. I'm told to let you pass and then to go home, and I'm going to do the first of those.
  fal_magister: I shall be sitting on the bottom step of the hall with a lamp and a book. If I'm not needed, I've lost an evening. I have lost evenings to worse.

[npc fal_cat_folio]
name = Folio
sprite = char.cat
face = face.folk.cat.2
script:
  * The Athenaeum's cat, Folio, regards you from a shelf marked DO NOT SHELVE CAT.
  if party nib
    * Folio looks at Nib for a long time. Nib looks at Folio.
    nib: Nib and the cat have agreed that neither saw the other.
  else
    * It has decided you are adequately read. It goes back to sleep on something irreplaceable.

[script fal_rub_athenaeum]
script:
  * Under the limewash, older letters, pale as breath on glass: ghost-text, bleeding up through a wall a thousand years younger than it is.
  * "...and the Princess-Scribe said: if they will not let us keep it, they shall not find it either. And she took the Crown down by the stair that has no top, and we did not see her after."
  if !fal_rub_ath_done
    set fal_rub_ath_done
    add fal_rubbings 1
    xp 200
    if party saffi
      saffi: That's Late Asteranean. Formal register. "The stair that has no top." A stair going DOWN from where they stood, then. Down from here. There is nothing under the Athenaeum but the vault and the old well-shafts.

[npc fal_hesper]
name = Hesper Lune
sprite = char.hesper
face = face.hesper
script:
  fal_hesper: Come down, {wren}. Come into the light. Such as it is.

[npc fal_vael]
name = Vael
sprite = char.vael
face = face.vael
script:
  fal_vael: Not here. Not yet.

[script fal_vault_scene]
script:
  if q.mq07 >= 40
    end
  * The vault under the Athenaeum is round, like the inside of an inkwell. Five circles are chalked on the floor, and a sixth, in the middle, left empty.
  * Hesper Lune stands at the lectern with her back to the stair. She has grown thin since the spring. Her hands are perfectly steady.
  fal_hesper: {wren}. You look older. That's my doing, I expect. I sent a lamplighter and they've sent me back a ... well. I don't know the word for what you are now. Nobody does. That's rather the point of you.
  if party saffi
    saffi: Archmagister, the points aren't manned. A five-fold wants five hands. I can take Dawn, I know the Dawn line, I've practised it on the refectory tables ...
    fal_hesper: Safiya. No. Stand by the stair, dear. Please. Just this once, do as you're told without the three reasons.
    saffi: ... Yes, Archmagister.
  fal_hesper: Aldric says I work too late, I suppose.
  choice
    "He does. He said you'd say you know."
      fal_hesper: I know.
    "Something's wrong. What is it?"
      fal_hesper: Yes. Something is. You always did see the gap in a thing. Give me a moment and I'll show you all of it.
    "Let's get it done."
      fal_hesper: Yes. Let's.
  fal_hesper: The Plumes, {wren}. Lay them in my hands. Leaf first. They like to be handled in the order they were given.
  * One by one. Leaf, cool as a stream. Stone, heavier than the pack it came from. Dawn, that leaves a brightness on the palm. Tides, never quite still. Dusk, last, which is hard to let go of and harder to say why.
  * She holds all five. She does not lay them in the circles. She closes her eyes.
  fx dark
  fal_hesper: I buried a husband, {wren}. And a son. He has shown me the page where I don't.
  fal_hesper: I am so sorry. I am not sorry enough.
  * A man walks out of the shadow behind the lectern. There was no door there. There is no door there now. He is tall, and grey at the temples, and dressed like a clerk who has had a long day. His left sleeve is buttoned to the wrist.
  fal_vael: Archmagister. Thank you.
  * He takes the Plumes from her hands as one takes a cup from somebody who is about to drop it. She lets him.
  if party corwin
    corwin: Vael. Vaughn Vael. You kept the King's rolls. You stood behind his chair at my knighting and held the book.
    fal_vael: Ser Corwin. I struck your name from that book myself, nine years ago, at your own request. You had a very steady signature for a man who was drunk.
  fal_vael: So this is the blank.
  fal_vael: Do you know, I looked for you for nine years. I could not find you. It was like trying to read the gap between two words.
  choice
    "Give them back. Please."
      fal_vael: You say "please". Osric taught you that. He was always the best of us at the small courtesies. No.
    "You must be the editor everyone's so afraid of."
      fal_vael: I am the archivist. The Editor is someone else, and far more patient than I am. But I see the lamplighter kept a sense of humour. Good. Keep it. It will be in the next draft too; I shall see to it.
    "Put them down."
      fal_vael: No. I am sorry. I have practised saying that kindly, and it never comes out as I mean it.
  if party elowen
    elowen: You are the hand that is rubbing out my people. I had imagined you would look like something.
    fal_vael: I know. It is a disappointment to everyone. I look like a man who files things. I am a man who files things. I have simply found the drawer the whole world goes in.
  if party brakka
    brakka: Five against one and he's a clerk. {wren}! Say the word and I'll FILE him.
    fal_vael: Runesmith Ironvow. Your uncle carves "we are still here" on the inside of a door. I would like you to consider who he imagines will read it.
  if party nib
    nib: Nib has stolen from the motley one, and lived. This one Nib would not steal from. This one has nothing in his pockets. Nib can tell. Not even lint.
  fal_vael: Hesper will tell you I bought her. I did not. I showed her a page. On it her boy is thirty, and vain about his beard, and comes to supper on Tuesdays. I did not invent him. I only left out the fever.
  fal_vael: That is all I mean to do. Leave out the fever. Leave out the well that goes white, and the name nobody can remember, and the child who is not at the table and nobody lays a place.
  fal_vael: I am not going to hurt you. I am going to make a world in which no one ever does.
  * He looks at {wren} a moment longer, with the faint frown of a man trying to recall where he has seen a face. Then he steps back into the place where there is no door, and the five Plumes go with him, and the vault is darker by five colours.
  set plumes_lost
  fx shake
  * On the stair: boots. White masks coming down in single file, unhurried, as clerks come in to clear a desk.
  if party saffi
    saffi: She let them IN. Archmagister! You taught me the wards on that door! You taught me!
  fal_hesper: Run, {wren}. I can't ... I find I can't lift my hands. Isn't that strange. I have just used them for the worst thing I ever did and now they won't do anything at all.
  battle redactor_eraser redactor_scraper redactor_scraper redactor_expurgator noflee
  * The last mask cracks on the chalked floor. And over the city, through twenty feet of stone, comes a sound nobody in Highcalder has heard for forty-one years.
  * The great bell of Calder Keep. Once.
  fx flash
  * In a room at the top of the Keep, a flame the height of a thumbnail leans over, as if to look at something on the table, and goes out.
  set aldric_dead
  if party corwin
    corwin: ... That's the King. That's the bell for the King.
    corwin: Up. Everybody up the stair. We can do the rest of this later. I've thirty years of practice at later.
  fal_hesper: Aldric. Oh, Aldric, not while I was ... Go. GO. The knife is out. He'll start with the city. He'll want to see whether five will do it.
  * She does not come with you. When you look back from the turn of the stair she is still standing at the lectern with her empty hands held out, exactly as they were.
  quest mq07 40
  warp fal_struck H

# ---------------------------------------------------------------- the struck city

[script fal_struck_enter]
script:
  if !fal_struck_seen
    set fal_struck_seen
    fx blank
    * The door of the Athenaeum is not behind you. There is a white place where it was, and the edges of the white are fraying.
    * The bunting is still up. Under it the city is coming apart, quietly, a house at a time. A roof is there and then the sky is. People stop in the street with their mouths open on a name, and then close them, and walk on grey.
    * Nobody is screaming. That is the worst of it. You cannot scream for what you have just forgotten.
    if party elowen
      elowen: This is how it was in the Glade. Only slower, and we called it peace.
    if party brakka
      brakka: There was a chandler's shop there. There WAS. I looked in the window at a candle shaped like a pig. Don't tell me there wasn't. I'll carve it on my arm.
    if party nib
      nib: Nib knows this. Nib has seen this once before, from under a lily leaf. ... Nib would like to be carried, please. Just for a street.
    * The Keep. The Princess is up there, and nobody left to tell her which way is out.

[npc fal_keep_guard]
name = Keep Guard
sprite = char.guard
face = face.folk.guard.1
script:
  if q.mq07 < 50
    fal_keep_guard: Gate's shut. It shut itself. I had the bar in my hands and then I was only standing here with my hands like this.
    fal_keep_guard: She's just there. Her Highness. She came down the stair alone. She won't sit.
  else
    fal_keep_guard: I'm staying with the gate. Somebody's got to be here if it remembers how to open. Go on with her. Don't look round; she will if you do.

[script fal_rosalind_scene]
script:
  * Princess Rosalind stands under the shut gate of Calder Keep in a grey travelling cloak that is not hers. She is holding a candlestick. There is nothing in it.
  fal_rosalind: {wren}. Good. You're alive; that's one. I was with him. I want you to know I was with him. He asked what the bell was and I said it was for the Plumes, and he said, "Liar. Good girl," and that was all.
  fal_rosalind: Then the west tower went. Not fell. Went. The steward was in the middle of a sentence to me and I don't know what his name was. I've known him since I could walk.
  choice
    "The Plumes are gone. Hesper gave them to Vael."
      fal_rosalind: ... Hesper. Hesper taught me my letters. I'll feel that tomorrow. I haven't room for it today.
    "I'm sorry. About your father."
      fal_rosalind: Thank you. Don't be kind to me again until we're over the river or I shall sit down on this step and not get up. I mean it. Be brisk.
    "We have to move. Now."
      fal_rosalind: Yes. Thank you. Everyone else has been bowing.
  fal_rosalind: The upper gates are white. The south road is white; I watched the coach go. That leaves the Low Wards, and under them the old sewers, the Under-Calder, which come out at the Old Bridge. Pryce had maps of them made. I found them in his desk after he'd gone, and learned them, for spite.
  if pryce_exposed
    fal_rosalind: It did not occur to me to ask why a Chancellor wanted to know every way out of a city nobody was attacking.
  if party corwin
    corwin: Highness. Your father took my sword back nine years ago and was gentle about it. I've no standing to offer it again.
    fal_rosalind: Ser Corwin, I am Queen of four streets and a candlestick. I'll take a rusted knight and be glad. Walk on my left. That is an order; it's my first.
    corwin: ... Majesty.
  fal_rosalind: There are people still in the Low Wards who can't find their own doors. We take whoever can walk. I won't be a Queen who left by the drain alone.
  quest mq07 50
  xp 400
  * The Princess falls in beside you. She has not put down the candlestick.

[npc fal_ward_sergeant]
name = Watch-serjeant Dunn
sprite = char.guard
face = face.folk.guard.2
script:
  if q.mq07 < 50
    fal_ward_sergeant: Low Wards alley. I'm holding it for Her Highness and nobody else. Is she with you? Then go and FETCH her, and I'll go on holding it.
    fal_ward_sergeant: Keep gate. Straight up the road. If you can still find the road.
  else
    fal_ward_sergeant: Majesty. Through here. Keep to the middle of the alley, and if a door's standing open on a white room, don't look in. Tam looked in.
    fal_ward_sergeant: The Gutter Lamp's at the bottom of the Wards. Hob's got the cellar open. He's a rogue and a watered-ale merchant and I'd follow him anywhere tonight.

[script fal_struck_mob]
script:
  if !fal_mob_done
    set fal_mob_done
    * They come up the Keep road in their festival clothes: grey to the lips, ribbons still in their hair, walking as if to an errand they have forgotten. One of them is carrying a paper feather.
    * They do not mean any harm. They do not mean anything. They are in the way, and they will not stop.
    battle faded_citizen faded_citizen faded_citizen faded_knight
    if party elowen
      elowen: Do not finish them. Put them down and step over. They may yet be somebody again.

[script fal_struck_patrol]
script:
  if !fal_patrol_done
    set fal_patrol_done
    * White masks at the mouth of the alley, working along the house-fronts with long brushes, as painters do. Where the brush goes, the wall has no door.
    "Redactor": Stragglers. With a lamp. Dele these, brothers, and the lamp with them.
    battle redactor_scraper redactor_scraper redactor_eraser censor_engine

[npc fal_crier_faded]
name = Town Crier
sprite = char.faded
face = face.folk.faded.1
script:
  fal_crier_faded: Oyez. By grace of ... by grace of ... Ninth of the Name, called the ... Oyez. The Five ... return this week to ...
  fal_crier_faded: Who writes these? ... Oyez.
  * He has no bell. His hand goes up and down all the same.

[npc fal_flag_child_s]
name = Robin
sprite = char.child_m
face = face.folk.child_m.1
script:
  fal_flag_child_s: I'm the Plume of Tides. I'm waiting for Stone. He has to stand still, that's the game, so he'll be where I left him.
  fal_flag_child_s: I can't think who Stone is. But he'll be standing still. So I'll find him.
  choice
    "Come with us, Robin. We'll look together."
      fal_flag_child_s: All right. But if we find him you have to tell him I didn't move first.
      * Robin takes hold of the Princess's cloak, having correctly judged whose it is safest to hold.
      set fal_robin_saved
    "Stay by the fountain. Don't go near the white."
      fal_flag_child_s: I know THAT. I'm not little.

[npc fal_student_s]
name = Lamplit Student
sprite = char.scholar
face = face.folk.scholar.2
script:
  fal_student_s: I got the Third Almanac out. I don't know why. The whole library and I came out with the Third Almanac. It's wrong about everything. It's wrong about TIDES.
  fal_student_s: She was down there. The Archmagister. I heard her say "I am not sorry enough" through the floor. I thought it was a glyph. I wrote it down.

[npc fal_candle_monk_s]
name = Brother Ansel
sprite = char.monk
face = face.folk.monk.3
script:
  fal_candle_monk_s: I am reading the names. It is all I am for. A monk of Morrow reads the dead, each once, and shelves them.
  fal_candle_monk_s: But they are going faster than I can read, and they are not dead, and when I reach for the next name there is a space the shape of a name. I have never before lost my place.
  fal_candle_monk_s: Aldric, Ninth of the Name. Him I read. Him I have. He went by the candle, in the old way, a breath before the knife fell on his city. I think he would call that good manners.

[npc fal_maud_s]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  fal_maud_s: Don't stand there, love, you're a landmark. Low Wards alley, east side, past the watch-serjeant. Bottom of the Wards there's a tavern called the Gutter Lamp. Cellar. Say Maud sent you, and then say it again, because Hob never listens the first time.
  fal_maud_s: I've got forty through already. Don't ask a flower-seller how. I've a great many nephews.
  if q.mq07 < 50
    fal_maud_s: The Princess is at the Keep gate, standing very straight. Somebody ought to go and give her something to do before she notices her hands are empty.

[npc fal_lamplighter_s]
name = Lamplighter Coll
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  fal_lamplighter_s: Eighty-nine. Ninety. ... Ninety. ... I light them and they're not there to be lit.
  fal_lamplighter_s: You're trade. Tell me. What does a lamplighter do when the street goes out and the lamp's still burning?
  choice
    "You trim it, you light it, you go home. You told me that."
      fal_lamplighter_s: I did, didn't I. ... Home's ninety-four. I think there's still a ninety-four. Give me your arm as far as the alley.
      set fal_coll_saved
    "He keeps the next one lit."
      fal_lamplighter_s: Aye. Aye, that's the answer. That's the whole of the trade in one line. I'll take the Wards lamps. Somebody'll want to see their way down.
      set fal_coll_saved
    "I don't know."
      fal_lamplighter_s: No. Nor me. Eighty-nine. Ninety.

[npc fal_faded_citizen]
name = A citizen, Faded
sprite = char.faded
face = face.folk.faded.3
move = wander
script:
  if rand < 34
    * A woman in a festival bonnet, grey as wash-water. She is looking for her door along a wall that has no doors.
    "Faded woman": I only stepped out for thread.
  elif rand < 50
    * A man holding two cups of ale, one for somebody. He offers you the second, then looks at it, puzzled, and pours it carefully onto the road.
  else
    * He has a paper feather pinned to his coat. He touches it now and then, the way you touch a pocket to be sure of a key.
    "Faded man": Was there something on? I've a feeling there was something on.

[npc fal_faded_guard]
name = A guard, Faded
sprite = char.faded
face = face.folk.faded.1
script:
  * He stands at attention before a patch of white ground the size of a guard-post. He is guarding it very well.
  if party corwin
    corwin: Stand easy, lad.
    * The grey guard's shoulders come down an inch. It is the only order anyone has given him that he could still obey.

[npc fal_dog_s]
name = A dog in a ribbon
sprite = char.dog
face = face.folk.dog.1
script:
  * The dog in the violet ribbon sits facing a white stain on the cobbles, perfectly patient. It does not look round. Somebody is coming back, and it means to be here.

# ---------------------------------------------------------------- the Low Wards

[script fal_rub_wards]
script:
  * Scratched under the soot of a tenement wall, in a child's hand, and under that in an older hand, and under that in letters no child here could read:
  * "we were here. we were here. WE WERE HERE."
  * The lowest line is Asteranean. Two thousand years apart, people in this street ran out of anything else to write.
  if !fal_rub_wards_done
    set fal_rub_wards_done
    add fal_rubbings 1
    xp 200

[script fal_wards_boss]
script:
  if !fal_wards_cleared
    * The bottom of the Wards. A brass engine squats across the lane on four legs, patiently inking out a row of houses, window by window. Its tenders stand by with their hands folded.
    "Eraser": You bring the heir. How orderly. We had her down for tomorrow.
    if party brakka
      brakka: That's Dvarrin gearing in that thing. Somebody SOLD them that. Oh, I am going to find out who, and I am going to bring a writ the size of a DOOR.
    battle censor_engine redactor_eraser redactor_scraper noflee
    set fal_wards_cleared
    * The engine settles onto its knees and leaks. Behind it, under a tavern sign with a painted lamp and half its letters, a cellar door stands open on a line of yellow light.
    xp 600

[npc fal_comma]
name = Comma
sprite = char.cat
face = face.folk.cat.2
script:
  * A small black cat with one white foot sits on a doorstep. There is no door behind the step, and no house behind the door. Only white, fraying at the edges.
  * The cat is looking into the white as a cat looks at a door that somebody is about to open.
  if party elowen
    elowen: Animals are not written the way we are. It remembers the house. It is waiting for whoever was in it.
  choice
    "Come on, Comma. Tess is asking for you."
      * At the name "Tess" one ear turns. The cat considers the white a moment longer, on principle, and then permits itself to be picked up. It weighs nothing and purrs like a mill.
      quest fal_cat 20
    "Leave it to its watch."
      * The cat does not thank you. Cats do not, and this one is busy.

[quest fal_cat]
name = Comma
kind = side
region = Highcalder
level = 27
stage 10 = Tess, in the cellar of the Gutter Lamp, has lost her cat in the Low Wards: black, one white foot, answers to Comma when it suits her.
stage 20 = Comma was sitting at the doorstep of a house that is not there. Carry her down to Tess.

[script fal_bell_scene]
script:
  if q.fal_bell == 10
    * The Low Wards' bell hangs in an open frame at the crossing. It was cast with its name round the lip, as bells are. The lip is smooth now. The bell does not know what note it is.
    choice
      "Ring it."
        * You haul the rope. The note that comes out is flat and wrong and very loud: not a festival peal. A knell.
        * And down every alley, grey heads turn toward it.
        battle faded_citizen faded_citizen faded_knight faded_citizen faded_knight
        * When it is over, they are still coming. But not at you. Past you: downhill, in ones and twos, toward the sound's echo and the cellar light beyond it. Following the bell home, as they did every evening of their lives.
        set fal_bell_rung
        quest fal_bell 20
      "Too loud. Leave it silent."
        * You let the rope alone. The Wards stay quiet. Whoever is still out there will have to find their own way down, or not.
        set fal_bell_silent
        quest fal_bell 20
      "Not yet."

[quest fal_bell]
name = The Ward Bell
kind = side
region = Highcalder
level = 27
stage 10 = Hal the ringer wants the Low Wards' bell rung, so that stragglers can find the cellar. The bell hangs at the crossing, in the middle of the Wards.
stage 20 = Tell Hal what you did at the bell.
