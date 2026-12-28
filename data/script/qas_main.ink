# Quire 4, The City of Ten Thousand Scrolls: the main quest, scene by scene.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.
#
# The road through it:
#   10 arrive (Tamar or Zahirat)      20 the city gate; go to the palace (door needs has_writ)
#   30 throne hall scene -> the stair in the Library opens     40 censer found on stacks floor 4
#   50 Nasrin stays the order -> the dunes camp     60 Elder sets the trial (the stone gate opens)
#   65 trial-keeper beaten on dune 3  70 Elder grants Ssevrik (qas_guide: the Tomb appears); smoke
#   75 the Library door -> the burning hall   80 Sallow beaten; Nasrin in the square
#   90 Saffi opens the Tomb door      100 the Djinn, the Plume, Nasrin's pledge at the door.

# ================================================================ beginnings

[script qas_begin]
script:
  title "Chapter Four" "The City of Ten Thousand Scrolls"
  set chapter 4
  quest mq04 10

[script qas_saffi_forward]
script:
  if party saffi
    set qas_saffi_led
  else
    * Saffi has been walking at the back with the baggage, saying she preferred it. She is not at the back now.
    join saffi

[script tmr_enter]
script:
  if has_writ and q.mq04 == 0
    run qas_begin
    * The green of Caldermark gave out two days ago. Since then the road has been a line somebody ruled across red sand, and the sky has had nothing in it at all.
    * Then palms, and a pool the exact blue of a tiled bowl, and a man at a desk under an awning who looks up with the expression of one who has found a discrepancy.
    if party saffi
      saffi: Tamar. Three things. One: do not drink from the pool, drink from the dippers, the pool is for looking at. Two: everything here is measured, including you. Three...
      saffi: Three, I'm not from here. I'm from the city. If anyone asks. Nobody will ask.
      if party corwin
        corwin: You've gone the colour of the sand, girl.
        saffi: It's the light. The light does that. It is a well-documented property of the light.
    if party elowen
      elowen: So few trees, and each one counted. I have never seen a forest that could be audited.
    if party brakka
      brakka: Sand. A whole country of rock that gave up. I'll not say a word against it. I'll think several.

[script zah_enter]
script:
  if has_writ and q.mq04 == 0
    run qas_begin
  if q.mq04 == 10
    * Zahirat comes up out of the heat all at once: a wall the colour of new paper, and above it blue domes, and above those the one great dome of the Library, tiled in a script too large to read from any single street.
    * The gate is an arch of cut letters. Under it, a line of carts, a line of clerks counting the carts, and a captain counting the clerks.
    run qas_saffi_forward
    if party saffi
      * Saffi has pulled her hood up. It is noon. Nobody else in the city has a hood up.
      choice
        "You've gone quiet."
          saffi: I'm conserving. Scholars conserve. It's a discipline.
        "Hood. In this heat."
          saffi: I burn. I'm a northerner now. I have a northern complexion, academically speaking.
        "Whatever it is, it'll keep."
          saffi: (quiet) It kept two years. I don't suppose it has two more days in it.
      if party corwin
        corwin: I've walked into towns with men who owed money in them. They held their shoulders just like that.
        saffi: I do not owe anyone money.
        corwin: No. Something dearer, by the look.
    else
      "Saffi": I'm coming in with you. No, don't rearrange anything. I'll walk behind. With my hood up. It's a scholarly affectation.
    zah_captain: Halt for the count. Purpose of visit, in one word. The form has a small box.
    choice
      "The Calligarch."
        zah_captain: That is two words, and one of them is above my box.
      "Plumes."
        zah_captain: Feathers. Trade goods, then. Poultry, miscellaneous.
      "Reading."
        zah_captain: (he nearly smiles) Then you've come to the only place.
    zah_captain: A Writ of the Crown of Caldermark. Countersigned... sealed... dated. Hm. Regrettably, it's in order.
    zah_captain: The palace is at the top of the city, north of the Library. Follow the avenue east to the fountain and go up. You'll want to see the Library first; everyone does. See it soon.
    choice
      "Why soon?"
        zah_captain: Because there's less of it each week. Books going white on the shelf, a floor at a time. The court physician calls it a sickness. He's had a decree of the Calligarch for the cure.
        zah_captain: The cure is fire. I've a nephew copies in the east room. I don't say anything. I count carts.
      "We'll find our way."
        zah_captain: Everyone does. The streets are numbered.
    quest mq04 20
  elif q.mq04 == 70 and !zah_smoke_seen
    set zah_smoke_seen
    * You smell it a mile out: not woodsmoke. Paper. A whole sky of it, grey leaves turning over and over above the white wall, and falling on the road like a first snow.
    * The gate stands open and uncounted. The clerks have left their desks. On every flake of ash that lands on your sleeve there is, for a moment, a word.
    if party saffi
      saffi: That's the Library. That's... no. No, she stayed it. I saw her sign the stay. You can't burn on a stayed order, it isn't LAWFUL...
    if party corwin
      corwin: Lawful's for afterwards. Run now.
    * The Great Library: east along the avenue, north of the fountain.

# ================================================================ the palace

[npc zah_palace_guard]
name = Inkguard of the Door
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.2
script:
  if !has_writ
    zah_palace_guard: The Calligarch receives petitions on the ninth day of the month, in writing, through the Bureau of Seals. This is not the ninth day, you are not in writing, and I am not the Bureau.
    zah_palace_guard: Come back with something that has a seal on it.
  elif q.mq04 <= 20
    zah_palace_guard: A Writ of Caldermark. (She reads all of it. Then the back.) Pass. Speak when the Chamberlain has finished speaking. He will tell you when that is. It will be a while.
  elif q.mq04 == 70 or q.mq04 == 75
    zah_palace_guard: She's gone down to the Library. On foot. I have never seen her on foot. Go!
  elif q.mq04 >= 80
    zah_palace_guard: The lady Safiya's company. Pass, and Aumra keep the lamp for you.
  else
    zah_palace_guard: Pass. Wipe your feet. Those carpets have been walked on by eleven Calligarchs and nobody else.

[npc zah_hashim]
name = Hashim, Chamberlain of Protocol
sprite = char.noble_m
face = face.folk.noble_m.2
script:
  if q.mq04 <= 20
    zah_hashim: You will approach to the edge of the blue carpet and no further. You will be announced. You will not be announced correctly, because your papers do not give your degrees, and that is your own affair.
  elif q.mq04 < 50 and saffi_revealed
    zah_hashim: The lady Safiya. In the hall. In boots. I taught that child to curtsey. It took a year. It appears to have taken her two to forget.
    zah_hashim: I am not displeased to see her. You will not repeat that I said so. There is no form for it.
  elif q.mq04 >= 80 and library_saved
    zah_hashim: I carried a bucket. Let it be recorded, since nobody else will record it. Forty years of protocol, and the most useful thing I ever passed to another person was a bucket.
  elif q.mq04 >= 80 and library_burned
    zah_hashim: There is a protocol for mourning a Calligarch. There is one for a famine, and one for an eclipse. I have looked. There is none for this. I shall have to write it.
  else
    zah_hashim: Her Unblotted Eminence is at leisure to be approached. Approach.

[npc zah_throne_guard]
name = Inkguard
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.3
script:
  if q.mq04 < 40
    zah_throne_guard: (very quietly, not moving his lips) The physician's hands. Watch them. He washes them when no one has touched him.
  elif library_burned
    zah_throne_guard: My post was the hall. I kept my post. I could see the smoke from it.
  else
    zah_throne_guard: The hall is easier to guard, lately. One fewer soft voice in it.

[npc zah_courtier]
name = Lady Tahmineh
sprite = char.noble_f
face = face.folk.noble_f.2
script:
  if !saffi_revealed
    zah_courtier: Two years since the Calligarch's niece "went to study in the provinces". Which provinces? No one says. At court, what no one says is said very loudly.
  elif q.mq04 < 80
    zah_courtier: She cut her hair! With a knife, by the look. I thought the Chamberlain would need salts. I thought I would. I have never been so entertained in this hall, and I was here for the tax revolt.
  elif library_saved
    zah_courtier: They say the lady Safiya stood on the fountain's rim and shouted orders in three languages, one of them rude. I am having it embroidered.
  else
    zah_courtier: We do not speak of the Library at court. We speak of the weather. The weather has been ash.

