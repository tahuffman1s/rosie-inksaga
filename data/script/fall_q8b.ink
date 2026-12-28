# Quire 8: the people of Lamptown and the Forty Houses.

[npc vrs_ysolwe]
name = Ysolwe
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.4
script:
  if q.vrs_tobin_q == 10 and has vrs_upward_water
    vrs_ysolwe: Water from the well-keeper? He is a kind man. He comes and tells the oak about a drought.
    * Ysolwe pours the cup over the roots. The water floats for a moment, then sinks into the pale ground.
    * At first nothing happens. Then a bud appears on the lowest branch and opens.
    take vrs_upward_water
    quest vrs_tobin_q 20
    vrs_ysolwe: One leaf, after two years. Give me a moment with it. I can read leaves, but this writing is strange to me.
  elif q.vrs_tobin_q == 20
    vrs_ysolwe: It is in your people's letters, very small. "T.R. and M.A." "Edda, aged 9." "J. loves nobody, so there." People have carved their names in this oak for three hundred years, and here they all are.
    vrs_ysolwe: The oak remembers your village. Take the leaf to the well-keeper. He will know the names.
    give vrs_oak_leaf
    quest vrs_tobin_q 30
  elif party elowen and !vrs_ysolwe_elowen
    set vrs_ysolwe_elowen
    vrs_ysolwe: ... Elowen Ashbough. You hold your bow-arm too high. I told you that for forty years.
    elowen: I do not know you. Forgive me. But when you spoke, I lowered my arm at once.
    vrs_ysolwe: I was your teacher. Ysolwe Rowanshade, Thornwarden. I was erased the winter the skin-script began to fade. That is why you forgot me.
    elowen: There is a year I cannot remember. I have my first bow, and then I have my warden's oath, and nothing between. I thought it was my own fault.
    vrs_ysolwe: It was not your fault. It was stolen from you. Now, stand so. Elbow DOWN. There. That is better.
    * Elowen holds her arm exactly as she is told. She stands like that for a long time.
    xp 400
  else
    vrs_ysolwe: I sit with the oak. It was erased in a moment, in front of a whole village. It was a great shock for a tree.
    vrs_ysolwe: Nothing fades on this side. The script on my arm is all here, and I can read my whole life. But nobody up there remembers any of it.

[npc vrs_anwen]
name = Anwen Marlow
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  vrs_anwen: You're new here. Did you come from Highcalder? From the Low Wards? I ask everyone.
  vrs_anwen: I'm looking for my little girl. She's seven. She'll be with an old woman who says nobody is missing. And they have a black cat with one white foot that won't come to "puss".
  if q.fal_cat == 100 and !vrs_anwen_told
    choice
      "Tess is alive. She's with her gran and the Queen, on the road to Brindleford. Comma's there too."
        vrs_anwen: ... Say it again. No, don't. I heard you. Oh, thank you.
        vrs_anwen: And Comma! She'll have sat on our doorstep the whole time, waiting. I gave her that name. A comma is little, and it makes you stop.
        if fal_tess_told
          vrs_anwen: And you told Tess there was somebody? Then she'll look for me. She never gives up, that one.
        else
          vrs_anwen: She won't know to miss me. Perhaps that's better for her. I used to sing her a song. I hope she still has it.
        set vrs_anwen_told
        give seed_will
        xp 500
      "I'm sorry. I don't know."
        vrs_anwen: No. Nobody does. I'll ask the next one.
  elif vrs_anwen_told
    vrs_anwen: She's on the road to Brindleford, with a Queen! I've told the whole street.
  else
    vrs_anwen: If you go back up and you see them, don't tell her about me. She wouldn't understand. Just see that she's warm enough.

[npc vrs_hrolda]
name = Hrolda Clausewright
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.0
script:
  vrs_hrolda: I was Keeper of Statute Forty-one of the Wall of Law. It says who must give way when goats use the Underway, and who pays if they do harm. Don't laugh. It settled eleven feuds.
  vrs_hrolda: Then Statute Forty-one was erased. I'd sworn my oath on it. It was stamped on every tag in my beard. So the tags went blank, then my beard, and then the rest of me.
  if party brakka
    brakka: Forty-one's a blank patch on the Wall! I've SEEN it. There's goats all over the Underway and nobody knows whose fault it is. Uncle's been fining them at random!
    vrs_hrolda: Then carve it again, Ironvow. I know it by heart. Clause the first: "A goat is presumed to be going somewhere." Write that down.
    brakka: HA! Got it. I'll put that back on the Wall myself.
  else
    vrs_hrolda: I say the whole statute out loud every morning, so that I won't forget it.

