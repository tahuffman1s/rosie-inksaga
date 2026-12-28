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
desc = A Gravenhold blade left on the rack half ground, by a master nobody can name. The maker's oath in the fuller stops in the middle of a word. It cuts as if it meant to finish the sentence.

[item dph_petition]
name = Grindle's Petition
kind = key
price = 0
desc = A slab of roof-fall the size of a tea tray, with letters bitten into it. "I GRINDLE KEEP THE ROAD. I ASK TO BE WRIT DOWN AS KEEPING IT." The spelling is better than Cinderfoot's.

# ---------------------------------------------------------------- side quests

[quest grv_tags]
name = Blank Tags
kind = side
region = The Deepholds
level = 12
stage 10 = Ivar Stonesson swore the Oath-in-Arms on the Wall of Law. The stone is white, his tags are smooth, and in nine days he will be declared Oathless. He stands under the blank at the east end of the Wall; rub it and see whether his oath is still there.
stage 20 = The oath is there, and his name under it. Tell Ivar.

[quest grv_anvil]
name = The Thousandth Anvil
kind = side
region = The Deepholds
level = 12
stage 10 = Master Hild counts nine hundred and ninety-nine anvils in the Thousand Anvils, and a white square in the fourth row where her prentice stands all shift. Rub the white square.
stage 20 = The square was an anvil: "Sigrun Hildsdottir, Master." Hild does not remember a daughter. Tell her what it says, or tell her less.

[quest grv_measure]
name = A Matter of Measure
kind = side
region = The Deepholds
level = 11
stage 10 = At the Sworn Cup, Dagfinn swears the pint has shrunk and Hallbjorn swears it has not, and the Statute of Measures has gone white. Both will take a stranger's ruling. Hear Dagfinn and the potter Yrsa, in the inn, before you give it.
stage 20 = You have heard both. Give Hallbjorn the innkeeper your ruling.

[quest dph_survey]
name = Three Milestones
kind = guild
region = The Deepholds
level = 14
stage 10 = Surveyor Alfhild wants rubbings of the three old milestones of the Underway (on its first, third and fourth stairs), to correct the hold's map. The Underway must be open to you first.
stage 20 = You have all three milestones. The third names a hall that is on no map: Orrinhold. Bring the rubbings to Alfhild at the Survey, on Gravenhold's upper street.

[quest dph_toll]
name = The Toll Under the Mountain
kind = side
region = The Deepholds
level = 14
stage 10 = Grindle the troll has kept the Underway's second stair for eighty years, unasked. He wants it made lawful. Carry his petition to the Clerk of the Moot in Gravenhold.
stage 20 = The Clerk has entered Grindle as Keeper of the Second Stair, at a stipend of one cheese a month. Take him the news.

# ---------------------------------------------------------------- the streets

[npc grv_gatewarden]
name = Hafr Wicketward
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.1
script:
  if !plume_stone
    grv_gatewarden: The Great Gate is shut by vote. The wicket is open by argument. I guard both. One of them I guard with a clear conscience.
    grv_gatewarden: You may go out and come in. Wipe your feet coming in. That is not in the Statute. That is me.
  elif moot_swayed
    grv_gatewarden: They are taking the bars off the Great Gate tomorrow. It has been shut a month and it has swollen in the frame; it will take forty of us and a song. I have been asked to choose the song. I have never been so honoured or so frightened.
  else
    grv_gatewarden: The Gate stays shut. The wicket stays open. That is where the Moot has left it, and I stand in the difference. It is a draughty place to stand.

[npc grv_crier]
name = Shift-Crier Unn
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
script:
  if q.mq03 < 40
    grv_crier: FOURTH BELL, and all's argued! The Moot sits on the motion of Deepening! The Great Gate stands shut by a vote of five to one with one asleep! The price of lamp oil is a scandal!
  elif q.mq03 < 60
    grv_crier: SIXTH BELL! The Moot is risen! A surface embassy carries its case hall to hall, as is its right! Runesmith Ironvow is INSIDE THE HOLD, mothers, mind your statutes!
  elif !plume_stone and moot_swayed
    grv_crier: SEVENTH BELL! Four to three, the hammers have it! The Underway is unsealed for the embassy! The High Graver was heard to say "I can count"!
  elif !plume_stone
    grv_crier: SEVENTH BELL! The seal of the Seven Hammers is BROKEN on the Underway door! Runesmith Ironvow stands in contempt! Her oath-tags are to be struck! ...Bless her, the mad loud thing.
  elif moot_swayed
    grv_crier: FIRST BELL of a new day! The Plume of Stone is come up out of the Forge! The Deepening is withdrawn! A new course is cut on the Wall of Law, and it is all names! Go and read them, they'd have read yours!
  else
    grv_crier: FIRST BELL! The Plume of Stone is come up out of the Forge, carried by persons in contempt! The Moot does not know what to do! This is not news, but today there's a reason for it!

[npc grv_deepener]
name = Styr Blockhewn
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if plume_stone and moot_swayed
    grv_deepener: I was a Deepener. I am still a Deepener, in my bones. But I went and read the new course on the Wall, and my brother's name is on it, and I did not know I had a brother. Whatever I am now, it is not a thing with a door to hide behind.
  elif q.mq03 >= 60
    grv_deepener: So they have let you down the Underway. Well. If the Wyrm wakes, it will not be a Deepener who woke it. Carve that.
  else
    grv_deepener: Seal it, I say. Gate, stair, every crack. We have water, we have ore, we have mushrooms for nine hundred years. What is up there that we need? Weather? Humans? Cheese?
    grv_deepener: ...The cheese I grant you. We could lay in cheese.

[npc grv_openhand]
name = Liv Roadwright
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.1
script:
  if plume_stone and moot_swayed
    grv_openhand: We march when the lamplighter sends word. I have never marched. I have built a great many roads and never once walked to the end of one. I have bought new boots. I look at them.
  elif q.mq03 >= 60 and grv_moot_defied
    grv_openhand: Ironvow broke the seal. I am an Open Hand; I ought to be cheering. I am not. She did the thing I wanted in the way that will make it hardest ever to want again.
  else
    grv_openhand: The white is on the fourth course of our own Wall. INSIDE. And Flintlaw would shut the door, as if the thief were still in the street. An open hand can at least catch hold of something.
    grv_openhand: Farwalker is the only Hammer who says so. One vote. If you are who the crier says you are, find him three more.

