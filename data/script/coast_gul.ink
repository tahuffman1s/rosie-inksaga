# Gullsworth and Tallow Cove: people, rubbings, side quests.

[item gul_gull_egg]
name = Gull's Egg
kind = key
price = 0
desc = A warm, speckled egg. Tansy climbed the east stack to get it.

[quest gul_q_tallow]
name = Tallow and Candles
kind = side
region = Tidewrit Coast
level = 18
stage 10 = Mister Crisp is a tax officer of the Moot, staying quietly in Gullsworth. He wants the smugglers' ledger from Tallow Cove, a cave down the shore, south-west of the town.
stage 20 = You have the Tallow Ledger. Nearly everyone in Gullsworth is in it, mostly for buying candles. Crisp will pay for it. Sister Ebb at the Net-Loft Chapel would burn it. The Tallow Man in the shuttered house wants it back.

[quest gul_q_dog]
name = The Dog on the Quay
kind = side
region = Tidewrit Coast
level = 18
stage 10 = A dog sits by a white patch on Gullsworth quay, waiting for a boat. Nobody knows whose dog it is. Sister Ebb keeps a list of those lost at sea on the wall of the Net-Loft Chapel. The owner may be on it. (Rub where the writing is faint.)
stage 20 = One line on the list had gone white. Rubbing it showed a name: DAVY PASK. The chandler in Gullsworth is called Pask too. Ask him about the dog.

# ------------------------------------------------------------------ the street

[npc gul_net_mender]
name = Net-Mender Joan
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if gul_tallow_sold
    gul_net_mender: The exciseman has fined half the town. For candles! I have a summons here and no light to read it by.
  elif isl_hag_dead
    gul_net_mender: The light's back and the boats go out at night again. I have more nets to mend than I can manage, and I'm glad of it. I had nothing to do for a month.
  else
    gul_net_mender: I'm mending nets. There's always another hole.
    gul_net_mender: The Rock's dark and the men won't fish after sundown, so we only catch half as much. Port Sable gets less tax from us, so they've put up the price of lamp oil. And we're the ones sitting in the dark!

[npc gul_dog]
name = A Dog
sprite = char.dog
face = face.folk.dog.1
script:
  * A brindled dog sits at the edge of the quay, next to a patch of planks that has gone completely white. It is watching the harbour mouth. When a boat comes in it wags its tail once, then stops.
  if q.gul_q_dog == 0
    * It has a rope collar, neatly tied. There is no name on it.
    if party elowen
      elowen: It comes here every day. Look how the boards are worn.
    if party nib
      nib: Dog remembers. Dog can't tell anyone. Poor dog. Nib knows.
    quest gul_q_dog 10
  elif q.gul_q_dog == 20
    * {wren} says "Davy" quietly. The dog pricks up its ears and looks at {wren}. Then it looks back at the harbour mouth and whines.

[npc gul_dog_home_npc]
name = Brindle
sprite = char.dog
face = face.folk.dog.0
script:
  * The brindled dog is asleep across the shop door with its chin on a coil of rope. Now and then it lifts one ear towards the sea.

[npc gul_fisher_hob]
name = Hob Tull
sprite = char.sailor
face = face.folk.sailor.2
script:
  if isl_hag_dead
    gul_fisher_hob: I went out last night for the first time in a month and filled the boat. When the light came round I said good evening to it. Don't tell the others.
  else
    gul_fisher_hob: I'm in before the sun goes down, every day. There's something up on the Rock where the lamp was. You can see it against the stars. It's holding the lamp in its arms.
    gul_fisher_hob: Three pilots went up there from Port Sable. None came back. We heard the third one scream.

[npc gul_goodwife]
name = Goodwife Penhallow
sprite = char.villager_f
face = face.folk.villager_f.1
move = wander
script:
  if q.gul_q_tallow == 100 and gul_tallow_burned
    gul_goodwife: Sister Ebb burned something on the altar on Sunday and wouldn't say what. Half of us could guess. We all went home a lot happier.
  elif q.gul_q_tallow >= 10
    gul_goodwife: That Mister Crisp at the edge of town says he's a "travelling gentleman". He's been counting the smoke from my chimney. He's no gentleman.
  else
    gul_goodwife: You'll want the inn. If you've come about the light, talk to Nell Harrow, in the cottage in the north-west corner. Be gentle with her. She's set a place at the table for Jem every night this month.