[npc vrs_joss]
name = Joss Pike
sprite = char.sailor
face = face.folk.sailor.3
script:
  vrs_joss: I was bosun of the Merry Blot, out of Port Sable. A fellow in black and white motley came aboard at Corsair's Rest. He bet the captain he could make the bosun disappear. That was me. The captain said, "Done, he's a rotten bosun."
  vrs_joss: They say the captain paid up. By then he'd forgotten he ever had a bosun.
  if party nib
    nib: The motley one. For a bet. Nib knows. He did the same to Nib's village. Forty houses.
    vrs_joss: I'm sorry, little fellow. He laughed at me before he did it. That's what I remember.
    nib: Nib will pay him back for it. Nib has not forgotten.
  else
    vrs_joss: I don't mind being on land. The sea here runs uphill, and I don't trust it.

[npc vrs_watchman]
name = Lamp-watch Brand
sprite = char.guard
face = face.folk.guard.2
script:
  vrs_watchman: This is the west gate. Osric's orders are simple. Everyone who comes in gets soup first, and then a name if they need one.
  if q.mq08 >= 100
    vrs_watchman: The keys have stopped. Did you hear? There was always a sound from the south, like a ring of keys, a long way off. It stopped the night you went down there. That's better, I can tell you.

[npc vrs_children]
name = Children of Lamptown
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  "Girl": We're playing Our Side! That's the world up above. I'm a baker and everybody knows my name. When I come in they say "Morning, Hetty!"
  "Boy": And I come in and I say "Morning, Hetty!"
  "Girl": And that's the game.
  "Boy": It's a good game. We play it for hours.

[npc vrs_turnip_man]
name = Garrow
sprite = char.farmer
face = face.folk.farmer.0
script:
  vrs_turnip_man: Here you plant a turnip leaf-down, and it grows with its root in the air. It took me a year to work that out.
  vrs_turnip_man: They come out white as paper and don't taste of much. Osric says that's as good as a turnip ever gets.

[npc vrs_bride]
name = Maren
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  vrs_bride: I was erased on my wedding morning, on the way to the church. I still have the dress.
  vrs_bride: There's a pool by the south-east lamp. The wells look like windows from this side, so sometimes you can see up through it. I saw him waiting at the church door. After a while he forgot why he was there and went home.
  vrs_bride: He married the miller's girl the next spring. They have three children, and he's happy. I made sure of that.
  choice
    "That must be hard to watch."
      vrs_bride: It was, the first year. I don't look so often now. I teach a class. There were forty children down here, and not one of them could read.
    "You could be angry. Nobody would blame you."
      vrs_bride: Not at him. He never left me. He doesn't even know. I'm angry with the people who did this to us.

[npc vrs_piper]
name = Verse-monger Hale
sprite = char.bard
face = face.folk.bard.2
script:
  vrs_piper: Do you know what else comes down here? Songs. When a line goes missing from a song up there, it ends up here. I collect them.
  vrs_piper: You'll know how this one starts. "Five to write and one to mend, crown the hand that holds the pen."
  vrs_piper: Here's the second verse. "Six to scrape, and one said no: ask them why they laid him low."
  vrs_piper: Somebody up there didn't want that verse sung. There's a third one too, but I only have the last line: "... and both sides of the page be read." I'd give anything for the rest.
  if party nib
    nib: Nib has a song about forty houses and one bell. There is a verse Nib cannot remember.
    vrs_piper: A frog's song, with a bell in it? I heard that one a year ago, heading south-west. The whole verse, too. Follow the fen road.

