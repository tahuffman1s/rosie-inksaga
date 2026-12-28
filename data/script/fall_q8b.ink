# Quire 8: the people of Lamptown and the Forty Houses.

[npc vrs_ysolwe]
name = Ysolwe
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.4
script:
  if q.vrs_tobin_q == 10 and has vrs_upward_water
    vrs_ysolwe: Water from the well-keeper. He is a courteous man. He talks to the oak about a drought; I believe it enjoys him.
    * Ysolwe pours the cup at the root. The water hesitates, as it does here, and then goes down into the pale ground as if it had remembered which way down was.
    * For a long moment, nothing. Then, on the lowest bough, a bud. It opens like a hand.
    take vrs_upward_water
    quest vrs_tobin_q 20
    vrs_ysolwe: One leaf. In two years, one leaf. Give me a moment with it. I was taught to read leaves before I was taught to read faces.
  elif q.vrs_tobin_q == 20
    vrs_ysolwe: It is not leaf-script. It is your people's letters, cut small. "T.R. and M.A." "Edda, aged 9." "J. loves nobody, so there." A tree that has been carved for three hundred years, giving the knives back.
    vrs_ysolwe: The oak did not forget the village. The village is written in the oak. Take it to the well-keeper. He will know the initials.
    give vrs_oak_leaf
    quest vrs_tobin_q 30
  elif party elowen and !vrs_ysolwe_elowen
    set vrs_ysolwe_elowen
    vrs_ysolwe: ... Ashbough. Elowen Ashbough. You have your bow-arm too high. I told you that for forty years.
    elowen: I do not know you. Forgive me. I know that I should. My arm came down when you spoke. It knew the voice before I did.
    vrs_ysolwe: I was your teacher. Ysolwe Rowanshade, Thornwarden. I went out of the Wald the winter the script began to fade, and I went all at once. You would not have noticed a gap. That is how it is done.
    elowen: There is a year I cannot account for. I have my first bow and I have my warden's oath, and nothing between. I thought I had been careless with my own life.
    vrs_ysolwe: You were not careless. You were robbed. Stand so. Elbow DOWN. There. Now you have had one lesson twice; few can say it.
    * Elowen does not weep. She corrects her stance, exactly, and holds it a good deal longer than she needs to.
    xp 400
  else
    vrs_ysolwe: I sit with the oak. It was erased whole, in an instant, in front of a village. That is a great shock for a tree. They are accustomed to going slowly.
    vrs_ysolwe: My own script is all here, shoulder to wrist. Nothing fades, on this side. I can read my whole life and there is no one above who could read a line of it.

[npc vrs_anwen]
name = Anwen Marlow
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  vrs_anwen: You're new through. From Highcalder? The Low Wards? I ask everyone. I ask the ones who can't answer, too; it does no harm.
  vrs_anwen: A little girl, seven. And an old woman who'll say there's nobody missing. And a black cat with one white foot that won't come to "puss".
  if q.fal_cat == 100 and !vrs_anwen_told
    choice
      "Tess. She's alive. She's with her gran and the Queen, on the road to Brindleford. Comma too."
        vrs_anwen: ... Say it again. No. Don't. I heard it. I only want to have it twice.
        vrs_anwen: Comma. That cat sat on a doorstep, didn't she? She'd have sat there till the world ended. I named her for it. Little, and makes you stop.
        if fal_tess_told
          vrs_anwen: And you told Tess there was somebody. That there was a door, and a song. Then she'll look. She's a looker, that one. She'll wear her gran down in a week.
        else
          vrs_anwen: She won't know to miss me. That's a mercy. I keep telling myself it's a mercy. There's a song I sang her; she'll have it and not know where from. It'll do. A song is a sort of mother, if it's all there is.
        set vrs_anwen_told
        give seed_will
        xp 500
      "I'm sorry. I don't know."
        vrs_anwen: No. Nobody does. I'll ask the next one.
  elif vrs_anwen_told
    vrs_anwen: On the road to Brindleford, with a Queen. I've told the whole street. I've told the oak.
  else
    vrs_anwen: If you go back up, and you see them: don't say my name. They'd only look at you. Just see whether she's warm enough.

