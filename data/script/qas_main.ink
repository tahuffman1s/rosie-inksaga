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
    * Saffi has been staying back at the camp with the baggage. Now she comes up to join you.
    join saffi

[script tmr_enter]
script:
  if has_writ and q.mq04 == 0
    run qas_begin
    * You left the green fields of Caldermark two days ago. Since then there has been only red sand and a straight road.
    * Now you see palm trees and a blue pool. A man at a desk under an awning looks up at you and frowns.
    if party saffi
      saffi: This is Tamar. Three things. One: don't drink from the pool, use the dippers. Two: they count and measure everything here, even you. Three...
      saffi: And I'm not from here. I'm from the city. If anyone asks. Nobody will ask.
      if party corwin
        corwin: You've gone pale, Saffi.
        saffi: It's the light. Everyone looks pale in this light.
    if party elowen
      elowen: There are so few trees here. And someone has put a number on every one.
    if party brakka
      brakka: Sand. It's just rock that gave up. I don't like it.

[script zah_enter]
script:
  if library_burned and !zah_dome_down
    run zah_dome_falls
  if has_writ and q.mq04 == 0
    run qas_begin
  if q.mq04 == 10
    scene look 25,20
    * You reach Zahirat. The big building in the middle of the city is the Great Library. Its dome is covered in tiles with huge letters on them.
    scene look 2,22
    * At the gate a captain is writing down everything that goes in.
    run qas_saffi_forward
    if party saffi
      scene beside crew_saffi
      * Saffi has pulled her hood up. It is very hot. Nobody else is wearing a hood.
      choice
        "You've gone quiet."
          saffi: I'm saving my breath. It's hot.
        "A hood? In this heat?"
          saffi: I burn easily. I've lived in the north too long.
        "Whatever it is, it can wait."
          saffi: It's waited two years.
      if party corwin
        corwin: I've known men who owed money in a town. They walked in just like that.
        saffi: I don't owe anyone money.
        corwin: I never said you did.
    else
      "Saffi": I'm coming in with you. I'll walk at the back, with my hood up. Don't ask why.
    zah_captain: Halt! We count everyone who comes in. Why are you here? One word, please. The box on the form is small.
    choice
      "The Calligarch."
        zah_captain: That is two words. And she is far above my rank.
      "Plumes."
        zah_captain: Feathers. I'll put you down as poultry traders.
      "Reading."
        zah_captain: (he nearly smiles) Then you've come to the right place.
    zah_captain: A Writ of the Crown of Caldermark. Signed, sealed and dated. Hm. It's all in order.
    zah_captain: The palace is at the top of the city, north of the Library. Follow the avenue east to the fountain, then go up. Most people want to see the Library first. See it soon.
    choice
      "Why soon?"
        zah_captain: Because there is less of it every week. The books are going white, one floor after another. The court physician says it's a sickness. The Calligarch has signed an order for the cure.
        zah_captain: The cure is to burn them. My nephew is a copyist in the east room. But nobody asks me. I just count carts.
      "We'll find our way."
        zah_captain: Everyone does. The streets are numbered.
    quest mq04 20
  elif q.mq04 == 70 and !zah_smoke_seen
    set zah_smoke_seen
    scene look 25,20
    * The Great Library is burning.
    scene look 2,22
    * Ash is falling on the road like snow. A flake of it lands on your sleeve. For a moment you can read a word on it.
    if party saffi
      scene beside crew_saffi
      saffi: That's the Library! No, she stopped the order. I saw her sign the paper! They can't burn it now, it isn't LAWFUL...
    if party corwin
      corwin: Worry about the law later. Run!
    * The Great Library is east along the avenue, north of the fountain.

# ================================================================ the palace

[npc zah_palace_guard]
name = Inkguard of the Door
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.2
script:
  if !has_writ
    zah_palace_guard: The Calligarch only sees visitors on the ninth day of the month. You must ask in writing at the Bureau of Seals.
    zah_palace_guard: Come back when you have a letter with a seal on it.
  elif q.mq04 <= 20
    zah_palace_guard: A Writ of Caldermark. (She reads all of it, front and back.) You may go in. Wait for the Chamberlain to finish before you speak. He takes a while.
  elif q.mq04 == 70 or q.mq04 == 75
    zah_palace_guard: She's gone down to the Library, on foot. I have never seen her go anywhere on foot. Hurry!
  elif q.mq04 >= 80
    zah_palace_guard: You are Lady Safiya's friends. Go in, and Aumra keep you.
  else
    zah_palace_guard: You may go in. Wipe your feet. Those carpets are very old.

[npc zah_hashim]
name = Hashim, Chamberlain of Protocol
sprite = char.noble_m
face = face.folk.noble_m.2
script:
  if q.mq04 <= 20
    zah_hashim: Walk to the edge of the blue carpet and no further. I will announce you. Your papers do not give your titles, so I will have to do it without them.
  elif q.mq04 < 50 and saffi_revealed
    zah_hashim: Lady Safiya, in the hall, in boots! It took me a year to teach her to curtsey. Now she has forgotten it all.
    zah_hashim: I am glad to see her. Please don't tell anyone I said so.
  elif q.mq04 >= 80 and library_saved
    zah_hashim: I carried buckets at the fire, in a ceremonial robe. I have kept the robe.
  elif q.mq04 >= 80 and library_burned
    zah_hashim: I know the right ceremony for a funeral, and for a famine. There isn't one for this. I will have to write it.
  else
    zah_hashim: Her Unblotted Eminence will see you now. You may go up to her.

[npc zah_throne_guard]
name = Inkguard
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.3
script:
  if q.mq04 < 40
    zah_throne_guard: (whispering) Watch the physician's hands. He washes them all the time, even when nobody has touched him.
  elif library_burned
    zah_throne_guard: My post is this hall, so I stayed here. I could see the smoke through the windows.
  else
    zah_throne_guard: It's a better place to work now that the physician is gone.

[npc zah_courtier]
name = Lady Tahmineh
sprite = char.noble_f
face = face.folk.noble_f.2
script:
  if !saffi_revealed
    zah_courtier: The Calligarch's niece left two years ago "to study in the provinces". Nobody will say which provinces. I think she ran away.
  elif q.mq04 < 80
    zah_courtier: She cut her hair! With a knife, by the look of it. I thought the Chamberlain would faint. I haven't had so much fun here since the tax revolt.
  elif library_saved
    zah_courtier: They say Lady Safiya climbed on the fountain and shouted orders at everyone. I wish I had seen it.
  else
    zah_courtier: Nobody at court talks about the Library. We talk about the weather. But there is ash everywhere.

[npc zah_nasrin]
name = Calligarch Nasrin IV
sprite = char.nasrin
face = face.nasrin
script:
  if q.mq04 <= 20
    zah_nasrin: You have not been announced. Go back and come up the carpet properly.
  elif q.mq04 == 30
    zah_nasrin: You may go down to the stacks. You have seven days. I will not take back an order I have signed. But you may show me which stacks are "infected", and what is causing it.
    if party saffi
      zah_nasrin: Safiya. Take a lamp. Take two. You always forgot your lamp.
      saffi: I'm a fire mage, Aunt. I don't need a lamp.
      zah_nasrin: Take two.
  elif q.mq04 == 40
    run zah_censer_scene
  elif q.mq04 >= 50 and q.mq04 < 70
    zah_nasrin: The Serrak do not answer letters, so you must go to them. And {wren}, they respect people who take nothing. Do not let my niece touch anything.
  elif q.mq04 >= 80 and q.mq04 < 100
    if library_saved
      zah_nasrin: Safiya may open the Tomb. I have said so in front of witnesses, and I have put it in writing.
    else
      zah_nasrin: Go to the Tomb. Bring back the Plume that the First Calligarch left there. I need some good news this morning.
  elif q.mq04 >= 100
    if library_saved
      zah_nasrin: When you call, Qasreth will march. I have signed the order. I read it first.
    else
      zah_nasrin: You have my word, and any scribes I can spare from the rebuilding. I am sorry it is not more.
    if party saffi
      zah_nasrin: Safiya. Write to me. I don't want a report. I want a letter.
      saffi: I'll write. I'll tell you three things every time. Numbered.
  else
    zah_nasrin: They tell me the Library is still standing. I would like to hear it from you. Go and look, and then tell me.