[npc zah_nasrin]
name = Calligarch Nasrin IV
sprite = char.nasrin
face = face.nasrin
script:
  if q.mq04 <= 20
    zah_nasrin: You will be announced. Go back, and come up the carpet as it is done.
  elif q.mq04 == 30
    zah_nasrin: You have my leave to go below, and seven days. I signed the order; I do not unsign. But I may yet be shown which stacks are "infected", and by what.
    if party saffi
      zah_nasrin: Safiya. Take a lamp. Take two. You never would be told about lamps.
      saffi: I'm a fire-scrivener, Aunt. I am the lamp.
      zah_nasrin: (a pause; very nearly something) Take two.
  elif q.mq04 == 40
    run zah_censer_scene
  elif q.mq04 >= 50 and q.mq04 < 70
    zah_nasrin: The Serrak do not answer letters. Go and be answered in person. And {wren}: they prize those who take nothing. Do not let my niece near anything shiny with a label on it.
  elif q.mq04 >= 80 and q.mq04 < 100
    if library_saved
      zah_nasrin: The Tomb is hers to open. I have said it before witnesses and I have written it down, and for once the second mattered less to me than the first.
    else
      zah_nasrin: Go to the Tomb. Bring back what the First of us left there. I have little else to show for my reign this morning.
  elif q.mq04 >= 100
    if library_saved
      zah_nasrin: Qasreth marches when you send. I have signed it. I read it first: it was one line long. I recommend the style.
    else
      zah_nasrin: You have my word, and what scribes I can spare from the rebuilding. A year ago I would have told you a Calligarch's word was worth an army. I have since audited it.
    if party saffi
      zah_nasrin: Safiya. Write to me. Not a report. A letter. You will find the difference is that nobody stamps it.
      saffi: I'll put three things in it. You'll see. Numbered.
  else
    zah_nasrin: I am told the Library still stands. I am told a great many things. Go and look, and then tell me, and I shall believe you.

[npc zah_sallow]
name = Brother Sallow
sprite = char.sallow
face = face.sallow
script:
  if q.mq04 <= 20
    zah_sallow: A visitor. Do come up the carpet. You look tired, my dear. So many people do, when one really looks.
  else
    zah_sallow: You will want to hold a cloth over your mouth, below the third floor. Not for the dust. For the quiet. It gets into people.
    zah_sallow: I do hope you find what you are looking for. It is such a relief, to stop looking.

[script zah_throne_scene]
script:
  zah_hashim: (in a voice built for a larger hall) The bearer of a Writ of the Crown of Caldermark, of no stated degree! With attendants! Of no stated number!
  * The Calligarch does not look up. She is reading. A clerk kneels with the next document ready, and behind him a second clerk with the one after that.
  * At her left hand, a little behind the throne where the light does not quite fall, stands a thin man in robes bleached past white. His gloved hands are folded. He smiles at you as if you had come to him with a pain.
  zah_nasrin: (signing; still not looking up) Caldermark. The seal is Rosalind's, not the King's. So the candle is low.
  zah_nasrin: I have read your Writ. I read everything that crosses this desk; it is the whole of my reputation. It asks free passage and names no errand. That is either discretion or bad drafting. Which?
  choice
    "Discretion. We've come about the Plume of Dawn."
      zah_nasrin: Then you have come to the right desk and the wrong woman.
    "I light lamps. Drafting was never in it."
      zah_nasrin: A lamplighter with a royal seal. Caldermark must be shorter of knights than I had heard.
      if party corwin
        corwin: It is, ma'am. I'm what's left over.
    "The Plume of Dawn. Where is it?"
      zah_nasrin: In the north, do they teach you to open on the last line?
  zah_nasrin: The Plume lies in the Tomb of the First Calligarch, under a door that opens to his blood and no other. I am his blood. I have not opened it. No Calligarch has, in eleven reigns. One does not rummage in the founder.
  zah_nasrin: And I have a nearer grief than your princess's. My Library is dying, a floor at a time.
  zah_sallow: If I may, Eminence. (He does not wait to learn whether he may.) "Dying" is so heavy a word. The books are forgetting themselves. It is rather peaceful, to watch. The ink simply... lets go.
  zah_sallow: But it is catching. A page that has forgotten sits beside a page that remembers, and by morning there are two clean pages. So one takes the kind course. One separates the well from the sick. With fire, for preference. Fire is very clean.
  zah_nasrin: Brother Sallow is my physician. He has attended three plague-towns in the Pale marches. The order for the lower stacks was signed on the first of the month.
  run qas_saffi_forward
  * Beside you, a hood goes back.
  if party saffi
    zah_nasrin: (the pen stops) ...
    zah_nasrin: Safiya. You cut your hair.
    saffi: Aunt. You've put on a physician.
    zah_nasrin: You will address me as...
    saffi: He's burning the LIBRARY. I'll address you properly when you're behaving like someone who deserves it.
  else
    zah_nasrin: (the pen stops) ...
    zah_nasrin: Safiya. You cut your hair.
    "Saffi": Aunt. You've put on a physician.
    zah_nasrin: You will address me as...
    "Saffi": He's burning the LIBRARY. I'll address you properly when you're behaving like someone who deserves it.
  set saffi_revealed
  * Nobody in the hall breathes. The Chamberlain has put a hand out to the nearest pillar, for the pillar's sake.
  if party corwin
    corwin: ...Aunt.
    if party saffi
      saffi: Three things. One: yes. Two: I was going to tell you. Three: I was not going to tell you, I was going to die of old age first, and it was working.
    corwin: I shared a cook-pot with the heir of Qasreth for two months. I made her scrub it.
    if party saffi
      saffi: I'm not the heir. I'm the spare's daughter. I'm a footnote with a dowry.
  if party elowen
    elowen: You hid your name from us. I do not hold it against you. I have watched people lose theirs. To put one down by choice is a different thing, and a braver one.
  if party brakka
    brakka: HA! A runaway! I KNEW she argued too well for a commoner. That's a courtroom voice, that is. Uncle would hate her on sight. Best thing I can say of anyone.
  choice
    "You could have told us."
      if party saffi
        saffi: At the Athenaeum I was a scholarship girl from the south who was good at fire. Nobody bowed. Nobody let me win. I got a problem WRONG once and a lecturer said so, out loud, and I nearly kissed him.
        saffi: I'd have told you. I just wanted it to be true a bit longer first.
      else
        "Saffi": At the Athenaeum nobody bowed. I got a problem wrong once and a lecturer said so. I wanted that to be true a bit longer.
    "Explains the grammar."
      if party saffi
        saffi: My grammar is a matter of education, not birth. ...Largely not birth.
      else
        "Saffi": My grammar is education. Largely.
    "Later. The Library first."
      if party saffi
        saffi: Yes. Thank you. Yes. The Library first.
      else
        "Saffi": Yes. The Library first.
  zah_nasrin: (she has laid the pen down, exactly parallel to the edge of the desk) Two years. I had the caravan-masters questioned. I had the wells watched. I was told you were dead in a ditch in the Gloamfen. I did not sign that report. I would not read it.
  zah_nasrin: And you walk in under a foreign seal and instruct me in my own hall.
  if party saffi
    saffi: Someone has to! You've read every word he's put in front of you, I know you have, you read the BACKS. Did you read the stacks? Did you go down and look?
    saffi: Books don't catch things. I have set fire to more books than anyone in this room, by accident, and I'm telling you: paper doesn't forget on its own. Something is being DONE to it.
  else
    "Saffi": You've read every word he's put in front of you. Did you go down and LOOK? Paper doesn't forget on its own. Something is being done to it.
  zah_sallow: Such feeling. She has your eyes, Eminence. And none of your rest. I could give her something for that.
  if party corwin
    corwin: You'll give her nothing. Keep your hands where they are, priest. Folded suits them.
  zah_nasrin: (a long silence; somewhere a clerk drops a seal and does not dare pick it up)
  zah_nasrin: The order is signed. I do not unsign: a Calligarch who unsigns is a weathercock with a pen. But the order says "the infected stacks", and it does not say which those are. That was good drafting. It was mine.
  zah_nasrin: You have seven days, Safiya. Go below. Take your lamplighter. If the sickness has a cause that is not a sickness, bring it up the stair and put it on this desk, and I will read it.
  zah_sallow: By all means. Let the child look. Looking is the last thing to go, I find. Only, my dears: I should not go below the third floor. The quiet is very advanced there.
  if party saffi
    saffi: (under her breath, as you turn to go) He's wrong about one thing. I've got exactly her rest. Neither of us has slept since I left.
  * The stair to the Blank Stacks is in the south-west corner of the Great Library.
  quest mq04 30

# ================================================================ the Great Library