[npc vrs_hrolda]
name = Hrolda Clausewright
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.0
script:
  vrs_hrolda: I was Keeper of Statute Forty-one of the Wall of Law: "On the right of way of goats upon the Underway, and the liability of their owners." Don't laugh. Eleven feuds were settled by it.
  vrs_hrolda: They erased the statute. I had sworn by it; it was stamped on every tag in my beard. So the tags went blank, and then the beard, and then the rest of me, in that order. I'd like it noted I went by due process.
  if party brakka
    brakka: Forty-one's a blank patch! I've SEEN it. There's goats all over the Underway and nobody knows whose fault it is. Uncle's been fining them at random!
    vrs_hrolda: Then carve it again, Ironvow. I have it by heart; I AM it. Clause the first: "A goat is presumed to be going somewhere." Write that down.
    brakka: HA! Written. I'll have it back on that wall if I have to hold the chisel in my teeth. A law's not gone while somebody can still recite it at you.
  else
    vrs_hrolda: I recite it every morning. A statute is not gone while somebody can still be tiresome about it.

[npc vrs_joss]
name = Joss Pike
sprite = char.sailor
face = face.folk.sailor.3
script:
  vrs_joss: Bosun of the Merry Blot, out of Port Sable. A fellow in black and white motley came aboard at Corsair's Rest and bet the captain he could make the bosun disappear. Captain says, "Done, he's a rotten bosun."
  vrs_joss: I'm told the captain paid up. Cheerful. Never knew what he'd lost; reckoned he'd been short a bosun for years.
  if party nib
    nib: The motley one. For a wager. Nib knows this joke. Nib knows forty houses of this joke.
    vrs_joss: Then you'll know the worst of it's not the going. It's that he laughed first. Like he'd already heard how it came out.
    nib: Nib is keeping a list of things to take from that one. It began with a button. It has got longer.
  else
    vrs_joss: I don't mind the dry land. I mind that the sea here runs uphill. A man can't trust a tide that climbs.

[npc vrs_watchman]
name = Lamp-watch Brand
sprite = char.guard
face = face.folk.guard.2
script:
  vrs_watchman: West gate. Osric's standing order: nobody comes through that gate without being offered soup and a name. In that order. He says a person can do without a name for an hour but not without soup.
  if q.mq08 >= 100
    vrs_watchman: The keys stopped. Did you hear? All my time here there's been a sound from the south like a ring of keys, a long way off. The night you went down, it stopped. Half the town sat up.

[npc vrs_children]
name = Children of Lamptown
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  "Girl": We're playing Recto. I'm a baker and everybody knows my name and when I come in they say "Morning, Hetty!"
  "Boy": And I come in and I say "Morning, Hetty!"
  "Girl": And that's the game.
  "Boy": It's a good game. We play it for hours.

[npc vrs_turnip_man]
name = Garrow
sprite = char.farmer
face = face.folk.farmer.0
script:
  vrs_turnip_man: You plant the turnip leaf-down and it grows up into the ground. Took me a year to work that out. First crop, I'd a field of roots waving about in the air like fools.
  vrs_turnip_man: They come out white as paper and taste of something you nearly remember. Osric says that's as good as a turnip ever gets on either side.

[npc vrs_bride]
name = Maren
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  vrs_bride: I went on my wedding morning. Between the house and the church. I've the dress yet.
  vrs_bride: There's a pool by the south-east lamp where you can see up, if the light's right: the wells are windows from this side. I watched him stand at the church door a while, looking as though he'd forgotten his hat. Then he went home.
  vrs_bride: He married the miller's girl the next spring. They've three. He's happy. I checked very carefully. I'd have known if he wasn't; I was going to marry him.
  choice
    "That must be hard to watch."
      vrs_bride: The first year. Now it's like a tale I'm fond of. I don't look so often. I've a class to teach; forty children down here and not one could read.
    "You could be angry. Nobody would blame you."
      vrs_bride: At who? Him? He never jilted me. He was robbed of a wife and doesn't know there's a hole in his pocket. No. I'm angry at the knife. I keep it sharp for that.

