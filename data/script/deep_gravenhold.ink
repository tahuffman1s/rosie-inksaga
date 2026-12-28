# Gravenhold, the hall-city of the Dvarrin: its people, shops and side quests,
# and those met on the Underway beneath it.

# ---------------------------------------------------------------- shops and things

[shop grv_general]
name = Flint and Daughters, Necessaries
items = travel_bread tincture salve draught antidote burn_balm eyewash lozenge strong_tea smelling_salts ink_vial ink_flask phoenix_quill fire_flask frost_flask camp_kit

[shop grv_arms]
name = The Proving Hall
items = sword_4 knife_4 staff_4 bow_4 maul_4 heavy_4 light_4 robe_4 sword_3 maul_3 heavy_3 light_3

[shop grv_charms]
name = Asa at the Spring
items = stone_ward ember_ward ring_guard ring_might ring_will iron_tongue wakeful_pin

[shop dph_oathless_shop]
name = The Unsworn
items = salve draught burn_balm antidote phoenix_quill fire_flask smelling_salts ink_flask

[item grv_sigrun]
name = Sigrun's Unfinished
kind = weapon
class = sword
atk = 31
spd = 1
price = 0
desc = A half-finished Gravenhold blade, very sharp. The smith who made it has been forgotten. The oath carved in it stops in the middle of a word.

[item dph_petition]
name = Grindle's Petition
kind = key
price = 0
desc = A heavy slab of rock with letters bitten into it. "I GRINDLE KEEP THE ROAD. I ASK TO BE WRIT DOWN AS KEEPING IT."

# ---------------------------------------------------------------- side quests

[quest grv_tags]
name = Blank Tags
kind = side
region = The Deepholds
level = 12
stage 10 = Ivar Stonesson swore his guard's oath on the Wall of Law. Now that stone is white and his tags are blank, and in nine days he will be thrown out as Oathless. He stands at the east end of the Wall. Rub the white stone there and see if his oath is still on it.
stage 20 = The oath is still there, with his name under it. Tell Ivar.

[quest grv_anvil]
name = The Thousandth Anvil
kind = side
region = The Deepholds
level = 12
stage 10 = Master Hild counts nine hundred and ninety-nine anvils in the Thousand Anvils. In the fourth row there is a white square, where her apprentice stands all day. Rub the white square.
stage 20 = An anvil stood on the square. It said "Sigrun Hildsdottir, Master." Hild does not remember a daughter. Tell her what it says, or tell her less.

[quest grv_measure]
name = A Matter of Measure
kind = side
region = The Deepholds
level = 11
stage 10 = At the Sworn Cup, Dagfinn says the pint has shrunk and Hallbjorn says it has not. The law that says how big a pint is has gone white. Both will let a stranger decide. First hear Dagfinn and the potter Yrsa, in the inn.
stage 20 = You have heard both. Tell Hallbjorn the innkeeper what you have decided.

[quest dph_survey]
name = Three Milestones
kind = guild
region = The Deepholds
level = 14
stage 10 = Surveyor Alfhild wants rubbings of the three old milestones in the Underway, to correct her map. They are on its first, third and fourth stairs. The Underway must be open to you first.
stage 20 = You have all three milestones. The third names a hall that is on no map: Orrinhold. Take the rubbings to Alfhild at the Survey, on Gravenhold's upper street.

[quest dph_toll]
name = The Toll Under the Mountain
kind = side
region = The Deepholds
level = 14
stage 10 = Grindle the troll has looked after the Underway's second stair for eighty years. Nobody asked him to. He wants to be its keeper by law. Carry his petition to the Clerk of the Moot in Gravenhold.
stage 20 = The Clerk has made Grindle the Keeper of the Second Stair. His pay is one cheese a month. Go and tell him.

# ---------------------------------------------------------------- the streets

[npc grv_gatewarden]
name = Hafr Wicketward
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.1
script:
  if !plume_stone
    grv_gatewarden: The Moot voted to shut the Great Gate. Brakka Ironvow talked us into opening the wicket. So now I guard one shut door and one open one.
    grv_gatewarden: You may go out and come in. Wipe your feet when you come in.
  elif moot_swayed
    grv_gatewarden: We open the Great Gate tomorrow! It has been shut for a month and it is stuck. It will take forty of us to pull it, and we sing while we do it. They asked me to choose the song. I am very nervous.
  else
    grv_gatewarden: The Gate stays shut and the wicket stays open. That is what the Moot says. It is draughty here.

[npc grv_crier]
name = Shift-Crier Unn
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
script:
  if q.mq03 < 40
    grv_crier: FOURTH BELL, and all's well! The Moot is meeting about Flintlaw's plan to wall us in! The Great Gate stays shut! The price of lamp oil is a scandal!
  elif q.mq03 < 60
    grv_crier: SIXTH BELL! The Moot is resting! An embassy from the surface is going from hall to hall to ask for votes! Runesmith Ironvow is INSIDE THE HOLD! Hide your chisels!
  elif !plume_stone and moot_swayed
    grv_crier: SEVENTH BELL! Four to three for the embassy! The Underway is open to them! The High Graver is not pleased!
  elif !plume_stone
    grv_crier: SEVENTH BELL! The seal of the Seven Hammers is BROKEN on the Underway door! Runesmith Ironvow has broken the law! She will lose her oath-tags! ...Poor thing. I always liked her.
  elif moot_swayed
    grv_crier: FIRST BELL of a new day! The Plume of Stone has come up out of the Forge! The Gate will not be walled up! There is a new row on the Wall of Law, with the names of the forgotten! Go and read them!
  else
    grv_crier: FIRST BELL! The Plume of Stone has come up out of the Forge! The people who brought it broke the law! The Moot does not know what to do!

[npc grv_deepener]
name = Styr Blockhewn
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if plume_stone and moot_swayed
    grv_deepener: I wanted the Gate walled up. Then I went and read the new row on the Wall, and my brother's name is on it. I didn't know I had a brother.
  elif q.mq03 >= 60
    grv_deepener: So they have let you go down the Underway. Well, if you wake the Wyrm, don't blame me.
  else
    grv_deepener: Wall it all up, I say. The Gate, the stair, every crack. We have water and ore, and enough mushrooms for nine hundred years. What do we need from up there? Weather? Humans? Cheese?
    grv_deepener: ...I would miss the cheese. We could buy a lot of it first.