[script zah_lib_enter]
script:
  if q.mq04 == 70
    run zah_fire_arrive
  elif q.mq04 == 75
    * The doors are too hot to touch. You go in anyway.
    warp zah_lib_fire A
  elif !zah_lib_seen
    set zah_lib_seen
    * Cool, and dim, and a silence made of four hundred people turning pages. The shelves go up into the dome until they are only a texture. Somewhere a ladder creaks. Somewhere a pen is being sharpened.
    * It smells of dust, lamp-oil and old glue: the smell, exactly, of the back room of the lamp-house at Hollowmere, where Osric kept the books he said he didn't have.
    if party saffi
      saffi: (not quite steadily) Ten thousand scrolls is the name. It's four hundred thousand, counting codices. I had a reader's ticket at five. I had my own LADDER.
    if party brakka
      brakka: (whispering, which is to say at the volume of ordinary speech) All ink. Every word of it. One good damp winter and... no. No, I'll allow it's a sight. Don't tell the Moot.
    if party elowen
      elowen: A forest of the dead, cut thin and written on. I ought to find it terrible. I find that I am walking quietly.

[npc zah_yusra]
name = Keeper Yusra
sprite = char.scholar
face = face.folk.scholar.6
script:
  if q.tmr_overdue == 20 and has tmr_overdue_book
    zah_yusra: From the Office of Overdue Accounts? They never send anyone up. They send invoices. What is... give me that.
    zah_yusra: "On the Proper Margins of Rivers." Stack Nine, Bay Four. (She opens it. She turns a page, and another, and every page has words on it.) Nine. I read the roll of Stack Nine aloud at the door, the morning it went, so that somebody should have heard the titles. I read this title. I said it to an empty bay.
    zah_yusra: Forty years overdue. And the fine? ...More than Saltreach. Yes, it would be. The Founder's rate was written by a man who had never been late for anything.
    choice
      "The borrower is an old man in Tamar. He's afraid of you."
        zah_yusra: Of me? He has done more for this Library by cowardice than I have by forty years of diligence. I ought to be afraid of him.
      "He kept his place with a date-flower."
        zah_yusra: (She finds it. She does not move it.) Page ninety. There is a joke on page ninety. I had forgotten there was a joke in Stack Nine.
      "Waive it."
        zah_yusra: I shall do better than waive it.
    zah_yusra: By my authority as Keeper, the fine upon Bahram of Tamar is commuted. He will come here, and sit in the east room, and read this book aloud to my copyists, cover to cover, so that there are ten of it. That is his sentence. Tell him the Library says: thank you for being late.
    take tmr_overdue_book
    rep calligarchy 3
    xp 200
    quest tmr_overdue 30
  elif q.mq04 < 30
    zah_yusra: Reader's tickets at the round desk. Returns at the round desk. Grief at this desk, between the hours of always.
    zah_yusra: Forgive me. Stack Fourteen went last night. Natural philosophy, rivers to rust. I shelved half of it myself, as a girl. This morning I took down a volume I have read thirty times and could not have told you what it had been about.
    zah_yusra: That is the horror of it, you understand. Not white pages. That I look at white pages and feel nothing has been lost. I have to read the catalogue to know what to mourn.
  elif q.mq04 == 30
    if party saffi
      zah_yusra: Little Safiya. I knew that walk at the door: heels first, as if the floor had been impertinent. You have your mother's way with a shelf-mark and your aunt's way with a room.
      saffi: Keeper. I still have a book out. "Elementary Combustions." I've been meaning to...
      zah_yusra: Two years overdue, and the copy is scorched. I know. I looked it up the night they told me you were dead, so as to have something to be angry about instead.
    zah_yusra: The Calligarch's leave. Good. Then go down by the south-west stair; Parviz will stand aside. Four floors. The first two are only sad. Below that the wyrms have come up after the loose paper, and there are men in white with censers, the physician's "attendants", who will not say what they are attending.
    zah_yusra: The physician's men have the palace torches and the oil already stacked in the east court. Seven days, he told me, as one tells a family. If there were ever a fire here, Aumra forbid it, it would be people who put it out, not orders. Remember that for me.
    if !qas_knows_cistern
      zah_yusra: The Founder built a cistern over the stacks for exactly that. The wheel has been broken longer than Parviz has been alive. Ask Mirza, by the door; he will tell you, at length.
      set qas_knows_cistern
  elif q.mq04 == 40
    zah_yusra: A censer. Let me... no. No, do not hand it to me, I will throw it at something. Take it up to her. Put it on her desk, on top of whatever she is signing.
  elif q.mq04 >= 50 and q.mq04 < 70
    zah_yusra: Stayed. Not revoked: stayed. I have been Keeper under two Calligarchs and I know the difference to the inch. The oil is still in the east court. I have asked for it to be removed. I am told it is "pending".
  elif q.mq04 >= 80 and library_saved
    zah_yusra: We lost the east reading room and nine bays of the upper gallery. I can tell you every title. That is the difference, you see. I know what to mourn. It is almost a happiness.
    zah_yusra: The copyists are already at it. Borrowed copies are coming home from every town in the Dominion, some of them very late indeed, and I have declared an amnesty on fines. The Office of Overdue Accounts has taken to its bed.
  elif q.mq04 >= 80 and library_burned
    zah_yusra: Here is the catalogue. It survived: it was in my arms. Four hundred thousand entries, and I can match perhaps a tenth to anything on a shelf.
    zah_yusra: So I shall do what a Keeper does. I shall write to every town, abbey and caravan in Aumeren and ask what they borrowed, what they copied, what they remember. A library is not a building, child. It is a debt everyone owes. I am calling it in.
  else
    zah_yusra: Mind the ash on the stairs.

[script qas_stacks_heart]
script:
  * The fourth floor does not smell of books. It smells of nothing, cleanly, the way a scrubbed table smells.
  * Between the shelves hang censers on long chains, a dozen of them, swinging very slightly, breathing a thin white smoke that pools at the level of the lowest shelf. Where it has touched, the spines are bare. A scroll lies open on a lectern, and as you watch, a line of it lets go: the ink lifts off like a sigh and is not there.
  * Two figures in bleached robes move down the aisle with tapers, tending. And curled about the last bay, fat and sleepy as a hearth-cat, a bookwyrm the size of a hay-cart is eating what the smoke leaves, page after clean white page.
  if party saffi
    saffi: It's not a sickness. It's a TREATMENT. He's been dosing the Library like a patient, and then pointing at the symptoms...
    saffi: Three things. One: those are abbey censers. Two: the wyrm is HIS, he's been feeding it. Three: I am going to set fire to something, and for once it is going to be the right thing.
  else
    * Not a sickness. A treatment. Somebody has been dosing the Library like a patient.
  if party corwin
    corwin: Seen this smoke before. Greywatch, in the barracks. Men breathed it and forgot the way to the door. Cloth over your faces. Shields up.
  "Censer priest": Hush. Hush, now. You are in a ward. The patients are resting. You will wake the words, and they were so nearly gone...
  battle censer_priest censer_priest bookwyrm noflee
  * The wyrm subsides across three bays with a sound like a dropped encyclopaedia. The white smoke thins. On the nearest shelf, very faintly, as breath comes back to a pane, a title begins to show.
  give qas_censer
  if party saffi
    saffi: Still warm. Maker's mark filed off, but look, under the chain-ring: he missed one. The closed eye. Morrow's sign, struck through. That's no abbey I ever heard of.
    saffi: She said she'd read it if I put it on her desk. Good. I want to watch her read this.
  if party elowen
    elowen: I have smelt this once before, in a glade, in jars. It was called kindness there also.
  * In the lectern's shelf, pinned under a taper-box: a requisition in a neat, gentle hand. "Palace stores, east court: lamp-oil, forty jars. Torches, two hundred. For the comfort of the patient."
  quest mq04 40