[npc grv_stranded]
name = Osbert Tunn
sprite = char.merchant
face = face.folk.merchant.2
script:
  if !grv_gate_open
    grv_stranded: I sell buttons. I came in for a morning, the day of the vote, to sell buttons. Now I am the only human in Gravenhold and they keep asking me to explain things. "Why does your king burn a candle?" I don't KNOW. I sell BUTTONS.
  elif !plume_stone
    grv_stranded: The wicket's open and I could go. I find I've sold every button I had. They don't have buttons, you see; they have toggles, and litigation over toggles. I am going to be extremely rich. I am staying till Thursday.
  else
    grv_stranded: I've been made a Friend of the Hold. There's a tag. I had to grow a beard to hang it on. My wife will not know me. I'm not certain that's a drawback.

[npc grv_bench_elder]
name = Old Sverre
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if plume_stone and moot_swayed
    grv_bench_elder: I read the new course this morning. Slowly. It took till the third bell. Every name, aloud. Somebody said, "Sverre, you never knew half of those." I said, "That is why it wants doing aloud."
  else
    grv_bench_elder: I come and read the Wall every day, first statute to last. Eighty years. Not for the law; I know the law. To see that it is all still there.
    grv_bench_elder: A month ago I got to the fourth course and my voice stopped. There was nothing for it to say. I sat down on this bench. I have not got past the fourth course since. I begin again at the top each morning, in case.

[npc grv_carver]
name = Mason Eirik
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if plume_stone and moot_swayed
    grv_carver: "THESE THINGS WERE SO." That is my line. I cut it. Then the names. The lamplighter reads them off the white and I cut them back in. It is the first time in my life I have carved to dictation from a wall.
  else
    grv_carver: I am Wall-mason. When the Moot makes a law, I cut it. When the Moot unmakes a law, I fill it and face it. That is the trade and I have plied it sixty years.
    grv_carver: Nobody told me what to do when a law unmakes itself. I put my chisel to the white last week, to cut SOMETHING there. The edge would not bite. It slid, like a pen on wax. I have not told the High Graver. He has enough that will not bite.

[npc grv_advocate]
name = Advocate Thyra Clause
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.0
script:
  if q.mq03 >= 60 and grv_moot_defied
    grv_advocate: I have been retained by Runesmith Ironvow for her appeal. She paid me in advance, with a slab that said "IN ADVANCE". The case is hopeless. I have not been so happy in years.
  else
    grv_advocate: My client's contract was cut on that stone. Twelve tons of copper, delivered; payment on the carving. The carving has gone. The copper has not come back. So: is he owed?
    grv_advocate: I am suing the stone for non-appearance. The stone has not entered a defence. I expect judgment by default, and then I shall have to work out how to collect from a wall.
    if party brakka
      brakka: Thyra! Sue the mason's guild as guarantor. Statute of Surfaces, clause four: "the Wall shall bear what is put upon it."
      grv_advocate: ...Ironvow. You are in contempt of something, somewhere, I am sure of it. That is very good. I shall steal it.

[npc grv_child]
name = Little Hlif
sprite = char.child_f
face = face.folk.child_f.4
move = wander
script:
  grv_child: This is my pebble. It has my first word on. Da carved it. It says NO.
  choice
    "That's a good word."
      grv_child: It is the BEST word. I am going to be a Hammer.
    "Can I see?"
      grv_child: No.
    "Mine would have said 'lamp'."
      grv_child: You haven't got one. I can tell. You've nothing on you that says who you are. Are you allowed?
  if plume_stone
    grv_child: Ma says the lamp-person is on the Wall now. At the bottom of the Forge. In BIG stone. So you ARE allowed.

[npc grv_lampkeeper]
name = Lamp-Warden Ketil
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if !grv_lamp_met
    set grv_lamp_met
    grv_lampkeeper: Hold. Let me see your hands. ...Wick-black under the nails, and a burn on the thumb where the trimmer slips. You are a lamplighter.
    grv_lampkeeper: Four thousand lamps in Gravenhold and I am Warden of the lot. We have no sun; if I miss my round there is no morning. Sit. Colleague. What oil do you burn?
    choice
      "Rape-seed. Whale, on feast days."
        grv_lampkeeper: Rape-seed! Thin stuff. You must trim twice a night. I honour you. Take this; it is our own, off the deep seams. It burns nine hours and it does not smoke.
      "Whatever Marta's store had."
        grv_lampkeeper: Ha. The true answer. Every lamplighter in the world burns whatever the store had. Take this. Ours. Nine hours and no smoke.
      "The man who taught me chose it. He's gone."
        grv_lampkeeper: Ah. Then you carry his round as well as your own. That is how it is done. I carry four dead Wardens' rounds; I know which lamps were whose. Take this, for his.
    give ink_flask
  elif plume_stone
    grv_lampkeeper: You went down past where my lamps stop. I have never been past where my lamps stop. Was it dark?
    grv_lampkeeper: ...Do not tell me. I should only want to go and light it.
  else
    grv_lampkeeper: There are eleven lamps on the fourth-course gallery that I trim every round and cannot say why they are there. They light a blank wall. I trim them anyway. A lamp is a promise that someone will come by.

[npc grv_porter]
name = Chain-Bearer Bui
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.0
script:
  if q.dph_survey >= 100
    grv_porter: She has had me carry the great map down and lay it flat, and she has cut a hall onto it where there was solid rock. ORRINHOLD. I asked how she knew its shape. She said, "I don't. I have cut a question."
  else
    grv_porter: I carry the measuring-chain for Surveyor Alfhild. Sixty-six feet of iron links. She is in the Survey, there, the door with the compass. She wants somebody to go down the Underway for her. It will not be me. I have the chain to think of.

[npc grv_charmer]
name = Asa Springward
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.0
script:
  if !grv_spring_met
    set grv_spring_met
    grv_charmer: Mind the rail. That is the hold's inkwell. Yes, we have one; every great city sits on one. The humans built a school on theirs. We put a rail round ours and a sign that says DO NOT.
    grv_charmer: Lumen is ink that has not been taught manners. We do not write with it. We let it sit in stone until it has learned to stay, and then I sell it.
  else
    grv_charmer: Wards and rings. Everything is carved, nothing is inked, and if it fails you may bring it back and argue.
  shop grv_charms