[npc grv_openhand]
name = Liv Roadwright
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.1
script:
  if plume_stone and moot_swayed
    grv_openhand: We march when the lamplighter sends word. I have built a great many roads, but I never walked to the end of one. I bought new boots.
  elif q.mq03 >= 60 and grv_moot_defied
    grv_openhand: Ironvow broke the seal. I wanted that door open too. But not like this. Now the others are angry, and they will never listen to us.
  else
    grv_openhand: The white is on the fourth row of our own Wall. It is INSIDE already. So what is the use of shutting the door? We should go out and get help.
    grv_openhand: Farwalker is the only Hammer who says so. That is one vote. If you are the embassy, go and find him three more.

[npc grv_stranded]
name = Osbert Tunn
sprite = char.merchant
face = face.folk.merchant.2
script:
  if !grv_gate_open
    grv_stranded: I sell buttons. I came in for one morning, and that was the day they shut the Gate. Now I'm the only human in Gravenhold, and they keep asking me about our king. I don't KNOW about the king. I sell BUTTONS.
  elif !plume_stone
    grv_stranded: The wicket's open and I could go home. But I've sold every button I had! They had never seen buttons before. I'm going to be rich. I'll stay till Thursday.
  else
    grv_stranded: They've made me a Friend of the Hold. I got a tag for it. I had to grow a beard to hang it on. My wife won't know me.

[npc grv_bench_elder]
name = Old Sverre
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if plume_stone and moot_swayed
    grv_bench_elder: I read the new row this morning, every name, out loud. It took me till the third bell. Someone said, "Sverre, you never knew half of those people." I said that nobody else does either, so somebody should read them.
  else
    grv_bench_elder: I come and read the whole Wall every day. I have done it for eighty years. I know the laws already. I just like to see that they are all still there.
    grv_bench_elder: A month ago I got to the fourth row, and there was nothing to read. It was white. I had to sit down. Every morning I start again at the top, in case it has come back.

[npc grv_carver]
name = Mason Eirik
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if plume_stone and moot_swayed
    grv_carver: "THESE THINGS WERE SO." I carved that line, and then the names under it. The lamplighter reads them off the white stone, and I cut them back in.
  else
    grv_carver: I am the mason of this Wall. When the Moot makes a law, I carve it. When the Moot drops a law, I fill it in. I have done that for sixty years.
    grv_carver: Nobody told me what to do when a law disappears by itself. Last week I tried to carve something on the white part. My chisel only slid off. I have not told the High Graver. He has enough worries.

[npc grv_advocate]
name = Advocate Thyra Clause
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.0
script:
  if q.mq03 >= 60 and grv_moot_defied
    grv_advocate: Runesmith Ironvow has hired me to get her oath-tags back. She paid me in advance. We have no chance of winning. I haven't had so much fun in years.
  else
    grv_advocate: My client sold twelve tons of copper, and the contract was carved on that stone. Now the carving has gone. The copper has not come back. Must they still pay him?
    grv_advocate: I am taking the stone to court, because it no longer says what it should. It has not answered. I think I will win. But how do I get money out of a wall?
    if party brakka
      brakka: Thyra! Sue the masons instead. It's their Wall. The law says it must hold whatever is carved on it.
      grv_advocate: ...Ironvow. That is very good. I am going to use that.

[npc grv_child]
name = Little Hlif
sprite = char.child_f
face = face.folk.child_f.4
move = wander
script:
  grv_child: This is my pebble. It has my first word on it. Da carved it. It says NO.
  choice
    "That's a good word."
      grv_child: It is the BEST word. I am going to be a Hammer when I grow up.
    "Can I see?"
      grv_child: No.
    "Mine would have said 'lamp'."
      grv_child: You haven't got one. You haven't got anything with your name on it. Are you allowed?
  if plume_stone
    grv_child: Ma says your name is carved down in the Forge now. In BIG letters. So you ARE allowed.

[npc grv_lampkeeper]
name = Lamp-Warden Ketil
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if !grv_lamp_met
    set grv_lamp_met
    grv_lampkeeper: Stop. Let me see your hands. ...Black under the nails, and a burn on the thumb. You are a lamplighter.
    grv_lampkeeper: So am I. There are four thousand lamps in Gravenhold, and I look after them all. We have no sun, so if I miss my round there is no morning. Sit down, friend. What oil do you burn?
    choice
      "Turnip-seed oil. Whale oil on feast days."
        grv_lampkeeper: Turnip-seed! That is thin stuff. You must have to trim the wicks twice a night. Take this. It is our own oil, from deep under the hold. It burns for nine hours and does not smoke.
      "Whatever Marta's store had."
        grv_lampkeeper: Ha! That is what every lamplighter burns. Take this. It is our own. It burns for nine hours and does not smoke.
      "The man who taught me chose it. He's gone."
        grv_lampkeeper: Ah. I am sorry. Then you light his lamps as well as your own. I still do the rounds of four Wardens who died. Take this, for him.
    give ink_flask
  elif plume_stone
    grv_lampkeeper: You went down past my last lamp. I have never been that far. Was it dark?
    grv_lampkeeper: ...No, don't tell me. I would want to go and light it.
  else
    grv_lampkeeper: There are eleven lamps by the fourth row of the Wall. I trim them every round, and I don't know why they are there. They only light a blank wall. I trim them anyway. Someone may come by.

[npc grv_porter]
name = Chain-Bearer Bui
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if q.dph_survey >= 100
    grv_porter: She had me lay the big map flat, and she carved a new hall on it, where it used to show only rock. ORRINHOLD. I asked how she knew its shape. She said she didn't, so she carved a question mark.
  else
    grv_porter: I carry the measuring-chain for Surveyor Alfhild. It is sixty-six feet of iron, and heavy. She is in the Survey, the door with the compass on it. She wants somebody to go down the Underway for her. I am not going.