[script zah_censer_scene]
script:
  * You set the censer on the Calligarch's desk, on top of what she is signing. It is still breathing. The topmost document, a grant of water-rights to somewhere, goes slowly and entirely white.
  zah_nasrin: (she watches it go; she watches all of it) ...
  zah_nasrin: That was the Tamar water-grant. Four generations old. I had it by heart. I find I... no. No, I do not have it by heart.
  zah_nasrin: Chamberlain. My physician. Now.
  zah_hashim: Eminence, Brother Sallow begs to be excused. He left at dawn. He said he was attending a patient, and that the case had become urgent.
  if party saffi
    saffi: Aunt. You read it. The order. You read every line, I KNOW you did.
    zah_nasrin: I read it twice. That is the worst of it, Safiya. I was not deceived. I was frightened, and a quiet man told me that the frightening thing could be made tidy, and I read every word of how, and I signed.
    zah_nasrin: Eleven Calligarchs have sat here and signed what they had not read. I am the first to have no such excuse.
    saffi: (after a moment) ...That's the most honest thing anyone's ever said in this room. Mother used to say the echo in here was for that. So you'd have to hear yourself.
    zah_nasrin: Your mother said a number of things. I have them. She wrote them in the margins of my books, in pencil, where I should find them years late. I have never forgiven her. I have never rubbed one out.
  else
    zah_nasrin: I read that order twice. I was not deceived. I was frightened, and a quiet man told me the frightening thing could be made tidy, and I read every word of how, and I signed.
  zah_nasrin: I do not unsign. But I can stay. (She writes four lines, reads them, and seals them.) The burning is stayed until I have judged the cause, and I am now a good way to judging it. Keeper Yusra will be told within the hour.
  if party corwin
    corwin: Stayed isn't stopped, ma'am. That oil's still stacked in your east court. I'd want it in the river.
    zah_nasrin: It will be moved. There is a procedure for the movement of palace stores.
    corwin: There's always a procedure. That's what worries me.
  take qas_censer
  zah_nasrin: Now. Your Plume. I said I would not open the founder's door, and I will not. But there is another of his blood in this hall, with a foreign seal and no manners, and what she does on her travels is, I am informed, her own affair.
  zah_nasrin: The Tomb lies beyond the Singing Dunes, and the dunes move. No road is kept there. Only the Serrak can read the way, and they do not answer my letters. I have written eleven.
  if party saffi
    saffi: Did any of them say "please"?
    zah_nasrin: They said "The Calligarch requires".
    saffi: So, no.
  zah_nasrin: Their camp is a day south, where the sand sings. Go and ask them in person. I am told they respect people who walk a long way and want very little. You are at least the first.
  rep calligarchy 5
  xp 400
  quest mq04 50

# ================================================================ the Singing Dunes

[npc qas_sentinel]
name = Serrak Sentinel
sprite = char.serrak
face = face.folk.serrak.2
script:
  if q.mq04 < 60
    qas_sentinel: The gate is the Track. The Track is not for you. Not yet. Elder says who.
  elif q.mq04 == 60
    qas_sentinel: Elder said. Walk. Three dunes. Do not hurry. The sand hears hurry.
  else
    qas_sentinel: You walked it. The gate stays open to you. Few softskins can say so. None, before.

[npc qas_hesht]
name = Elder Hesht of the Long Shadow
sprite = char.serrak
face = face.folk.serrak.5
script:
  if q.mq04 < 50
    qas_hesht: You are warm and you talk. Sit, if you must. The fire is free. The dunes are not.
  elif q.mq04 == 50
    run qas_hesht_asks
  elif q.mq04 == 60
    qas_hesht: You are still here. The Track is east. It will not come to you.
  elif q.mq04 == 65
    run qas_hesht_grants
  elif q.mq04 == 70 or q.mq04 == 75
    qas_hesht: Your paper-city burns. Why are you in my tent? Go.
  elif library_burned
    qas_hesht: We saw the smoke two days. We keep our books where fire cannot read them. I do not say this to wound. I say it because it is so.
  else
    qas_hesht: Ssevrik says the softskins made a line and passed water hand to hand. A sentence with a hundred words and one meaning. Good. I did not know your kind wrote in that script.

[script qas_hesht_asks]
script:
  * The Elder is very old and very still. Only the eyes move. A second, clear eyelid crosses them now and then, sideways, like a page being turned.
  qas_hesht: Softskins. With a seal. I smell the wax.
  choice
    "We need a guide to the Tomb of the First Calligarch."
      qas_hesht: Need. Yes.
    "The Calligarch sends her regards. Eleven times, I gather."
      qas_hesht: (a dry click, which may be laughter) Eleven letters. We used them. Good kindling.
    "Name your price."
      qas_hesht: You have nothing I count.
  qas_hesht: The Tomb is past the dunes. The dunes are our archive. Every slip-face is a page. The wind writes. We read. Nobody else reads.
  qas_hesht: Softskins walk across. Leave tracks through the words. Take the glass for their windows. Your Calligarch's grandfather took forty cartloads. Forty cartloads of a history. For a bath-house.
  if party saffi
    saffi: That was my great-grandfather, and the bath-house leaks, if it helps. It's widely held to be a judgment.
    qas_hesht: (the eyelid crosses, slowly) ...You are of that blood. And you say so. Here.
    saffi: I've recently had practice.
  if party brakka
    brakka: A history you can't carve and can't carry, that blows about. And you TRUST it? ...No. Wait. Who reads it? You do. And you're still here. Hm. HM. I'll think about that.
  qas_hesht: There is a trial. For hatchlings, at twelve summers. The Unkept Track. Three dunes. Walk them.
  qas_hesht: Take nothing. Not a grain. Read what is there to read. On the third dune are those who failed it: exiles. They took. Now they keep the last page from all others. Pass them.
  qas_hesht: Come back. Tell me what you read. If it is true, you have a guide. If you took, I will know. The sand tells.
  choice
    "We'll walk it."
      qas_hesht: Yes.
    "A children's trial. Should I be flattered?"
      qas_hesht: Three in ten hatchlings pass. Be whatever you like.
    "And if we fail?"
      qas_hesht: Then you are softskins who failed. The dunes are full of those. They do not keep long.
  * The stone gate at the east end of the camp is open to you.
  quest mq04 60

[npc qas_cairn]
name = A cairn of glass
sprite = char.ghost
face = face.folk.ghost.2
script:
  if qas_cairn_done
    * The cairn stands as you left it. The wind has already smoothed your footprints from around it, all but one.
  else
    * At the crest of the second dune stands a cairn, taller than Corwin, built of lumps of fused glass where lightning has struck the sand. Each lump holds a thread of light. Each is scratched, very small, with a line of Serrak script.
    * They are beautiful. They would fetch a year's wages apiece in the Night Bazaar. There is nobody for a mile in any direction.
    if party brakka
      brakka: Now THAT is a mineral. Lightning-struck, clear as a bell... and written on. Hrm. Written on. That's somebody's tags, that is. You don't take a body's tags.
    if party saffi
      saffi: Fulgurite. Lightning glass. The Athenaeum has one piece, in a locked case, and it's a quarter this size. ...I am putting my hands in my sleeves. Note that I am putting my hands in my sleeves.
    choice
      "Leave it. Take nothing."
        * You walk on. Behind you the cairn sings one low note in the wind, like a finger on a glass rim.
        set qas_cairn_done
      "Read it. Touch nothing."
        * The scratches are names, you think. One to a stone. The lowest are worn almost smooth. The topmost is fresh, and small, as if cut by a small hand.
        * You walk on.
        set qas_cairn_done
        set qas_cairn_read
      "One piece. Who would know?"
        * It is warm. It comes away from the cairn with a small sound, like a word being interrupted.
        give qas_cairn_glass
        set qas_cairn_done
        set qas_took
        if party elowen
          elowen: I would know. I will say nothing more. I have said the whole of it.
        if party corwin
          corwin: (he looks at the glass, and then at you, and then at the horizon, and says nothing at all)

[npc qas_trialkeeper]
name = Zhirr the Exile
sprite = char.serrak
face = face.folk.serrak.5
script:
  if q.mq04 > 60
    qas_trialkeeper: You passed. Go. Do not look at me. I am the part of the lesson that stays behind.
  else
    * Three Serrak hold the crest of the last dune, spears grounded. Their scales are dull with dust. Each wears, on a cord at the throat, a lump of clear glass.
    qas_trialkeeper: Softskins on the Track. So the Elder is that desperate. Or that bored.
    qas_trialkeeper: We took one stone each. Twelve summers old. One stone. Now we stand on the last page for all our lives so no one else may read it. That is the Elder's justice. It is exact.
    choice
      "Stand aside. We've taken nothing." if !qas_took
        qas_trialkeeper: No. I smell that you have not. That makes it worse. Come and pass, then.
      "Stand aside."
        qas_trialkeeper: We do not stand aside. It is the one thing left us to do well.
      "One stone, and this? For life?"
        qas_trialkeeper: It was a name-stone. My own grandmother's. I thought it was pretty. Do not pity me, warm thing. Pass me, or go back.
    battle serrak_exile serrak_exile sand_wraith
    if won
      * Zhirr sits down in the sand, breathing hard, and for the first time looks past you, at the slip-face behind: a long clean slope, ribbed by the wind into line after line after line.
      qas_trialkeeper: There. The last page. Thirty years I have stood with my back to it. Read it for me. I never learned how.
      * The lines are not letters. But standing there with the wind going over, you understand them the way you understand a face.
      * NOTHING HERE IS KEPT. THE WIND TAKES EVERY TRACK. THE WALKING IS THE RECORD. WALK WELL.
      choice
        "It says the walking is the record. Walk well."
          qas_trialkeeper: ...Thirty years. Standing still. On that. (The dry click.) The Elder has a sense of humour after all.
        "It says nothing is kept. That includes grudges."
          qas_trialkeeper: Hh. A softskin reading. But not a stupid one.
        "It says you've been punished enough."
          qas_trialkeeper: It does not say that. But I hear that you did.
      xp 500
      quest mq04 65
      * The way back to the camp is behind you. The Elder is waiting.
    else
      qas_trialkeeper: Go back down. Rest. The dune will be here. So shall I.