[npc grv_ivar]
name = Ivar Stonesson
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.0
script:
  if q.grv_tags >= 100
    if grv_tags_honest
      grv_ivar: Nine days I stood before the hold with no oath on me, and said so, to anyone who asked. It was the worst nine days of my life. Then you stood up and read it off the white, and Oddny struck it new, and every one of the forty was behind me in a line to do the same.
      grv_ivar: I am a wall with a name. I can say it again. It means more the second time. I would not have chosen to learn that.
    else
      grv_ivar: The tags are good. Nobody has looked twice. It is my oath, word for word; you read it yourself. And every time they chime I hear that I did not stand up and say I had lost it. A small thing. It chimes a great deal.
  elif q.grv_tags == 20
    grv_ivar: You had your hand on the white. I saw your lips move. Do not be gentle with me. Is it there?
    * You tell him: the Oath-in-Arms, entire, and forty names beneath, and his the thirty-first.
    grv_ivar: Thirty-first. Yes. I stood between Garm's girl and a fellow from the lower watch who had hiccoughs. I had forgotten the hiccoughs. It is THERE. I am not a liar.
    grv_ivar: But no one else can read it. There are two ways. I go to the tagsmith and stand nine days unsworn in the public street, and then swear again with you for witness. Or Oddny strikes me the same tags tonight, quietly, and no one need know they were ever blank. She has offered. She says it is no forgery if the oath is true.
    choice
      "Stand the nine days. I'll witness."
        grv_ivar: I hoped you would say the other. I am glad you did not. A wall that hides its own cracks is not much of a wall.
        * Nine days later, as it will be told in the guardroom for years, a surface lamplighter stood at the Wall of Law and read forty names off bare white stone, and forty guards answered them.
        set grv_tags_honest
        gold 200
        rep graven 6
        xp 350
        quest grv_tags 100
      "Take the tags tonight. The oath's true; that's what matters."
        grv_ivar: It is true. It is. You read it. ...Yes. Tonight, then. Thank you. Here; I had put this by for the fine.
        set grv_tags_quiet
        gold 300
        rep graven -2
        xp 250
        quest grv_tags 100
      "You decide. It's your name."
        grv_ivar: That is the trouble. It is not, at present. That is the whole trouble. ...Come back when you have an opinion. I have nine days.
  elif q.grv_tags == 10
    grv_ivar: The white stone, there, behind me. Third from the end. Put your hand on it, if you will. I have put mine on it every day and felt nothing but cold.
  else
    grv_ivar: Do not look at my braid. ...You looked. Smooth, every one. A month ago they said IVAR STONESSON, HALL-GUARD, SWORN-IN-ARMS, and the year. I woke and they said nothing. Forty of us.
    grv_ivar: A Dvarrin whose tags are blank and who cannot show the stone he swore on is Oathless. It is the law. There is a grace of forty days. I have nine left. After that I am shaved and put out by the Underway door, and I may not say my own name inside the hold.
    choice
      "Let me look at the stone."
        grv_ivar: You? It is white. I have had masons look, and lore-keepers. ...Look. Yes. Look. I have nothing to lose but nine days.
        run grv_tags_begin
      "Do you remember swearing?"
        grv_ivar: I remember my knees hurt. I remember the cold of the stone under my hand. I do not remember one word of what I said. That is the part that frightens me. If the words went, did the oath?
        run grv_tags_begin
      "I'm sorry."
        grv_ivar: So is everyone. It is very kind and it does not chime.

[script grv_tags_begin]
script:
  quest grv_tags 10
  if grv_oath_read
    * You have already had your hand on that stone.
    quest grv_tags 20

[script grv_rub_oath]
script:
  * The fourth course of the Wall of Law, east end. White, and cold in a way the rest of the wall is not. Under your palm the grey comes up slowly, deep-cut, a soldier's letters:
  * THE OATH-IN-ARMS. I AM A WALL WITH A NAME. WHAT I STAND BEFORE SHALL NOT BE PASSED. WHAT STANDS BEHIND ME SHALL NOT BE HARMED. IF I FALL, READ ME HERE.
  * And below, in forty hands, forty names. You read down them. The thirty-first is IVAR STONESSON.
  set grv_oath_read
  if q.grv_tags == 10
    quest grv_tags 20
  if party corwin
    corwin: "If I fall, read me here." We'd nothing so good. We had a roll, in ink, in a tower that burned.

[script grv_rub_debt]
script:
  * A panel of the Wall of Law the size of a door, white as a tooth. People walking past it look somewhere else. Under your hand, letters rise: a tallyman's square capitals.
  * PAID IN FULL: THE CINDERFOOT COMPANY, THREE HUNDRED MARKS OF SILVER, FOR THE PUMPING OF THE FOURTH LEVEL. WITNESS THIS STONE.
  * At the foot, small and proud, a mason's mark: three chevrons and a dot.
  set grv_debt_seen
  if party brakka
    brakka: Three chevrons and a dot. That's old Vigdis Marrowcut. She taught me to hold a chisel. She'd have hated this. She'd have hit it.