[npc grv_charmer]
name = Asa Springward
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.0
script:
  if !grv_spring_met
    set grv_spring_met
    grv_charmer: Mind the rail. That is a spring of magic ink. Every great city has one. The humans built a school on top of theirs. We put a rail round ours, and a sign that says DO NOT.
    grv_charmer: We do not write with magic ink. It is too wild. We soak stones in it until the magic stays in them, and then I sell the stones.
  else
    grv_charmer: I sell wards and rings. They are all carved. If one doesn't work, bring it back.
  shop grv_charms

[npc grv_ivar]
name = Ivar Stonesson
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.0
script:
  if q.grv_tags >= 100
    if grv_tags_honest
      grv_ivar: For nine days I stood here without an oath, and I told everyone who asked. Those were the worst days of my life. Then you read my oath off the white stone, and Oddny made my tags again. All forty of us did the same.
      grv_ivar: I have sworn my oath again. This time I will remember every word.
    else
      grv_ivar: My tags are good. Nobody has noticed. The oath on them is mine, word for word. But I never told anyone that I lost it. I think about that whenever they jingle.
  elif q.grv_tags == 20
    grv_ivar: You had your hand on the white stone. I saw your lips move. Tell me the truth. Is it there?
    * You tell him that the whole oath is there, with forty names under it. His is the thirty-first.
    grv_ivar: Thirty-first. Yes! I stood next to a man who had hiccups. I had forgotten the hiccups. It is THERE. I was telling the truth.
    grv_ivar: But nobody else can read it. I can stand here for nine days without an oath, where everyone can see, and then swear it again with you as my witness. Or Oddny the tagsmith makes me new tags tonight, in secret. She says that is no lie, if the oath is true.
    choice
      "Stand here for the nine days. I'll be your witness."
        grv_ivar: I was hoping you would say the other thing. But you are right. I don't want to hide it.
        fx dark
        time until 8
        scene stand grv_sworn_a grv_ivar
        scene stand grv_sworn_b grv_ivar
        scene stand grv_sworn_c grv_ivar
        fx light
        * Nine days later. The guards have come to the Wall of Law. You read forty names off the white stone, and forty voices answer, one after the other.
        set grv_tags_honest
        gold 200
        rep graven 6
        xp 350
        quest grv_tags 100
        scene leave grv_sworn_a grv_sworn_b grv_sworn_c
      "Take the new tags tonight. The oath is true, and that's what matters."
        grv_ivar: Yes. It is true. You read it yourself. ...Tonight, then. Thank you. Take this. I had saved it to pay the fine.
        set grv_tags_quiet
        gold 300
        rep graven -2
        xp 250
        quest grv_tags 100
      "You decide. It's your name."
        grv_ivar: I can't decide. That is why I asked you. ...Come back when you have thought about it. I still have nine days.
  elif q.grv_tags == 10
    grv_ivar: It is the white stone behind me, third from the end. Put your hand on it, please. I touch it every day, and I only feel the cold.
  else
    grv_ivar: Don't look at my braid. ...You looked. My tags are all blank. A month ago they said IVAR STONESSON, HALL-GUARD, SWORN-IN-ARMS, and the year. Then I woke up, and they said nothing. It happened to forty of us.
    grv_ivar: If your tags are blank and you can't show the stone you swore on, you are Oathless. That is the law. They give you forty days to find it. I have nine left. Then they shave me and put me out by the Underway door, and I can never come home.
    choice
      "Let me look at the stone."
        grv_ivar: You? It is white. Masons have looked at it, and scholars. ...Yes. Please look.
        run grv_tags_begin
      "Do you remember swearing?"
        grv_ivar: I remember that my knees hurt, and that the stone was cold under my hand. I can't remember one word that I said. That frightens me.
        run grv_tags_begin
      "I'm sorry."
        grv_ivar: Thank you. Everyone is sorry. But it doesn't help.

[npc grv_sworn_a]
name = Halla
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.2
script:
  * She is saying the oath over again under her breath.

[npc grv_sworn_b]
name = Orm
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.3
script:
  * He is saying the oath over again under his breath.

[npc grv_sworn_c]
name = Steinar
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.4
script:
  * He is saying the oath over again under his breath.

[script grv_tags_begin]
script:
  quest grv_tags 10
  if grv_oath_read
    * You have already touched that stone.
    quest grv_tags 20

[script grv_rub_oath]
script:
  * This is the fourth row of the Wall of Law, at the east end. The stone is white and very cold. Under your hand, deep letters slowly come up grey:
  * THE OATH-IN-ARMS. I AM A WALL WITH A NAME. WHAT I STAND BEFORE SHALL NOT BE PASSED. WHAT STANDS BEHIND ME SHALL NOT BE HARMED. IF I FALL, READ ME HERE.
  * Below it are forty names, each in different handwriting. The thirty-first is IVAR STONESSON.
  set grv_oath_read
  if q.grv_tags == 10
    quest grv_tags 20
  if party corwin
    corwin: "If I fall, read me here." That's good. We only had a list, in ink, in a tower that burned down.

[script grv_rub_debt]
script:
  * A panel of the Wall of Law, as big as a door, is completely white. People walk past and do not look at it. Under your hand, neat square letters appear.
  * PAID IN FULL: THE CINDERFOOT COMPANY, THREE HUNDRED MARKS OF SILVER, FOR THE PUMPING OF THE FOURTH LEVEL. WITNESS THIS STONE.
  * At the bottom is a small mason's mark: three chevrons and a dot.
  set grv_debt_seen
  if party brakka
    brakka: Three chevrons and a dot. That's old Vigdis Marrowcut's mark. She taught me how to hold a chisel. She'd have been furious about this.