[npc zah_sallow]
name = Brother Sallow
sprite = char.sallow
face = face.sallow
script:
  if q.mq04 <= 20
    zah_sallow: A visitor. Do come up the carpet. You look tired, my dear.
  else
    zah_sallow: Below the third floor, hold a cloth over your mouth. It is very quiet down there, and the quiet gets into people.
    zah_sallow: I do hope you find what you are looking for. Then you can stop looking, and rest.

[script zah_throne_scene]
script:
  scene hero 8,5
  zah_hashim: (very loudly) The bearer of a Writ of the Crown of Caldermark! No title given! And some other people!
  * The Calligarch does not look up. She is reading a paper at her desk.
  * A thin man in white robes stands in the shadow to the left of her throne. He is wearing gloves. He smiles at you kindly, like a doctor.
  zah_nasrin: (signing, still not looking up) Caldermark. This is Princess Rosalind's seal, not the King's. So the King is very ill.
  zah_nasrin: I have read your Writ. I read everything that comes to this desk. It asks for free passage, but it does not say why you are here. Why is that?
  choice
    "It's a secret. We've come for the Plume of Dawn."
      zah_nasrin: Then I must disappoint you.
    "I don't know. I'm just a lamplighter."
      zah_nasrin: A lamplighter with a royal seal. Has Caldermark run out of knights?
      if party corwin
        corwin: Nearly, ma'am. There's me.
    "The Plume of Dawn. Where is it?"
      zah_nasrin: You don't waste time in the north, do you?
  zah_nasrin: The Plume is in the Tomb of the First Calligarch. Only someone of his blood can open the door. I am of his blood, but I have not opened it. No Calligarch has. We do not disturb the founder.
  zah_nasrin: And I have a trouble of my own. My Library is dying, one floor at a time.
  zah_sallow: If I may, Eminence. (He does not wait for an answer.) "Dying" is such a sad word. The books are forgetting. The ink fades away. It is quite peaceful to watch.
  zah_sallow: But it spreads. Put a blank page next to a good one, and by morning both are blank. So we must separate the sick books from the healthy ones, and burn the sick ones. Fire is very clean.
  zah_nasrin: Brother Sallow is my physician. He has treated three plague towns near the Pale. I signed the order to burn the lower stacks on the first of the month.
  run qas_saffi_forward
  scene beside crew_saffi 9,5
  * Beside you, Saffi pushes back her hood.
  if party saffi
    zah_nasrin: (she stops writing) ...
    zah_nasrin: Safiya. You cut your hair.
    saffi: Aunt. You've got a new doctor.
    zah_nasrin: You will address me as...
    saffi: He's burning the LIBRARY! I'll be polite when you stop him!
  else
    zah_nasrin: (she stops writing) ...
    zah_nasrin: Safiya. You cut your hair.
    "Saffi": Aunt. You've got a new doctor.
    zah_nasrin: You will address me as...
    "Saffi": He's burning the LIBRARY! I'll be polite when you stop him!
  set saffi_revealed
  * Nobody in the hall moves. The Chamberlain leans on a pillar.
  if party corwin
    corwin: ...Aunt?
    if party saffi
      saffi: Three things. One: yes, she's my aunt. Two: I was going to tell you. Three: no, I wasn't. I was hoping you'd never find out.
    corwin: I've shared a cook-pot with the heir of Qasreth for two months. I made her scrub it.
    if party saffi
      saffi: I'm not the heir. I'm only her niece.
  if party elowen
    elowen: You hid your name from us. Is Safiya the right one to use?
  if party brakka
    brakka: HA! A runaway! I KNEW she argued too well for a commoner. Uncle would hate her. I mean that kindly.
  choice
    "You could have told us."
      if party saffi
        saffi: At the Athenaeum I was just a poor scholar from the south who was good at fire. Nobody bowed. Nobody let me win. Once I got a problem WRONG and a lecturer told me so, in front of everyone! I bought them all cake.
        saffi: I was going to tell you. I was.
      else
        "Saffi": At the Athenaeum nobody bowed to me. Once I got a problem wrong and a lecturer told me so. I bought everyone cake.
    "So that's why you talk like that."
      if party saffi
        saffi: I talk like this because I studied! ...Mostly.
      else
        "Saffi": I talk like this because I studied. Mostly.
    "Later. The Library first."
      if party saffi
        saffi: Yes. Thank you. The Library first.
      else
        "Saffi": Yes. The Library first.
  zah_nasrin: (she lays down her pen) Two years. I questioned the caravans. I had men watch the wells. They sent me a report that you were dead in the Gloamfen. I would not read it.
  zah_nasrin: And now you walk in with a foreign seal and tell me what to do in my own hall.
  if party saffi
    saffi: Someone has to! You've read every word he gave you, I know you have. But did you go down to the stacks and look?
    saffi: Books don't catch diseases. I've set fire to a lot of books by accident, and I know paper. It doesn't forget on its own. Someone is DOING this.
  else
    "Saffi": You've read every word he gave you. But did you go down and LOOK? Paper doesn't forget on its own. Someone is doing this.
  zah_sallow: She is so upset. She has your eyes, Eminence. I could give her something to calm her.
  if party corwin
    corwin: You'll give her nothing, priest. Keep your hands where I can see them.
  zah_nasrin: (she squares the edges of the papers in front of her)
  zah_nasrin: The order is signed. A Calligarch does not take back an order. But it says "the infected stacks", and it does not say which ones those are. I wrote it that way on purpose.
  zah_nasrin: You have seven days, Safiya. Go below, and take your lamplighter. If something else is causing this, bring it up here and put it on my desk. I will look at it.
  zah_sallow: Of course. Let her look. But I would not go below the third floor, my dears. It is much worse there.
  if party saffi
    saffi: (whispering, as you turn to go) She hasn't eaten. She only squares her papers like that when she hasn't eaten.
  * The stair to the Blank Stacks is in the south-west corner of the Great Library.
  quest mq04 30

# ================================================================ the Great Library

[script zah_lib_enter]
script:
  if q.mq04 == 70
    run zah_fire_arrive
  elif q.mq04 == 75
    warp zah_lib_fire A
  elif library_saved and !zah_lib_scorched
    set zah_lib_scorched
    tile zah_library 13,1 z
    tile zah_library 15,1 z
    tile zah_library 14,5 z
    tile zah_library 15,9 z
  elif !zah_lib_seen
    set zah_lib_seen
    * It is cool and dim in here, and very quiet. Hundreds of people are reading. The shelves go all the way up into the dome.
    * It smells of dust, lamp oil and old glue. It smells like the back room of the lamp-house at Hollowmere, where Osric hid his books.
    if party saffi
      saffi: It's called the City of Ten Thousand Scrolls, but there are four hundred thousand books in here. I got my reader's ticket when I was five. I had my own LADDER.
    if party brakka
      brakka: (whispering loudly) It's all ink! One damp winter and you'd lose the lot. ...But it's a fine sight. Don't tell the Moot I said so.
    if party elowen
      elowen: All this paper was trees once. (She puts her hand flat on a shelf.) This was a cedar.