[npc grv_hild]
name = Master Hild Ninefinger
sprite = char.smith
face = face.folk.smith.5
script:
  if q.grv_anvil >= 100
    if grv_anvil_truth
      grv_hild: I have set an anvil on the white square. SIGRUN HILDSDOTTIR, on the foot, deep. I cut it myself. I do not remember her. I have decided to love her on the evidence. It is a strange thing to do with one's eyes open, and I recommend it.
    else
      grv_hild: A thousand, again. Runa's anvil stands on the square and I can count to the end without my voice catching. A master whose name is lost; so you said. I light a lamp there at shift's end. For a stranger. It costs me nothing.
  elif q.grv_anvil == 20
    grv_hild: You have had your hand on the square. Runa told me. She says you went white yourself. Well? Was it an anvil?
    choice
      "It reads: Sigrun Hildsdottir, Master. Her anvil."
        grv_hild: Hildsdottir. That is "Hild's daughter". There is one Hild in the Thousand Anvils. I am she. I have no daughter.
        * She says it firmly. Then she looks down the row at Runa, standing by the white square in a prentice's apron cut for someone else's teaching.
        grv_hild: ...I took that girl on a month ago. I could not think why; I had no place for a prentice. She had a tag with the master's name gone smooth, and she was standing just there, and I heard myself say, "You'll do, you've been taught properly." By WHOM?
        grv_hild: There is a blade on my rack. Half ground. Not my hand, and so nearly my hand that I have not been able to scrap it. Take it. I cannot finish it and I cannot look at it. Somebody ought to swing what she made.
        grv_hild: And I shall cut her an anvil. I will take your word that I loved her. It is a great deal to take on a stranger's word. I find I can.
        give grv_sigrun
        set grv_anvil_truth
        rep graven 4
        xp 400
        quest grv_anvil 100
      "It was an anvil. A master's. The name's too far gone to read."
        * It is not true. The name came up clear as a bell. Hild looks at you for a moment longer than is comfortable.
        grv_hild: A master's. Well. That is something. It was not nothing that stood there, then. I am not going soft.
        grv_hild: Runa shall have an anvil on that square, and it shall be the Thousand again. Here. For your hand, and for the look on your face, which I shall not ask about.
        gold 300
        set grv_anvil_spared
        xp 250
        quest grv_anvil 100
      "Give me a moment."
        grv_hild: Take it. I have counted nine hundred and ninety-nine for a month. I can count it one more day.
  elif q.grv_anvil == 10
    grv_hild: Fourth row from the south, where Runa stands. White as flour. Put your hand to it, lamplighter. Mine is too hard; I feel nothing through the callus.
  else
    grv_hild: Nine hundred and ninety-eight. Nine hundred and ninety-NINE. ...And there it stops. It is called the Thousand Anvils. It has been called so for six hundred years. I counted a thousand every morning of my life until last month.
    grv_hild: Nobody stole one; you cannot steal an anvil, you can only regret trying. There is a white square in the fourth row. My new prentice stands by it all shift, like a dog at a door.
    choice
      "I'll look at the square."
        grv_hild: Do. They say you read the white. I do not say I believe it. I say I have run out of other things to try.
        run grv_anvil_begin
      "Maybe it was always nine hundred and ninety-nine."
        grv_hild: Child, I am a smith. I do not round up.
        run grv_anvil_begin
      "I've other work."
        grv_hild: So have I. Nine hundred and ninety-nine pieces of it.

[script grv_anvil_begin]
script:
  quest grv_anvil 10
  if grv_anvil_read
    * You have already had your hand on that square.
    quest grv_anvil 20

[script grv_rub_anvil]
script:
  * A square of floor in the fourth row, white as flour, exactly the size of an anvil's foot. The heat of the forges does not seem to reach it. Under your hand, a shape comes up through the white like a thing seen through ice: a horn, a face, a foot. Letters on the foot.
  * SIGRUN HILDSDOTTIR, MASTER. HER ANVIL. SHE STRUCK TRUE.
  set grv_anvil_read
  if q.grv_anvil == 10
    quest grv_anvil 20
  if party saffi
    saffi: Hildsdottir. The master here is called Hild. Oh. Oh, no. Don't make me be there when you tell her.

[npc grv_apprentice]
name = Runa
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if q.grv_anvil >= 100 and grv_anvil_truth
    grv_apprentice: Sigrun. My master was called Sigrun. I have said it forty times today. It does not bring back her face. But my hands know her grip on the tongs; Master Hild says I hold them wrong in exactly the way she must have. We are both learning her off me.
  elif q.grv_anvil >= 100
    grv_apprentice: I have an anvil. On the square. Master Hild set it herself. I ought to be glad, and I am. Only I have the feeling of having sat down in somebody's chair while they were out of the room.
  else
    grv_apprentice: I am prenticed. Look: a prentice-tag. It says whose prentice I am. Only the name has gone smooth, and nobody claims me, and Master Hild took me on out of what I think was pity.
    grv_apprentice: I stand here because my feet bring me here. Every shift. I get to this square and I hold out my hand for the hammer. To nobody. Then I feel a fool and go and sweep.

[npc grv_smith]
name = Brand
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.2
script:
  if q.cdf_letter >= 100
    grv_smith: She comes to the wicket on rest-days. I am teaching her to carve. She is teaching me to read ink. I can do my name. It looks like a spider's accident, but it says Brand, and it will say Brand until it rains.
  elif q.cdf_letter == 30
    grv_smith: Carry it flat. Both faces are cut. I polished it. If she laughs, do not tell me. If she cries, do not tell me that either. Tell me if she reads it twice.
  elif has cdf_letter
    if q.cdf_letter < 20
      quest cdf_letter 20
    * A young Dvarrin with a burn on his forearm like a horseshoe. You hold out Nell's letter. He goes grey to the ears, which is how his people blush.
    grv_smith: From Nell. From NELL. ...It is ink. It is all ink. Four pages. I cannot read ink. My master says ink is how humans lie to each other at a distance.
    grv_smith: You can read it. You are a surface person. Would you? Aloud? Quietly aloud. Master Hild has ears like a bat.
    * It is four pages of small news and large feeling, crossed and re-crossed. At the end, a postscript: "Mr Truegrain the assayer has asked me, and I have said I must think. I will not think long, Brand. I cannot stand at a shut gate for ever."
    choice
      "(Read him all of it, postscript and all.)"
        * You read it all. At the postscript he puts down his hammer, very carefully, as though it had become hot.
        grv_smith: Truegrain. He weighs his PORRIDGE. ...No. No, she is right. A gate is a gate. I have nine years of my time to serve. I have no business asking anyone to stand anywhere.
        grv_smith: But she shall have an answer, and it shall be one that will not run. Wait. Do not go. I have slate.
        set cdf_letter_whole
      "(Read him the letter. Leave the postscript out.)"
        * You read the four pages and fold the letter before the end. He listens with his eyes shut and his mouth a little open.
        grv_smith: Every word. She wrote all that, to me. In a thing that would wash off. That is either very foolish or the bravest thing I ever heard of.
        grv_smith: She shall have an answer that will not wash. Wait. Do not go. I have slate.
      "(Not here. Later.)"
        grv_smith: Later. Yes. When the master is at the far forge. I will be here. I am always here; that is what nine years means.
        end
    * He carves through the shift bell and the one after. When he hands it to you it is warm, and heavier than any letter has a right to be.
    take cdf_letter
    give cdf_slab
    quest cdf_letter 30
  else
    grv_smith: I am prenticed nine years to the Thousand Anvils. I used to go down with the ore carts to Cinderfoot of a rest-day. There was... the Gate is shut. I do not go down now. Pass me that swage. No. The one that looks sorry for itself.

# ---------------------------------------------------------------- the Sworn Cup