[npc vrs_steward]
name = Steward Penhallow
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  vrs_steward: I was speaking to Her Highness on the west stair. "Majesty, the council begs that you will ..." Then I was standing in a turnip field.
  vrs_steward: I served the royal household for thirty-four years. Now I can't remember what the council wanted. It was probably about drains.
  choice
    "She's alive, and she's Queen. She got sixty people out."
      vrs_steward: Sixty! And she's safe? Oh, thank you. I have been so worried.
    "She couldn't remember your name. But she knew she'd lost someone."
      vrs_steward: She knew? ... I have looked after her since she could walk. Thank you for telling me.

[script vrs_rub_lamptown]
script:
  * The stone at the corner of the street is older than Lamptown. There is Asteranean carving on it, and somebody has added a line in chalk below. You take a rubbing of both.
  * The old line: "THE ROAD TO THE CITY OF THOSE WHO WILL NOT DIE."
  * The new line, in a child's writing: "we did though. sort of. lis."
  if !vrs_rub_lt_done
    set vrs_rub_lt_done
    add vrs_rubbings 1
    xp 300

# ---- The Second Draft

[npc vrs_innkeeper]
name = Bess Nethercote
sprite = char.innkeeper
face = face.folk.innkeeper.5
script:
  vrs_innkeeper: Welcome to the Second Draft. It's a joke about ale, and a joke about us. Osric laughed at it, so I kept it.
  choice
    "A room, please."
      inn 60
    "Nethercote. Is that a place?"
      vrs_innkeeper: It was a village. The whole place was erased one harvest, even its name on the map. I took the name so that somebody would remember it.
    "I'd like to change who walks with me."
      party
    "Nothing."

[npc vrs_idris]
name = Idris of the Lower Stacks
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.2
script:
  vrs_idris: I was under-librarian of the ninth floor at Zahirat. When the books there went blank, the words came down here. I was holding one of the books, so I came with them.
  vrs_idris: All the lost pages are here. I found them blowing about the streets. I have put four thousand books back on their shelves in the Roll-house.
  if party saffi
    saffi: The words from the Blank Stacks are HERE? All of them? What about my mother's notes on the Second Almanac?
    vrs_idris: The Almanacs are in the west, in an archive full of letters that were never sent. I do not go there. The letters bite. But yes, Lady al-Zahir. Nothing written is ever truly lost. It all comes here.
    saffi: ... He called me Lady al-Zahir, and I didn't even mind.

[npc vrs_card_player]
name = Lucky Odo
sprite = char.thief
face = face.folk.thief.3
script:
  vrs_card_player: I bet a stranger in Port Sable that he couldn't name one thing in this world that lasts. He looked at me and said, "Not you." Then he erased me.
  vrs_card_player: I reckon he lost that bet, though. I'm still here.

[npc vrs_weeper]
name = A man by the hearth
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  * He is crying quietly over his mug.
  vrs_weeper: Don't mind me. I don't know why I'm crying. Osric thinks that when people up there forget to be sad for us, the sadness comes down here instead.
  vrs_weeper: They say there's someone in the far south who hears all of us crying, two thousand years of us. I feel sorry for him.

# ---- shops

[npc vrs_finch]
name = Marrow Finch
sprite = char.merchant
face = face.folk.merchant.3
script:
  vrs_finch: This is Finch and Nobody. I had a partner, but I can't remember him. I only know the sign has room for two names. I've left his half empty, so he can sign it when he comes.
  shop vrs_general

[npc vrs_store_cat]
name = The shop cat
sprite = char.cat
face = face.folk.cat.3
script:
  * A cat is asleep on the flour sacks.

[npc vrs_dunmore]
name = Dunmore
sprite = char.smith
face = face.folk.smith.2
script:
  vrs_dunmore: I was armourer to the Greywatch garrison. Steel takes a better edge on this side. Don't ask me why.
  if party brakka
    brakka: The grain's reversed! You're forging with the fold on the OUTSIDE. That's brilliant! Show me!
    vrs_dunmore: I'll be here all week, won't I?
  shop vrs_armoury_shop

[npc vrs_striker]
name = Striker Wat
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  vrs_striker: I was Faded for a year. I walked a wall at Greywatch and didn't know my own name. Then that clown with the feather erased me, and I woke up here with my memory back.
  vrs_striker: The Redactors think that's the end of you. But being Faded is much worse. Once you're erased, you come here and you're yourself again. Don't tell them that.

# ---- the Roll