[script qas_hesht_grants]
script:
  qas_hesht: You walked it. I heard the sand. What did you read?
  choice
    "Nothing is kept. The walking is the record."
      qas_hesht: Yes.
    "That your archive erases itself, and you let it."
      qas_hesht: Yes. And still we know who we are. Think about that, in your paper city.
    "That Zhirr has stood there long enough."
      qas_hesht: (a long pause) That is not on the dune. ...It may be on the next one. I will have it looked at.
  if qas_took
    qas_hesht: And you carry glass that is not yours. It sings in your pack. Did you think it would not?
    choice
      "I'm sorry. Here. Take it back." if has qas_cairn_glass
        take qas_cairn_glass
        qas_hesht: Returned is not untaken. But it is returned. Most never do. The stone goes back on the cairn. Your track stays crooked. I give you the guide. I do not give you the name of friend.
      "It was one stone."
        qas_hesht: Zhirr said that. Word for word. I give you the guide because I said I would, and I keep what I say. Nothing more. Do not ask my people for anything more.
  else
    qas_hesht: And you took nothing. The cairn is whole. I have counted softskins who passed the cairn with empty hands. Now I can count to one.
    set qas_trial_honour
    rep calligarchy 2
  qas_hesht: Ssevrik. You have the dune-sense and you talk too much. Go with them. It will be good for all of you.
  qas_ssevrik: I talk the right amount, Elder. For three.
  set qas_guide
  xp 300
  if party saffi
    saffi: Thank you, Elder. Truly. I'll have it written into the... no. No, I won't have it written anywhere. I'll just remember it.
    qas_hesht: (the eyelid) Good. That one learns.
  * A hatchling comes through the tent flap at a run, forgets every word it was sent with, and points north.
  * You go out. North, over the dunes, where there should be only sky: a column of smoke, grey-white, leaning a little, thick as a tower. It is a day's march off and you can see it plainly.
  qas_ssevrik: That is not a cook-fire. That is not a caravan. That is a great deal of something very dry.
  if party saffi
    saffi: The oil. The oil in the east court. "Pending". She stayed the order and he's burned it ANYWAY...
  if party corwin
    corwin: Always a procedure. Up. We march through the night.
  quest mq04 70

[npc qas_ssevrik]
name = Ssevrik
sprite = char.serrak
face = face.folk.serrak.0
script:
  if q.mq04 < 60
    qas_ssevrik: You are the softskins with the wax. I am Ssevrik. I read dunes. I am told I also read them aloud, too often. Speak to the Elder. Then perhaps to me.
  elif q.mq04 < 70
    qas_ssevrik: Advice, free. On the Track: the scorpions are deaf, the serpents are not. The wraiths were people. Be civil while you hit them.
  else
    qas_ssevrik: Why are you standing? The smoke is north. I am behind you. I am faster than I look. Everything is.

[npc qas_ssevrik_tomb]
name = Ssevrik
sprite = char.serrak
face = face.folk.serrak.0
script:
  if q.mq04 < 80
    qas_ssevrik_tomb: The door, as promised. You are early for it. Your city is on fire; I would see to that first. The door has waited eleven reigns. It is good at it.
  elif q.mq04 == 80
    qas_ssevrik_tomb: Here it is. I read the way; I do not read doors. That is for the small loud one. Walk up the middle.
  elif q.mq04 < 100
    qas_ssevrik_tomb: I wait here. Serrak do not go under stone. Sand you can dig out of. Advice, free: in there, the mirrors have opinions.
  else
    qas_ssevrik_tomb: So that is a Plume. Smaller than the stories. Everything is. I shall tell the Elder you took one thing, and were given it. It will annoy her. She will have to count to two.

# ================================================================ the fire

[script zah_fire_arrive]
script:
  * The square before the Library is full, and nobody in it is moving.
  * Smoke pours from the east windows. Behind the great doors something is roaring quietly to itself. And four hundred clerks, copyists and readers stand at the fountain's edge with their hands at their sides, looking at a paper nailed to the door.
  * It bears the Calligarch's seal. It is the order of the first of the month.
  zah_registrar: (hoarse) The fire is lawfully set. The order was stayed, but the stay was addressed to the Keeper, and the torches were under the Physician's hand, and he holds that a stay is not a revocation. Which is correct.
  zah_registrar: To extinguish a lawful fire wants a counter-order. We have sent to the Bureau. Window Two is considering it.
  run qas_saffi_forward
  if party saffi
    * Saffi climbs onto the rim of the Scribes' Fountain. She is shaking. She has pushed her hood all the way off.
    saffi: Three things! One! I am Safiya al-Zahir, of the blood of the First Calligarch, and I am giving a counter-order, verbally, NOW!
    saffi: Two! Anyone who wants it in writing can have it in writing AFTERWARDS, in triplicate, I will sign until my hand falls off!
    saffi: Three! BUCKETS!
  else
    "Saffi": (from the rim of the fountain, hood off, shaking) I am Safiya al-Zahir, of the blood, and I am giving a counter-order, NOW! You can have it in writing afterwards! BUCKETS!
  * For one breath, nothing. Then the Registrar, who has not done an unauthorised thing in thirty years, takes off his robe of office, dips it in the fountain, and runs at the doors. And then everybody is moving.
  set qas_fire 1
  if party corwin
    corwin: Two lines! Full buckets up the left, empties down the right! You, with the ledger, PUT IT DOWN, you're a pair of hands now! Move!
  if zah_watch
    * And from inside, against all sense, comes an answering shout. Parviz and his Readers' Watch were on their shift when the oil went up. They have been fighting it with sand-buckets and wet carpets for half an hour, bay by bay, and Ibid is sitting on the catalogue.
    add qas_fire 1
  if qas_trial_honour
    qas_ssevrik: Hss. Three of my kin are at the east gate with the salt-sleds. Sand kills fire better than water. And we owe the one who took nothing. (He whistles, twice, a sound like a blade on a stone.)
    * Within minutes there are Serrak in the square, dragging sleds heaped with sand, saying nothing to anybody, going straight in.
    add qas_fire 1
  if q.zah_arena == 100 and !zah_arena_thrown
    * A roar from the north avenue: Khalid, bare to the waist, with a water-barrel on each shoulder and the whole roster of the Arena behind him rolling more.
    zah_khalid: Forty years I've been carried out of that pit to the sound of this city cheering! Somebody cheer, I'm working!
    add qas_fire 1
  * The line is formed. The east hall is past saving; the dome is not, yet. Brother Sallow is inside: they saw him go in with a censer and a taper, walking, not hurrying. You have time for one thing before you go after him. Perhaps.
  choice
    "Open the Founder's Cistern." if qas_knows_cistern
      * The valve-house is up an iron stair on the Library's flank. You take it three steps at a time.
      if qas_cistern_fixed
        * The new bronze wheel turns as if it had been waiting eleven years for the chance, which it has. Somewhere overhead a sluice bangs open, and forty thousand gallons of the First Calligarch's forethought come down through the ceilings of the lower stacks like the end of a drought.
        if party saffi
          saffi: MIRZA! Somebody find Mirza and tell him! Tell him it WORKS!
        add qas_fire 2
      else
        * The old wheel is green with age. You throw your weight on it. It turns a quarter, shrieks, and comes off in your hands, as Mirza said for eleven years that it would. Above you the cistern sits full and useless. You have lost minutes you did not have.
        add qas_fire -1
    "The copyists in the east room. Get them out first."
      * The east reading room is the worst of it. A dozen junior copyists are at the far end, behind a fallen stack, and not one of them has let go of the book they were working on.
      * You get them out. It costs you your eyebrows and several minutes. They go straight from the door to the bucket line, still clutching the books, and the line is twelve hands longer.
      set qas_copyists_saved
      xp 200
    "No time. Sallow."
      * You go in.
  quest mq04 75
  warp zah_lib_fire A