[npc grv_hild]
name = Master Hild Ninefinger
sprite = char.smith
face = face.folk.smith.5
script:
  if q.grv_anvil >= 100
    if grv_anvil_truth
      grv_hild: I made a new anvil for the white square. I carved SIGRUN HILDSDOTTIR on the foot, nice and deep. I still do not remember her. I go over at the noon bell and tell her what we broke.
    else
      grv_hild: We have a thousand anvils again. Runa's stands on the square. You said it belonged to a master whose name is lost. I light a lamp there every evening. I don't quite know why.
  elif q.grv_anvil == 20
    grv_hild: You had your hand on the square. Runa told me. She says you went white yourself. Well? Was it an anvil?
    choice
      "It reads: Sigrun Hildsdottir, Master. Her anvil."
        grv_hild: Hildsdottir. That means "Hild's daughter". I am the only Hild in the Thousand Anvils. I have no daughter.
        * She sounds very sure. Then she looks down the row at Runa, who is standing by the white square.
        grv_hild: ...I took that girl on a month ago. Her tag used to have her master's name on it, but it had gone blank. She already knew how to do everything the way I do it. I wondered who had taught her. It was Sigrun, wasn't it?
        grv_hild: There is a half-finished blade on my rack. I did not make it, but it looks almost like my work. I could not throw it away. Take it. I cannot bear to look at it, and somebody should use what she made.
        grv_hild: And I shall make her an anvil. I don't remember her. But if you say she was my daughter, I believe you.
        give grv_sigrun
        set grv_anvil_truth
        rep graven 4
        xp 400
        quest grv_anvil 100
        run grv_anvil_set
      "It was an anvil. A master's. The name's too far gone to read."
        * That is a lie. You could read the name clearly. Hild is still looking at you.
        grv_hild: A master's. Well. So something did stand there. I am not going soft in the head.
        grv_hild: Runa shall have an anvil on that square, and we shall be the Thousand again. Here, this is for your help. You look sad, but I won't ask why.
        gold 300
        set grv_anvil_spared
        xp 250
        quest grv_anvil 100
        run grv_anvil_set
      "Give me a moment."
        grv_hild: Take your time. I have counted nine hundred and ninety-nine for a month. One more day won't hurt.
  elif q.grv_anvil == 10
    grv_hild: It is in the fourth row from the south, where Runa stands. It is all white. Put your hand on it, lamplighter. My hands are too hard to feel anything.
  else
    grv_hild: Nine hundred and ninety-eight. Nine hundred and ninety-NINE. ...And that is all. This place is called the Thousand Anvils. I counted a thousand every morning of my life, until last month.
    grv_hild: Nobody stole one. They are far too heavy. But there is a white square in the fourth row, and my new apprentice stands next to it all day.
    choice
      "I'll look at the square."
        grv_hild: Please do. They say you can read what the Fading took. I am not sure I believe it, but I have tried everything else.
        run grv_anvil_begin
      "Maybe it was always nine hundred and ninety-nine."
        grv_hild: Lamplighter, I am a smith. I can count.
        run grv_anvil_begin
      "I have other work."
        grv_hild: So have I. Nine hundred and ninety-nine anvils.

[script grv_anvil_begin]
script:
  quest grv_anvil 10
  if grv_anvil_read
    * You have already touched that square.
    quest grv_anvil 20

[script grv_anvil_set]
script:
  if !grv_anvil_stands
    set grv_anvil_stands
    fx dark
    time until 12
    tile grv_city 42,25 n
    fx light
    * By the noon bell there is an anvil on the white square. It took four smiths to carry it.

[script grv_rub_anvil]
script:
  * A white square on the floor in the fourth row, just the size of an anvil's foot. It is cold, even here among the forges. Under your hand, the shape of an anvil appears. There are letters on its foot.
  * SIGRUN HILDSDOTTIR, MASTER. HER ANVIL. SHE STRUCK TRUE.
  set grv_anvil_read
  if q.grv_anvil == 10
    quest grv_anvil 20
  if party saffi
    saffi: Hildsdottir. Hild's daughter. And the master here is called Hild. Oh no. I don't want to be there when you tell her.

[npc grv_apprentice]
name = Runa
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if q.grv_anvil >= 100 and grv_anvil_truth
    grv_apprentice: Sigrun. My master was called Sigrun. I still can't remember her face. But she taught my hands what to do. Master Hild watches how I hold the tongs. She says that must be how Sigrun held them.
  elif q.grv_anvil >= 100
    grv_apprentice: I have my own anvil, on the square. Master Hild put it there herself. I ought to be glad, and I am. But I feel as if it belongs to somebody else.
  else
    grv_apprentice: I am an apprentice. Look, this tag says who my master is. But the name has gone blank, and nobody knows me. Master Hild took me on. I think she felt sorry for me.
    grv_apprentice: I don't know why I stand here. Every shift I walk to this square and hold out my hand for the hammer. But nobody is there. Then I feel silly and go and sweep the floor.

[npc grv_smith]
name = Brand
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.2
script:
  if q.cdf_letter >= 100
    grv_smith: Nell comes to the wicket on rest-days. I am teaching her to carve, and she is teaching me to read ink. I can write my name now. It looks like a squashed spider.
  elif q.cdf_letter == 30
    grv_smith: Carry it flat. Both sides are carved, and I polished it. If she laughs, don't tell me. If she reads it twice, do tell me.
  elif has cdf_letter
    if q.cdf_letter < 20
      quest cdf_letter 20
    * A young Dvarrin with a burn on his arm shaped like a horseshoe. You hold out Nell's letter. He goes grey to the ears. That is how Dvarrin blush.
    grv_smith: From Nell. From NELL! ...But it is all ink. Four pages. I cannot read ink. We only learn to read stone.
    grv_smith: You are from the surface. You can read it. Would you read it to me? Aloud, but quietly. Master Hild has very good ears.
    * The letter is four pages of news, and of how much she misses him. At the end there is a postscript: "Mr Truegrain the assayer has asked me to marry him, and I have said I must think. I will not think long, Brand. I cannot stand at a shut gate for ever."
    choice
      "(Read him all of it, with the postscript.)"
        * You read it all. When you come to the postscript, he puts down his hammer very carefully.
        grv_smith: Truegrain! He weighs his PORRIDGE! ...No. No, she is right. I have nine more years to serve here. I can't ask her to wait.
        grv_smith: But she shall have an answer. Wait. Don't go. I have some slate.
        set cdf_letter_whole
      "(Read him the letter. Leave the postscript out.)"
        * You read the four pages and fold the letter before the end. He listens with his eyes shut.
        grv_smith: She wrote all that to me. In ink! It could have washed off in the rain. That was brave of her.
        grv_smith: She shall have an answer that won't wash off. Wait. Don't go. I have some slate.
      "(Not here. Later.)"
        grv_smith: Yes, later. When Master Hild is at the far forge. I will be here. I am always here.
        end
    fx dark
    * He carves for hours.
    time 180
    fx light
    * When he hands you the slab it is warm, and very heavy.
    take cdf_letter
    give cdf_slab
    quest cdf_letter 30
  else
    grv_smith: I am an apprentice here for nine years. On rest-days I used to go down to Cinderfoot with the ore carts. There was a girl... But the Gate is shut, and I don't go now.