[npc vrs_sabel]
name = Quire-clerk Sabel
sprite = char.scholar
face = face.folk.scholar.5
script:
  if q.vrs_roll_q == 0
    vrs_sabel: Name? ... No, wait. You didn't come here the usual way. You're Osric's lamplighter! I have your name already. He put it on the Roll the first day, with "not here yet, thank goodness" beside it.
    vrs_sabel: I've six hundred and twelve on the Roll. Three people are missing from it, and I can't leave my desk. There's a soldier at the Well-foot who can't find his name. There's a child in the Long House who won't say hers. And there's a man in the Long House who has a name and won't give it.
    choice
      "I'll ask them."
        quest vrs_roll_q 10
        vrs_sabel: Don't push them. If they have no name, just find out what they'd like to be called.
      "Why does it matter so much?"
        vrs_sabel: They got rid of us by erasing our names. So I write them down again.
  elif q.vrs_roll_q == 10 and vrs_roll_1 and vrs_roll_2 and vrs_roll_3
    vrs_sabel: The soldier is "of Greywatch", or "Wat". I'll take either. For the child I'll write what you tell me. She can change it when she's older.
    vrs_sabel: And the third? The one who won't tell me his name?
    choice
      "He's called Ilk, and he was a Redactor. He asked me not to say. But he should be on the Roll."
        vrs_sabel: A Redactor? And his own people erased him? ... Well. The Roll doesn't ask what anybody did.
        vrs_sabel: "Ilk, late of the Clean Page. Came through." There. He's one of us now.
        set vrs_ilk_listed
      "He asked to be left off. Leave a line blank for him."
        vrs_sabel: A blank line, on MY Roll? ... No, you're right. It's his name. I'll number the line and leave it for him. That makes six hundred and fifteen.
        set vrs_ilk_blank
    if vrs_leaf_roll
      vrs_sabel: And I've pressed the well-keeper's oak-leaf inside the front cover. I wrote "T.R. and M.A." very small, as he asked.
    quest vrs_roll_q 100
    gold 500
    give clear_lens
    xp 800
    vrs_sabel: Take this lens. I've a spare, and you may need to read some small print.
  elif q.vrs_roll_q == 10
    vrs_sabel: There's a soldier at the Well-foot. The child and the quiet man are in the Long House. Don't push them.
  else
    vrs_sabel: Six hundred and fifteen. I've started a second book. I'm glad they're safe with us, but I wish there weren't so many.

[quest vrs_roll_q]
name = The Roll of Lamptown
kind = side
region = The Verso
level = 31
stage 10 = Three of the erased are not yet on the Roll: a soldier at the Well-foot, and a child and a silent man in Lamptown's Long House. Find out what to call each of them, and tell Quire-clerk Sabel.

[npc vrs_roll_reader]
name = Goodwife Thrup
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  vrs_roll_reader: I come in every day to read my line. "Thrup, Agnes, of Brindleford, came through 3rd of Reaping." I like to see that it's still there.
  vrs_roll_reader: It always is.

# ---- the Long House

[npc vrs_matron]
name = Mother Quince
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  vrs_matron: New people stay here until they're settled. Some remember everything, and some remember nothing at all. We don't ask questions. We give them soup.
  vrs_matron: The little one by the hearth hasn't said a word in a month. The tall man in the corner talks, but he won't tell me his name.

[npc vrs_no_name_child]
name = A small girl
sprite = char.child_f
face = face.folk.child_f.3
script:
  if q.vrs_roll_q == 10 and !vrs_roll_2
    * She is about five. She is drawing on the hearthstone with a burnt stick: a house, a tall person and a small person. She does not look up.
    choice
      "That's a good house. Who lives in it?"
        * She points at the small person, then at herself. Then she points at the tall person, and holds out the stick to you.
        * You draw a third person beside them, holding a lamp. She looks at it carefully, and adds a hat.
        "Small girl": ... Dot.
        * She puts a big black dot at the end of the picture. Perhaps Dot is her name. She seems happy with it.
      "The clerk would like to know what to call you. You don't have to say."
        * She thinks about this for a long time. Then she takes your hand, turns it over, and makes a small black mark on your palm with the burnt stick.
        * It is a dot. She points to it, and then to herself.
    set vrs_roll_2
  else
    * Dot is drawing. There are a lot of houses on the hearthstone now. There is somebody with a lamp beside every one.

