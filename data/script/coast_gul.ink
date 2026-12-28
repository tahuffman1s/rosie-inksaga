# Gullsworth and Tallow Cove: people, rubbings, side quests.

[item gul_gull_egg]
name = Gull's Egg
kind = key
price = 0
desc = Speckled, warm, and obtained at some risk to a nine-year-old.

[quest gul_q_tallow]
name = Tallow and Candles
kind = side
region = Tidewrit Coast
level = 18
stage 10 = Mister Crisp, an exciseman of the Moot staying quietly in Gullsworth, wants the smugglers' ledger from Tallow Cove, a cave down the shore to the south-west of the town.
stage 20 = You have the Tallow Ledger. Nearly every name in Gullsworth is in it, mostly for candles. Crisp will pay for it. Sister Ebb at the Net-Loft Chapel would burn it. The Tallow Man in the shuttered house would like it back.

[quest gul_q_dog]
name = The Dog on the Quay
kind = side
region = Tidewrit Coast
level = 18
stage 10 = A dog sits by a white patch on Gullsworth quay, waiting for a boat. Nobody knows whose dog it is. Sister Ebb keeps the list of those lost at sea, in the Net-Loft Chapel; the list may know. (Rub where the writing is faint.)
stage 20 = The list had a white line in it. Rubbed, it gave a name: DAVY PASK. The chandler is called Pask. So is the dog's waiting, perhaps.

# ------------------------------------------------------------------ the street

[npc gul_net_mender]
name = Net-Mender Joan
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if gul_tallow_sold
    gul_net_mender: Exciseman's fined half the town. For CANDLES. I've a summons here I can't read, because I've nothing to read it by. There's a joke in that and I'm too cross to find it.
  elif isl_hag_dead
    gul_net_mender: Light's back and the boats are out nights. I've more net to mend than fingers. That's the right way round. A month I sat here with whole nets and nothing to do but look at the Rock.
  else
    gul_net_mender: Mending. Always mending. It's all holes held together with string, a net; you could say that of most things if you'd the time.
    gul_net_mender: The Rock's dark and the men won't fish past sundown. So the catch is half, so the tithe to Sable's half, so Sable's put the price of lamp-oil up to make the difference. To a town with no light. You'd laugh if it were someone else's town.

[npc gul_dog]
name = A Dog
sprite = char.dog
face = face.folk.dog.1
script:
  * A brindled dog sits at the edge of the quay beside a patch of planking that is white, like new wood, like spilled milk. It is watching the harbour mouth. Its tail moves once when a boat comes in, and stops when the boat is not the one.
  if q.gul_q_dog == 0
    * It has a rope collar, tied by someone who knew knots. There is no name on it.
    if party elowen
      elowen: It is waiting for a person the whole town has forgotten. It does not know how to forget. I think that is the best thing I have ever seen an animal do, and the cruellest.
    if party nib
      nib: Dog remembers. Dog cannot make it a song. Poor dog. Nib knows.
    quest gul_q_dog 10
  elif q.gul_q_dog == 20
    * {wren} says "Davy" quietly. The dog's ears come round. It looks at {wren}, then back at the harbour mouth, and whines once, like a door.

[npc gul_dog_home_npc]
name = Brindle
sprite = char.dog
face = face.folk.dog.0
script:
  * The brindled dog is asleep across the shop door with its chin on a coil of rope. Every so often, without waking, it lifts one ear towards the sea.

[npc gul_fisher_hob]
name = Hob Tull
sprite = char.sailor
face = face.folk.sailor.2
script:
  if isl_hag_dead
    gul_fisher_hob: First night out in a month and I filled the boat. The light came round and I said good evening to it. Don't tell the others.
  else
    gul_fisher_hob: I'll fish till the sun's a hand off the water and not a cast later. There's a thing sits up the Rock now where the lamp was. You can see it against the stars. It's got the lamp in its arms like a bairn.
    gul_fisher_hob: Three pilots went up from Sable. We heard the third one. Sound carries, over water.