# ---------------------------------------------------------------- the Sworn Cup

[npc grv_innkeeper]
name = Hallbjorn Deepcask
sprite = char.innkeeper
face = face.folk.innkeeper.3
script:
  if q.grv_measure == 20
    grv_innkeeper: You have heard Dagfinn and you have heard the potter. We will both accept what you decide. Well, stranger? What is a pint?
    choice
      "A pint is whatever fits in your mug. The law is blank, so it's up to you."
        grv_innkeeper: HA! Well said! You can sleep here for free from now on. And Dagfinn can drink somewhere else, if he can find anywhere.
        scene leave grv_inn_plaintiff
        * Dagfinn has gone without a word. The potter looks at the floor.
        set grv_measure_inn
        xp 150
        quest grv_measure 100
      "A pint is what it was before the law went white. You had the mugs made thicker. Pay him back."
        grv_innkeeper: ...Yrsa TOLD you. Yes. All right. I had the mugs made thick inside. The law was white and lamp oil is so dear, and I thought nobody would notice.
        grv_innkeeper: I will pay everyone back for a whole month of short pints. It will cost me a fortune. Dagfinn! Give your stranger something.
        "Dagfinn": Gladly. I have been right for a MONTH!
        give strong_tea 3
        gold 80
        set grv_measure_plaintiff
        xp 200
        quest grv_measure 100
      "Neither. Carve a new law, here, tonight. This pot is a pint. Both of you sign it."
        grv_innkeeper: Carve it OURSELVES? Without the Moot?
        "Dagfinn": You can't just MAKE a law in an inn.
        if party brakka
          brakka: Course you can. If two sides and a witness carve something and stick to it, it's law. How d'you think the Wall started? With somebody's bar bill.
        * They think about it for a long time. Then the innkeeper gets the old stone pint-pot from under the bar, and the potter gets a chisel. They cut it into the stone over the hearth: THIS POT IS A PINT. H. DEEPCASK. D. STOUT. WITNESS, A STRANGER.
        grv_innkeeper: That is the first new law in this hold for a month, and it is about beer. I feel better. Here is your fee, half from each of us.
        gold 120
        rep graven 3
        set grv_measure_statute
        xp 300
        quest grv_measure 100
      "I need to think."
        grv_innkeeper: Think by the fire. That is free.
  else
    if q.grv_measure >= 100 and grv_measure_inn
      grv_innkeeper: My friend! Your bed is ready. No charge. I keep my promises.
      choice
        "A bed, then."
          inn 0
        "What's the news?"
          run grv_inn_news
        "Not now."
    else
      grv_innkeeper: Welcome to the Sworn Cup. The first oath ever sworn in this hold was sworn here. It was about who would pay for the drinks. Beds are forty.
      choice
        "A bed for the night."
          inn 40
        "What's the news?"
          run grv_inn_news
        "What's the shouting about?" if q.grv_measure == 0
          grv_innkeeper: That is Dagfinn Stout, by the hearth. He has been coming here for forty years. He says my pint has shrunk, and I say it hasn't. There is a law on the Wall that says how big a pint is. But it went white last month, so we can't look it up.
          grv_innkeeper: We have argued every night for four weeks, and they are breaking my chairs. Will you settle it? You are a stranger, so you will be fair. Hear Dagfinn, and hear the potter who made my mugs. Then tell me what a pint is.
          choice
            "I'll hear them."
              quest grv_measure 10
            "I don't know much about beer."
              grv_innkeeper: Good. Then you can't take sides.
              quest grv_measure 10
            "No."
              grv_innkeeper: Then duck when he starts throwing things.
        "Nothing."

[script grv_inn_news]
script:
  if q.mq03 < 40
    grv_innkeeper: Flintlaw wants to fill the Gate with stone. Half my customers want it too. The other half ask where the cheese will come from. I keep out of it. I serve them all.
  elif q.mq03 < 60
    grv_innkeeper: The embassy is going from hall to hall for votes. That is you. They are betting on you at the back table. Don't look. Most of them think you will lose.
  elif !plume_stone
    grv_innkeeper: Somebody is going down the Underway, for the first time since my grandfather's day. That is you again. They say there is an echo on the fourth stair, and everyone hears something different in it.
  else
    grv_innkeeper: You came back with the feather! I kept a cask of my best beer for you. Sit down!

[npc grv_inn_plaintiff]
name = Dagfinn Stout
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.1
script:
  if q.grv_measure >= 100
    if grv_measure_inn
      grv_inn_plaintiff: The stranger says a pint is whatever fits in the mug. Hah! I only came back for my hat. I am not drinking here.
    elif grv_measure_plaintiff
      grv_inn_plaintiff: I was right for a month, and I got my money back. I had that carved on a tag. It is my favourite tag.
    else
      grv_inn_plaintiff: My name is on a law. D. STOUT. It's over the hearth, where everyone can read it. I bought a better coat.
  elif q.grv_measure >= 10
    grv_inn_plaintiff: I have drunk a pint in this house at the fourth bell for forty years. I know how big a pint is. A month ago it got one swallow smaller. One SWALLOW! I can tell, because I am still sober at the fifth bell.
    grv_inn_plaintiff: The mug looks the same from the outside. I measured it with my thumb. But there is less in it, stranger. I am sure of it.
    set grv_heard_plaintiff
    run grv_measure_heard
  else
    grv_inn_plaintiff: It has SHRUNK, Hallbjorn! I don't care what your mug says! I trust my STOMACH!