[npc vrs_ilk]
name = A man in the corner
sprite = char.redactor
face = face.folk.redactor.2
script:
  if q.vrs_roll_q == 10 and !vrs_roll_3
    vrs_ilk: The clerk wants my name. It's Ilk. Please don't tell her.
    vrs_ilk: You've seen the Redactors. I was one of them for three years. I helped Brother Sallow erase people. I believed him. I thought we were taking away their pain.
    vrs_ilk: Then I asked him where the people went. He smiled, and the next morning I was here. I helped to send some of these people. And they all offered me soup.
    choice
      "Then tell them. They'd want to know."
        vrs_ilk: Would they? ... Perhaps. But I'm not brave enough yet. Don't give her the name.
      "You asked the question. That took courage."
        vrs_ilk: One question, in three years. It isn't much. But thank you.
      "You can't hide it from them for ever."
        vrs_ilk: No. I know. But let me tell them myself, when I'm ready.
    set vrs_roll_3
  elif vrs_ilk_listed
    vrs_ilk: You gave her my name. "Ilk, late of the Clean Page." It's on the Roll now, between a midwife and a goat-thief.
    vrs_ilk: Nobody has said a word about it. The midwife brought me bread. I don't know what to say to her.
  elif vrs_ilk_blank
    vrs_ilk: She left a line for me, with a number and no name. I go and look at it. I'll write my name there soon. Not today.
  else
    vrs_ilk: I carry water for the Long House. Nobody asked me to. It's the least I can do.

[npc vrs_flicker]
name = Flicker
sprite = char.murkin_b
face = face.folk.murkin_b.2
script:
  vrs_flicker: Flicker was a will-o'-wisp! Flicker was grey and floaty and went bob, bob, bob over the mere. Flicker led a tax-man into a bog. Best year of Flicker's life!
  vrs_flicker: Then Flicker went out, pff, and woke up here with legs again. Now Flicker has to walk everywhere.
  if party nib
    nib: This one is from near the Lower Lilies. Nib can tell by how he says "bog".
    vrs_flicker: Lower Lilies! Flicker has a cousin at the Forty Houses. The whole village is down here, south-west, in the dark fen. They have their bell, but it has lost its clapper. They ring it anyway.
    nib: ...
    nib: The Forty Houses. That is Nib's home. ... Nib needs to sit down.
  else
    vrs_flicker: There's a whole Murkin village down in the dark fen, south-west. It has forty houses, and a bell that makes no noise. It's too quiet for Flicker.

# ---------------------------------------------------------------- The Forty Houses

[quest vrs_forty_q]
name = Thirty-nine Houses and a Pond
kind = side
region = The Verso
level = 33
stage 10 = The Forty Houses, a Murkin village erased from the Gloamfen, stand in the dark fen of the Verso. Their bell has lost its clapper, and their song has lost a verse. Plim the bell-keeper thinks the clapper was posted to nobody. Look in the Archive of Unsent Letters.
stage 20 = You have a small bronze clapper, shaped like a tadpole. Take it back to Plim at the Forty Houses.

[npc vrs_plim]
name = Plim the bell-keeper
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if q.vrs_forty_q == 0
    vrs_plim: Hush. Plim is ringing the hour.
    * The Murkin pulls on a rope. The big bell swings, but it makes no sound at all.
    vrs_plim: Lovely tone.
    if party nib
      * Nib has stopped at the edge of the lily-walk, with both hands over his mouth.
      nib: That is the bell. That is OUR bell. Plim. Plim Underleaf, who owes Nib four snails and a button!
      vrs_plim: ... Nibling? Little Nib, who jumped off the bell-frame and broke old Glup's roof? You're so big! You're nearly as big as a small dog!
      nib: Nib is the Greatest Jumper of the Lower Lilies.
      vrs_plim: Up there you're the ONLY jumper of the Lower Lilies. We can hear it when you sing our song. The sound comes down through the water. But you've lost a verse.
      nib: Nib knows. Nib could not remember it. Nib made up something else, so that nobody would notice.
    else
      vrs_plim: Big folk! In the Forty Houses! Mind the lilies. Number Twelve is a pond today, so walk round.
    vrs_plim: The clapper went missing the night we came here. Mother Oolo says the motley one took it. Then he got bored and posted it to nobody. West of here is an Archive. All the letters that never reached anyone end up there.
    vrs_plim: Bring it back, please. Then we can ring the bell and sing the missing verse. We still have the tune. The words will come back when the bell rings.
    quest vrs_forty_q 10
  elif q.vrs_forty_q == 10 and has vrs_bell_clapper
    run vrs_forty_end
  elif q.vrs_forty_q == 20
    run vrs_forty_end
  elif q.vrs_forty_q == 10
    vrs_plim: Go west, to the Archive. Look for a little bronze tadpole, in with the letters.
  else
    vrs_plim: Hush. Plim is ringing the hour.
    * The bell rings one clear note over the dark fen.