[npc grv_innkeeper]
name = Hallbjorn Deepcask
sprite = char.innkeeper
face = face.folk.innkeeper.3
script:
  if q.grv_measure == 20
    grv_innkeeper: You have heard Dagfinn and you have heard the potter. Both my witnesses and his have agreed to be bound. Well, stranger? What is a pint?
    choice
      "A pint is what the mug holds. The law is blank; your mugs are your own."
        grv_innkeeper: HA! Sound. Sound as a keg. Your bed is free in this house while the roof stands, and Dagfinn may drink elsewhere, if he can find an elsewhere.
        * Dagfinn finishes what is in his mug, which does not take long, and leaves without a word. The potter looks at the floor.
        set grv_measure_inn
        xp 150
        quest grv_measure 100
      "A pint is what it was when the law could be read. You thickened the mugs. Pay him back."
        grv_innkeeper: ...Yrsa TOLD you. Thale's knots. Yes. Yes, I had the walls made thick. The Statute was white, lamp oil's up, and I thought: who is to say? I will tell you who. A stranger with a mouth on.
        grv_innkeeper: A month of short pints, refunded to every tag on my slate. It will ruin me till Thursday. Dagfinn! Your stranger has cost me a fortune. Give the wretch something.
        "Dagfinn": Gladly. I have been right for a MONTH. Do you know how rare that is?
        give strong_tea 3
        gold 80
        set grv_measure_plaintiff
        xp 200
        quest grv_measure 100
      "Neither. Carve a new statute, here, tonight: this pot is a pint. Both of you sign it."
        grv_innkeeper: Carve it OURSELVES? Without the Moot?
        "Dagfinn": You cannot just MAKE law in a tavern.
        if party brakka
          brakka: Course you can. Statute of Custom: "what two parties and a witness carve and keep, binds them." Where d'you think the Wall came from? It started as a bar tab.
        * There is a long, grudging silence, and then the innkeeper fetches the old stone pint-pot from under the bar, and the potter fetches a chisel, and they cut it into the hearth-lintel: THIS POT IS A PINT. H. DEEPCASK. D. STOUT. WITNESS, A STRANGER.
        grv_innkeeper: It is the first new law in this hold in a month. It is about beer. Well. That is how you know we are not finished yet. A fee for the arbiter; half from each of us, and we will argue about which half.
        gold 120
        rep graven 3
        set grv_measure_statute
        xp 300
        quest grv_measure 100
      "I need to think."
        grv_innkeeper: Think by the fire. Thinking is free. It is the only thing in here that is.
  else
    if q.grv_measure >= 100 and grv_measure_inn
      grv_innkeeper: My arbiter! Your bed is made. No charge. I am a Dvarrin of my word, particularly when my word was profitable.
      choice
        "A bed, then."
          inn 0
        "What's the news?"
          run grv_inn_news
        "Not now."
    else
      grv_innkeeper: The Sworn Cup. Named for the first oath ever taken in this hold, which was to pay for the round. Beds are forty.
      choice
        "A bed for the night."
          inn 40
        "What's the news?"
          run grv_inn_news
        "What's the shouting about?" if q.grv_measure == 0
          grv_innkeeper: Dagfinn Stout, there, by the hearth. Forty years my customer. Says my pint has shrunk. I say it has not. Ordinarily we would walk to the Wall and read the Statute of Measures and one of us would buy. The Statute of Measures went white last month.
          grv_innkeeper: So now a pint is a matter of OPINION, and we have had opinion in here every night for four weeks, and it is bad for the furniture. Will you rule on it? You have no beard in the matter. Hear him, hear the potter who made my mugs, and tell me what a pint is.
          choice
            "I'll hear them."
              quest grv_measure 10
            "I don't drink enough to judge."
              grv_innkeeper: That is exactly the qualification.
              quest grv_measure 10
            "No."
              grv_innkeeper: Then duck when he starts.
        "Nothing."

[script grv_inn_news]
script:
  if q.mq03 < 40
    grv_innkeeper: The Deepening. Flintlaw wants the Gate filled with slag. Half my custom says aye and the other half says where's the cheese to come from. I say nothing. I serve both halves.
  elif q.mq03 < 60
    grv_innkeeper: The embassy is going hall to hall. That is you. They are laying odds at the back table. I would not look; it is not flattering.
  elif !plume_stone
    grv_innkeeper: Somebody is down the Underway for the first time since my grandfather's day. That is also you. I have had the fourth-stair echo described to me by nine customers and it says something different to each.
  else
    grv_innkeeper: You came up with it. I had a cask put by in case. I had a second, smaller cask put by in case not. We will open the first and say nothing of the second.

[npc grv_inn_plaintiff]
name = Dagfinn Stout
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.1
script:
  if q.grv_measure >= 100
    if grv_measure_inn
      grv_inn_plaintiff: "A pint is what the mug holds." I have come back for my hat. I am not drinking. I am standing here, not drinking, at him.
    elif grv_measure_plaintiff
      grv_inn_plaintiff: Right for a month, and refunded. I have had the refund carved on a tag. It is my favourite tag. I may be buried in it.
    else
      grv_inn_plaintiff: My name is on a law. D. STOUT. On the lintel. Children will read that. I have had to buy a better coat.
  elif q.grv_measure >= 10
    grv_inn_plaintiff: Forty years I have drunk a pint in this house at the fourth bell. A Dvarrin knows his pint as he knows his own boot. A month ago the bottom came up to meet me a swallow early. A SWALLOW. I am not drunk enough by the fifth bell. That is my evidence.
    grv_inn_plaintiff: The mug looks the same. I grant that. It is the same height and the same girth. I have measured it with my thumb. But it is short, stranger. A thing can look right from outside and be short.
    set grv_heard_plaintiff
    run grv_measure_heard
  else
    grv_inn_plaintiff: It has SHRUNK, Hallbjorn! I do not care what your mug says! My STOMACH is a sworn witness!