[npc zah_yusra]
name = Keeper Yusra
sprite = char.scholar
face = face.folk.scholar.6
script:
  if q.tmr_overdue == 20 and has tmr_overdue_book
    zah_yusra: From the Office of Overdue Accounts? They never send people, only bills. What is... give me that.
    zah_yusra: "On the Proper Margins of Rivers." Stack Nine, Bay Four. (She turns the pages. They all still have words on them.) But all of Stack Nine went white! I thought this book was gone forever.
    zah_yusra: Forty years overdue. And the fine is... more than the whole town of Saltreach is worth. Oh dear.
    choice
      "The borrower is an old man in Tamar. He's afraid of you."
        zah_yusra: Of me? He saved this book by keeping it. I should thank him.
      "He kept his place with a date-flower."
        zah_yusra: (She finds the flower and leaves it where it is.) Page ninety. There is a joke on this page. I had forgotten it.
      "Please forget the fine."
        zah_yusra: I can do better than that.
    zah_yusra: I am the Keeper, and this is my ruling on Bahram of Tamar. He pays no fine. He must come here and read this book aloud to my copyists, so that they can make ten copies. And tell him the Library says thank you for being late.
    take tmr_overdue_book
    rep calligarchy 3
    xp 200
    quest tmr_overdue 30
  elif q.mq04 < 30
    zah_yusra: Reader's tickets and returned books are at the round desk. If you have lost someone or something, you may talk to me.
    zah_yusra: I'm sorry. Stack Fourteen went white last night. Natural history, from rivers to rust. This morning I picked up a book I have read thirty times. I could not remember what it was about.
    zah_yusra: I look at the white pages and I don't feel that anything is missing. I have to read the catalogue to know what we lost.
  elif q.mq04 == 30
    if party saffi
      zah_yusra: Little Safiya. I knew your walk as soon as you came in. You still stamp your heels.
      saffi: Keeper. I still have a book out. "Elementary Combustions." I've been meaning to...
      zah_yusra: It is two years overdue, and you have scorched it. I looked it up the night they told me you were dead. I wrote out the fine.
    zah_yusra: The Calligarch gave you leave? Good. Take the south-west stair. Parviz will let you by. There are four floors. Below the second, there are bookwyrms, and men in white with censers. They work for the physician. They won't say what they are doing.
    zah_yusra: The physician's men have already put torches and oil in the east court. If there is ever a fire here, orders won't put it out. People will. Remember that.
    if !qas_knows_cistern
      zah_yusra: The Founder built a cistern above the stacks to put out fires. But the wheel that opens it has been broken for years. Ask Mirza, by the door. He will tell you all about it.
      set qas_knows_cistern
  elif q.mq04 == 40
    zah_yusra: A censer! No, don't give it to me, I'd throw it at someone. Take it up to the Calligarch. Put it on her desk, on top of whatever she is signing.
  elif q.mq04 >= 50 and q.mq04 < 70
    zah_yusra: She has stayed the order. That means it is on hold. It is not cancelled. And the oil is still in the east court. I asked them to move it. They say my request is "pending".
  elif q.mq04 >= 80 and library_saved
    zah_yusra: We lost the east reading room and nine bays of the upper gallery. But I remember every title we lost. Ask me one.
    zah_yusra: The copyists are already at work. People are sending back borrowed books from all over the country. Some are very late, but I have cancelled all the fines.
  elif q.mq04 >= 80 and library_burned
    zah_yusra: This is the catalogue. I had it in my arms when I ran out. It lists four hundred thousand books. We have perhaps a tenth of them left.
    zah_yusra: I am going to write to every town, abbey and caravan in Aumeren. I will ask what they borrowed, what they copied and what they remember. We will build the Library again from that.
  else
    zah_yusra: Mind the ash on the stairs.

[script qas_stacks_heart]
script:
  * The fourth floor does not smell of books. It does not smell of anything.
  * Censers hang on long chains between the shelves. Thin white smoke comes out of them. Every book the smoke has touched is blank. A scroll lies open on a stand. As you watch, a line of its ink fades and is gone.
  scene near qas_censer_man
  scene near qas_censer_boy
  * Two men in white robes are looking after the censers. At the end of the aisle lies a bookwyrm as big as a hay-cart. It is eating the blank pages.
  if party saffi
    saffi: The books aren't sick! He's doing it with that SMOKE. He's been poisoning the Library, and then telling everyone it's ill...
    saffi: Three things. One: those are abbey censers. Two: he's been feeding that wyrm to get rid of the pages. Three: I'm going to set fire to something, and this time I mean to.
  else
    * The books are not sick. The smoke is making them blank, and someone put it here on purpose.
  if party corwin
    corwin: I've seen this smoke before, at Greywatch, in the barracks. Men breathed it and forgot where the door was. Cover your faces. Shields up.
  "Censer priest": Hush. The books are resting. You will wake the words, and they were so nearly gone...
  battle censer_priest censer_priest bookwyrm noflee
  scene hide qas_censer_man
  scene hide qas_censer_boy
  * The wyrm falls with a crash, and the white smoke thins. On the nearest shelf, the title of a book slowly comes back.
  give qas_censer
  if party saffi
    scene beside crew_saffi
    saffi: It's still warm. They filed off the maker's mark, but they missed one under the ring. It's a closed eye. That's Morrow's sign, with a line through it. No real abbey uses that.
    saffi: My aunt said she'd look at it if I put it on her desk. I want to see her face.
  if party elowen
    elowen: I have smelt this smoke before, in the glade. They called it kindness there too.
  * A note is pinned to the stand, in neat writing. "Palace stores, east court: forty jars of lamp oil, two hundred torches. For the comfort of the patient."
  quest mq04 40

[script zah_censer_scene]
script:
  scene prop tile.show.censer 7,2 0.9
  * You put the censer on the Calligarch's desk, on top of the paper she is signing. It is still smoking. As you watch, the paper turns completely white.
  zah_nasrin: (she watches it happen) ...
  zah_nasrin: That was the Tamar water-grant. It was four generations old, and I knew it by heart. I... no. I can't remember it now.
  zah_nasrin: Chamberlain. Bring me my physician. Now.
  scene walk zah_hashim 6,3
  zah_hashim: Eminence, Brother Sallow has gone. He left at dawn. He said he had an urgent patient.
  if party saffi
    scene beside crew_saffi
    saffi: Aunt. You read that order. You read every line, I KNOW you did.
    zah_nasrin: I read it twice. He did not trick me, Safiya. I was afraid for the Library, and he said he could fix it. So I signed.
    zah_nasrin: Other Calligarchs signed bad orders because they did not read them. I have no such excuse.
    saffi: ...Thank you for saying so. Mother would have liked to hear that.
    zah_nasrin: Your mother used to write notes in my books, in pencil. They were usually about my mistakes. I was always angry with her for it. I never rubbed one out.
  else
    zah_nasrin: I read that order twice. He did not trick me. I was afraid for the Library, and he said he could fix it. So I signed.
  zah_nasrin: I do not take back an order. But I can stay it, and that puts it on hold. (She writes four lines and seals them.) Nothing will be burned until I have judged the cause. Keeper Yusra will be told within the hour.
  if party corwin
    corwin: On hold isn't stopped, ma'am. That oil is still in your east court. I'd throw it in the river.
    zah_nasrin: It will be moved. There is a procedure for moving palace stores.
    corwin: There's always a procedure. That's what worries me.
  take qas_censer
  scene strike tile.show.censer
  zah_nasrin: Now, your Plume. I said I would not open the founder's door, and I will not. But my niece is also of his blood. If she opens it on her travels, I will not stop her.
  zah_nasrin: The Tomb is beyond the Singing Dunes. The dunes move, so there is no road. Only the Serrak know the way, and they do not answer my letters. I have written eleven.
  if party saffi
    saffi: Did you say "please" in any of them?
    zah_nasrin: I said "The Calligarch requires".
    saffi: So, no.
  zah_nasrin: Their camp is a day south of here, where the sand sings. Go and ask them in person. I am told they respect people who walk a long way and ask for little.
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
    qas_sentinel: This gate leads to the Track. You may not walk it yet. The Elder decides who can.
  elif q.mq04 == 60
    qas_sentinel: The Elder says you may go. Walk the three dunes. Do not hurry. The sand hears it.
  else
    qas_sentinel: You walked it. The gate stays open to you. No softskin has done that before.