[npc gul_child_tansy]
name = Tansy
sprite = char.child_f
face = face.folk.child_f.3
move = wander
script:
  if q.psb_q_stew == 10 and !gul_egg_given
    gul_child_tansy: A gull's egg? I've got one! I got it this morning off the east stack. I was going to keep it. What'll you give me?
    choice
      "A smoked eel." if has psb_smoked_eel
        take psb_smoked_eel
        gul_child_tansy: A whole one? Done! I'd have taken half.
        give gul_gull_egg
        set gul_egg_given
      "Twenty gold." if gold >= 20
        gold -20
        gul_child_tansy: TWENTY! I'm going to buy a knife. Don't tell Ma.
        give gul_gull_egg
        set gul_egg_given
      "It's for an old man who has forgotten how to make his supper."
        gul_child_tansy: Oh. That's not fair, now I have to just give it to you. Here. Tell him to put pepper in.
        give gul_gull_egg
        set gul_egg_given
    end
  if q.gul_q_dog == 100 and gul_dog_tansy
    gul_child_tansy: He sleeps on my feet. He still goes to the quay when the tide turns. I go with him now, so he doesn't have to wait on his own.
    end
  if q.gul_q_dog == 20
    gul_child_tansy: You found out who his person is? Davy? I don't know any Davy. But I know the dog. I give him my crusts. If nobody wants him, I want him.
    choice
      "He's yours, Tansy. He needs someone to wait with him."
        gul_child_tansy: I will! I'm good at waiting. I once waited a whole afternoon for a gull to leave its nest.
        set gul_dog_home 2
        set gul_dog_tansy
        xp 500
        give seed_haste 1
        quest gul_q_dog 100
      "Not yet. I want to ask Mister Pask first."
        gul_child_tansy: All right. But if he says no, I asked first.
    end
  if isl_hag_dead
    gul_child_tansy: I climbed the east stack to see the light up close. It's SO big!
  else
    gul_child_tansy: I'm the best climber in Gullsworth. I've been up every stack but the Rock. There's a hag up there, and Ma says she'll skin me if I try.

[npc gul_prentice]
name = Okoro's Prentice
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if psb_ship == 3
    gul_prentice: I put pitch on every seam of the Marginal Gains twice. Mother Okoro made me. She won't leak.
  else
    gul_prentice: I'm Mother Okoro's prentice. The sign says "No Sons", so I asked if I counted. She said I'm a nephew with a hammer.
    gul_prentice: That's the Marginal Gains on the slip. She hit the Rock on the first dark night and we hauled her up here. Mother walks round her every morning, swearing. That means she wants to mend her.

[npc gul_wreck_watch]
name = Sal the Caulker's Mate
sprite = char.sailor
face = face.folk.sailor.6
script:
  if psb_ship == 3
    gul_wreck_watch: The slip's empty. It looks wrong. I'd got used to seeing her there.
  elif has_ship
    gul_wreck_watch: You have your own ship, then. So the Gains stays on the slip. Mother Okoro will mend her for somebody, one of these years.
  else
    gul_wreck_watch: Mind the timbers. This is the Marginal Gains, or most of her. Her bow is smashed, the mast is cracked, and there isn't a rope left aboard.
    gul_wreck_watch: She belongs to the Moot now. I heard they'd give her to anyone who gets the lighthouse lit again. Mother Okoro would mend her, but she needs rope, and there's no rope to be had.