[npc grv_inn_witness]
name = Yrsa Claywright
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if q.grv_measure >= 100
    if grv_measure_statute
      grv_inn_witness: I cut the letters. THIS POT IS A PINT. Six words; I have never worked so carefully. I am a potter. I had not thought I would ever be the one who made a thing true.
    else
      grv_inn_witness: I have gone back to honest walls. A thumb thick at the foot, no more. Hallbjorn may order what he likes. A pot ought to be what it looks like. So ought a potter.
  elif q.grv_measure >= 10
    grv_inn_witness: I made his mugs. All sixty, new this month. You are the arbiter? ...Then I will say it, because nobody has asked me straight and I am tired of not being asked.
    grv_inn_witness: He ordered them the same without and a thumb thicker within. "For strength," he said. He is not lying; they are very strong. They are also a swallow short. He knew. I knew. The Statute was white, and there was no stone to say we mustn't.
    grv_inn_witness: That is what frightens me, stranger. Not the white. How quickly we all found a use for it.
    set grv_heard_witness
    run grv_measure_heard
  else
    grv_inn_witness: I am a potter. I am having a quiet drink. I have nothing to say about the size of anything.

[script grv_measure_heard]
script:
  if grv_heard_plaintiff and grv_heard_witness and q.grv_measure == 10
    * You have heard them both. Hallbjorn, behind the bar, is polishing a mug with great innocence.
    quest grv_measure 20

[npc grv_inn_bard]
name = Skald Ormar
sprite = char.bard
face = face.folk.bard.3
script:
  grv_inn_bard: I am reciting the Statute of Inheritance. As an epic. It has heroes: the Eldest Child, the Residual Legatee. It has a monster: Clause Fourteen.
  if plume_stone
    grv_inn_bard: I have begun a new one. "The Lamplighter Under the Dragon." It has no clauses at all. The audience is suspicious but they are staying.
  elif q.mq03 >= 40
    grv_inn_bard: They want the Ironvow slabs set to verse. All thirteen. I have got as far as "WHEREAS". It scans. Nothing after it does.
  else
    grv_inn_bard: We do not have songs about love. We have songs about contracts entered into for love, which is the same thing with the vagueness taken out.

# ---------------------------------------------------------------- shops

[npc grv_shopkeep]
name = Dalla Flint
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
script:
  if q.mq03 < 60
    grv_shopkeep: Flint and Daughters. I am Flint; the daughters are in the back, arguing about the name. Remedies, flasks, bread that keeps. Every price is carved on the shelf. If you haggle, I must re-carve. Consider the shelf.
  elif !plume_stone
    grv_shopkeep: The Underway, is it? Burn balm. No, more than that. The Forge is at the bottom, and it is called the Forge for a reason, and the reason is not poetry.
  else
    grv_shopkeep: You are the ones on the Wall. I gave you fair prices before you were carved. I want that remembered, now that it would be good for trade.
  shop grv_general

[npc grv_shop_gossip]
name = Thordis Greywether
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if plume_stone
    grv_shop_gossip: I knew Ironvow as a child. She sued me for a ball that went over my wall. She was six. She WON. I have followed her career with dread and pride.
  elif grv_moot_defied
    grv_shop_gossip: Contempt of the Moot entire! There has not been a contempt of the Moot entire since Bolli Nine-Writs, and he was at least drunk. She did it SOBER. In daylight. Well, lamplight.
  else
    grv_shop_gossip: You came in with the Ironvow girl. She is Flintlaw's sister's daughter, you know. The sister was the same. Dorrin was the quiet one. Imagine.

[npc grv_armourer]
name = Proof-Master Gunnar
sprite = char.smith
face = face.folk.smith.1
script:
  if !grv_arms_met
    set grv_arms_met
    grv_armourer: The Proving Hall. Nothing leaves here that has not been struck nine times by Eydis, there, with the maul. If it bends, it is scrap. If it breaks, it is a lesson. If it holds, it has a price.
  else
    grv_armourer: Runed hammers, lamellar, proved blades. Each has its maker's oath in it. If the oath fails, bring it back and bring the pieces; we shall want to know which word broke.
  shop grv_arms

[npc grv_arms_prover]
name = Eydis the Prover
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.5
script:
  grv_arms_prover: I hit things. Nine times each. Thirty years. I have opinions about every smith in this hold and I express them with a maul.
  if party brakka
    grv_arms_prover: Ironvow. Is that Counter-argument? Give it here. ...No. I will not strike it. I struck it once, the year you made it. My maul has a dent that says so.
    brakka: Ha! She cried, Eydis did. Nine blows and not a mark. I'd have cried myself if I hadn't been busy gloating.

[npc grv_tally_clerk]
name = Under-Tallier Finn
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if grv_sway_debt and !grv_debt_paid
    grv_tally_clerk: She stopped her beads. I have clerked here nineteen years. I did not know they COULD stop. I thought they were part of how she breathed.
  elif grv_sway_debt
    grv_tally_clerk: Paid by a third party in full, without haggling. I have had to open a new column. I have headed it "Inexplicable".
  else
    grv_tally_clerk: I keep the lesser accounts: bread, candles, fines for shouting after the ninth bell. The Cinderfoot debt is hers. Nobody touches the Cinderfoot debt. It has its own shelf, and a lamp.

[npc grv_echo_pupil]
name = Lore-Pupil Sif
sprite = char.scholar
face = face.folk.scholar.6
script:
  if grv_sway_riddle
    grv_echo_pupil: He has asked me to carve the third riddle over the door. And under it: ANSWERED BY ONE WHO COULD NOT BE ASKED. I said that makes no sense. He said, "Good. Then it will be remembered."
  else
    grv_echo_pupil: I am his pupil. I think I am his only pupil. There is a second set of slates on the shelf, half filled, in a hand that is not mine. He tells me they are old. The chalk is not dry.
    grv_echo_pupil: If he offers you riddles, the answers are always something a miner would know or something nobody would. Do not be clever. He hates clever.

[script grv_echo_rub]
script:
  * A floor-slab in the Echo Hall, worn by eight hundred years of pacing lore-keepers. Something older than the wear is cut into it, and the hall says it back to you as you read:
  * THE FEATHER WAS GIVEN US TO KEEP. NOT TO USE. WE ASKED THE BINDER: KEEP FROM WHOM? HE DID NOT ANSWER. SO WE PUT IT UNDER THE WORST THING WE KNEW OF, AND WROTE A LAW AGAINST LOOKING.
  * And below, in a later, drier hand: THE BINDER HAS NOT ANSWERED SINCE, EITHER.
  if !grv_echo_seen
    set grv_echo_seen
    xp 120