[npc vrs_piper]
name = Verse-monger Hale
sprite = char.bard
face = face.folk.bard.2
script:
  vrs_piper: You know what else comes through? Verses. Every song up there with a line gone missing, every rhyme that stops short: the rest of it is down here, blowing about the streets. I collect them.
  vrs_piper: Here's one you'll know the top of. "Five to write and one to mend, crown the hand that holds the pen."
  vrs_piper: "Six to scrape, and one said no: ask them why they laid him low."
  vrs_piper: That's the verse somebody didn't want sung. There's a third. I've only the last line of it: "... and both sides of the page be read." I'd give my teeth for the rest.
  if party nib
    nib: Nib has a song with forty houses in it and one bell. There is a verse Nib cannot find. Nib has looked under everything.
    vrs_piper: A frog's song, with a bell? Marsh-tune, goes up at the end like a question? It blew through here a year back, heading south-west. Whole verse, in one piece. Follow the fen road.

[npc vrs_steward]
name = Steward Penhallow
sprite = char.noble_m
face = face.folk.noble_m.0
script:
  vrs_steward: I was in the middle of a sentence. To Her Highness, on the west stair. "Majesty, the council begs that you will ..." and then I was standing in a turnip field with my mouth open.
  vrs_steward: Thirty-four years in the royal household and I shall never know what the council begged. It is maddening. It was probably about drains.
  choice
    "She's alive. She's Queen. She got sixty people out."
      vrs_steward: Sixty. By the drains, I'll be bound. Ha! Then the sentence did not matter, and I am the happiest unfinished man on either side of the page.
    "She couldn't remember your name. She knew she'd lost someone."
      vrs_steward: She noticed the gap. ... Do you know, in thirty-four years, that is the nearest that child has ever come to a compliment. I shall treasure it.

[script vrs_rub_lamptown]
script:
  * The stone at the corner of the street is older than Lamptown. Somebody Asteranean cut it; somebody since has scratched under the cutting. A rubbing brings up both.
  * The old line: "THE ROAD TO THE CITY OF THOSE WHO WILL NOT DIE."
  * The new line, in chalk, in a child's hand: "we did though. sort of. lis."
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
  vrs_innkeeper: The Second Draft. It's a joke about ale and a joke about us, and Osric laughed at it, so it stayed.
  choice
    "A room."
      inn 60
    "Nethercote. Is that a place?"
      vrs_innkeeper: It was a village. All of it went, one harvest: every roof, and the name off the map. I'm the only one that took the name with me. So now it's a person. That's a come-down for a village, but it's better than nothing.
    "Change who's walking with me."
      party
    "Nothing."

[npc vrs_idris]
name = Idris of the Lower Stacks
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.2
script:
  vrs_idris: I was under-librarian of the ninth floor at Zahirat. When the books went blank, the words went somewhere. I followed them. Not on purpose; I was holding one.
  vrs_idris: They are all here. Every blanked page, drifting about like leaves. I have re-shelved four thousand volumes in the Roll-house. The lamplighter says a town needs a library before it needs a wall.
  if party saffi
    saffi: The Blank Stacks. The text is HERE? All of it? The Commentaries on Tide-reckoning? My mother's marginal notes on the Second Almanac?
    vrs_idris: The Almanacs are in the west. A whole archive of things written and never delivered. I do not go there. The letters bite. But yes, Lady al-Zahir: nothing written is lost. It is only on the wrong side.
    saffi: ... He called me Lady al-Zahir and I didn't even mind. Write that down, somebody. Nothing written is lost.

[npc vrs_card_player]
name = Lucky Odo
sprite = char.thief
face = face.folk.thief.3
script:
  vrs_card_player: I bet a stranger in Port Sable that he couldn't name one thing in this world that lasts. He looked at me a while and said, "Not you."
  vrs_card_player: Lost the bet and won the argument. I'm still here. Put that on my stone, if they ever let me have one.