[npc gul_goodwife]
name = Goodwife Penhallow
sprite = char.villager_f
face = face.folk.villager_f.1
move = wander
script:
  if q.gul_q_tallow == 100 and gul_tallow_burned
    gul_goodwife: Sister Ebb lit the chapel lamp with something on Sunday and wouldn't say what. Burned lovely. Whole congregation went home easier and half of us couldn't have told you why. The other half could.
  elif q.gul_q_tallow >= 10
    gul_goodwife: That Mister Crisp at the edge of town. Says he's a "travelling gentleman". He's counted my chimney-smoke twice. Gentlemen don't count.
  else
    gul_goodwife: You'll want the inn; everything else here is fish or to do with fish. Nell Harrow's is the cottage in the north-west corner, if you've come about the light. Go gentle. She's set a place for Jem every night this month.

[npc gul_child_tansy]
name = Tansy
sprite = char.child_f
face = face.folk.child_f.3
move = wander
script:
  if q.psb_q_stew == 10 and !gul_egg_given
    gul_child_tansy: A gull's egg? I've got one! I got it this morning off the east stack. I was going to blow it and keep it. What'll you give me?
    choice
      "A smoked eel." if has psb_smoked_eel
        take psb_smoked_eel
        gul_child_tansy: A whole one? Done. I'd have taken half.
        give gul_gull_egg
        set gul_egg_given
      "Twenty gold." if gold >= 20
        gold -20
        gul_child_tansy: TWENTY. I'm going to buy a knife. Don't tell Ma.
        give gul_gull_egg
        set gul_egg_given
      "It's for an old man who's forgotten how to make his supper."
        gul_child_tansy: Oh. ...That's not fair, you can't say that, now I have to just give it you. Here. Tell him to put pepper in.
        give gul_gull_egg
        set gul_egg_given
    end
  if q.gul_q_dog == 100 and gul_dog_tansy
    gul_child_tansy: He sleeps on my feet. He still goes to the quay at the turn of the tide. I go with him. We're waiting together now. That's better than waiting by yourself.
    end
  if q.gul_q_dog == 20
    gul_child_tansy: You found out his person? Davy? I don't know any Davy. But I know the DOG. I give him my crusts. If nobody wants him I want him.
    choice
      "He's yours, Tansy. He needs someone who'll wait with him."
        gul_child_tansy: I will! I'm good at waiting. I waited for a gull's egg for a whole afternoon once with a gull LOOKING at me.
        set gul_dog_home 2
        set gul_dog_tansy
        xp 500
        give seed_haste 1
        quest gul_q_dog 100
      "Not yet. I want to ask Mister Pask first."
        gul_child_tansy: All right. But if he says no, I said first.
    end
  if isl_hag_dead
    gul_child_tansy: I climbed the east stack to see the light close. It's SO big. It goes over you like a hand.
  else
    gul_child_tansy: I'm the best climber in Gullsworth. I've been up every stack but the Rock. Ma says if I go up the Rock she'll skin me, and then the hag will, and I won't know which is which.

[npc gul_prentice]
name = Okoro's Prentice
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if psb_ship == 3
    gul_prentice: I pitched every seam of the Marginal Gains twice, because she said the first time was "a suggestion". If she leaks it's the sea's fault. I've told the sea.
  else
    gul_prentice: I'm prenticed to Mother Okoro. "No Sons" is on the sign. I asked if I counted. She said, "You're a nephew with a hammer; don't get ideas."
    gul_prentice: That's the Marginal Gains on the slip. Hit the Rock the first dark night. We hauled her up and Mother's walked round her every morning since, swearing. That's how you know she wants to mend her.

[npc gul_wreck_watch]
name = Sal the Caulker's Mate
sprite = char.sailor
face = face.folk.sailor.6
script:
  if psb_ship == 3
    gul_wreck_watch: Empty slip. Looks wrong. I'd got used to her lying there like a dog that won't be shifted.
  elif has_ship
    gul_wreck_watch: You've a ship of your own, then. So the Gains stays on the slip. Ah well. Mother Okoro'll mend her anyway, one of these years, for somebody. She can't see a hole and leave it.
  else
    gul_wreck_watch: Mind the timbers. This is the Marginal Gains, or the front two-thirds of her. Stove in at the forefoot, mast sprung, not a rope left aboard.
    gul_wreck_watch: She's Moot salvage. They'd give her to anyone who'd put the light back on, I heard. And Mother'd rig her, if there was rope to be had. There's no rope. There's no anything, with the pilots idle.