[npc gul_stranger]
name = Mister Crisp
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if q.gul_q_tallow == 100
    if gul_tallow_sold
      gul_stranger: Forty-one summonses. The Moot is delighted. The town is not, but I do not work for the town. Good day.
    else
      gul_stranger: You had the ledger and you did not bring it to me. I shall put that in my report.
    end
  if q.gul_q_tallow == 20 and has gul_tallow_ledger
    gul_stranger: You have it. Excellent. The reward is five hundred gold, as agreed.
    choice
      "Here. (Sell the ledger.)"
        take gul_tallow_ledger
        gold 500
        xp 400
        set gul_tallow_sold
        gul_stranger: Pask. Tull. Penhallow. The Sister! Dear me. All for candles. Well, the law is the law.
        quest gul_q_tallow 100
      "Do you know why they buy? The Moot tripled the oil duty when the light failed."
        gul_stranger: I do not set the duty. I only collect it. If they think it is unfair, they may fill in a form at Port Sable. Three copies, please.
      "Not yet."
        gul_stranger: I am staying one more week. After that I shall simply fine everyone.
    end
  if q.gul_q_tallow == 10
    gul_stranger: Tallow Cove. Go south-west along the shore and look for a cave at the tide-line. They will not give you the ledger willingly. How you get it is up to you. Do not tell me.
    end
  gul_stranger: Good day. I am a travelling gentleman, taking the air. No? You do not believe me. Very well. My name is Crisp. I collect taxes for the Moot.
  gul_stranger: Someone is bringing untaxed candles into this town from a cave down the coast. They keep a ledger of everyone who buys. I want it. I cannot fetch it myself, because they know my face, and they have clubs.
  choice
    "What's it worth?"
      gul_stranger: Five hundred gold when you bring it to me. The Moot will make that back in fines in a few days.
      quest gul_q_tallow 10
    "Smuggled candles? Is that all?"
      gul_stranger: It is candles today. If we let that pass, it will be whole ships tomorrow. Will you fetch it?
      choice
        "I'll fetch it. I don't promise you'll be the one who gets it."
          gul_stranger: At least you are honest. Go on, then.
          quest gul_q_tallow 10
        "No."
          gul_stranger: Then please forget you saw me.
    "Find someone else."
      gul_stranger: I shall. Good day.

[npc gul_old_marget]
name = Old Marget
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  if q.gul_q_dog == 100
    gul_old_marget: Davy Pask. I say the name every morning now. I can't remember his face. But my arm remembers handing somebody his dinner over that quay wall, every day at noon.
  elif q.gul_q_dog >= 10
    gul_old_marget: That dog? It's nobody's dog. It turned up the same morning as the white patch. No, that's not right. The dog was already here. It was the patch that turned up.
    gul_old_marget: There was a boat-shed on that spot, I think. Or a net-store. I've lived here seventy years, I can see it from my bed, and I can't tell you what it was. Ask Sister Ebb. She keeps the list of the lost.
  else
    gul_old_marget: I'm just sitting, dear. I'm old. I like to watch the quay.
    gul_old_marget: The Merrow, the sea people, came close to shore last spring. A dozen of them, off the bar, at dusk. They didn't want anything. They just stayed in the water and sang to the town, very low, the way you'd sing to someone ill.

[npc gul_gardener]
name = Abel Coombe
sprite = char.farmer
face = face.folk.farmer.3
script:
  gul_gardener: Kale. It's the only thing that will grow in this salt. I've grown it here for thirty years and I hate every leaf.
  if isl_hag_dead
    gul_gardener: The light comes over the garden at night now. I'd swear the kale leans towards it.
  else
    gul_gardener: My brother fishes. He keeps telling me to leave the kale and come out on the boat. I tell him kale has never tried to drown me.

[npc gul_chicken]
name = A Hen
sprite = char.chicken
face = face.folk.chicken.0
script:
  * The hen looks at {wren}, then goes back to scratching in the shipwright's sawdust.

[npc gul_fisher_wyn]
name = Wyn Penhallow
sprite = char.sailor
face = face.folk.sailor.3
script:
  if has_ship
    gul_fisher_wyn: That's a real sea-going ship you have. Listen: if you see a patch of white water, flat, with no birds over it, go round. Don't sail in to look. A ship from Port Sable did. It came back, but some of the crew had gone thin and pale.
  else
    gul_fisher_wyn: The white water frightens me more than the hag does. There are flat patches past the bar where the waves just stop. I put a fishing line down in one. When I pulled it up, the end was gone. It hadn't been cut. It just wasn't there.

# ------------------------------------------------------------------ the Net & Needle

[npc gul_innkeeper]
name = Ruth Sandall
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  gul_innkeeper: Welcome to the Net and Needle. It's fifteen gold a night, and supper is fish pie.
  choice
    "A bed."
      inn 15
    "Does anyone play cards?"
      gul_innkeeper: Tarry Bess is in from the boats. She plays Blot, and she bluffs.
      cards tarry
    "Tell me about the lighthouse."
      if isl_hag_dead
        gul_innkeeper: It's lit, and Jem Harrow comes home on Sundays. He sits in that corner with his back to the wall and jumps when the door opens. Nell says he needs a year to get over it. I give him fish pie.
      else
        gul_innkeeper: Jem Harrow has kept it for nineteen years. A month ago, at the big spring tide, the light went out. Jem hasn't come down. His under-keeper Colm did, that night, white as a sheet. That's him in the corner. Talk to him. I think he needs to tell someone.
    "Nothing, thanks."