[npc grv_grandson]
name = Torvi
sprite = char.child_m
face = face.folk.child_m.2
script:
  if grv_sway_heir
    grv_grandson: Gran let me hold Da's pebble. It says MORE. Mine says BOOT. I asked which is better and she laughed till she had to sit down. I think that means mine.
  else
    grv_grandson: That is my da's stool. I am not to sit on it. I am to grow into it. I measure every rest-day. I am a hand short.
    grv_grandson: Gran goes quiet when the lamps are trimmed. That is when he used to come off shift. I make a noise then, on purpose. She says I am a trial. She does not say stop.

[npc grv_hearth_cat]
name = Slag
sprite = char.cat
face = face.folk.cat.1
script:
  * A cat the colour of furnace ash, asleep on the one stool in the hall that nobody else is allowed to sit on. It opens one eye, considers the Statute of Trespass, and closes it again.

[npc grv_tagsmith]
name = Oddny Stampwell
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if q.grv_tags >= 100 and grv_tags_honest
    grv_tagsmith: Forty-three re-sworn, with a witness who could read the stone. I struck every tag myself. I put a small mark on the back of each: a lamp. It is not in the Statute. Nobody has objected.
  elif q.grv_tags >= 100
    grv_tagsmith: I struck his tags at night with the door barred. Every word is true; you read it. But I have been a tagsmith fifty years and that is the first stamp I ever made that I should not like to see the back of.
  elif q.grv_tags >= 10
    grv_tagsmith: Stonesson? A good lad. I told him: I will strike them again tonight and no one the wiser. It is his own oath. Who is harmed? He will not have it without proof that the oath is still on the stone. Stubborn. It is what makes them worth tagging.
  else
    grv_tagsmith: Debts, oaths, births, partnerships. If it is true and it matters, it goes on a tag and the tag goes in your beard. A Dvarrin's face is a ledger. You can read a stranger's whole life while he orders a drink.
    grv_tagsmith: This month I have had forty come in with tags gone smooth. I can strike a tag. I cannot strike one without the stone to copy it from. A tag that says what its owner wishes were true is called jewellery.

[npc grv_tag_customer]
name = Hogni Twice-Wed
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.2
script:
  grv_tag_customer: I am having a tag struck off. A debt, paid. It is the best feeling there is; she files it through and it drops in the bowl with a little ring. Some keep them. I have mine made into a spoon.
  if plume_stone
    grv_tag_customer: They say Ironvow carved the lamplighter's name under the Wyrm with no tag to copy from. Carved first, and let the tags catch up. It is backwards. I have been thinking about it all day.

[npc grv_surveyor]
name = Surveyor Alfhild
sprite = char.scholar
face = face.folk.scholar.7
script:
  if q.dph_survey >= 100
    if grv_survey_truth
      grv_surveyor: ORRINHOLD is on the great map. I cut it in outline only: a hall-shape, and a question inside. Bui says a map ought to show what is there. I say this one now shows what is missing, and that is the more use to us at present.
    else
      grv_surveyor: I have filed the third stone as "mason's error". It is the tidy answer. I put the rubbing in the drawer. I have opened the drawer four times today.
  elif q.dph_survey == 20
    grv_surveyor: Three! All three? Lay them out. First stair: "GRAVENHOLD, HALF A LEAGUE." Good. Third stair: "THE FORGE, BELOW; DO NOT." Just as recorded. And the fourth...
    grv_surveyor: "ORRINHOLD, THREE LEAGUES EAST." There is no Orrinhold. East of the fourth stair is solid rock; I have sounded it myself. A milestone to nowhere. A mason's joke. A mistake.
    choice
      "Or a hall that's been erased, and only the milestone forgot to forget."
        grv_surveyor: ...Three leagues east. There is a blind gallery there, ends in a white face. We logged it as chalk. There is no chalk in Brannoch.
        grv_surveyor: A whole hold. Nine thousand people, if it was like ours. And we have been walking past its milestone for a month, reading it and thinking nothing. I am going to cut it on the map. If I cannot have the hall I will at least have the hole.
        gold 350
        give seed_wit
        rep graven 4
        set grv_survey_truth
        xp 400
        quest dph_survey 100
      "You know the rock better than I do. Call it an error."
        grv_surveyor: Yes. Yes, an error. One must not put things on a map on a stranger's guess. Here is your fee, and my thanks. It is good work. Most of it is good work.
        gold 350
        xp 250
        quest dph_survey 100
  elif q.dph_survey == 10
    if q.mq03 < 60
      grv_surveyor: The Underway is still sealed to you. When the Moot unseals it, or somebody does, the stones are on the first, third and fourth stairs. They are worn smooth. You will need to take a rubbing to read them.
    else
      grv_surveyor: First, third and fourth stairs. They are worn; rub them. Bring me what they say, exactly, misspellings and all. A surveyor who improves her sources is a novelist.
  else
    grv_surveyor: Survey of the Deep Roads. I map what is under what. It is slower than it sounds, and it sounds slow.
    grv_surveyor: The Underway has three milestones nobody has read in eighty years, since the Moot sealed it. If you are truly going down, I would pay well for a rubbing of each. Three hundred and fifty, for all three.
    choice
      "I'll take the rubbings."
        grv_surveyor: First, third and fourth stairs. I will be here. I am always here; the map is too big to move.
        quest dph_survey 10
        if dph_stones >= 3
          * You have already read all three.
          quest dph_survey 20
      "Why was the Underway sealed?"
        grv_surveyor: The record says: "by reason of what is below." That is the whole entry. My people will carve nine hundred words about a goat. When we are short, we are frightened.
      "Not now."
        grv_surveyor: It has waited eighty years. It is stone; it is good at it.

# ---------------------------------------------------------------- on the Underway

[script dph_milestone_1]
script:
  * A milestone, worn as smooth as a river cobble. Under your hand: GRAVENHOLD, HALF A LEAGUE. KEEP LEFT. THE MOOT IS NOT LIABLE.
  if !dph_stone_1
    set dph_stone_1
    add dph_stones 1
    run dph_stones_check

[script dph_milestone_2]
script:
  * A milestone, cracked across. Under your hand: THE FORGE, BELOW. DO NOT. And smaller, added later by someone with a point to make: I MEAN IT. D.F.
  if party brakka
    brakka: "D.F." That's Uncle. He'd have been about ninety. He was a prig even then.
  if !dph_stone_2
    set dph_stone_2
    add dph_stones 1
    run dph_stones_check