[npc gul_stranger]
name = Mister Crisp
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if q.gul_q_tallow == 100
    if gul_tallow_sold
      gul_stranger: Forty-one summonses. The Moot is delighted. The town is not, but a town is not the Moot's client; the Moot's client is the ledger. Good day.
    else
      gul_stranger: You had it and you did not bring it to me. I shall put that in my report. I shall put it under "weather", as I gather the Harbourmistress does with things she cannot charge duty on.
    end
  if q.gul_q_tallow == 20 and has gul_tallow_ledger
    gul_stranger: You have it. Excellent. The reward is five hundred, as agreed, and the thanks of the Moot, which I am authorised to express but not to feel.
    choice
      "Here. (Sell the ledger.)"
        take gul_tallow_ledger
        gold 500
        xp 400
        set gul_tallow_sold
        gul_stranger: Pask. Tull. Penhallow. The SISTER. Dear me. For candles. Well, the law does not have a lower limit.
        quest gul_q_tallow 100
      "Have you read why they buy? The Moot trebled the oil duty when the light failed."
        gul_stranger: I set duties; I do not read motives. If the duty is unjust, there is a form. It may be submitted at Port Sable on the first tide of the month, in triplicate, by lamplight.
      "Not yet."
        gul_stranger: I am staying a further week. After that I shall simply fine everyone, and let the innocent apply for refunds.
    end
  if q.gul_q_tallow == 10
    gul_stranger: Tallow Cove. South-west along the shore, a cave-mouth at the tide-line. They will not hand you the ledger. I leave the method to you; I shall not ask and you should not tell.
    end
  gul_stranger: Good day. I am a travelling gentleman, taking the air. No, that will not do; you have an observant face. Crisp. Excise. The Moot's.
  gul_stranger: Untaxed tallow is coming into this town by the hundredweight from a cave down the coast. Somebody keeps a ledger of who buys. I want it. I cannot fetch it; I am known, and besides there are men with clubs.
  choice
    "What's it worth?"
      gul_stranger: Five hundred, on delivery. The Moot recovers that in fines by the Wednesday.
      quest gul_q_tallow 10
    "Smuggled candles. That's your great crime?"
      gul_stranger: Today, candles. A harbour that winks at candles has, by Michaelmas, stopped seeing ships. Will you fetch it?
      choice
        "I'll fetch it. I'm not promising who gets it."
          gul_stranger: An honest answer. I dislike those; one cannot fine them. Go on, then.
          quest gul_q_tallow 10
        "No."
          gul_stranger: Then you have not seen me, and I have, regrettably, seen you.
    "Find another errand-boy."
      gul_stranger: I shall. They are not scarce. They are merely seldom competent.

[npc gul_old_marget]
name = Old Marget
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  if q.gul_q_dog == 100
    gul_old_marget: Davy Pask. I've said it over to myself every morning since you told the town. Doesn't bring a face. But I'll tell you, my arm remembers handing somebody his dinner over that quay wall. Every day at noon. My ARM does.
  elif q.gul_q_dog >= 10
    gul_old_marget: That dog? Nobody's dog. Turned up at the white patch the morning it came. ...No. That's not right. It didn't turn up. It was already there. It's the patch that turned up.
    gul_old_marget: There was a boat-shed just there. I think. Or a net-store. I've lived on this quay seventy years and I can't tell you what stood on a spot I can see from my bed. Ask the Sister. She keeps the lost.
  else
    gul_old_marget: I'm sitting. At my age it's an occupation. I watch the quay, the quay watches me, neither of us has much to report.
    gul_old_marget: The Merrow came inshore last spring. A dozen of them, in the shallows off the bar, at dusk. They didn't want anything. They just hung there in the water and sang at the town, low. Like you'd sing to something sick.