[npc grv_inn_witness]
name = Yrsa Claywright
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if q.grv_measure >= 100
    if grv_measure_statute
      grv_inn_witness: I cut the letters. THIS POT IS A PINT. I have never worked so carefully. I am only a potter, and I carved a law!
    else
      grv_inn_witness: I make my mugs with thin walls again. Hallbjorn can order what he likes. From now on I make honest ones.
  elif q.grv_measure >= 10
    grv_inn_witness: I made his mugs, all sixty of them, this month. Are you the one who will decide? ...Then I will tell you. Nobody has asked me before.
    grv_inn_witness: He told me to make them the same size outside, but a thumb thicker inside. "To make them strong," he said. They are strong. They also hold a swallow less. He knew that, and so did I. The law had gone white, so nobody could stop us.
    grv_inn_witness: The law was hardly gone, and we were already cheating.
    set grv_heard_witness
    run grv_measure_heard
  else
    grv_inn_witness: I am a potter. I am having a quiet drink. I have nothing to say about mugs.

[script grv_measure_heard]
script:
  if grv_heard_plaintiff and grv_heard_witness and q.grv_measure == 10
    * You have heard them both. Hallbjorn is behind the bar, polishing a mug and pretending he did not listen.
    quest grv_measure 20

[npc grv_inn_bard]
name = Skald Ormar
sprite = char.bard
face = face.folk.bard.3
script:
  grv_inn_bard: I am reciting the law about who inherits what. As a poem. Dvarrin love that sort of thing.
  if plume_stone
    grv_inn_bard: I have started a new song, "The Lamplighter Under the Dragon". There are no laws in it at all. People like it anyway.
  elif q.mq03 >= 40
    grv_inn_bard: They want me to make a song out of Brakka Ironvow's slabs. All thirteen of them. I have done one word so far. It is "WHEREAS".
  else
    grv_inn_bard: We don't have love songs. We have songs about marriage contracts.

# ---------------------------------------------------------------- shops

[npc grv_shopkeep]
name = Dalla Flint
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
script:
  if q.mq03 < 60
    grv_shopkeep: Welcome to Flint and Daughters. I am Flint, and my daughters are in the back. We have remedies, flasks, and bread that keeps. The prices are carved in the shelf, so please don't haggle.
  elif !plume_stone
    grv_shopkeep: Going down the Underway? Take burn balm. No, more than that. It is very hot at the bottom.
  else
    grv_shopkeep: They say your names are carved in the Forge! I gave you fair prices before you were famous. Tell people that.
  shop grv_general

[npc grv_shop_gossip]
name = Thordis Greywether
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if plume_stone
    grv_shop_gossip: I knew Ironvow when she was a child. Her ball went over my wall, and she took me to court to get it back. She was six. She WON. I have been a little afraid of her ever since.
  elif grv_moot_defied
    grv_shop_gossip: She broke the seal of the whole Moot! Nobody has done that since Bolli Nine-Writs, and he was drunk. She was SOBER!
  else
    grv_shop_gossip: You came in with Brakka Ironvow. Her mother was Flintlaw's sister, you know, and just as loud. Dorrin was the quiet one.

[npc grv_armourer]
name = Proof-Master Gunnar
sprite = char.smith
face = face.folk.smith.1
script:
  if !grv_arms_met
    set grv_arms_met
    grv_armourer: This is the Proving Hall. Eydis, over there, hits everything nine times with a hammer. If it bends or breaks, we throw it away. If it holds, we sell it.
  else
    grv_armourer: We have hammers with runes, armour, and tested blades. Each one has its maker's oath in it. If it breaks, bring me the pieces.
  shop grv_arms

[npc grv_arms_prover]
name = Eydis the Prover
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.5
script:
  grv_arms_prover: I hit things, nine times each. I have done it for thirty years. If a smith does bad work, I am the first to know.
  if party brakka
    grv_arms_prover: Ironvow. Is that Counter-argument? Give it here. ...No, I won't hit it. I tried that once, the year you made it. It put a dent in my own hammer.
    brakka: Ha! Nine blows, and not a mark on it. Eydis cried. I was so proud.

[npc grv_tally_clerk]
name = Under-Tallier Finn
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if grv_sway_debt and !grv_debt_paid
    grv_tally_clerk: She stopped counting her beads! I have worked here for nineteen years, and I never saw her stop before.
  elif grv_sway_debt
    grv_tally_clerk: The embassy paid the whole debt, for somebody else, and didn't haggle. I didn't know where to write it down. I had to start a new column.
  else
    grv_tally_clerk: I keep the small accounts: bread, candles, and fines for shouting after the ninth bell. The Cinderfoot debt is hers. Nobody else may touch it.

[npc grv_echo_pupil]
name = Lore-Pupil Sif
sprite = char.scholar
face = face.folk.scholar.6
script:
  if grv_sway_riddle
    grv_echo_pupil: He wants the third riddle carved over the door, and under it: ANSWERED BY THE LAMPLIGHTER. He has never done that for anyone before.
  else
    grv_echo_pupil: I am his only pupil. I think I am. But there is a second set of slates on the shelf, half filled in, and it isn't my writing. He says they are old. But the chalk is fresh.
    grv_echo_pupil: If he asks you riddles, think of simple things first, things a miner would know. The last one is different. He made us all try it, and nobody could answer.

[script grv_echo_rub]
script:
  * An old floor stone in the Echo Hall, worn smooth by many feet. There are words carved in it. The hall echoes them back to you as you read:
  * THE FEATHER WAS GIVEN US TO KEEP. NOT TO USE. WE ASKED THALE THE BINDER: KEEP IT FROM WHOM? HE DID NOT ANSWER. SO WE PUT IT UNDER THE WORST THING WE KNEW OF, AND MADE A LAW AGAINST LOOKING.
  * Below it, someone added later: THE BINDER STILL HAS NOT ANSWERED.
  if !grv_echo_seen
    set grv_echo_seen
    xp 120