[npc vrs_weeper]
name = A man by the hearth
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  * He is crying quietly into a mug, in an unhurried way, like a man doing a job he has been at for some time.
  vrs_weeper: Don't mind me. I don't know what it's for. I came through with it. Somebody up there has stopped grieving me and it had to go somewhere.
  vrs_weeper: They say there's One down in the south who hears every bit of it. All of us. Two thousand years of it. I only hear my own and I can hardly stand the noise.

# ---- shops

[npc vrs_finch]
name = Marrow Finch
sprite = char.merchant
face = face.folk.merchant.3
script:
  vrs_finch: Finch and Nobody. I had a partner. That's all I've got of him: I know the sign's got room for two names. So I've left his half as it is, and when he walks in, he can sign it.
  shop vrs_general

[npc vrs_store_cat]
name = The shop cat
sprite = char.cat
face = face.folk.cat.3
script:
  * A cat is asleep on the flour sacks. Cats come through oftener than people. Nobody is surprised. Nobody ever quite knew where cats were to begin with.

[npc vrs_dunmore]
name = Dunmore
sprite = char.smith
face = face.folk.smith.2
script:
  vrs_dunmore: Armourer to the Greywatch garrison, as was. Steel takes an edge better on this side. Don't ask me why. Brakka Ironvow could tell you and you'd be there a week.
  if party brakka
    brakka: The grain's reversed! You're forging with the fold on the OUTSIDE. That's ... that's cheating. That's brilliant. Show me.
    vrs_dunmore: See? A week.
  shop vrs_armoury_shop

[npc vrs_striker]
name = Striker Wat
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  vrs_striker: I was grey for a year. Walked a wall at Greywatch and didn't know my boots from my hat. Then some clown with a feather finished me off, and I woke up here with my whole head back.
  vrs_striker: Funny, that. They think they're ending you. It's the half-way that's the hell. All the way through, and you're a man again. Don't tell them. Let them go on thinking they've won.

# ---- the Roll

[npc vrs_sabel]
name = Quire-clerk Sabel
sprite = char.scholar
face = face.folk.scholar.5
script:
  if q.vrs_roll_q == 0
    vrs_sabel: Name? ... No, you've a look of not having come through the ordinary way. You're the lamplighter's. Then I don't need yours. He's had it on the Roll since the first day, with "not here yet, thank goodness" beside it.
    vrs_sabel: Six hundred and twelve on the Roll. I've three who ought to be and aren't, and I can't leave the desk; they come through at all hours. A soldier at the Well-foot who can't find his name. A child in the Long House who won't say one. And a man in the Long House who says he has one and won't give it.
    choice
      "I'll ask them."
        quest vrs_roll_q 10
        vrs_sabel: Don't press. A name got by pressing isn't worth the ink. If they've none, tell me what they'd answer to. That's all a name is, in the end.
      "Why does it matter so much?"
        vrs_sabel: Because up there it was done to us by striking a name off. Down here I write them on. It's the only argument I know how to make.
  elif q.vrs_roll_q == 10 and vrs_roll_1 and vrs_roll_2 and vrs_roll_3
    vrs_sabel: The soldier: an address, or a "Wat". I'll take either. The child: I'll write what you tell me and she can change it when she's ready.
    vrs_sabel: And the third? The one with a name and no wish to give it?
    choice
      "Ilk. He was a Redactor. He asked not to be listed. Write him anyway: he's one of you."
        vrs_sabel: A Redactor. Rubbed out by his own. ... Well. The Roll doesn't ask what a person did. If it did there'd be a deal fewer of us on it.
        vrs_sabel: "Ilk, late of the Clean Page. Came through." There. He can be as ashamed as he likes; he'll be ashamed with a name.
        set vrs_ilk_listed
      "He asked to be left off. Leave a line blank for him."
        vrs_sabel: A blank line. On MY Roll. ... No, you're right. That's the one thing we of all people ought to know how to respect. I'll rule it and number it and leave it. Six hundred and fifteen, of whom one is his own business.
        set vrs_ilk_blank
    if vrs_leaf_roll
      vrs_sabel: And the oak-leaf from the well-keeper is pressed in the front board. I copied "T.R. and M.A." very small, as instructed. I have ruined my eyes for a courtship.
    quest vrs_roll_q 100
    gold 500
    give clear_lens
    xp 800
    vrs_sabel: Take the lens. I've a spare, and you go to places with small print.
  elif q.vrs_roll_q == 10
    vrs_sabel: Soldier at the Well-foot. Child and a close-mouthed man in the Long House. Don't press.
  else
    vrs_sabel: Six hundred and fifteen. I've started a second volume. I never thought I'd be glad of that and sorry for it in the same breath.