[npc gul_gardener]
name = Abel Coombe
sprite = char.farmer
face = face.folk.farmer.3
script:
  gul_gardener: Kale. It's the only thing that'll stand the salt. I've grown kale on this plot for thirty years and I've hated every leaf.
  if isl_hag_dead
    gul_gardener: The light comes over the garden now, nights. I'd swear the kale leans to it. First sign of taste it's ever shown.
  else
    gul_gardener: My brother fishes. He says, "Come out on the boat, Abel, get away from that kale." I say, "The kale has never once tried to drown me." He's no answer to that.

[npc gul_chicken]
name = A Hen
sprite = char.chicken
face = face.folk.chicken.0
script:
  * The hen regards {wren} with one eye, then the other, comes to no conclusion, and resumes her work on the shipwright's sawdust.

[npc gul_fisher_wyn]
name = Wyn Penhallow
sprite = char.sailor
face = face.folk.sailor.3
script:
  if has_ship
    gul_fisher_wyn: That's a sea-going hull you've got. Listen: if you pass a patch of white water, dead flat, no birds over it, go ROUND. Don't sail across to look. A Sable brig did. The brig came back. Some of the crew were sort of... thin.
  else
    gul_fisher_wyn: I'll tell you what frightens me, and it's not the hag. Hags are natural. It's the white water. Flat patches, out past the bar, where the swell just stops. I put a line down in one. Came up with no hook, no lead, and the end of the line was clean. Not cut. FINISHED.

# ------------------------------------------------------------------ the Net & Needle

[npc gul_innkeeper]
name = Ruth Sandall
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  gul_innkeeper: The Net and Needle. Fifteen the night, and there's fish pie, and if you don't like fish pie there's the road.
  choice
    "A bed."
      inn 15
    "Tell me about the lighthouse."
      if isl_hag_dead
        gul_innkeeper: Lit, and Jem Harrow's home Sundays. Sits in that corner with his back to the wall and jumps when the door goes. Nell says give him a year. I say give him fish pie.
      else
        gul_innkeeper: Jem Harrow's kept it nineteen years. Month ago, the big spring tide, it went out between one turn and the next. He's not come down. His prentice did, that night, white as a sheet; that's him in the corner. Don't ask him. Well. Ask him. He needs to say it to someone.
    "Nothing, thanks."

[npc gul_inn_keeper_light]
name = Colm, the Under-Keeper
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if isl_hag_dead
    gul_inn_keeper_light: He was under a mattress on the third landing. All month. Keeping the log in his HEAD. And I ran. He's forgiven me. He says a keeper who runs lives to trim the wick. I've not forgiven me. I'm going back up Monday.
  else
    gul_inn_keeper_light: I was on the gallery, trimming. The tide was over the lower door, highest I've seen. And the sea sort of... stood up. And climbed. Hand over hand up the outside of the tower, and it had a face, and the face was looking at the lamp like it was owed.
    gul_inn_keeper_light: Jem shouted "Go!" and I went. He didn't follow. He had the key on him. If you're going up: it hates the light. That's all I learned. It cost a lot to learn so I'm telling everybody.
    if q.gul_q_light < 10
      quest gul_q_light 10

[npc gul_inn_fisher]
name = Granfer's Lad
sprite = char.sailor
face = face.folk.sailor.2
script:
  gul_inn_fisher: You're not from here. Good. Settle a thing. Is it bad luck to whistle on a boat, or only to whistle a tune with a ship's name in it?
  choice
    "Any whistling. You'll call the wind."
      gul_inn_fisher: That's what I said. Granfer says no, it's only the names. He says the sea hears a name and comes to collect.
    "Only the names."
      gul_inn_fisher: Granfer's with you. He's stopped saying the name of his own boat. Calls her "the old girl". I said that's daft, and then I tried to think of her name myself and it took me a minute too long.
    "It's bad luck to ask strangers."
      gul_inn_fisher: Ha! That's a third rule. I'll take it back to him. He likes a new rule.

# ------------------------------------------------------------------ the chandlery