[npc gul_inn_keeper_light]
name = Colm, the Under-Keeper
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if isl_hag_dead
    gul_inn_keeper_light: Jem was hiding under a mattress on the third landing. All month! And I'd run away. He's forgiven me. I haven't forgiven myself, but I'm going back up on Monday.
  else
    gul_inn_keeper_light: I was up on the gallery, trimming the lamp. The tide was over the lower door, higher than I've ever seen it. Then a hag came up out of the sea. She climbed the outside of the tower, hand over hand, staring at the lamp.
    gul_inn_keeper_light: Jem shouted "Go!" and I went. He didn't follow, and he has the key. If you're going up there, remember this: she hates the light. That's all I know.
    if q.gul_q_light < 10
      quest gul_q_light 10

[npc gul_inn_fisher]
name = Granfer's Lad
sprite = char.sailor
face = face.folk.sailor.2
script:
  gul_inn_fisher: You're not from here? Good, you can settle an argument. Is it bad luck to whistle on a boat, or only to whistle a tune with a ship's name in it?
  choice
    "Any whistling. It calls up the wind."
      gul_inn_fisher: That's what I said! Granfer says it's only the names. He says the sea hears a name and comes for it.
    "Only the names."
      gul_inn_fisher: Granfer agrees with you. He won't say the name of his own boat now. He calls her "the old girl". I laughed at him. Then I tried to think of her name myself, and it took me a whole minute.
    "It's bad luck to ask strangers."
      gul_inn_fisher: Ha! That's a new one. I'll tell Granfer.

# ------------------------------------------------------------------ the chandlery

[npc gul_shop_pask]
name = Amos Pask
sprite = char.merchant
face = face.folk.merchant.3
script:
  if q.gul_q_dog == 100 and gul_dog_home == 1
    gul_shop_pask: He's under the counter. He won't eat till I've said good morning to him. I call him Brindle. I called him "Davy's dog" once, and I had to go out in the yard for a while. I don't know why.
    shop gul_chandlery
    end
  if q.gul_q_dog == 20
    gul_shop_pask: Davy Pask? There's no Davy here. I'm Amos. I was an only child.
    choice
      "The list of the lost has a Davy Pask. The line had gone white."
        gul_shop_pask: Gone white? Like the patch on the quay?
        gul_shop_pask: I have two oilskins on the hook. I've always had two. There's one bed, and it's worn on both sides. And when I lock up I say "night" over my shoulder. I always thought I was talking to the shop.
      "You had a brother. He's been erased. His dog is still waiting on the quay."
        gul_shop_pask: I never had a... You can't just tell a man he had a brother.
        gul_shop_pask: But I wash two mugs. Every night, two mugs. I never wondered why until now.
      "The dog on the quay. I think it belongs to your family."
        gul_shop_pask: That brindled one? He comes in for scraps. He sits by the rope as if he lives here. I never had the heart to chase him out.
    gul_shop_pask: I don't remember him. I'm sorry, I just don't. But I'd have liked a brother called Davy. And that dog shouldn't be sitting out in the wet. I'll go and fetch him in.
    scene leave gul_shop_pask
    scene come gul_shop_pask 6,8
    scene come gul_dog_home_npc 5,8
    * The dog walks round the shop once, smells both oilskins, and lies down.
    gul_shop_pask: Take these boots. No, go on. You brought me news of my family.
    set gul_dog_home 1
    give boots_swift
    xp 700
    quest gul_q_dog 100
    end
  gul_shop_pask: This is Pask's. I sell hooks, oilskins, hard tack, and rope when there is any. Lamp oil too, at the Moot's price, and I'm sorry about that. I don't sell candles. If you see any in this town, they didn't come from me.
  shop gul_chandlery

[npc gul_pask_son]
name = A Customer
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if gul_tallow_sold
    gul_pask_son: They fined me four shillings for a pound of candles. The duty would have been six. Somebody gave them that ledger, and I'd like to know who.
  else
    gul_pask_son: Don't mind me, I'm only in for twine. He doesn't sell candles, you know. Officially, nobody does.