[npc grv_grandson]
name = Torvi
sprite = char.child_m
face = face.folk.child_m.2
script:
  if grv_sway_heir
    grv_grandson: Gran let me hold Da's pebble. It says MORE. Mine says BOOT. I asked her which is better, and she laughed till she had to sit down. I think mine is.
  else
    grv_grandson: That is my da's stool. I am not allowed to sit on it till I am big enough. I measure myself every rest-day. I need one more hand.
    grv_grandson: Gran goes quiet when they trim the lamps in the evening. That is when Da used to come home. So I make a lot of noise then. She says I am a nuisance. But she never tells me to stop.

[npc grv_hearth_cat]
name = Slag
sprite = char.cat
face = face.folk.cat.1
script:
  * A grey cat is asleep on the stool that nobody is allowed to sit on. It opens one eye, looks at you, and closes it again.

[npc grv_tagsmith]
name = Oddny Stampwell
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if q.grv_tags >= 100 and grv_tags_honest
    grv_tagsmith: Forty guards swore their oath again, and you read the stone for them. I made every tag myself. I put a small mark on the back of each one: a lamp.
  elif q.grv_tags >= 100
    grv_tagsmith: I made his tags at night, with the door barred. Every word on them is true. You read it yourself. But I have done this work for fifty years, and I never had to hide it before.
  elif q.grv_tags >= 10
    grv_tagsmith: Stonesson? He is a good lad. I offered to make his tags again tonight, in secret. It is his own oath, so who is harmed? But he wants proof first that the oath is still on the stone. He is stubborn.
  else
    grv_tagsmith: I make tags for debts, oaths, births and marriages. If it is true and it matters, it goes on a tag, and the tag goes in your beard. You can learn all about a Dvarrin by reading them.
    grv_tagsmith: This month forty people came to me with blank tags. I can make new ones, but I have to copy them from the stone. If I can't see the stone, I can't be sure it's true.

[npc grv_tag_customer]
name = Hogni Twice-Wed
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.2
script:
  grv_tag_customer: I have paid off a debt, so she is taking the tag off for me. It drops into the bowl with a little ring. I love that sound. I have my old tags melted down and made into spoons.
  if plume_stone
    grv_tag_customer: They say Ironvow carved the lamplighter's name under the Wyrm. The lamplighter has no tag to copy it from! She just carved it. I have been thinking about it all day.

[npc grv_surveyor]
name = Surveyor Alfhild
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.dph_survey >= 100
    if grv_survey_truth
      grv_surveyor: ORRINHOLD is on the great map. I carved only an outline, with a question mark in it. Bui says a map should show what is there. But we need to know what is missing too.
    else
      grv_surveyor: I wrote down that the third stone is a mason's mistake, and I put the rubbing in a drawer. I have opened that drawer four times today to look at it again.
  elif q.dph_survey == 20
    grv_surveyor: All three? Lay them out. First stair: "GRAVENHOLD, HALF A LEAGUE." Good. Third stair: "THE FORGE, BELOW. DO NOT." That is right too. And the fourth...
    grv_surveyor: "ORRINHOLD, THREE LEAGUES EAST." But there is no Orrinhold. East of the fourth stair there is only rock. I measured it myself. It must be a mason's joke, or a mistake.
    choice
      "Or Orrinhold was erased, and only the milestone is left."
        grv_surveyor: ...Three leagues east. There is a side tunnel there that ends at a white wall. We wrote down that it was chalk. But there is no chalk in Brannoch.
        grv_surveyor: So a whole city is gone. It may have had nine thousand people, like ours. We walked past that white wall and never thought about it. I am going to put Orrinhold on the map. Thank you.
        gold 350
        give seed_wit
        rep graven 4
        set grv_survey_truth
        xp 400
        quest dph_survey 100
      "You know the rock better than I do. Call it an error."
        grv_surveyor: Yes. Yes, a mistake. I can't put a city on the map because of a guess. Here is your fee, and my thanks. It is good work.
        gold 350
        xp 250
        quest dph_survey 100
  elif q.dph_survey == 10
    if q.mq03 < 60
      grv_surveyor: The Underway is still sealed. When it is open, look for the stones on the first, third and fourth stairs. They are worn smooth, so you will have to rub them to read them.
    else
      grv_surveyor: First, third and fourth stairs. The stones are worn, so rub them. Tell me exactly what they say, even if it seems wrong.
  else
    grv_surveyor: This is the Survey of the Deep Roads. I make maps of the tunnels. It is slow work.
    grv_surveyor: The Underway has three milestones that nobody has read for eighty years, since the Moot sealed it. If you are really going down, bring me a rubbing of each. I pay three hundred and fifty for all three.
    choice
      "I'll take the rubbings."
        grv_surveyor: They are on the first, third and fourth stairs. I will be here. I am always here. The map is too big to move.
        quest dph_survey 10
        if dph_stones >= 3
          * You have already read all three.
          quest dph_survey 20
      "Why was the Underway sealed?"
        grv_surveyor: The record only says: "by reason of what is below." That is all. We Dvarrin like to write everything down. When we write so little, it means we were frightened.
      "Not now."
        grv_surveyor: It has waited eighty years. It can wait a little longer.

# ---------------------------------------------------------------- on the Underway

[script dph_milestone_1]
script:
  * A milestone, worn smooth. Under your hand: GRAVENHOLD, HALF A LEAGUE. KEEP LEFT.
  if !dph_stone_1
    set dph_stone_1
    add dph_stones 1
    run dph_stones_check

[script dph_milestone_2]
script:
  * A milestone with a crack across it. Under your hand: THE FORGE, BELOW. DO NOT. Someone has added in smaller letters: I MEAN IT. D.F.
  if party brakka
    brakka: "D.F." That's Uncle! Dorrin Flintlaw. He was bossy even then.
  if !dph_stone_2
    set dph_stone_2
    add dph_stones 1
    run dph_stones_check

[script dph_milestone_3]
script:
  * A milestone at the mouth of a side tunnel. Twenty paces in, the tunnel ends at a flat white wall. Under your hand: ORRINHOLD, THREE LEAGUES EAST. GUESTS WELCOME. BRING YOUR OWN CUP.
  * You have seen the maps of the Deepholds. There is no Orrinhold on them.
  if party brakka
    brakka: Orrinhold. Orrin... no. I don't know it. And I should. I've been in a quarrel with every hold in Brannoch.
  if !dph_stone_3
    set dph_stone_3
    add dph_stones 1
    run dph_stones_check