[npc gul_shop_pask]
name = Amos Pask
sprite = char.merchant
face = face.folk.merchant.3
script:
  if q.gul_q_dog == 100 and gul_dog_home == 1
    gul_shop_pask: He's under the counter. Won't eat till I've said good morning to him by name. I call him Brindle. I tried "Davy's dog" once and had to go and stand in the yard for a bit. I don't know why. I'm not a man who stands in yards.
    shop gul_chandlery
    end
  if q.gul_q_dog == 20
    gul_shop_pask: Davy Pask? No Davy here. I'm Amos. There's only ever been me; my mother used to say one was plenty.
    choice
      "The list of the lost has a Davy Pask. The line had gone white."
        gul_shop_pask: Gone white. Like the patch on the quay.
        gul_shop_pask: ...I've two oilskins on the hook. I've always had two. I've the one bed, and it's worn on both sides. And when I lock up I say "night" over my shoulder, and I've thought for years it was to the shop.
      "You had a brother. He's been erased. His dog is still waiting on the quay."
        gul_shop_pask: I had no... You can't just tell a man he had a brother.
        gul_shop_pask: Though it'd explain the second mug. I wash two mugs. Every night. I've never once wondered at it till you stood there.
      "The dog on the quay. I think it belongs to your family."
        gul_shop_pask: That brindle? He comes in for scraps. Sits by the rope-coils as if he'd a right. I've never had the heart to shift him. He looks at me like I've forgotten his dinner.
    gul_shop_pask: I don't remember him. I want to be clear: I don't. But Davy's a good name. I'd have liked a brother called that. And the dog needn't sit out in the wet for somebody I can't mourn properly. I'll fetch him in.
    gul_shop_pask: Take something off the shelf. No, go on. A man ought to pay for news of his family, even late, even this kind.
    set gul_dog_home 1
    give boots_swift
    xp 700
    quest gul_q_dog 100
    end
  gul_shop_pask: Pask's. Rope, when there's rope; hooks, oilskins, hard tack. Lamp-oil at the Moot's price, which I'm ashamed to chalk up. Candles I don't sell. If you see candles in this town, they grew there.
  shop gul_chandlery

[npc gul_pask_son]
name = A Customer
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if gul_tallow_sold
    gul_pask_son: Fined four shillings for a pound of candles. I'd have paid the duty if the duty hadn't been six. Someone gave them that ledger. I'd like a word with someone.
  else
    gul_pask_son: Don't mind me, I'm only in for twine. And a look at the candle shelf. There's no candle shelf. I like to look at where it would be.

# ------------------------------------------------------------------ the Net-Loft Chapel

[npc gul_sister_ebb]
name = Sister Ebb
sprite = char.priest
face = face.folk.priest.7
script:
  if q.gul_q_tallow == 20 and has gul_tallow_ledger
    gul_sister_ebb: That's Jory's book. Don't open it in here; I know what's in it. I'm in it. Fourteen pounds of tallow dips for this chapel, because I will not have the list of the drowned read by the light of oil nobody can afford.
    choice
      "Then it's yours. Do what you think right."
        gul_sister_ebb: I think right is the chapel lamp. Hold it steady.
        * The ledger burns slowly, being damp, and with a smell of mutton fat. Sister Ebb reads the list of the lost by it, start to finish, in a carrying voice, and does not skip the gap.
        take gul_tallow_ledger
        set gul_tallow_burned
        gul_sister_ebb: There. Morrow's read it; that's the only audit I answer to. Take this. It was left on the altar by a drowned man's mother, for "whoever needs the luck". I've been waiting to know who.
        give seed_luck 1
        give well_water 3
        xp 600
        quest gul_q_tallow 100
      "The Moot's man is offering five hundred for it."
        gul_sister_ebb: Then sell it and buy yourself something warm, and I'll pay my four shillings with the rest. I shan't think less of you. I'll think exactly the same of you, which you may not enjoy.
      "I'm still deciding."
        gul_sister_ebb: Decide near a window. It helps to look at the people concerned.
  elif q.gul_q_dog == 10
    gul_sister_ebb: The dog at the white patch. I've prayed about that dog. I keep the list of everyone this town has given to the sea; there, on the east wall, two hundred years of it. If a Gullsworth man was lost, he's on it.
    gul_sister_ebb: And there's a line near the bottom that's gone pale. I thought it was damp. I've copied that list fair eleven times and I can't tell you what the line said. Look for yourself. You've younger eyes, and I'm told a pencil and paper will sometimes take what the eye won't.
  elif isl_hag_dead
    gul_sister_ebb: I've added three pilots to the list. Marsh, Ollery, Petch. Jem Harrow had them by heart, with the hour. And I've added one more line, with no name, for her up the tower. She drowned once too. Somebody ought to have written it down the first time.
  else
    gul_sister_ebb: This was a net-loft before it was a chapel and it still smells of tar at evensong. We're Morrow's, here; the Reader. Fisher-folk have always wanted to know somebody's keeping count.
    gul_sister_ebb: The list is on the east wall. Read it if you like. It's not sad, exactly. It's long. Long is a different thing.