# ------------------------------------------------------------------ the Net-Loft Chapel

[npc gul_sister_ebb]
name = Sister Ebb
sprite = char.priest
face = face.folk.priest.7
script:
  if q.gul_q_tallow == 20 and has gul_tallow_ledger
    gul_sister_ebb: That's Jory's ledger. I know what's in it, because I'm in it. Fourteen pounds of candles for this chapel. We can't afford the oil, and I need light to read the list of the drowned.
    choice
      "Then it's yours. Do what you think is right."
        gul_sister_ebb: Then I'll burn it on the altar. Hold it steady.
        scene fire 8,5 1
        * The ledger is damp and burns slowly. It smells of mutton fat. Sister Ebb reads out the whole list of the lost by its light. She stops for a moment at the empty line.
        take gul_tallow_ledger
        set gul_tallow_burned
        scene out
        gul_sister_ebb: There. That's done. Take this. A drowned man's mother left it on the altar for "whoever needs the luck". I think that's you.
        give seed_luck 1
        give well_water 3
        xp 600
        quest gul_q_tallow 100
      "The Moot's man is offering five hundred for it."
        gul_sister_ebb: Then sell it, if you need the money. I'll pay my fine. I won't think any less of you.
      "I'm still deciding."
        gul_sister_ebb: Take your time. The stove's lit.
  elif q.gul_q_dog == 10
    gul_sister_ebb: The dog by the white patch. I've prayed about that dog. The list on the east wall has everyone this town has lost to the sea in two hundred years. If its owner was a Gullsworth man who drowned, he's on it.
    gul_sister_ebb: There's a line near the bottom that has gone pale. I thought it was damp. I've copied that list eleven times and I still can't tell you what the line said. Try rubbing over it with a pencil and paper. That sometimes shows what you can't see.
  elif isl_hag_dead
    gul_sister_ebb: I've added the three pilots to the list. Marsh, Ollery and Petch. Jem Harrow remembered them all. And I've added a line with no name, for the hag up the tower. She was a drowned woman once. Somebody should have written it down then.
  else
    gul_sister_ebb: This was a net-loft before it was a chapel, and it still smells of tar. We pray to Morrow here, the god who reads. Fisher-folk like to know that somebody is keeping count.
    gul_sister_ebb: The list of everyone we've lost to the sea is on the east wall. Read it if you like. It's a long one.

[npc gul_mourner]
name = A Woman in Black
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  gul_mourner: I come and read my Tom's line every day. "T. Sandall, the Kittiwake, off the bar." I know it by heart.
  if q.gul_q_dog >= 20
    gul_mourner: And now the line under his has come back. Davy Pask. I read that one too. Somebody should, until his family is ready to.
  else
    gul_mourner: There's a pale line under his. I wonder who it was.

[script gul_rub_drowned_list]
script:
  * Two hundred years of names run down the east wall. Near the bottom, between "T. SANDALL, the Kittiwake, off the bar" and the newest names, one line is white. The plaster there looks as if nobody ever wrote on it, but there is a gap left for a name.
  * {wren} holds paper against the wall and rubs with the pencil. At first nothing shows. Then grey letters appear:
  * "DAVY PASK, the Brindle Lass, with his boat and all he had, this spring."
  if party saffi
    saffi: The marks are still in the plaster! The ink is gone, and everyone has forgotten the name, but the wall still has the dents from the pen. So erasing doesn't remove everything. I must write to Hesper about this.
  if party corwin
    corwin: "And all he had." That would include the dog. They missed the dog.
  if q.gul_q_dog >= 10 and q.gul_q_dog < 20
    quest gul_q_dog 20
  elif q.gul_q_dog == 0
    * The dog on the quay may be waiting for this man.
    quest gul_q_dog 20

# ------------------------------------------------------------------ houses