[script dph_milestone_3]
script:
  * A milestone standing at the mouth of a side-gallery that ends, twenty paces in, at a face of flat white. Under your hand, slowly: ORRINHOLD, THREE LEAGUES EAST. GUESTS WELCOME. BRING YOUR OWN CUP.
  * You have seen the maps of the Deepholds. There is no Orrinhold.
  if party brakka
    brakka: Orrinhold. Orrin... no. Nothing. And I'd know; I've sued every hold in Brannoch. I've a gap in my grudges, and I don't HAVE gaps in my grudges.
  if !dph_stone_3
    set dph_stone_3
    add dph_stones 1
    run dph_stones_check

[script dph_stones_check]
script:
  if dph_stones >= 3 and q.dph_survey == 10
    * That is all three milestones. Surveyor Alfhild will want them.
    quest dph_survey 20

[npc dph_grindle]
name = Grindle
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.3
script:
  if q.dph_toll == 20
    * You tell him: entered, carved, Keeper of the Second Stair, one cheese a month.
    dph_grindle: WRIT DOWN. Grindle is WRIT DOWN. In the stone, with the little people. Say the words again.
    * You say them again. A deep troll, blind and pale and the size of a hay cart, sits down on the Underway and makes a noise like a culvert in spring.
    dph_grindle: Eighty year Grindle keep the road and nobody know. Now if Grindle go white, somebody read: here was Grindle. Go by, lamp-smell. Go by always. No toll. Grindle find this in the dark; it is for you.
    give gold_ingot
    give seed_life
    xp 400
    quest dph_toll 100
  elif q.dph_toll >= 100
    if dph_grindle_fought
      end
    dph_grindle: Go by, lamp-smell. Keeper says. First cheese came down Tuesday on a rope. Grindle did not eat the rope. Is that right? Nobody carved about the rope.
  elif q.dph_toll == 10
    dph_grindle: You have Grindle's stone. You take it UP. To the scratch-scratch one, the clerk. Then you come and say what she say. Grindle wait. Grindle is good at wait.
  else
    * Something very large is sitting across the stair. It is pale as a mushroom and has no eyes to speak of. It has, propped beside it, a slab of roof-fall with tally-marks bitten into it. A great many tally-marks.
    dph_grindle: HALT. Who goes on the Underway. Statute of Roads say: toll. Grindle hear it through the door, eighty year. Grindle know all the Statutes. Little people talk LOUD.
    if party brakka
      brakka: A troll. Citing the Statute of Roads. At ME. ...Which clause?
      dph_grindle: Clause six. "Who keeps a road may ask a toll of who walks it." Grindle keep the road. Grindle sweep it. Grindle eat the bats.
      brakka: He's RIGHT. He's got it word for word. He's just not appointed. Oh, I LIKE him. Client, we are not hitting this troll. This troll has a case.
    dph_grindle: Toll is: hundred shiny, or three bread, or you take Grindle's stone up to the scratch-scratch clerk so Grindle be WRIT DOWN keeper. Or you fight Grindle. Grindle not want fight. Fight is not in Statute.
    choice
      "I'll carry your petition to the Clerk of the Moot."
        dph_grindle: You WILL? Little people never will. Here. Carry flat. Grindle bit the letters careful.
        give dph_petition
        quest dph_toll 10
        set dph_grindle_passed
      "A hundred in gold." if gold >= 100
        gold -100
        dph_grindle: Paid. Grindle make a mark. Go by. ...You sure you not take the stone up? No. Grindle ask the next one. In eighty year.
        set dph_grindle_passed
      "Three loaves of travel bread." if has travel_bread 3
        take travel_bread 3
        dph_grindle: Bread! Old bread! The best is old. Go by. Grindle make a mark.
        set dph_grindle_passed
      "We're not paying a troll."
        dph_grindle: Then is fight. Grindle is sad. Grindle make a mark first: "one, would not pay".
        battle deep_troll noflee nolose
        if won
          * The troll goes down like a quarry face. He is not dead; trolls seldom are. He gathers up his tally-slab, with dignity, and shuffles off into a side-gallery to count somewhere he is appreciated.
          set dph_grindle_gone
          set dph_grindle_fought
          xp 300
          quest dph_toll 100
        else
          * Grindle picks each of you up by the scruff, sets you back on the stair facing uphill, and makes a mark. "One, would not pay, and LOST."
          heal
      "Not yet."
        dph_grindle: Grindle wait. Grindle has done eighty year. Grindle can do a bit more.

[npc dph_oathless_camp]
name = Ragnfrid the Unsworn
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if !dph_oathless_met
    set dph_oathless_met
    * A fire of mine-props, and round it a dozen Dvarrin with shaved chins and braids hung with blank metal. They do not reach for their picks. One woman stands, slowly, with her hands where you can see them.
    dph_oathless_camp: Peace. Not all the Oathless are the kind that jump you on the stair. Those are the old sort: thieves, debt-breakers, put out for cause. We are the new sort. We were put out for nothing. For going white.
    dph_oathless_camp: Ragnfrid. I was a hall-guard. My tags went smooth a month before the forty, before anyone knew it was a sickness. They gave me the forty days and I could not find my stone. So. The door, and the razor.
    if party brakka
      brakka: Ragnfrid Halvardsdottir. You stood door at my naming-day. I KNOW you. And they shaved you? On a blank? Who signed it? I want the name of who signed it.
      dph_oathless_camp: Your uncle, Ironvow. He wept. He signed it anyway. It was the law. That is the thing about him.
  elif plume_stone and moot_swayed
    dph_oathless_camp: A runner came down. The Moot will re-swear us on new stone, with a witness who can read the white. I told her I would think about it. I have thought. We are coming up. Slowly. One does not hurry back to people who shaved one.
  elif plume_stone
    dph_oathless_camp: You came back up past us with the thing itself. We felt it go by, like a cart of warm iron. If the hold will not have us, lamplighter, the road will. Say the word when you march. We have picks, and nothing left to be struck off.
  else
    dph_oathless_camp: We trade, if you have need. What we find, what we mend. Below here is the Forge door, and heat, and things made of it. Buy the balm.
  choice
    "Show me what you have."
      shop dph_oathless_shop
    "What's below?"
      dph_oathless_camp: One more stair, and then the iron door. A woman in black plate went down three days ago, alone. She paid for a draught and said "thank you" as though it were a foreign word. Her crest was filed through. We know what that looks like. We did not ask.
    "Take care of each other."
      dph_oathless_camp: It is all we are sworn to, now. It turns out to be most of it.