[npc gul_mourner]
name = A Woman in Black
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  gul_mourner: I come and read my Tom's line every day. "T. Sandall, the Kittiwake, off the bar." Eight words. I've got so I can see them with my eyes shut.
  if q.gul_q_dog >= 20
    gul_mourner: And now there's a line under his that's come back. Davy Pask. I've been reading that one too. Somebody should, till the family's used to it.
  else
    gul_mourner: There's a pale line under his. I've wondered who. It's a poor thing, to be lost twice.

[script gul_rub_drowned_list]
script:
  * The list of the lost runs down the east wall in two hundred years of different hands. Near the bottom, between "T. SANDALL, the Kittiwake, off the bar" and the newest names, one line is white: not scraped, not worn. The plaster there has simply never been written on. And yet the lines above and below have left it room.
  * {wren} lays paper on the wall and rubs. The pencil catches on nothing. And then, grey on grey, on something:
  * "DAVY PASK, the Brindle Lass, with his boat and all he had, this spring."
  if party saffi
    saffi: The stroke-order is in the plaster. The ink is gone and the name is gone, but the wall was TOUCHED. You cannot erase the fact that someone once pressed here. ...I need to write to Hesper. This is important. This is the most important thing I have seen.
  if party corwin
    corwin: "And all he had." That'd be the dog, then. They missed the dog.
  if q.gul_q_dog >= 10 and q.gul_q_dog < 20
    quest gul_q_dog 20
  elif q.gul_q_dog == 0
    * There is a dog on the quay that might want to hear this.
    quest gul_q_dog 20

# ------------------------------------------------------------------ houses

[npc gul_keeper_wife]
name = Nell Harrow
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if isl_hag_dead and !gul_nell_told
    gul_keeper_wife: I saw it. Middle of the night, the whole wall of this room went gold and then dark and then gold. I've lain in that light nineteen years. I knew before I was awake.
    gul_keeper_wife: Is he...?
    choice
      "Alive. He kept the log in his head the whole month. He's polishing the brass."
        gul_keeper_wife: Polishing the. Of COURSE he is. A month under siege and the first thing he does is his brass. Oh, I'll kill him. Oh, thank you. I'll kill him.
      "He hid, and he lived, and he's back on watch. It's more than three pilots managed."
        gul_keeper_wife: He hid. Good. I married a sensible man on purpose. Heroes are for other women.
      "He's alive. He said to tell you he's kept the log."
        gul_keeper_wife: That's him. That's the most romantic thing he's ever said, and you needn't smile; if you knew him you'd know.
    gul_keeper_wife: This was to be his, for his twenty years' service. He'll have another. I want you to have the one that was waited over.
    give ring_will
    give gul_keepers_key
    gul_keeper_wife: And that's the spare key to the tower. The door's open to you, any tide. He'll pretend to mind.
    set gul_nell_told
    xp 500
  elif isl_hag_dead
    gul_keeper_wife: He's home Sundays. He sits with his back to the wall and I don't mention it. I've started leaving a lamp lit in the window, days as well. It's a waste of oil. I don't care.
  else
    gul_keeper_wife: You've come about Jem. Everyone comes about Jem and then stands in the door not saying it.
    gul_keeper_wife: He's alive. I'd know. Nineteen years he's been out on that Rock six nights in seven, and I always know when he's in a temper or a draught. I know he's in the dark, now, and keeping quiet. He's good at keeping quiet. It's how we've stayed married.
    choice
      "I'm going up the Rock. I'll look for him."
        gul_keeper_wife: Then go by the causeway, south-east from Sable; you can see the Rock from the end of it. And if you find him, tell him I've set his place. Every night. He'll know what I mean by it; I mean he's to come and sit in it.
        if q.gul_q_light < 10
          quest gul_q_light 10
      "What took the light?"
        gul_keeper_wife: Colm says the sea stood up and climbed the tower. Colm's eighteen and had a fright. But I've lived by that water all my life and I'll tell you: I believe him. It's been wanting to, for years. You can see it thinking.
      "I'm sorry for your trouble."
        gul_keeper_wife: Don't be sorry. Be useful, or have a cup of tea. I can't abide sorry; it just stands about.