[npc qas_hesht]
name = Elder Hesht of the Long Shadow
sprite = char.serrak
face = face.folk.serrak.5
script:
  if q.mq04 < 50
    qas_hesht: You are warm and you talk. Sit, if you must. You may share our fire. You may not cross our dunes.
  elif q.mq04 == 50
    run qas_hesht_asks
  elif q.mq04 == 60
    qas_hesht: You are still here. The Track is to the east. Go.
  elif q.mq04 == 65
    run qas_hesht_grants
  elif q.mq04 == 70 or q.mq04 == 75
    qas_hesht: Your city is burning. Why are you in my tent? Go!
  elif library_burned
    qas_hesht: We saw the smoke for two days. I am sorry for your books.
  else
    qas_hesht: Ssevrik says the softskins stood in a line and passed water from hand to hand. That was good. I did not know your kind could work together like that.

[script qas_hesht_asks]
script:
  * The Elder is very old and sits very still. Only the eyes move.
  qas_hesht: Softskins with a seal. I can smell the wax.
  choice
    "We need a guide to the Tomb of the First Calligarch."
      qas_hesht: Yes. You do.
    "The Calligarch sends her regards. She wrote to you eleven times."
      qas_hesht: (a dry click, perhaps a laugh) Eleven letters. They were good for lighting the fire.
    "Name your price."
      qas_hesht: You have nothing I want.
  qas_hesht: The Tomb is past the dunes. The dunes are our books. The wind writes in the sand, and we read it. Nobody else can.
  qas_hesht: Softskins walk all over the writing. They take the glass for their windows. Your Calligarch's grandfather took forty cartloads of our history to build a bath-house.
  if party saffi
    saffi: That was my great-grandfather. The bath-house leaks, if that helps.
    qas_hesht: (the Elder's eyes close, and open) ...You are of that family. And you tell me so, here.
    saffi: You'd have smelled it.
  if party brakka
    brakka: You write your history in SAND? And it blows about? How can you trust it? ...But you can still read it. Hm. I'll have to think about that.
  qas_hesht: There is a trial. Our young ones take it when they are twelve. It is called the Unkept Track. You must walk three dunes.
  qas_hesht: Take nothing, not even a grain of sand. Read what is written there. On the third dune are exiles, who failed the trial because they took something. They let nobody by. You must get past them.
  qas_hesht: Then come back and tell me what you read. If you are right, I will give you a guide. If you took anything, I will know.
  choice
    "We'll walk it."
      qas_hesht: Good.
    "A trial for children?"
      qas_hesht: Only three in ten children pass.
    "And if we fail?"
      qas_hesht: Then you go home without a guide. If you live.
  * The stone gate at the east end of the camp is open to you now.
  quest mq04 60

[npc qas_cairn]
name = A cairn of glass
sprite = char.cairn
face = face.folk.ghost.2
script:
  if qas_cairn_done
    * The cairn stands as you left it. The wind has covered most of your footprints.
  else
    * On top of the second dune stands a tall cairn. It is made of lumps of glass, where lightning has melted the sand. A thread of light shines in each one, and each has a line of tiny Serrak writing.
    * They are beautiful. One of them would sell for a year's wages in the Night Bazaar. There is nobody else in sight.
    if party brakka
      brakka: Now THAT is good glass. But it's written on. Those are names, like the tags we put on our dead. You don't take those.
    if party saffi
      saffi: Fulgurite! Lightning glass. The Athenaeum has one piece, in a locked case, and it's much smaller than these. ...I'm putting my hands in my sleeves so I don't touch anything.
    choice
      "Leave it. Take nothing."
        * You walk on. Behind you, the wind makes the cairn sing one low note.
        set qas_cairn_done
      "Read it. Touch nothing."
        * You think the scratches are names, one on each stone. The lowest ones are almost worn away. The top one is new, and very small. A child may have cut it.
        * You walk on.
        set qas_cairn_done
        set qas_cairn_read
      "Take one piece. Who would know?"
        * You pull a piece out of the cairn. It is warm.
        give qas_cairn_glass
        set qas_cairn_done
        set qas_took
        if party elowen
          elowen: I would know.
        if party corwin
          corwin: (he looks at the glass, and then at you, and says nothing)

[npc qas_trialkeeper]
name = Zhirr the Exile
sprite = char.serrak
face = face.folk.serrak.5
script:
  if q.mq04 > 60
    qas_trialkeeper: You passed. Go. Do not look at me.
  else
    * Three Serrak with spears stand on top of the last dune. Their scales are dull with dust. Each wears a lump of clear glass on a cord round the neck.
    qas_trialkeeper: Softskins on the Track. The Elder must be desperate. Or bored.
    qas_trialkeeper: We each took one stone from the cairn when we were twelve. Now we must guard the last page all our lives, so that nobody can read it. That is the Elder's punishment.
    choice
      "Stand aside. We've taken nothing." if !qas_took
        qas_trialkeeper: No. I can smell that you have not. But we still have to fight you. Come.
      "Stand aside."
        qas_trialkeeper: No. This is our duty. It is all we have left.
      "You got this for one stone? For life?"
        qas_trialkeeper: It was a name-stone, my own grandmother's. I thought it was pretty. Do not pity me. Fight me, or go back.
    battle serrak_exile serrak_exile sand_wraith
    if won
      scene fall qas_trialkeeper
      * Zhirr drops down in the sand, breathing hard. Then Zhirr looks past you at the side of the dune. The wind has drawn line after line in the sand.
      qas_trialkeeper: There. That is the last page. I have stood with my back to it for thirty years. Read it to me. I never learned how.
      * The lines are not letters. But as you stand there in the wind, you understand them.
      * NOTHING HERE IS KEPT. THE WIND TAKES EVERY TRACK. THE WALKING IS THE RECORD. WALK WELL.
      scene rise qas_trialkeeper
      choice
        "It says the walking is the record. Walk well."
          qas_trialkeeper: ...And I have stood still for thirty years. (The dry click.) So the Elder can make a joke after all.
        "It says nothing is kept. So don't keep a grudge."
          qas_trialkeeper: Hh. That is how a softskin reads it. But it is not stupid.
        "It says you've been punished enough."
          qas_trialkeeper: It does not say that. But thank you.
      xp 500
      quest mq04 65
      * Go back to the camp the way you came. The Elder is waiting.
    else
      qas_trialkeeper: Go back down and rest. I will still be here.

[script qas_hesht_grants]
script:
  qas_hesht: You walked it. I heard the sand. What did you read?
  choice
    "Nothing is kept. The walking is the record."
      qas_hesht: Yes. That is right.
    "That your writing blows away, and you let it."
      qas_hesht: Yes. And we still know who we are. Tell them that in your city of paper.
    "That Zhirr has stood there long enough."
      qas_hesht: (a long pause) That is not written on the dune. ...But I will think about it.
  if qas_took
    qas_hesht: But you carry glass that is not yours. I can hear it singing in your pack.
    choice
      "I'm sorry. Here. Take it back." if has qas_cairn_glass
        take qas_cairn_glass
        qas_hesht: You should not have taken it. But you gave it back, and most never do. The stone will go back on the cairn. You may have your guide. But I do not call you a friend.
      "It was one stone."
        qas_hesht: Zhirr said the same thing. I promised you a guide, so you may have one. Do not ask my people for anything more.
  else
    qas_hesht: And you took nothing. The cairn is whole. You are the first softskins to pass it with empty hands.
    set qas_trial_honour
    rep calligarchy 2
  scene come qas_ssevrik 7,12
  qas_hesht: Ssevrik. You read the dunes well, and you talk too much. Go with them.
  qas_ssevrik: I talk just enough, Elder. For three people.
  set qas_guide
  xp 300
  if party saffi
    saffi: Thank you, Elder. Truly. I'll have it written into the... no. I'll just remember it.
    qas_hesht: Good. That one learns.
  scene come qas_hatchling 9,12
  * The child is too out of breath to speak. It points north.
  warp qas_dunes_camp 6,6
  set qas_smoke_seen
  scene cross qas_ssevrik 7,6 7,6
  scene face hero 6,0
  scene face qas_ssevrik 7,0
  * Far to the north, beyond the dunes, something is burning. It is a day's march away.
  qas_ssevrik: That is not a cook-fire. That is not a caravan. Something very big is burning.
  if party saffi
    scene beside crew_saffi
    saffi: The oil! The oil in the east court! She put the order on hold, and he's burned it ANYWAY...
  if party corwin
    corwin: I knew it. On your feet. We march through the night.
  quest mq04 70

[npc qas_ssevrik]
name = Ssevrik
sprite = char.serrak
face = face.folk.serrak.0
script:
  if q.mq04 < 60
    qas_ssevrik: You are the softskins with the wax seal. I am Ssevrik. I read dunes. They say I talk too much. Speak to the Elder first, then to me.
  elif q.mq04 < 70
    qas_ssevrik: Some advice, for free. On the Track, the scorpions are deaf, but the serpents are not. And the wraiths were people once.
  else
    qas_ssevrik: Why are you standing here? The smoke is in the north. Go! I will be right behind you.

[npc qas_ssevrik_tomb]
name = Ssevrik
sprite = char.serrak
face = face.folk.serrak.0
script:
  if q.mq04 < 80
    qas_ssevrik_tomb: This is the door, as I promised. But your city is on fire. Go there first. The door will wait.
  elif q.mq04 == 80
    qas_ssevrik_tomb: Here it is. I read dunes, not doors. The small loud one must open it. Walk up the middle.
  elif q.mq04 < 100
    qas_ssevrik_tomb: I will wait here. Serrak do not go under stone. If sand falls on you, you can dig yourself out. Some advice, for free: watch the mirrors in there.
  else
    qas_ssevrik_tomb: So that is a Plume. It is smaller than in the stories. I will tell the Elder that you took one thing, and that it was given to you.

# ================================================================ the fire

[script zah_fire_arrive]
script:
  warp zah_city 25,22
  scene cross zah_registrar 26,21 26,21
  scene face hero 25,19
  * The square is full of clerks, copyists and readers. Nobody is moving. They are looking at a paper nailed to the door.
  * It has the Calligarch's seal. It is the order from the first of the month.
  zah_registrar: (hoarse) This fire is legal. The Calligarch put the order on hold, but only the Keeper was told. The Physician had the torches, and he says the order was never cancelled. He is right.
  zah_registrar: We may not put out a legal fire without a counter-order. We have sent to the Bureau for one. Window Two is thinking about it.
  run qas_saffi_forward
  if party saffi
    scene beside crew_saffi 25,24
    scene face hero 25,24
    * Saffi climbs onto the edge of the Scribes' Fountain. She is shaking. She pushes her hood all the way off.
    saffi: Three things! One! I am Safiya al-Zahir, of the blood of the First Calligarch, and I am giving you a counter-order NOW!
    saffi: Two! If anyone wants it in writing, I'll write it AFTERWARDS! I'll sign it as often as you like!
    saffi: Three! BUCKETS!
  else
    scene beside crew_saffi 25,24
    scene face hero 25,24
    "Saffi": (from the edge of the fountain, hood off, shaking) I am Safiya al-Zahir, of the blood, and I am giving you a counter-order NOW! I'll put it in writing afterwards! BUCKETS!
  * The Registrar looks at his paper, then at her. He takes off his robe, dips it in the fountain and runs at the doors.
  scene leave zah_registrar
  scene walk zah_watch_fire_a 24,21
  scene walk zah_watch_fire_b 24,23
  scene walk zah_watch_fire_c 26,21
  * Now everybody is moving.
  set qas_fire 1
  if party corwin
    corwin: Two lines! Full buckets up the left, empty ones down the right! You there, PUT THE LEDGER DOWN and take a bucket! Move!
  if zah_watch
    scene come zah_parviz 26,20
    * It is Parviz, from the Readers' Watch! They were in there when the fire started. They have been fighting it with sand and wet carpets for half an hour. Ibid the cat is sitting on the catalogue. He takes a bucket and goes back in.
    scene leave zah_parviz
    add qas_fire 1
  if qas_trial_honour
    scene cross qas_ssevrik 19,22 22,22
    qas_ssevrik: Hss. Three of my people are at the east gate with salt-sleds. Sand kills fire better than water. And you took nothing from us, so we will help. (He whistles twice.)
    scene cross zah_watch_fire_sled 18,22 22,21
    * The Serrak pull sleds full of sand. They are going straight in.
    add qas_fire 1
  if q.zah_arena == 100 and !zah_arena_thrown
    scene cross zah_khalid 33,22 27,22
    * It is Khalid, with a water-barrel on each shoulder. All the fighters of the Arena are behind him, rolling more barrels.
    zah_khalid: You've cheered me for forty years! Now come and help me carry these!
    add qas_fire 1
  * The line is formed. The east hall is lost, but the dome can still be saved. People saw Brother Sallow go inside with a censer and a taper. You may have time for one thing before you go after him.
  choice
    "Open the Founder's Cistern." if qas_knows_cistern
      scene hero 20,20
      * The valve-house is at the top of an iron stair on the side of the Library. You run up.
      scene shake
      if qas_cistern_fixed
        * The new bronze wheel turns easily. Somewhere above you a gate bangs open. Forty thousand gallons of water pour down through the ceilings of the lower stacks.
        if party saffi
          saffi: MIRZA! Somebody find Mirza and tell him! Tell him it WORKS!
        add qas_fire 2
      else
        * The old wheel is green with age. You push as hard as you can. It turns a little, shrieks, and comes off in your hands, just as Mirza said it would. The cistern is full, and you can't open it. You have lost precious minutes.
        add qas_fire -1
      quest mq04 75
      warp zah_lib_fire A
    "Get the copyists out of the east room first."
      warp zah_lib_fire A
      * The young copyists are trapped in the corner, behind a fallen shelf. They are all still holding their books.
      scene hero 12,13
      scene shake
      set qas_shelf_up
      scene hero 12,12
      * It takes you several goes to lift the shelf, and your eyebrows are gone.
      scene leave zah_watch_copyist_a
      scene hide zah_watch_copyist_b
      * The copyists run straight to the bucket line to help.
      set qas_copyists_saved
      xp 200
      quest mq04 75
    "No time. Go after Sallow."
      quest mq04 75
      warp zah_lib_fire A

[npc zah_sallow_fire]
name = Brother Sallow
sprite = char.sallow
face = face.sallow
script:
  * Sallow holds a censer in one hand and a taper in the other. The shelves are burning all around him. He is humming.
  zah_sallow_fire: There you are. Mind the floor, it is hot. You must be so tired.
  zah_sallow_fire: I did try the quiet way. A little smoke, one floor at a time. Nobody would have felt a thing. One morning the whole city would have woken up with nothing to remember. But you had to go downstairs.
  if party saffi
    scene beside crew_saffi
    saffi: She put the order on HOLD! You had no right!
    zah_sallow_fire: She did. But she never cancelled it. She could not bear to say she had been wrong, the poor woman. I could have taken that pain away too.
  choice
    "Put the taper down. Please."
      zah_sallow_fire: "Please." How nice. Nobody ever says that to me. No, my dear. But thank you.
    "You're not a doctor. You burn things."
      zah_sallow_fire: I have sat with ten thousand dying people. At the end they all say the same thing. "Make it stop." I am only doing what they ask.
    "I'm going to hurt you now."
      zah_sallow_fire: I know. It is all right. I will not remember it.
  zah_sallow_fire: Every book in here is full of somebody's pain. It has been hurting people for a thousand years. When the books are gone, the pain will be gone too.
  if party corwin
    corwin: Men like you did their "kindness" to a village once, while I held the line in front of it. For nine years I've thought about what I should have done. This time I'll do it.
  if party elowen
    elowen: A woman in a glade spoke as you do. Now my mother smiles and does not know me. If you raise that censer, I will shoot you.
  battle brother_sallow noflee
  scene fall zah_sallow_fire
  * The censer rolls away across the floor and goes out. Sallow is down. His gloves are burned through. He is still smiling.
  zah_sallow_fire: Oh, well done. But that hurt you too, didn't it? And you will remember it. I would have spared you that.
  scene behind crew_saffi
  scene hero 8,4
  scene face hero 8,2
  scene shake
  scene fire 7,3 3
  * A beam has broken overhead. A burning bookcase lies between you, and the end of it is on Brother Sallow's legs. He does not cry out.
  zah_sallow_fire: Ah. That is all right. Go on, my dears. They need you out there. I am quite comfortable.
  choice
    "Get him out. Nobody burns."
      scene hide zah_sallow_fire
      scene hero 8,10
      * It takes three of you to carry him, and it takes too long. He thanks you all the way to the door, and asks if you are sleeping well.
      add qas_fire -1
      warp zah_city 25,21
      scene cross zah_sallow_fire 24,21 24,21
      scene cross zah_watch_fire_guard 21,21 23,21
      * The Inkguard arrest him on the steps. While you were carrying him out, another gallery caught fire.
      scene hide zah_sallow_fire
      scene leave zah_watch_fire_guard
      set qas_sallow_spared
    "Leave him. We have to save the books."
      run zah_sallow_gone
      * The bookcase has burned through. There is nobody under it. There is only a pair of white gloves, laid neatly side by side.
    "Leave him. He started this fire."
      * Behind you, he begins to hum again.
      run zah_sallow_gone
      * The humming has stopped. There is nobody under the bookcase. There is only a pair of white gloves, laid neatly side by side.
  run zah_fire_result

[script zah_sallow_gone]
script:
  scene hero 8,10
  scene hide zah_sallow_fire
  scene out
  set qas_sallow_left
  scene prop tile.show.gloves 8,3 0.9
  scene face hero 8,2

[script zah_fire_result]
script:
  if !qas_sallow_spared
    warp zah_city 25,21
  * It takes the rest of the day.
  fx dark
  time until 18
  if qas_fire >= 2
    set library_saved
    fx light
    * At last the roaring stops. The fire is out.
    * The east reading room is gone, and nine bays of the upper gallery. But the dome still stands. The shelves under it are black with soot and dripping wet, and full of books. The Great Library of Zahirat is saved.
    if qas_cistern_fixed and qas_knows_cistern
      scene cross zah_mirza 24,24 24,24
      * Old Mirza is sitting on the edge of the fountain, laughing and crying. He tells everyone who passes that all it needed was one bronze valve-wheel.
    if zah_watch
      scene come zah_parviz 26,20
      * Parviz comes out last, black with soot. He has the cat inside his robe.
  else
    fx light
    * It is not enough. There were too few people and too little time.
    scene shake
    run zah_dome_falls
    set library_burned
    scene cross zah_yusra 27,22 27,22
    scene prop tile.show.books 28,22
    scene prop tile.show.books 29,23
    scene prop tile.show.books 26,23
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
    * A little before sunset, the dome has fallen in. A few thousand books are saved. Keeper Yusra stands over them with the catalogue in her arms.
    if qas_sallow_spared
      * Your arms ache. The man was heavier than he looked, and it took a long time to get him to the steps.
    * Ash falls on Zahirat all night. For a moment you can read a word on every flake.
  scene cross zah_nasrin 33,21 27,21
  * The Calligarch has come down from the palace, alone and on foot. Her sleeves are pinned back, and her arms are black with soot.
  if library_saved
    zah_nasrin: I carried water from the palace cistern, by the back stair. Nobody recognised me. Someone told me I was holding the bucket wrong.
  else
    zah_nasrin: I came down to carry water, but I came too late. I was writing the paper to cancel the order. I wanted the words to be right. (She looks at the place where the dome was.) They were right.
  run qas_saffi_forward
  scene beside crew_saffi 26,21
  if party saffi
    saffi: Aunt.
    zah_nasrin: Wait. I want to say this without notes.
    zah_nasrin: I read that order, and I signed it. You came home and shouted at me in my own hall, and you were right. I gave you seven days. I should have cancelled it at once.
    if library_saved
      zah_nasrin: And you saved the Library anyway. You gave an order from a fountain! It was against every rule we have. I will have it written down exactly as it happened, with the word "buckets".
      saffi: I had three things to say. "Buckets" wasn't even the real third one! The real one was going to be very good...
    else
      zah_nasrin: And now it is gone. That was me.
      saffi: I had a ladder in there when I was five. I know it's a stupid thing to think of now. I had my own ladder.
      zah_nasrin: (she puts a sooty hand on her niece's head) It is not stupid. I had it made for you.
  else
    zah_nasrin: Safiya. I read that order, and I signed it, and you were right. Let everyone here remember that I said so.
  zah_nasrin: The Tomb of the First Calligarch opens to his blood. I am afraid of what he left there. Safiya is not. She may open the door. And the Plume behind it is yours, lamplighter. You have my word and my seal.
  if party corwin
    corwin: Ma'am. I once obeyed a bad order, and you signed one. Eat something. I didn't, for two days, and it was no use to anybody.
    zah_nasrin: ...You are the knight of Greywatch. I read the reports, and I thought badly of you. Is there bread?
  rep calligarchy 10
  xp 900
  heal
  * Ssevrik has gone ahead. The Tomb of the First Calligarch is marked on your map. It is south-east of the city, beyond the dunes.
  quest mq04 80

[script zah_dome_falls]
script:
  set zah_dome_down
  tile zah_city 19,15 z
  tile zah_city 20,15 %
  tile zah_city 21,15 z
  tile zah_city 22,15 z
  tile zah_city 23,15 z
  tile zah_city 24,15 z
  tile zah_city 25,15 %
  tile zah_city 26,15 z
  tile zah_city 27,15 z
  tile zah_city 28,15 z
  tile zah_city 29,15 z
  tile zah_city 30,15 z
  tile zah_city 31,15 %
  tile zah_city 19,16 z
  tile zah_city 20,16 z
  tile zah_city 21,16 z
  tile zah_city 22,16 %
  tile zah_city 23,16 %
  tile zah_city 24,16 z
  tile zah_city 25,16 z
  tile zah_city 26,16 z
  tile zah_city 27,16 %
  tile zah_city 28,16 z
  tile zah_city 29,16 z
  tile zah_city 30,16 %
  tile zah_city 31,16 z
  tile zah_city 19,17 %
  tile zah_city 20,17 z
  tile zah_city 21,17 z
  tile zah_city 22,17 z
  tile zah_city 23,17 z
  tile zah_city 24,17 %
  tile zah_city 25,17 %
  tile zah_city 26,17 z
  tile zah_city 27,17 z
  tile zah_city 28,17 z
  tile zah_city 29,17 z
  tile zah_city 30,17 %
  tile zah_city 31,17 z
  tile zah_city 19,18 z
  tile zah_city 20,18 z
  tile zah_city 21,18 %
  tile zah_city 22,18 z
  tile zah_city 23,18 z
  tile zah_city 24,18 z
  tile zah_city 25,18 z
  tile zah_city 26,18 z
  tile zah_city 27,18 z
  tile zah_city 28,18 %
  tile zah_city 29,18 z
  tile zah_city 30,18 z
  tile zah_city 31,18 z

# ================================================================ the Tomb

[script qas_tomb_open]
script:
  run qas_saffi_forward
  scene hero 7,4
  scene beside crew_saffi 8,3
  scene face crew_saffi 8,2
  scene face hero 8,2
  * The door is one slab of white stone. It has no handle and no keyhole. One line of very old writing is cut across it, low down, where a child could read it.
  if party saffi
    saffi: "Let the one who comes read aloud what I could not." Hm. No keyhole. It could be three things. One: a ward that opens to a word. Two: a ward that wants blood, and ugh. Three...
    * She leans her hand on the stone while she talks.
    set qas_slab
    scene wait 3
    * The slab is gone. Behind it a stair goes down. The air is cool and smells of paper.
    saffi: ...Three, it just knows me. And I had so many ideas to try!
    choice
      "Ready?"
        saffi: No. Yes. I ran away because I didn't want to be his heir, and now I'm opening his tomb. Come on.
      "After you, Your Highness."
        saffi: Call me that again and I'll set fire to your hat.
      "Lamp, eye, hand. Remember."
        saffi: "First the lamp, then the eye, then the hand." Light it, read it, sign it. He had that cut under all his statues. It may help us in there. Come on.
  else
    "Saffi": "Let the one who comes read aloud what I could not." No keyhole. It could be three things...
    * She leans her hand on the stone while she talks.
    set qas_slab
    scene wait 3
    * The slab is gone. Behind it a stair goes down. The air is cool and smells of paper.
    "Saffi": ...Or it just knows me. Come on. I'm coming with you. He's my ancestor.
  qas_ssevrik_tomb: I will wait here. I do not go under stone.
  quest mq04 90

[script qas_tomb_r1]
script:
  * In front of the bronze door stands a tall silver mirror that can be turned. A beam of daylight falls on it from a shaft in the roof. There is some writing:
  * "I AM LIT AND MAKE NO LIGHT. I SHOW THE SCHOLAR HIS FACE AND KEEP NONE OF MY OWN. THE VAIN MAN TURNS ME ONE WAY, THE WISE ANOTHER. TURN ME."
  choice
    "Turn the mirror to shine the light on the door."
      * The light moves across the wall and onto the bronze. Two words appear in the metal: READ ON.
      set qas_r1
      if party saffi
        saffi: The vain man lights himself. The wise one lights the page. Hesper would have liked him.
      xp 250
    "Turn the mirror to face yourself."
      * You see your own face, brightly lit. On both sides of you, stone feet begin to move.
      "Mirror guardian": THE VAIN MAN LIGHTS HIMSELF.
      battle mirror_guardian tomb_scarab tomb_scarab
      set qas_r1
      * The fight has knocked the mirror round to face the door. The bronze door is open.
    "Cover the shaft. Put the light out."
      * It goes dark. A dry voice says: "HE WHO WILL NOT LIGHT THE LAMP SHALL NOT READ." You hear stone feet moving.
      battle mirror_guardian mirror_guardian
      * When the dust settles, the daylight is back on the mirror, and the mirror shines on the door. The bronze door opens.
      set qas_r1

[script qas_tomb_r2]
script:
  * This door is black stone. There are three bronze plates in it: a LAMP, an open EYE, and a HAND holding a pen. Under them is written: "IN THE ORDER I LEARNED TOO LATE."
  if party brakka
    brakka: Pressure plates. Good work, too. Press them in the wrong order and something nasty will happen. Don't ask me which order. He was your Calligarch.
  choice
    "Lamp. Then the eye. Then the hand."
      * You press the plates. Each one rings as it sinks: low, middle, high. Light it, read it, and only then sign it. The black door opens.
      set qas_r2
      if party saffi
        saffi: "The order I learned too late." So he signed things without reading them too! We put his words on all those statues, and he was telling us he was sorry.
      xp 300
    "Hand. Then the eye. Then the lamp."
      * That means you sign first, then read, then light the lamp. It is the wrong order. The plates ring badly. Sand pours out of the walls, and there are things in it.
      battle sand_wraith sand_wraith tomb_scarab tomb_scarab
      set qas_r2
      * The sand drains away. The plates sink by themselves, in the right order: lamp, eye, hand. The door opens.
    "Eye. Then the lamp. Then the hand."
      * You can't read in the dark, before the lamp is lit. The second plate rings badly. The floor shakes, and something comes up out of it.
      battle glass_serpent glass_serpent sand_wraith
      set qas_r2
      * The plates sink by themselves, in the right order: lamp, eye, hand. The door opens.
  set qas_r2

[script qas_tomb_r3]
script:
  * A wall of small shelves is in the way, from floor to roof. There are thousands of sealed scrolls in them, grey with dust. In the middle is a brass plate:
  * "I HOLD TEN THOUSAND WORDS AND HAVE SAID NONE. OPEN ME AND I BEGIN. CLOSE ME AND I WAIT. I AM WHAT THE CALLIGARCH FEARED MORE THAN FIRE. NAME ME, AND PASS."
  choice
    "A locked library."
      * Nothing happens. Then some of the scrolls unroll themselves. They have teeth.
      battle scroll_mimic scroll_mimic scroll_mimic paper_golem
      set qas_r3
      * One real scroll falls open at your feet. It is a letter to the Calligarch, a thousand years old, asking for help with a wall. Nobody had ever broken the seal. The wall of shelves swings back.
    "An unread book."
      * The brass plate rings. The dust lifts from all the scrolls at once. You can see that every seal is whole. Nobody ever opened any of these.
      if party saffi
        saffi: They're petitions! People asking the Calligarch for help. "A widow of Tamar, about a well." "The saltmen, about wages." He never read them. He had them buried with him.
        saffi: He wasn't afraid of fire. He was afraid of THESE.
      xp 350
      set qas_r3
      * The wall of shelves swings back.
    "A grave."
      * "NO," says the brass plate. "A GRAVE HAS BEEN READ TO THE END." The scrolls begin to move.
      battle scroll_mimic scroll_mimic sand_wraith
      set qas_r3
      * The wall of shelves swings back anyway.
  set qas_r3

[script qas_tomb_guard]
script:
  scene hero 9,7
  * Statues with shiny shields stand on both sides. You can see yourself in the shields, but your reflections are one step behind you. Then they stop, turn round and climb out.
  "Mirror guardian": WHO COMES TO THE PEN MUST PASS US. WE HAVE READ YOU. YOU ARE... (a grinding pause) ...WE CANNOT READ THIS ONE.
  "Mirror guardian": THIS IS AGAINST THE RULES. YOU WILL BE REMOVED.
  if party corwin
    corwin: Get behind me. They'll throw back whatever you throw at them, so be careful with your magic.
  battle mirror_guardian mirror_guardian ink_elemental noflee
  * The shields fall to the floor and are only bronze. A last stair goes down. There is light at the bottom, like early morning.
  set qas_r4

[npc qas_djinn]
name = The Unread
sprite = char.ghost
face = face.folk.ghost.0
script:
  run qas_djinn_scene

[npc qas_letters]
name = A heap of scrolls
sprite = char.scrolls
face = face.folk.ghost.0
script:
  * There is a heap of scrolls here, with their seals broken. On the top one someone has written in a hurry: "Granted. S."

[script qas_djinn_scene]
script:
  * There is a plain stone desk, and beside it a single white feather that fills the room with morning light. It is the Plume of Dawn.
  * There is no body. There are sealed scrolls everywhere. A great many of them have gathered into a body with four arms and a head. The face is a blank sheet of paper. It speaks with ten thousand voices.
  qas_djinn: A PETITIONER. SAY WHAT YOU WANT. YOU MUST WAIT YOUR TURN.
  qas_djinn: YOUR TURN IS AFTER OURS. WE HAVE BEEN WAITING ELEVEN HUNDRED YEARS.
  choice
    "Who are you?"
      qas_djinn: WE ARE THE WELL AT TAMAR. WE ARE THE WAGES OF THE SALTMEN. WE ARE A STOLEN GOAT, AND A SON TAKEN FOR THE ARMY. WE ARE ALL THE LETTERS HE DID NOT READ.
    "We've come for the Plume."
      qas_djinn: EVERYONE COMES FOR THE PEN. NO ONE COMES FOR THE LETTERS.
    "Nobody can read me either."
      qas_djinn: (the blank face turns to you) ...NO. YOU HAVE NO NAME WE CAN READ. STAND ASIDE, BLANK ONE. WE ARE ANGRY WITH HIS FAMILY, NOT WITH YOU.
  run qas_saffi_forward
  if party saffi
    qas_djinn: YOU. YOU ARE OF HIS BLOOD. HE NEVER OPENED ONE OF US. WHEN HE DIED HE HAD US BROUGHT DOWN HERE, AND PUT HIS PEN ON TOP. HE SAID: WHOEVER TAKES IT MUST FIRST ANSWER THESE.
    saffi: All of them? There must be ten thousand!
    qas_djinn: TEN THOUSAND AND FORTY. WE COUNTED.
    saffi: I can't answer ten thousand petitions! I'm twenty-two! I failed Administrative Law! On purpose!
    qas_djinn: THEN YOU ARE LIKE HIM. AND YOU WILL STAY DOWN HERE WITH HIM.
  else
    qas_djinn: ONE OF HIS BLOOD IS WITH YOU. HE NEVER OPENED ONE OF US. HE SAID: WHOEVER TAKES THE PEN MUST FIRST ANSWER THESE. THERE ARE TEN THOUSAND AND FORTY. YOU CANNOT. YOU WILL STAY DOWN HERE WITH HIM.
  if party corwin
    corwin: Eleven hundred years without an answer. I'd be angry too. Shields up!
  if party brakka
    brakka: A complaint with FOUR ARMS! I like it. I'm still going to hit it. Up!
  battle unread_djinn noflee
  scene fall qas_djinn
  * The great shape falls apart into loose scrolls. But it is not finished. The paper moves, and the blank face begins to form again.
  scene rise qas_djinn
  qas_djinn: WE... ARE STILL... UNREAD. YOU CAN SCATTER US FOR EVER. HITTING US IS NOT AN ANSWER.
  if party saffi
    scene beside crew_saffi
    saffi: No. It isn't, is it? Wait. Wait! "Let the one who comes read aloud what I could not." It was on the DOOR! We have to READ them!
    * She picks up the nearest scroll. Her hands are shaking. She breaks the seal and reads it all. Then she reads it aloud.
    saffi: "To the Calligarch, from Roshan, a widow of Tamar. My husband is dead, and the Warden has taken his share of the east well. I have four children and a row of date palms. I ask for one dipper of water a day, until the eldest is grown. I can pay in dates."
    saffi: ...Nobody answered her. She must have waited and waited, and then she... (She wipes her face with her sleeve.) Right.
    saffi: Granted. One dipper. No, TWO. And she can keep her dates. Signed, Safiya al-Zahir, of the blood, for the Calligarch. I'm writing it on the back. There. It's eleven hundred years late and I'm SORRY.
    * The scroll in her hands lies still. It is only paper now. All the other scrolls turn a little toward her.
    qas_djinn: (one voice now, a tired old woman's) ...Two dippers. Thank you. That is generous. They were good dates.
    qas_djinn: You cannot read us all, my dear.
    saffi: No. But I can have you all carried up and put on my aunt's desk. She reads everything. And I'll read some too, on the road. I'll take a sack.
    qas_djinn: A sack. (The paper rustles. It may be laughing.) ELEVEN CALLIGARCHS, AND YOU ARE THE FIRST TO ANSWER US. TAKE THE PEN, SAFIYA. WE NEVER WANTED IT.
  else
    scene beside crew_saffi
    * Saffi picks up the nearest scroll and breaks the seal. She reads it aloud. It is from a widow of Tamar, who asks for one dipper of water a day from a well.
    "Saffi": Granted. Two dippers. It's eleven hundred years late and I'm sorry. The rest are going up to my aunt's desk. She reads everything.
    qas_djinn: (one voice now, an old woman's) Two dippers. That is generous. TAKE THE PEN. WE NEVER WANTED IT.
  scene fall qas_djinn
  * The scrolls lie still. You take the shining feather.
  fx light
  give plume_dawn_item
  set plume_dawn
  xp 1500
  if party elowen
    elowen: It is warm, as the Leaf was. But this one makes me want to tell the truth. I will stand a little further away.
  if party corwin
    corwin: Don't wave it at me, lamplighter. There are things I'd rather not say out loud.
  * By the light of the Plume you see a narrow stair behind the desk. It goes straight up to the door.
  if night
    time until 8
  warp qas_tomb_gate 8,4
  run qas_pledge

[script qas_pledge]
script:
  scene cross zah_nasrin 8,7 8,7
  scene cross zah_hashim 6,8 6,8
  scene cross zah_watch_fire_guard 6,12 6,12
  scene cross qas_watch_guard 10,12 10,12
  scene face hero 8,7
  * Ssevrik is waiting where you left him, but he is not alone. The Chamberlain looks unhappy. In front of the Inkguard stands the Calligarch of Qasreth, with dust on her robe.
  qas_ssevrik_tomb: She walked the last mile. I told her the litter would sink in the sand. It would not. I wanted to see if she would walk.
  zah_nasrin: I could not sit in that hall and wait for news.
  * She sees the Plume. In its light every line on her face shows.
  scene beside crew_saffi
  zah_nasrin: So that is the Plume. ...What was in there, Safiya? What did he leave?
  if party saffi
    saffi: His letters. Ten thousand and thirty-nine petitions that he never answered. I promised that you'd read them. They're coming up the stair this week.
    zah_nasrin: (she almost laughs) Of course. So that is what he was ashamed of.
  else
    "Saffi": His letters. Ten thousand and thirty-nine petitions that he never answered. I promised that you'd read them.
    zah_nasrin: Of course. So that is what he was ashamed of.
  zah_nasrin: {wren} of Hollowmere. Hear me, all of you. The light of this Plume lets nobody lie.
  zah_nasrin: I let a poisoner be my physician, because I was afraid and he promised to help. I signed an order to burn our books. You and Safiya and your friends put it right, while I sat and wrote papers.
  if library_saved
    zah_nasrin: You saved our Library. So when you call, Qasreth will come. You will have the Inkguard, the scribes, the caravans, and water from every well on your road. We will stand with you against the Pale. I have it here in writing. It is one line, and I read it first.
  else
    zah_nasrin: You tried to save our Library. I can't send you an army, because we need everyone to rebuild. But you have my word, and water from our wells, and any help I can give. I have it here in writing. It is one line, and I read it first.
  zah_nasrin: And you, niece. Your ladder is in a room at the palace. The seat beside mine has been empty for two years. I will not order you to come home. I am asking you.
  if party saffi
    saffi: Three things. One: I love you. I've never said it before, and the Plume is making me say it now. Two: I'm not coming home.
    saffi: Not yet. There's a man with a knife who is cutting pages out of the world. I'm good at fire, and my friends need me.
    saffi: Three: keep my seat. I'll want it afterwards.
    zah_nasrin: (she has to try twice) ...Then you will not go as a runaway. You are Safiya al-Zahir, Voice of the Calligarch Abroad. I have just invented the title. Chamberlain, there will be a form.
    zah_hashim: (faintly) There will be eleven forms, Eminence.
    saffi: Do I get a hat?
    zah_nasrin: You get money. Do not spend it on things that explode.
    saffi: I will absolutely spend it on things that explode.
    choice
      "We'll bring her back."
        zah_nasrin: Please do. I will worry until then.
      "She's usually the one who brings us back."
        zah_nasrin: Yes. I can believe that.
      "I can't promise that. But she won't be alone."
        zah_nasrin: ...I believe you. Thank you.
  else
    "Saffi": I love you, Aunt. I'm not coming home yet. Keep my seat. I'll want it afterwards.
    zah_nasrin: Then go as Safiya al-Zahir, Voice of the Calligarch Abroad. I have just invented the title. Chamberlain, there will be a form.
    zah_hashim: (faintly) Eleven forms, Eminence.
  if party corwin
    corwin: Voice of the Calligarch. And I made her scrub the pot.
    if party saffi
      saffi: And you'll make me scrub it tomorrow. I know you.
  if party brakka
    brakka: A pledge in ONE LINE? Where are the witnesses' marks? ...But she can't lie in that light, so I suppose it holds. Don't tell Uncle I said so.
  rep calligarchy 15
  gold 1500
  give sovereign_remedy 2
  * The Calligarch turns north. She sends the litter home empty, and walks.
  scene leave qas_watch_guard
  scene hide zah_hashim
  scene leave zah_nasrin
  scene hide zah_watch_fire_guard
  quest mq04 100
  run plume_check