[npc gul_keeper_wife]
name = Nell Harrow
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if isl_hag_dead and !gul_nell_told
    gul_keeper_wife: I saw it. I woke in the middle of the night and the whole wall was gold, then dark, then gold again. I've slept in that light for nineteen years.
    gul_keeper_wife: Is he...?
    choice
      "He's alive. He's been hiding all month. Now he's polishing the brass."
        gul_keeper_wife: Polishing the brass. Of course he is. A month trapped up there, and he starts with the brass! Oh, I'll kill him. Oh, thank you.
      "He hid, and he lived, and he's back on watch."
        gul_keeper_wife: He hid. Good. I always said I'd married a sensible man.
      "He's alive. He said to tell you he's kept the log."
        gul_keeper_wife: That's him. That's how he says he missed me.
    gul_keeper_wife: This ring was for him, for his twenty years' service. I'll get him another. I want you to have it.
    give ring_will
    give gul_keepers_key
    gul_keeper_wife: And this is the spare key to the tower. You can go up any time you like. He'll grumble, but he won't mind.
    set gul_nell_told
    xp 500
  elif isl_hag_dead
    gul_keeper_wife: He's home on Sundays. He sits with his back to the wall, and I don't mention it. I leave a lamp lit in the window for him, even in the day. It's a waste of oil and I don't care.
  else
    gul_keeper_wife: You've come about Jem. Everyone does. Then they stand in the door and don't know what to say.
    gul_keeper_wife: He's alive. I'm sure of it. He's been out on that Rock six nights in seven for nineteen years, and I always know how he is. He's in the dark and he's keeping quiet.
    choice
      "I'm going up the Rock. I'll look for him."
        gul_keeper_wife: Then take the causeway, south-east of Port Sable. You can see the Rock from the end of it. If you find him, tell him I set his place at the table every night. Tell him to come home and sit in it.
        if q.gul_q_light < 10
          quest gul_q_light 10
      "What took the light?"
        gul_keeper_wife: Colm says a hag came out of the sea and climbed the tower. Colm's eighteen, and he had a bad fright. But I've lived by that water all my life, and I believe him.
      "I'm sorry for your trouble."
        gul_keeper_wife: Thank you. But I don't need people to be sorry. I need someone to go up there. Will you have a cup of tea?

[npc gul_keeper_boy]
name = Little Jem
sprite = char.child_m
face = face.folk.child_m.1
script:
  if isl_hag_dead
    gul_keeper_boy: Da says I can come up and wind the clockwork when I'm ten. I'm seven. That's ages!
  else
    gul_keeper_boy: Da's light goes round every nine breaths. I used to count it to get to sleep. Now there's no light and I just count. I got to four thousand and I was still awake.

[npc gul_granfer_tull]
name = Granfer Tull
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  gul_granfer_tull: When I was young, the Merrow, the sea people, came up on the sand here to trade. You'd leave a knife on a rock at dusk, and at dawn there'd be a pearl in its place. Forty years we did that, and nobody ever cheated.
  if plume_tides
    gul_granfer_tull: They say the pirates' feather has left the sea. I believe it. The night of that fire, the tide came in a quarter of an hour early, all along the coast.
  else
    gul_granfer_tull: Then Black Tam's great-great-granddaughter hung their feather on a pirate ship, and they stopped coming. I don't blame them. They only lent it to us.

[npc gul_twin_ada]
name = Ada Marsh
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if isl_hag_dead
    gul_twin_ada: They've put Father on the list. Ida and I went to read it together. It's nicely lettered. That's the one thing we've agreed on.
  else
    gul_twin_ada: Our father is Marsh, the pilot. He went up the Rock. Ida says he's dead. I say we don't know that yet. We haven't spoken for nine days.

[npc gul_twin_ida]
name = Ida Marsh
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if isl_hag_dead
    gul_twin_ida: I was right, and I wish I hadn't been. Poor Father. Poor Ada.
  else
    gul_twin_ida: Father's dead. Ada gets angry when I say it, as if saying it makes it true. If you go up the Rock, look for his pilot's whistle and bring it back. It's for Ada. She needs something of his to hold.