[npc gul_keeper_boy]
name = Little Jem
sprite = char.child_m
face = face.folk.child_m.1
script:
  if isl_hag_dead
    gul_keeper_boy: Da says I can come up and wind the clockwork when I'm ten. I'm seven. I've worked it out. It's ages. I'm going to be ten as fast as I can.
  else
    gul_keeper_boy: Da's light goes round every nine breaths. I count it to get to sleep. Now I just count. I've got up to four thousand and I'm still awake.

[npc gul_granfer_tull]
name = Granfer Tull
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  gul_granfer_tull: I fished this bar when the Merrow still came up to trade on the sand. You'd leave a knife on a rock at dusk and there'd be a pearl on it at dawn. No words. No bargaining. Never once cheated, in forty years, on either side.
  if plume_tides
    gul_granfer_tull: They say the pirates' feather's left the sea. I felt it. Don't laugh. The tide came in a quarter-hour early the night of that fire, all along the coast, and went out sorry.
  else
    gul_granfer_tull: Then Black Tam's great-great-granddaughter hung their feather on a pirate ship, and they stopped coming. Wouldn't you? You lend a neighbour your best pot and see it on his wall with his name on.

[npc gul_twin_ada]
name = Ada Marsh
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if isl_hag_dead
    gul_twin_ada: They've put Father on the list. We went and read it together, Ida and me. We agreed it was well lettered. We haven't agreed on anything since.
  else
    gul_twin_ada: Our father's Marsh, the pilot. He went up the Rock. Ida says he's dead and we should say so. I say you don't say so till the sea says so. We've not spoken across this table in nine days.

[npc gul_twin_ida]
name = Ida Marsh
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if isl_hag_dead
    gul_twin_ida: I was right and I'd give anything not to have been. Ada won't let me say that. She says it's still being right. She's right.
  else
    gul_twin_ida: Father's dead. I can say it. Ada thinks saying it does it. As if the sea were waiting for our permission. If you go up there, bring back his pilot's whistle, if there's a whistle. Not for me. For her. She needs a thing to hold.

[npc gul_tallow_man]
name = The Tallow Man
sprite = char.thief
face = face.folk.thief.1
script:
  if q.gul_q_tallow == 100
    if gul_tallow_returned
      gul_tallow_man: Ledger's back under the floor and the candles go round same as ever. You've the thanks of every dark kitchen in Gullsworth. They'll never say so. They don't know your name; I've not written it down. That's a courtesy, in my trade.
    elif gul_tallow_sold
      gul_tallow_man: Crisp has the book. I'm for the cove and then the isles, tonight, on the ebb. You did what you were paid for. I've been sold by better and I've been sold by worse. Mind how you go.
    else
      gul_tallow_man: Burned in the chapel lamp. Ha. There's not a bookkeeper alive could find it there. Sister's a loss to the trade.
    end
  if q.gul_q_tallow == 20 and has gul_tallow_ledger
    gul_tallow_man: That's Jory's ledger, and you'll be the one who took it off him. Before you walk it up the road to that exciseman: look inside. Go on.
    * It is a list of names and pounds of tallow. Penhallow, two. Tull, one. The chapel, fourteen. Harrow, a half-pound, "for the bairn that can't sleep without a light". No entry is larger than a household could burn in a month.
    choice
      "Take it back. Keep the candles coming."
        take gul_tallow_ledger
        set gul_tallow_returned
        gul_tallow_man: You'll not be sorry. Well. You might be, the Moot's got a long arm. Here: a consideration. And these. They make a deal of smoke. Handy when a conversation's gone as far as it can.
        gold 250
        give smoke_bomb 4
        rep marginals 4
        xp 500
        quest gul_q_tallow 100
      "I'm still thinking."
        gul_tallow_man: Think by candlelight. It concentrates the mind.
    end
  gul_tallow_man: You've the wrong house. This is an empty house. I'm the man who looks after it being empty.
  if q.gul_q_tallow >= 10
    gul_tallow_man: You've been talking to Crisp. I'd know that expression anywhere; it's the look of someone who's been offered five hundred. Go and see the cove before you earn it. See what's in the casks. It's not rum.