[npc zah_sallow_fire]
name = Brother Sallow
sprite = char.sallow
face = face.sallow
script:
  * He is standing in the middle of the great hall, under the dome, in the one place the smoke has not reached. He has a censer in one gloved hand and a taper in the other. Around him the shelves are burning gently, like candles on a cake. He is humming.
  zah_sallow_fire: There you are. Mind the floor, it is hot. Sit, if you can find a seat. You must be so tired.
  zah_sallow_fire: I did try the quiet way. A little smoke, a floor at a time; nobody would have felt a thing. One morning the city would simply have woken with nothing to remember, and been so rested. But you would go downstairs.
  if party saffi
    saffi: She STAYED it! The order was stayed!
    zah_sallow_fire: She did. And never revoked it, the dear woman, because she could not bear to say she had been wrong. People will keep hold of the most painful things. That is the whole of my practice.
  choice
    "Put the taper down. Please."
      zah_sallow_fire: "Please." How nice. Nobody says it to me. No, my dear. But thank you.
    "You're not a physician. You're an arsonist with a bedside manner."
      zah_sallow_fire: I have sat by ten thousand beds. Do you know what they all ask for, at the end? Not more. Never more. "Make it stop." I am only the first doctor to listen.
    "I'm going to hurt you now."
      zah_sallow_fire: I know. It is all right. I shall not remember it.
  zah_sallow_fire: Every book in this house is somebody's pain, written down so that it can go on hurting strangers for a thousand years. I am not burning a library. I am lancing one.
  if party corwin
    corwin: I held a line once while men like you did their "kindness" to a village behind me. I've had nine years to think what I should have done instead. Thank you for the second chance.
  if party elowen
    elowen: There was a woman in a glade who spoke as you do, and my mother smiles now and does not know me. Raise that censer and I will put an arrow through the hand that holds it.
  battle brother_sallow noflee
  * The censer rolls away across the tiles, spilling the last of its white smoke, and goes out. Sallow is down on one knee, gloves scorched through, still smiling.
  zah_sallow_fire: Oh, well done. You see? That hurt. And you will carry it. I would have spared you.
  fx shake
  * Overhead a beam lets go. A burning stack comes down across the aisle between you, and the far end of it comes down on Brother Sallow's legs. He does not cry out. He looks at it with mild professional interest.
  zah_sallow_fire: Ah. Now that is a mercy. Go on, my dears. The line needs you. I am quite comfortable.
  choice
    "Get him out. Nobody burns."
      * It takes three of you and it takes too long. He weighs nothing. He thanks you, pleasantly, the whole way to the door, and asks if you are sleeping well.
      set qas_sallow_spared
      add qas_fire -1
      * The Inkguard take him at the steps. Somewhere behind you, in the time it took, another gallery has caught.
    "Leave him. The books can't walk out."
      * You leave him. When you look back from the door the fallen stack has burned through, and there is nobody under it, and no body either: only a pair of bleached gloves, laid neatly side by side.
      set qas_sallow_left
    "Leave him. He chose his fire."
      * You go. Behind you he begins to hum again. When the Inkguard search the hall afterwards they find the stack, and the scorched tiles, and a pair of bleached gloves laid neatly side by side. Nothing else.
      set qas_sallow_left
  run zah_fire_result