[npc gul_tallow_man]
name = The Tallow Man
sprite = char.thief
face = face.folk.thief.1
script:
  if q.gul_q_tallow == 100
    if gul_tallow_returned
      gul_tallow_man: The ledger's back under the floor and the candles still go round. Everyone in Gullsworth would thank you, if they knew. I haven't told anyone your name. It's safer for you.
    elif gul_tallow_sold
      gul_tallow_man: Crisp has the ledger, so I'm leaving tonight. First the cove, then the isles. You did what you were paid to do. Goodbye.
    else
      gul_tallow_man: Burned on the altar! Ha! Nobody will ever read it now. The Sister would have made a good smuggler.
    end
  if q.gul_q_tallow == 20 and has gul_tallow_ledger
    gul_tallow_man: That's Jory's ledger. So you're the one who took it from him. Before you give it to that exciseman, look inside. Go on.
    * It is a list of names and pounds of tallow. Penhallow, two. Tull, one. The chapel, fourteen. Harrow, half a pound, "for the bairn that can't sleep without a light". Nobody bought more than they would use in a month.
    choice
      "Take it back. Keep the candles coming."
        take gul_tallow_ledger
        set gul_tallow_returned
        gul_tallow_man: Thank you. Here's some gold for your trouble. And take these. They make a lot of smoke, and that's handy when you need to leave in a hurry.
        gold 250
        give smoke_bomb 4
        rep marginals 4
        xp 500
        quest gul_q_tallow 100
      "I'm still thinking."
        gul_tallow_man: Don't think too long. Crisp won't wait.
    end
  gul_tallow_man: You have the wrong house. This house is empty. I just look after it.
  if q.gul_q_tallow >= 10
    gul_tallow_man: You've been talking to Crisp, haven't you? I expect he offered you five hundred gold. Go to the cove and look in the casks before you take his money. It isn't rum.

[script gul_rub_cove_tally]
script:
  * Scratched on the cave wall is a list of casks, each with a price. The rubbing shows that every price was crossed out and a lower one written in, always in the same hand.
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
    gul_smuggler_chief: You have what you came for. The casks are still mine. Off you go, and don't tell anyone the way in.
    end
  gul_smuggler_chief: That's far enough. You fought your way past my lads to get here, so I suppose Crisp sent you for the ledger.
  choice
    "Hand over the ledger and nobody else gets hurt."
      gul_smuggler_chief: Forty families in that book trusted me with their names. I won't give them up because you tell me to. Lads!
      battle smuggler press_ganger smuggler press_ganger
      if won
        scene fall gul_smuggler_chief
        * Jory is on his back among the casks. He holds his head.
        gul_smuggler_chief: Take it. It's in the dry-box. But read it before you sell it. That's all I ask.
        scene rise gul_smuggler_chief
        give gul_tallow_ledger
        set gul_jory_done
        quest gul_q_tallow 20
    "Candles? All this is for candles?"
      gul_smuggler_chief: Open a cask and look. Cheap mutton-fat candles, a farthing each. When the Rock went dark, the Moot put the oil duty up to six shillings to pay for pilots. The pilots won't sail, and the whole town sits in the dark from four in the afternoon.
      gul_smuggler_chief: I used to run brandy. There was good money in that. These candles are the first honest work I've ever done, and they'd hang me for it.
      choice
        "Give me the ledger. I'll read it, then decide who should have it."
          gul_smuggler_chief: That's fair. Here. Please don't give it to Crisp. There's a man in the shuttered house in Gullsworth who would be glad to have it back.
          give gul_tallow_ledger
          set gul_jory_done
          quest gul_q_tallow 20
        "It's still smuggling."
          gul_smuggler_chief: So it is. And those are still my lads. Get them!
          battle smuggler press_ganger smuggler press_ganger
          if won
            gul_smuggler_chief: It's in the dry-box. Take it. But read it before you sell it.
            give gul_tallow_ledger
            set gul_jory_done
            quest gul_q_tallow 20
    "Wrong cave. I'll be going."
      gul_smuggler_chief: Good. Watch out for the tide. It comes up the passage fast.

[npc gul_yard_caulker]
name = Old Davit
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if psb_ship == 3
    gul_yard_caulker: I told her that net was cursed. She used it anyway. I've worked for that woman for forty years and never won an argument.
  else
    gul_yard_caulker: I'm a caulker. I pack the gaps between the planks with oakum and pitch, to keep the sea out. It gets back in, so I always have work.
    gul_yard_caulker: Mother Okoro can mend anything that floats, but she can't rig a ship without rope. Last week she said she'd take it off the devil's own washing line.

[script gul_enter]
script:
  if psb_ship == 3 and !gul_slip_clear
    set gul_slip_clear
    tile gul_town 25,23 ~
    tile gul_town 26,23 ~
    tile gul_town 27,23 ~
    tile gul_town 28,23 ~
    tile gul_town 25,24 ~
    tile gul_town 28,24 ~

[npc gul_dog_tansy_npc]
name = Brindle
sprite = char.dog
face = face.folk.dog.0
script:
  * The brindled dog belongs to Tansy now. It wags its tail, and it keeps wagging.