[script gul_rub_cove_tally]
script:
  * Scratched on the cave wall, a tally of casks landed, and under each a price. The rubbing shows the price was changed, every time, in the same hand: struck out and written lower.
  * At the bottom: "Jory. They can't pay six. Charge two. We're thieves, not the Moot."
  if !gul_rub_cove_done
    xp 250
    set gul_rub_cove_done

[npc gul_smuggler_chief]
name = Black-Wick Jory
sprite = char.pirate
face = face.folk.pirate.2
script:
  if gul_jory_done
    gul_smuggler_chief: You've what you came for. The casks are still mine. Off you go, and tell nobody the way in; half of nobody knows it already.
    end
  gul_smuggler_chief: That's far enough. You've walked through three of my lads to get here, so I'll assume it's not a social call. Crisp sent you. For the book.
  choice
    "Hand over the ledger and nobody else gets hurt."
      gul_smuggler_chief: I've forty households in that book who trusted me with their names. I'll not hand them to a lamplighter on a say-so. Lads!
      battle smuggler press_ganger smuggler press_ganger
      if won
        * Jory sits down on a cask of his own tallow and holds his head.
        gul_smuggler_chief: Take it. It's in the dry-box. But READ it, before you sell it. That's all I ask. Read who you're selling.
        give gul_tallow_ledger
        set gul_jory_done
        quest gul_q_tallow 20
    "Candles. All this, for candles?"
      gul_smuggler_chief: Open a cask. Go on. Tallow dips, mutton-fat, a farthing each. The Moot put the oil duty to six shillings when the Rock went dark, to pay for pilots who won't sail. So a fishing town sits in the black from four in the afternoon.
      gul_smuggler_chief: I used to run brandy. There was money in brandy. This is the first honest work I've ever done and it's a hanging matter.
      choice
        "Give me the ledger. I'll decide who should have it when I've read it."
          gul_smuggler_chief: ...That's the first straight thing anyone's said in this cave. Here. If it goes to Crisp, I'll know what you decided. If it goes anywhere else, there's a man in the shuttered house in Gullsworth who'd be glad of it home.
          give gul_tallow_ledger
          set gul_jory_done
          quest gul_q_tallow 20
        "It's still smuggling."
          gul_smuggler_chief: So it is. And that's still a club, and those are still my lads.
          battle smuggler press_ganger smuggler press_ganger
          if won
            gul_smuggler_chief: Dry-box. Take it. And read it before you sell it; that's all.
            give gul_tallow_ledger
            set gul_jory_done
            quest gul_q_tallow 20
    "Wrong cave. I'll be going."
      gul_smuggler_chief: You will. Mind the tide; it comes up the passage faster than you'd think.

[npc gul_yard_caulker]
name = Old Davit
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if psb_ship == 3
    gul_yard_caulker: I told her that net was cursed. She said, "Davit, everything on a boat is cursed, that's what holds it together." Forty years I've worked for that woman and never won an argument.
  else
    gul_yard_caulker: Caulker. Oakum and pitch. You drive it in the seams till the sea gives up. The sea never gives up. It's steady work.
    gul_yard_caulker: Mother Okoro can mend anything that floats, barring rigging without rope. She said last week she'd take cordage off the devil's own washing line. I've been keeping an eye out for the devil. He'd be about the only one hiring.