[quest vrs_roll_q]
name = The Roll of Lamptown
kind = side
region = The Verso
level = 31
stage 10 = Three of the erased are not yet on the Roll: a soldier at the Well-foot, and a child and a silent man in Lamptown's Long House. Find what each will answer to, and tell Quire-clerk Sabel.

[npc vrs_roll_reader]
name = Goodwife Thrup
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  vrs_roll_reader: I come in every day and read my line. "Thrup, Agnes, of Brindleford, came through 3rd of Reaping." Just to see it's still there.
  vrs_roll_reader: It always is. I'll stop coming when I believe it. Not yet.

# ---- the Long House

[npc vrs_matron]
name = Mother Quince
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  vrs_matron: New ones lodge here till they've found their feet. Some come through with everything: name, trade, opinions. Some come through like a washed slate. You don't ask. You put soup in front of them.
  vrs_matron: The little one by the hearth hasn't said a word in a month. The tall fellow in the corner says plenty, and none of it's his name.

[npc vrs_no_name_child]
name = A small girl
sprite = char.child_f
face = face.folk.child_f.3
script:
  if q.vrs_roll_q == 10 and !vrs_roll_2
    * She is perhaps five. She is drawing on the hearthstone with a burnt stick: a house, a tall figure, a small figure. She does not look up.
    choice
      "That's a good house. Who lives in it?"
        * She points at the small figure, then at herself. Then at the tall figure. Then she holds the stick out to you.
        * You draw a third figure beside them, holding a lamp. She studies it critically, and adds a hat.
        "Small girl": ... Dot.
        * It might be her name. It might be what she calls the full stop she has just put, very firmly, at the end of the picture. She seems content to answer to it.
      "The clerk would like to know what to call you. You don't have to say."
        * She considers this for a long time. Then she takes your hand, turns it over, and with the burnt stick makes one small black mark in the middle of your palm.
        * A dot. She closes your fingers over it, as if she had given you something to carry.
    set vrs_roll_2
  else
    * Dot is drawing. There are a great many houses on the hearthstone now, and somebody with a lamp beside every one.

[npc vrs_ilk]
name = A man in the corner
sprite = char.redactor
face = face.folk.redactor.2
script:
  if q.vrs_roll_q == 10 and !vrs_roll_3
    vrs_ilk: The clerk wants a name. I have one. It's Ilk. You may not give it to her.
    vrs_ilk: You've seen the white masks. I wore one. Acolyte of the Clean Page, three years. I held the pumice for Brother Sallow. I believed it; I want that understood. I thought we were taking away pain.
    vrs_ilk: Then I asked him what happened to the ones we cleaned. Where they went. He smiled, and the next morning I was here. Among them. Six hundred people I helped to send, and every one of them has offered me soup.
    choice
      "Then tell them. They'd rather know."
        vrs_ilk: Would they? Would you want to know which hand it was? ... Perhaps. I'm not brave enough yet. Don't give her the name.
      "You asked the question. None of the others did."
        vrs_ilk: One question, in three years. It's not much to put against the rest. But it's what I've got. I look at it sometimes.
      "You don't get to hide. Not from them."
        vrs_ilk: No. I expect I don't. But let me come to it on my own feet. It's the first thing I've done on my own feet in years.
    set vrs_roll_3
  elif vrs_ilk_listed
    vrs_ilk: You gave her the name. "Ilk, late of the Clean Page." It's on the Roll, between a midwife and a goat-thief.
    vrs_ilk: Nobody's said a word. The midwife brought me bread. I don't know what to do with that. I think I'm supposed to eat it.
  elif vrs_ilk_blank
    vrs_ilk: There's a ruled line with a number and nothing on it. Six hundred and fourteen. I go and look at it. I've a pen in my pocket. Not today. Soon.
  else
    vrs_ilk: I carry water for the Long House. Nobody asked me to. It seemed the least.