[script vrs_forty_end]
script:
  * Plim ties the bronze tadpole inside the bell with a twist of reed. He spits on both hands and pulls the rope.
  * The bell rings, small and bright. The doors of all the lily-houses open at once.
  vrs_oolo: There. THERE! Now, everyone, from the top. And nobody come in early. Sedge, I am looking at you.
  * They all sing. It is a very silly song about a heron who cannot count. Then comes the verse that was lost:
  vrs_sedge: "And if the water takes the town, and if the names go under, / we'll sing it sillier further down, and louder, and with thunder."
  if party nib
    nib: ... That's it. That's the one. "Louder, and with thunder." Mother used to sing that part and bang a pot.
    vrs_oolo: She's at Number Seven, Nibling. She has banged that pot every evening for nine years, in case you could hear it. Go on. And wipe your feet.
    * Nib goes. He does not hop. He walks, quite slowly.
    * After a while, you hear somebody banging a pot at Number Seven, very loudly.
    set vrs_nib_home
    xp 800
  take vrs_bell_clapper
  quest vrs_forty_q 100
  give boots_swift
  give seed_haste
  xp 900
  vrs_plim: Jumping boots, made of heron-leather. We keep them for whoever wins the jumping and becomes mayor. But nobody jumps down here, so you have them.

[npc vrs_oolo]
name = Mother Oolo
sprite = char.murkin_b
face = face.folk.murkin_b.0
script:
  vrs_oolo: We are thirty-nine houses and a pond. We still call it Forty.
  vrs_oolo: The motley one did it for a bet. He stood on the bell-frame and said he could make a whole village vanish, and nobody would notice. Then something laughed and took the bet. We never saw what.
  if dele_dead
    vrs_oolo: Dead? The motley one is dead? ... Well. Mother Oolo is too old to dance. Mother Oolo will tap one foot.
  else
    vrs_oolo: He comes by some nights to look at us. He never stays long. We bore him. Good.

[npc vrs_dab]
name = Dab
sprite = char.murkin_a
face = face.folk.murkin_a.2
move = wander
script:
  vrs_dab: Dab was born down here! Dab has never seen a sky. Mother says it is like the ceiling, but further up.
  vrs_dab: Dab does not believe in it.

[npc vrs_sedge]
name = Sedge
sprite = char.murkin_a
face = face.folk.murkin_a.2
script:
  if q.vrs_forty_q == 100
    vrs_sedge: "Louder, and with thunder!" That is the best part, and Sedge sings it the loudest.
  else
    vrs_sedge: Sedge leads the singing. We have the heron verse, and the eel verse, and the verse about Glup's roof. Then there is one we have forgotten, so we hum it.

[npc vrs_glup]
name = Old Glup
sprite = char.murkin_b
face = face.folk.murkin_b.0
script:
  vrs_glup: Fishing's no good here. The fish swim in the mud and the worms swim in the water. Glup has tried for nine years.
  if party brakka
    brakka: Fishing's not a sport. It's waiting.
    vrs_glup: It's waiting with a STICK.

[npc vrs_wend]
name = Wend
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  vrs_wend: Wend looks after the ropes at Number Twenty-three. When a house drifts off, Wend pulls it back. They always drift south, toward the Deep. Something down there is pulling them.
  if q.mq08 >= 100
    vrs_wend: They've stopped drifting, now that the keys have gone quiet. Wend has nothing to do.