[script zah_fire_result]
script:
  warp zah_city 25,21
  time 180
  if qas_fire >= 2
    set library_saved
    * It takes the rest of the day. Bucket by bucket, sled by sled, bay by bay. At some point you realise that the roaring has stopped and what you can hear is four hundred people coughing.
    * The east reading room is gone, and nine bays of the upper gallery. The dome stands. Under it, shelf upon shelf, soot-streaked and steaming and entire: the Great Library of Zahirat.
    if qas_cistern_fixed and qas_knows_cistern
      * In the square an old man with a ring of keys is sitting on the fountain's rim, weeping and laughing, telling anyone who passes that it only wanted a valve-wheel, bronze, one, and that he has the paperwork.
    if zah_watch
      * Parviz comes out last, black to the eyes, with the cat inside his robe. Neither will be parted from the other.
  else
    set library_burned
    tile zah_library 1,1 z
    tile zah_library 2,1 z
    tile zah_library 3,1 %
    tile zah_library 6,1 z
    tile zah_library 9,1 %
    tile zah_library 12,1 z
    tile zah_library 14,1 %
    tile zah_library 15,1 z
    tile zah_library 1,5 %
    tile zah_library 2,5 z
    tile zah_library 4,5 z
    tile zah_library 11,5 z
    tile zah_library 15,5 %
    tile zah_library 1,9 z
    tile zah_library 5,9 z
    tile zah_library 12,9 %
    tile zah_library 14,9 z
    * It takes the rest of the day, and it is not enough. There were too few hands, or too few minutes; afterwards nobody can agree which. A little before sunset the dome goes in, slowly, with a sound like a very large book being closed.
    * What the line saves is what could be carried: some thousands of volumes, heaped on the wet stones of the square, and Keeper Yusra standing over them with the catalogue in her arms.
    if qas_sallow_spared
      * You pulled a man out of that. You would do it again. You count the minutes anyway, and you will go on counting them.
    * Ash falls on Zahirat all night. On each flake, for a moment, there is a word.
  * Toward evening there is a stir at the edge of the square. No litter; no heralds. A woman walking down from the palace, alone, with her sleeves pinned back and soot to the elbow.
  if library_saved
    zah_nasrin: I carried water. From the palace cistern, by the back stair. Nobody recognised me. I was told twice to keep the line moving, and once that I held a bucket like a duchess. It was the best order I have been given in twenty years.
  else
    zah_nasrin: I came down to carry water. I came too late. I was drafting the revocation. I wanted the wording to be right. (She looks at the place where the dome was.) The wording was right.
  run qas_saffi_forward
  if party saffi
    saffi: Aunt.
    zah_nasrin: Do not. Not yet. Let me say it while I am still dirty; I shall not have the courage when I am clean.
    zah_nasrin: I signed it. I read it and I signed it. You came back from the dead and shouted at me in my own hall and you were right, and I gave you seven days when I should have given you the torches.
    if library_saved
      zah_nasrin: And you saved it anyway. With a verbal order. From a fountain. It is the most irregular act of state in the history of the Dominion and I mean to have it entered in the rolls exactly as it happened, including "buckets".
      saffi: (not far from tears, and furious about it) It was three things. I had three things. I didn't get to the third, there wasn't time, the third was going to be very good...
    else
      zah_nasrin: And I have nothing to give you for it but a ruin, and the truth, which I find I can at least still sign.
      saffi: (very quietly) I had a ladder in there. When I was five. I know that's not... it's a stupid thing to think of. I had my own ladder.
      zah_nasrin: (she puts a sooty hand, not at all like a Calligarch, on the back of her niece's cropped head) It is not stupid. I had it made for you.
  else
    zah_nasrin: Safiya. I signed it. I read it, and I signed it, and you were right. Let it be entered in the rolls that the Calligarch said so, in the square, with dirt on her.
  zah_nasrin: The Tomb of the First Calligarch opens to his blood. I am too much a coward to face what he left there. I have just proved it before the whole city. Safiya is not. The door is hers, and whatever is behind it is yours, lamplighter, by my hand and seal.
  if party corwin
    corwin: Ma'am. For what it's worth, from one who's signed a bad order to one who's obeyed one: the day after is the hard part. You get up. You carry the next bucket. That's all there is to it. It's enough.
    zah_nasrin: ...You are the knight of Greywatch. I had the reports. I thought you a cautionary tale. I see I misfiled you.
  rep calligarchy 10
  xp 900
  heal
  * Ssevrik is waiting at the south gate. The Tomb of the First Calligarch is marked on your map: south-east of the city, beyond the dunes.
  quest mq04 80

# ================================================================ the Tomb

[script qas_tomb_open]
script:
  run qas_saffi_forward
  * The door is a single slab of white stone with no handle, no hinge and no seam. Cut across it, at the height of a child's eye, is one line in a hand so old that the letters look like tools.
  if party saffi
    saffi: "Let the one who comes read aloud what I could not." Hm. No keyhole. No glyph-socket. Three things it could be. One: a spoken ward. Two: a blood-ward, in which case, ugh. Three...
    * She has put her palm flat on the stone while she talks, the way one leans on a doorframe. The slab is no longer there. There is a stair going down, and cool air that smells of paper.
    saffi: ...Three, it just knows. That's actually a bit insulting. I had a whole analysis.
    choice
      "Ready?"
        saffi: No. Yes. I've spent my whole life running away from being his blood, and the first door it's ever opened is a tomb. I'd like that noted. Come on.
      "After you, Your Highness."
        saffi: I will set fire to your hat. I have done it before, to better hats.
      "Lamp, eye, hand. Remember."
        saffi: "First the lamp, then the eye, then the hand." Light it, read it, sign it. He had it cut under every statue of himself. Either he was very wise or he was reminding himself. Come on.
  else
    "Saffi": "Let the one who comes read aloud what I could not." No keyhole. Three things it could be...
    * She has put her palm flat on the stone while she talks. The slab is no longer there. There is a stair going down, and cool air that smells of paper.
    "Saffi": ...Or it just knows. I had a whole analysis. Come on. I'm coming with you; it's my ancestor.
  qas_ssevrik_tomb: I wait here. Sand you can dig out of.
  quest mq04 90

[script qas_tomb_r1]
script:
  * A bronze door. Before it, on a pivot, a mirror of polished silver as tall as a man; above, a shaft cut up through the rock lets one blade of daylight fall on the mirror's face. An inscription:
  * "I AM LIT AND MAKE NO LIGHT. I SHOW THE SCHOLAR HIS FACE AND KEEP NONE OF MY OWN. THE VAIN MAN TURNS ME ONE WAY, THE WISE ANOTHER. TURN ME."
  choice
    "Turn the mirror to throw the light on the door."
      * The beam swings across the wall and settles on the bronze. Where it rests, letters wake in the metal: READ ON. The door opens inward without a sound.
      if party saffi
        saffi: The vain man lights himself. The wise one lights the page. He'd have got on with Hesper. They could have been insufferable together.
      xp 250
    "Turn the mirror to face yourself."
      * Your own face, soot and all, lit like a saint's. It is a good face. From the alcoves on either side comes the grinding of stone feet.
      "Mirror guardian": THE VAIN MAN LIGHTS HIMSELF.
      battle mirror_guardian tomb_scarab tomb_scarab
      * Among the rubble the mirror has swung, of its own weight, to face the door. The bronze opens.
    "Cover the shaft. Put the light out."
      * Darkness. Then a dry voice from the alcoves: "HE WHO WILL NOT LIGHT THE LAMP SHALL NOT READ." Stone feet, grinding.
      battle mirror_guardian mirror_guardian
      * When the dust settles the daylight is back on the mirror, and the mirror on the door. The bronze opens.
  set qas_r1

[script qas_tomb_r2]
script:
  * A second door, of black stone. Set into it are three bronze glyph-plates, each as large as a shield: a LAMP, an open EYE, and a HAND holding a pen. Below them: "IN THE ORDER I LEARNED TOO LATE."
  if party brakka
    brakka: Pressure plates. Good work, too, the seams are tight as a miser's tags. Press 'em wrong and something heavy happens. I'd stake my beard on it. Don't ask me the order, I only know it'll be the pompous one.
  choice
    "Lamp. Then the eye. Then the hand."
      * Each plate sinks under your palm with a note like a struck bowl: low, middle, high. Light it. Read it. Then, and only then, sign it. The black door divides.
      if party saffi
        saffi: "The order I learned too late." So he signed things blind too. Eleven reigns of us copying his maxim onto statues, and it was an apology all along.
      xp 300
    "Hand. Then the eye. Then the lamp."
      * Sign, then read, then bring a light to see what you have done. The plates sink; the notes come out sour. From the walls, sand begins to pour, and things in it.
      battle sand_wraith sand_wraith tomb_scarab tomb_scarab
      * The sand drains away. The plates have reset themselves in a different order: lamp, eye, hand. The door divides, as if embarrassed for you.
    "Eye. Then the lamp. Then the hand."
      * To read in the dark, and light the lamp after. The second note is wrong. The floor shivers and gives up what was under it.
      battle glass_serpent glass_serpent sand_wraith
      * The plates reset: lamp, eye, hand. The door divides.
  set qas_r2

[script qas_tomb_r3]
script:
  * The third door is not a door. It is a wall of pigeonholes, floor to roof, thousands of them, and in each a sealed scroll grey with dust. In the middle a space has been left, and in the space a brass tablet:
  * "I HOLD TEN THOUSAND WORDS AND HAVE SAID NONE. OPEN ME AND I BEGIN. CLOSE ME AND I WAIT. I AM WHAT THE CALLIGARCH FEARED MORE THAN FIRE. NAME ME, AND PASS."
  choice
    "A locked library."
      * Nothing happens. Then, from several of the pigeonholes, scrolls unroll themselves, and have teeth.
      battle scroll_mimic scroll_mimic scroll_mimic paper_golem
      * A scroll that was only a scroll falls open at your feet. It is a petition, a thousand years old, about a wall. Its seal has never been broken. The wall of pigeonholes swings back.
    "An unread book."
      * The tablet rings. All down the wall the dust lifts from ten thousand seals at once, and you see that every one of them is whole. Not one of these was ever opened.
      if party saffi
        saffi: Petitions. Look at the dockets: "A widow of Tamar, concerning a well." "The saltmen, concerning wages." These are everything anyone ever asked him for that he never got round to. He had them buried with him.
        saffi: He didn't fear fire. Fire's quick. He feared THESE.
      xp 350
      * The wall of pigeonholes swings back.
    "A grave."
      * "NO," says the brass, in a small dry voice. "A GRAVE HAS BEEN READ TO THE END." The pigeonholes rustle.
      battle scroll_mimic scroll_mimic sand_wraith
      * The wall swings back regardless. You have the feeling of having been marked down.
  set qas_r3

[script qas_tomb_guard]
script:
  * A long gallery, lined on both sides with statues holding polished shields. In each shield, as you pass, your reflection is a step behind you. At the far end the reflections stop, turn, and climb down.
  "Mirror guardian": WHO COMES TO THE PEN COMES THROUGH US. WE HAVE READ YOU. YOU ARE... (a grinding pause) ...WE CANNOT READ THIS ONE.
  "Mirror guardian": IRREGULAR. PROCEED TO REMOVAL.
  if party corwin
    corwin: Even the statues have forms to fill. Behind me. They'll throw back whatever's thrown at them; let me give them something dull to look at.
  battle mirror_guardian mirror_guardian ink_elemental noflee
  * The shields ring on the floor, one after another, and are only bronze. Past the gallery a last stair goes down, and there is light at the bottom of it: not lamplight. The light of very early morning.
  set qas_r4

[npc qas_djinn]
name = The Unread
sprite = char.ghost
face = face.folk.ghost.0
script:
  if plume_dawn
    * A heap of scrolls, each with its seal neatly broken, stacked as if for filing. On the topmost someone has written, in a hurried seventeen-year-old hand: "Granted. S."
  else
    run qas_djinn_scene

[script qas_djinn_scene]
script:
  * The burial chamber is round and bare. In the middle, a plain stone desk. On the desk, a pen-stand; and standing in it, upright, shedding the light of the first minute of morning over everything, a single white feather.
  * There is no body. Where a body would lie, there is paper: a drift of sealed scrolls, waist-deep, filling the chamber from wall to wall.
  * The drift stirs. It rises. Scrolls unroll into arms, four of them; a dozen more wind themselves into a body, a throat, a head. The face is a single sheet, quite blank. When it speaks, it is in ten thousand voices, each of them patient.
  qas_djinn: A PETITIONER. STATE YOUR BUSINESS. YOU WILL BE HEARD IN YOUR TURN.
  qas_djinn: YOUR TURN IS AFTER OURS. WE HAVE BEEN WAITING ELEVEN HUNDRED YEARS.
  choice
    "Who are you?"
      qas_djinn: WE ARE THE WELL AT TAMAR. WE ARE THE WAGES OF THE SALTMEN. WE ARE A BOUNDARY STONE, A STOLEN GOAT, A SON TAKEN FOR THE LEVY. WE ARE EVERYTHING HE WAS ASKED AND DID NOT READ.
    "We've come for the Plume."
      qas_djinn: EVERYONE COMES FOR THE PEN. NO ONE COMES FOR THE POST.
    "I can't be read either. We might get on."
      qas_djinn: (the blank face turns toward you; ten thousand voices falter, for a moment, into perhaps nine thousand) ...NO DOCKET. NO NAME. NO PRIOR CORRESPONDENCE. HOW RESTFUL. STAND ASIDE, BLANK ONE. OUR QUARREL IS WITH THE BLOOD.
  run qas_saffi_forward
  if party saffi
    qas_djinn: YOU. HIS HAND IS IN YOUR HAND. HE SIGNED AND SIGNED AND NEVER BROKE A SEAL OF OURS. AT THE END HE HAD US CARRIED DOWN WITH HIM AND SET HIS PEN ON TOP, AND SAID: LET NONE TAKE IT WHO WILL NOT FIRST ANSWER THESE.
    saffi: All of them? There must be ten thousand!
    qas_djinn: TEN THOUSAND AND FORTY. WE HAVE COUNTED. WE HAVE HAD THE TIME.
    saffi: I can't answer ten thousand petitions! I'm seventeen! I failed Administrative Law! On purpose!
    qas_djinn: THEN YOU ARE AS HE WAS. AND WE SHALL FILE YOU WITH HIM.
  else
    qas_djinn: THE BLOOD IS WITH YOU. HE NEVER BROKE A SEAL OF OURS. HE SAID: LET NONE TAKE THE PEN WHO WILL NOT FIRST ANSWER THESE. TEN THOUSAND AND FORTY. NONE CAN. WE SHALL FILE YOU WITH HIM.
  if party corwin
    corwin: Eleven hundred years' post, and it's angry. Can't say I blame it. Shields!
  if party brakka
    brakka: A grievance with FOUR ARMS! Oh, I like it. I'm going to hit it, mind, but I like it. Counter-argument! Up!
  battle unread_djinn noflee
  * The great shape comes apart into a storm of loose scrolls and settles, slowly, back into a drift. But it is not finished. The paper heaves. The blank face begins to gather itself again out of the heap.
  qas_djinn: WE... ARE STILL... UNREAD. YOU MAY SCATTER US UNTIL THE SUN IS COLD. WE WILL NOT BE ANSWERED BY BEING STRUCK.
  if party saffi
    saffi: No. No, you won't, will you. Wait. Wait! "Let the one who comes read aloud what I could not." It was on the DOOR. Lamp, eye, hand. I've done the lamp, I've been doing the hand all my life, I never once...
    * She picks up the nearest scroll. Her hands are not steady. She breaks the seal: it gives with a tiny dry crack, the first of its kind in this room in eleven hundred years. She reads it. All of it. Then she reads it aloud.
    saffi: "To the Calligarch, from Roshan, a widow of the oasis of Tamar. The Warden has reckoned my husband's share of the east well to have died with him. I have four children and a row of date palms. I ask one dipper's share, until the eldest is grown. I can pay in dates."
    saffi: ...Nobody answered her. She'll have waited and waited, and then she... (She scrubs her face with her sleeve, furiously.) Right. Right.
    saffi: Granted. One dipper's share. No. TWO. And he can keep the dates. Safiya al-Zahir, of the blood, for the Calligarch. I'm writing it on the back. There. Sealed. It's eleven hundred years late and I'm SORRY.
    * The scroll in her hands gives a long breath and lies still. Only paper. And through the whole drift, ten thousand and thirty-nine seals lean, very slightly, toward her.
    qas_djinn: (one voice now; an old woman's, tired, with the desert in it) ...Two dippers. Well. That is handsome. He might have had the dates. They were good dates.
    qas_djinn: You cannot read us all, child.
    saffi: No. But I can have you carried up, every one, and put on my aunt's desk, on top of whatever she's signing. She reads everything. It's the whole of her reputation. And I'll read some too. On the road. I'll take a sack.
    qas_djinn: A sack. (Something like a laugh goes through the paper, a rustle, wall to wall.) Eleven Calligarchs, and the first to answer us is a truant with a sack. TAKE THE PEN, LITTLE BLOOD. IT WAS ONLY EVER A PAPERWEIGHT TO US.
  else
    * Saffi steps past you, picks up the nearest scroll, and breaks the seal: the first in this room in eleven hundred years. She reads it. Then she reads it aloud: a widow of Tamar, asking one dipper's share of a well.
    "Saffi": Granted. Two dippers. It's eleven hundred years late and I'm sorry. And the rest go up to my aunt's desk, every one. She reads everything.
    qas_djinn: (one voice now, an old woman's) Two dippers. That is handsome. TAKE THE PEN, LITTLE BLOOD. IT WAS ONLY EVER A PAPERWEIGHT TO US.
  * The drift settles. On the stone desk the feather stands in its own daybreak. It does not feel like taking it. It feels like being handed something across a counter by a clerk who has, at long last, found your form.
  fx light
  give plume_dawn_item
  set plume_dawn
  xp 1500
  if party elowen
    elowen: It is warm, as the Leaf was. But this one makes me want to tell you things. I think I shall stand a little further from it.
  if party corwin
    corwin: Don't wave it at me, lamplighter. I've a number of things I've been meaning not to say, and I'd like to go on meaning it.
  * By the light of the Plume you see what the dark hid: a narrow stair behind the desk, going straight up. The First Calligarch, it seems, did not care for the long way round either.
  warp qas_tomb_gate A
  run qas_pledge

[script qas_pledge]
script:
  * Daylight; real daylight, flat and white. Ssevrik is where you left him. He is not alone.
  * Drawn up on the sand before the door are forty Inkguard, a litter with its curtains tied back, a Chamberlain holding a parasol at an angle of evident suffering, and, standing well out in front of all of it with dust on her hem, the Calligarch of Qasreth.
  qas_ssevrik_tomb: She walked the last mile. I told her the litter would sink. It would not have. I wished to see if she would.
  zah_nasrin: I could not sit in that hall and wait to be told. I find I have lost the knack of waiting to be told.
  * She sees the Plume. By its light, for a moment, she looks exactly her age, and exactly as tired as she is, and does not seem to mind.
  zah_nasrin: So that is what he kept under the post. ...What was in there, Safiya? What did he leave?
  if party saffi
    saffi: His correspondence. All of it. Unanswered. I've promised it to you. There are ten thousand and thirty-nine and they're coming up the stair this week whether you like it or not.
    zah_nasrin: (a breath that is almost a laugh; the first you have heard from her) Of course it was. Of course it was the post.
  else
    "Saffi": His correspondence. Unanswered. Ten thousand and thirty-nine. I've promised it to you.
    zah_nasrin: Of course it was. Of course it was the post.
  zah_nasrin: {wren} of Hollowmere. Hear the Calligarch, before witnesses, and by that light, since it seems one cannot lie in it.
  zah_nasrin: I took a poisoner for a physician because he promised to make my fear tidy. I signed away the one thing my country is for. A child and a lamplighter and a knight in second-hand mail put it right while I was choosing my words.
  if library_saved
    zah_nasrin: Qasreth owes you its memory. When you send, we come: the Inkguard, the scribes, the caravans, the wells opened along every road you name. Against the white, and whoever holds the knife. I have it here in writing. It is one line. I read it first.
  else
    zah_nasrin: Qasreth owes you what is left of its memory, and I cannot pay in armies: every hand I have is sifting ash for the next year. But you have my word, and my wells, and whatever a shamed old woman with a good pen can do. I have it here in writing. It is one line. It is all I could honestly sign.
  zah_nasrin: And you, niece. There is a room in the palace with your ladder in it. There is a seat beside mine that has had a cushion on it and nobody else for two years. I will not say "you will". I have learned that much this week. I ask.
  if party saffi
    saffi: (a long breath)
    saffi: Three things. One: I love you. I've never said it, it wasn't in the protocol, I'm saying it now while there's a Plume making me. Two: I'm not coming home.
    saffi: Not yet. There's a man with a knife going through the world a page at a time, and I'm quite good at fire, and these idiots would be dead in a week without someone to correct them. I'm keeping count.
    saffi: Three: keep the cushion. I'll want it. Afterwards.
    zah_nasrin: (she has to try twice) ...Then go as what you are. Not a runaway. Safiya al-Zahir, Voice of the Calligarch Abroad. I am inventing the office as I speak. Chamberlain, there will be a form.
    zah_hashim: (faintly) There will be eleven forms, Eminence.
    saffi: Does it come with a hat?
    zah_nasrin: It comes with a stipend, which you will not spend on reagents.
    saffi: I will absolutely spend it on reagents.
    choice
      "We'll bring her back."
        zah_nasrin: See that you do. I have signed death-warrants with a steadier hand than I shall have until then.
      "She's the one who brings us back, mostly."
        zah_nasrin: Yes. I begin to see that. It is a family trait. We are insufferable and we are usually right.
      "I can't promise that. I can promise she won't be alone."
        zah_nasrin: ...That is the first promise anyone has made me this year that I believe. Thank you.
  else
    "Saffi": I love you, Aunt. I'm not coming home. Not yet. Keep the cushion; I'll want it afterwards.
    zah_nasrin: Then go as Safiya al-Zahir, Voice of the Calligarch Abroad. I am inventing the office as I speak. Chamberlain, there will be a form.
    zah_hashim: (faintly) Eleven forms, Eminence.
  if party corwin
    corwin: Voice of the Calligarch. And I made her scrub the pot.
    if party saffi
      saffi: And you'll make me scrub it tomorrow. I checked. The office carries no exemption.
  if party brakka
    brakka: A pledge in ONE LINE? Where's the surety? Where are the witnesses' marks? ...No. No, by that light, I suppose it holds. Ink that can't lie. Hrm. Don't tell Uncle I said it.
  rep calligarchy 15
  gold 1500
  give sovereign_remedy 2
  quest mq04 100
  * The Calligarch's column turns north. She walks beside the litter, not in it, as far as you can see her.
  run plume_check