[npc vrs_flicker]
name = Flicker
sprite = char.murkin_b
face = face.folk.murkin_b.2
script:
  vrs_flicker: Flicker was a will-o'-wisp! Flicker was grey and floaty and went bob, bob, bob over the mere and led a tax-man into a bog. Best year of Flicker's life.
  vrs_flicker: Then Flicker went out, pff, and woke up here with legs again. Legs! All that walking. Flicker asks you: is it worth it?
  if party nib
    nib: This one is from the Lower Lilies way. Nib can hear it. You say "bog" like there is a stone in it.
    vrs_flicker: Lower Lilies! Flicker had a cousin at the Forty Houses. Had. Has! They are down here, the whole pad of them, south-west, in the dark fen. They have got the bell and no clapper. They ring it anyway. Very quiet town.
    nib: ...
    nib: Nib needs to sit down. Nib will sit on the big knight's foot. The big knight will not mind.
  else
    vrs_flicker: There's a whole Murkin village down in the dark fen, south-west. Forty houses and a bell that goes "..." Very restful. Flicker can't stand it.

# ---------------------------------------------------------------- The Forty Houses

[quest vrs_forty_q]
name = Thirty-nine Houses and a Pond
kind = side
region = The Verso
level = 33
stage 10 = The Forty Houses, erased from the Gloamfen, stand in the dark fen of the Verso. Their bell has no clapper and their song has lost a verse. Plim the bell-keeper thinks the clapper was "posted": look in the Archive of Unsent Letters.
stage 20 = You have a small bronze clapper, shaped like a tadpole. Take it back to Plim at the Forty Houses.

[npc vrs_plim]
name = Plim the bell-keeper
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if q.vrs_forty_q == 0
    vrs_plim: Hush. Plim is ringing the hour.
    * The Murkin hauls on a rope. The bell on its frame swings, wide and solemn, and makes no sound whatever.
    vrs_plim: Lovely tone.
    if party nib
      * Nib has stopped at the edge of the lily-walk. He has both hands over his mouth.
      nib: That is the bell. That is the BELL. Plim. Plim Underleaf, who owes Nib four snails and a button.
      vrs_plim: ... Nibling? Little Nib that jumped off the bell-frame and broke old Glup's roof? You're big! You're nearly as big as a small dog!
      nib: Nib is the Greatest Jumper of the Lower Lilies.
      vrs_plim: You're the ONLY jumper of the Lower Lilies, up there. We heard. We can hear the song come down through the water when anyone sings it. Silly song. We like it. It's short a verse.
      nib: Nib knows. Nib could not remember it. Nib made up the rest, so that nobody would notice the hole.
    else
      vrs_plim: Big folk! In the Forty Houses! Mind the lilies. Number Twelve is being a pond today; walk round.
    vrs_plim: The clapper went missing the night we came through. Mother Oolo says the motley one took it for a keepsake, and then, being what he is, got bored and posted it. To nobody. There's a place west of here where everything posted to nobody ends up.
    vrs_plim: A bell with no tongue is a town with no name. Fetch it, and we'll ring the missing verse back. We've all got the tune. It's the words fell out.
    quest vrs_forty_q 10
  elif q.vrs_forty_q == 10 and has vrs_bell_clapper
    run vrs_forty_end
  elif q.vrs_forty_q == 20
    run vrs_forty_end
  elif q.vrs_forty_q == 10
    vrs_plim: West. The Archive. A little bronze tadpole. It'll be in with the letters, feeling out of place.
  else
    vrs_plim: Hush. Plim is ringing the hour.
    * The bell speaks: one clear note that goes out over the dark fen and comes back sounding pleased with itself.