[script dph_stones_check]
script:
  if dph_stones >= 3 and q.dph_survey == 10
    * Those are all three milestones. Surveyor Alfhild will want them.
    quest dph_survey 20

[npc dph_grindle]
name = Grindle
sprite = mon.deep_troll
face = face.beast.troll
script:
  if q.dph_toll == 20
    * You tell him that it is carved in the record. He is Keeper of the Second Stair, and he gets one cheese a month.
    dph_grindle: WRIT DOWN. Grindle is WRIT DOWN. In the stone, with the little people. Say the words again.
    * You say them again. The huge troll cries loudly.
    dph_grindle: Eighty year Grindle keep the road and nobody know. Now if Grindle go white, somebody read: here was Grindle. Go by, lamp-smell. No toll, never. Grindle find this in the dark. It is for you.
    give gold_ingot
    give seed_life
    xp 400
    quest dph_toll 100
  elif q.dph_toll >= 100
    if dph_grindle_fought
      end
    dph_grindle: Go by, lamp-smell. Keeper says. First cheese came down Tuesday on a rope. Grindle did not eat the rope. Is that right?
  elif dph_grindle_passed and q.dph_toll == 0
    dph_grindle: Lamp-smell. You paid. Grindle has the mark, see? Go by.
    choice
      "We'll go by, then."
      "I could still take your stone to the Clerk."
        dph_grindle: You WILL? Little people never will. Here. Carry flat. Grindle bit the letters careful.
        give dph_petition
        quest dph_toll 10
  elif q.dph_toll == 10
    dph_grindle: You have Grindle's stone. You take it UP, to the clerk who go scratch-scratch. Then you come and say what she say. Grindle wait. Grindle is good at wait.
  else
    * A deep troll is sitting in the way. He is huge and pale, and he has no eyes. Beside him is a slab of rock with a great many marks bitten into it.
    dph_grindle: HALT. Who goes on the Underway? Law of Roads say: pay toll. Grindle hear it through the door, eighty year. Grindle know all the laws. Little people talk LOUD.
    if party brakka
      brakka: A troll who knows the law of roads! ...Go on, then. What does it say?
      dph_grindle: "Who keeps a road may ask a toll of who walks it." Grindle keep the road. Grindle sweep it. Grindle eat the bats.
      brakka: He's RIGHT. That's exactly what it says. But nobody made him keeper. Oh, I LIKE him. Please, let's not hit this troll.
    dph_grindle: Toll is hundred shiny, or three bread. Or you take Grindle's stone up to the scratch-scratch clerk, so Grindle be WRIT DOWN keeper. Or you fight Grindle. Grindle not want fight.
    choice
      "I'll carry your petition to the Clerk of the Moot."
        dph_grindle: You WILL? Little people never will. Here. Carry flat. Grindle bit the letters careful.
        give dph_petition
        quest dph_toll 10
        set dph_grindle_passed
      "A hundred in gold." if gold >= 100
        gold -100
        dph_grindle: Paid. Grindle make a mark. Go by. ...You sure you not take the stone up? No. Grindle ask the next one.
        set dph_grindle_passed
      "Three loaves of travel bread." if has travel_bread 3
        take travel_bread 3
        dph_grindle: Bread! Old bread! Old is best. Go by. Grindle make a mark.
        set dph_grindle_passed
      "We're not paying a troll."
        dph_grindle: Then is fight. Grindle is sad. Grindle make a mark first: "one, would not pay".
        battle deep_troll noflee nolose
        if won
          scene leave dph_grindle
          * The troll has picked up his slab and gone off into a side tunnel. He is not dead.
          set dph_grindle_gone
          set dph_grindle_fought
          xp 300
          quest dph_toll 100
        else
          * Grindle picks you all up, one by one, and sets you back on the stair, facing uphill. He makes a mark. "One, would not pay, and LOST."
          heal
      "Not yet."
        dph_grindle: Grindle wait. Grindle has waited eighty year.

[npc dph_oathless_a]
name = Kari Blanktag
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.1
script:
  dph_oathless_a: Talk to Ragnfrid. I was a cook. Nobody down here laughs at that, because I still am one.

[npc dph_oathless_b]
name = Tove Blanktag
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.1
script:
  dph_oathless_b: Sit by the fire if you like. We burn old pit-props. The bats don't like the smoke.

[npc dph_oathless_camp]
name = Ragnfrid the Unsworn
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if !dph_oathless_met
    set dph_oathless_met
    * A few Dvarrin sit round a fire. Their chins are shaved, and the tags in their braids are blank. They do not reach for weapons. One woman shows you her empty hands.
    dph_oathless_camp: Peace. Some of the Oathless down here will attack you. Those are thieves, and they were thrown out for it. We did nothing wrong. We were thrown out because our tags went white.
    dph_oathless_camp: I am Ragnfrid. I was a hall-guard. My tags went blank a month before the others, when nobody knew about the sickness. They gave me forty days, and I could not find my stone. So they shaved me and put me out of the door.
    if party brakka
      brakka: Ragnfrid Halvardsdottir. You were at my naming-day. I KNOW you! And they shaved you, just for blank tags? Who ordered it? I want the name.
      dph_oathless_camp: Your uncle, Ironvow. He cried. But it was the law, so he did it anyway.
  elif plume_stone and moot_swayed
    dph_oathless_camp: A runner came down. We may swear our oaths again on new stone, with you as a witness. I said I would think about it. They shaved us and threw us out. But we are coming home, slowly.
  elif plume_stone
    dph_oathless_camp: You came back with the Plume! If the hold will not have us, lamplighter, we will come with you. Send word when you march. We have picks, and nothing left to lose.
  else
    dph_oathless_camp: We can trade, if you need anything. The Forge door is just below, and it is very hot in there. Buy the burn balm.
  choice
    "Show me what you have."
      shop dph_oathless_shop
    "What's below?"
      dph_oathless_camp: One more stair, and then the iron door. A woman in dark armour went down three days ago, alone. She bought a draught from us. The crest on her armour had been scratched out. We did not ask why.
    "Take care of each other."
      dph_oathless_camp: We do.