[script vrs_forty_end]
script:
  * Plim hangs the bronze tadpole in the bell's mouth with a twist of reed, spits on both hands, and hauls.
  * The note is small and bright and a little cracked. Every lily-house door opens at once.
  vrs_oolo: There. THERE. Now, all of you, from the top, and nobody come in early. Sedge, I am looking at you.
  * They sing it. Forty houses and a bell: a very silly song, with a chorus about a heron who cannot count. And then a verse you have never heard, because nobody above has it:
  vrs_sedge: "And if the water takes the town, and if the names go under, / we'll sing it sillier further down, and louder, and with thunder."
  if party nib
    nib: ... That's it. That's the one. "Louder, and with thunder." Mother sang the thunder part and banged a pot.
    vrs_oolo: She's at Number Seven, Nibling. She's been banging that pot every evening for nine years in case you were in earshot. Go on. Wipe your feet; she'll say you've grown and then she'll say you haven't.
    * Nib goes. He does not hop. He walks, quite slowly, like someone carrying a full cup.
    * After a while, from Number Seven, comes the sound of a pot being banged, with thunder.
    set vrs_nib_home
    xp 800
  take vrs_bell_clapper
  quest vrs_forty_q 100
  give boots_swift
  give seed_haste
  xp 900
  vrs_plim: Heron-leather, those. Jumping boots. They were for the mayor, but we haven't got one; nobody can jump high enough to win with no sky.

[npc vrs_oolo]
name = Mother Oolo
sprite = char.murkin_b
face = face.folk.murkin_b.0
script:
  vrs_oolo: Thirty-nine houses and a pond. We call it Forty; a town's allowed its pride.
  vrs_oolo: The motley one did it for a wager. He stood on the bell-frame and said, "A whole village, in one stroke, and nobody to notice: who'll give me odds?" And something laughed and took the bet. We never saw what.
  if dele_dead
    vrs_oolo: Dead? The motley one? ... Well. Mother Oolo will not dance. Mother Oolo is too old to dance. Mother Oolo will stand here and tap one foot in a manner that MEANS dancing.
  else
    vrs_oolo: He comes by, some nights, to look at us. Like a boy at a jar of tadpoles. He never stays. We bore him. It is the best revenge we have had so far.

[npc vrs_dab]
name = Dab
sprite = char.murkin_a
face = face.folk.murkin_a.2
move = wander
script:
  vrs_dab: Dab was born down here! Dab has never seen a sky. Mother says it is like the ceiling but further up and somebody left the lamp on.
  vrs_dab: Dab does not believe in it. Dab believes in the ceiling.

[npc vrs_sedge]
name = Sedge
sprite = char.murkin_a
face = face.folk.murkin_a.2
script:
  if q.vrs_forty_q == 100
    vrs_sedge: "Louder, and with thunder!" Sedge comes in on the thunder. It is the best part and Sedge was BORN for it.
  else
    vrs_sedge: Sedge leads the singing. We have the heron verse and the eel verse and the verse about Glup's roof. Then there's a hum where a verse goes. We hum it very well. You'd hardly know.

[npc vrs_glup]
name = Old Glup
sprite = char.murkin_b
face = face.folk.murkin_b.0
script:
  vrs_glup: Fishing's no good here. The fish swim in the mud and the worms swim in the water. Glup has been sat here nine years out of pure spite.
  if party brakka
    brakka: It's not a sport. It's waiting.
    vrs_glup: It's waiting with a STICK. That's what makes it a sport.

[npc vrs_wend]
name = Wend
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  vrs_wend: Number Twenty-three. Wend keeps the lily-ropes. A house drifts off, Wend hauls it back. They drift south, always south, toward the Deep. Like something down there was breathing in.
  if q.mq08 >= 100
    vrs_wend: They've stopped drifting. Since the keys went quiet. Wend has nothing to do now but worry about having nothing to do.
