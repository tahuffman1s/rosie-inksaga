# Saltreach: a mining town in the pans, and what the salt forgot.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

[npc slt_foreman]
name = Foreman Rostam
sprite = char.smith
face = face.folk.smith.1
script:
  if q.slt_strike == 0
    slt_foreman: Shift's stood down. Don't ask the Overseer why; he'll tell you "superstition". Ask me.
    slt_foreman: Three days back I sent a gang to the Lower Galleries. I counted lamps at the cage, same as every shift for twenty years. I came up three lamps short. Three.
    slt_foreman: And here's what's got forty hard men sat on their hands. I can't tell you who carried them. I've the names of every soul on my shift in my head, and the count comes out right. Nobody's missing. But I'm three lamps short, and lamps don't walk down by themselves.
    slt_foreman: Overseer says I miscounted. I've not miscounted a lamp since I was fourteen.
    choice
      "We'll go down and look."
        slt_foreman: Third level. Take the left gallery where it forks. And count yourselves at the cage. Count out loud.
        quest slt_strike 10
      "Three lamps. Could be thieving."
        slt_foreman: Could be. Then there's three lamps burning in a thief's house and I'll apologise to the Overseer on my knees. Go down and tell me that's all it is. I'd pay to hear it.
        quest slt_strike 10
      "Sounds like your trouble."
        slt_foreman: It is. I was hoping to share it.
  elif q.slt_strike == 10
    slt_foreman: Third level, left at the fork. Count yourselves at the cage.
  elif q.slt_strike == 20
    slt_foreman: Tags! Give them here. Lower Galleries pattern, this year's stamp. "Shapur." "Mehrdad." "Little Abbas."
    slt_foreman: (He turns them over and over.) I stamped these. That's my die: see the nick in the S? I stamped them and handed them to three men and looked each one in the face. And there's nothing. It's like trying to remember a meal from ten years gone.
    slt_foreman: Wait. The pay-book. A man might slip my mind, Aumra help me, but he'll not slip the paymaster's; that book's audited. If those three were on the roll, they're on it still. And if they're on it still... somebody's been signing for their wages.
    slt_foreman: I've seen the Overseer sign the "unclaimed" column every ninth-day for a year and never thought to wonder who wasn't claiming. His office, north-west. Or there's a quiet fellow at the Brine Cup with ink on his cuffs, been asking about the books. Your choice which. I'd not be gentle.
    quest slt_strike 30
  elif q.slt_strike == 30
    slt_foreman: The Overseer's office, or the quiet fellow at the Brine Cup. Either way I want to be told. I've three tags in my pocket and they weigh like anvils.
  elif slt_paid_families
    slt_foreman: He paid. Every house with a cold side to the bed got a purse. Parisa came to the mine mouth and stood there, and I gave her Shapur's tag. She said "Who?" and then she put it round her neck.
    slt_foreman: We've walled off the left gallery. And I've started a second count: tags and faces both, every shift, out loud. If the white takes another one of mine, by Thale, it'll have to take him while forty men are saying his name.
  elif q.slt_strike == 100
    slt_foreman: Overseer's gone in irons and the gallery's sealed by order. The wages are "impounded as evidence". The auditor says the families will see them when the case closes. He says it kindly. He doesn't say when.
    slt_foreman: Still. A sealed gallery's a sealed gallery. And I call the names now, every shift. All of them. Even the three I can't put a face to. Especially those.
  else
    slt_foreman: Salt. Cut it, weigh it, cart it.

[npc slt_striker]
name = Davud, a cutter
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.slt_strike == 100
    slt_striker: We're back at the face. Upper galleries only. Rostam calls the roll like a priest reading the dead, and we answer like it's a wedding. Makes a man feel he's on the books of the world.
  else
    slt_striker: I'll cut salt till my arms drop. I'll not cut it down there. You know how you tell good salt? It glitters. There's a patch in the left gallery that doesn't. White as this, same as this, and it doesn't glitter. It doesn't do ANYTHING.
    slt_striker: I licked it. Don't tell Rostam. It didn't taste of salt. It didn't taste of anything. I couldn't taste my own tongue for an hour.

[npc slt_waterwoman]
name = Fereshteh at the well
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if slt_paid_families
    slt_waterwoman: Eleven purses went out. I got one. I said, what's this for? They said, for your husband's back wages. I said, I've never had a husband. They said: sign here. So I signed. And then I went home and counted the hooks by the door, and there's two.
  else
    slt_waterwoman: Water's carted from Zahirat; this well's brine. We keep it for the look of the thing. A town wants a well to stand round, even if all you can do with it is pickle.
    slt_waterwoman: I set two cups out this morning. I live alone. I stood there holding the second cup like a fool. It's this place. The white gets in your eyes.

[npc slt_boy]
name = Arman
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  slt_boy: I'm going to be a cutter. You get a tag with your name on. If you lose your tag you're nobody and they dock you. That's why you hang it on the board when you come up. So they know you came up.
  if q.slt_strike >= 20
    slt_boy: There's three hooks on the board with no tags and no names over them. I asked whose. Rostam went a funny colour.

[npc slt_carter]
name = Sina's mate, a carter
sprite = char.farmer
face = face.folk.farmer.3
script:
  if library_burned
    slt_carter: Carried salt to Zahirat the week of the fire. Came back with the cart full of singed books; the Keeper's sending them out to any town with a dry cellar. There's eighty in the Company Store behind the lamp-oil. We take turns reading them, so they know they're minded.
  else
    slt_carter: Salt to Zahirat, water back. Three days each way. The mules know the road better than the Bureau does; the Bureau's got it down as two.

[npc slt_gossip]
name = Mahtab
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if q.slt_strike == 100 and slt_paid_families
    slt_gossip: The Overseer's still in his office. Thinner about the purse. He nods to everyone now. It's unnerving. I preferred him when he looked through us; you knew where you stood.
  elif q.slt_strike == 100
    slt_gossip: Irons! Up the Zahirat road in the back of a salt-cart, with a ledger chained to his other wrist as evidence. I've not had a day like it since the roof came off the bath-house.
  else
    slt_gossip: The Overseer has a new carpet. On an overseer's pay. I say nothing. I only count his carpets.

[npc slt_peddler]
name = A glass peddler
sprite = char.merchant
face = face.folk.merchant.1
script:
  slt_peddler: Anoush's glass, second quality: bubbles in it, but honest bubbles. Lenses, beads, bottles. The good lenses go to the Library for the old copyists. These are for people who only need to see roughly.
  if q.slt_glass == 100 and slt_glass_torn
    slt_peddler: She made one lens from that last sack that she won't sell. Look through it and there's writing over everything. Crawling. I looked at my own hand through it and I didn't like what it said.

[npc slt_widow]
name = Grandmother Soheila
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  if q.slt_strike >= 20
    slt_widow: "Little Abbas." Say it again. ...No. But my knees went, when you said it. My knees knew something. I've a small coat in the chest that fits nobody in the family. I've been meaning to give it away for a week and I can't get it as far as the door.
  else
    slt_widow: I've buried a husband and two sons in that yard, and I know where each one lies. That's a comfort, though you'd not think it. The ones you can't find are the ones that wear you out.

[npc slt_raker]
name = Hormoz the pan-raker
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  slt_raker: Evaporation pans. Brine in, sun on, salt out. I rake. It's the one job in Saltreach where the Calligarchy can't work out how to make you fill in a form: your hands are wet.
  if party brakka
    brakka: Mining by PUDDLE. I've seen it all now. ...What's your yield? Per pan? Hm. HM. That's not nothing. Don't look smug, lad, it's still a puddle.

[npc slt_gravedigger]
name = Old Kambiz
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  slt_gravedigger: Five stones in that row. I cut four of 'em. The middle one in the back's gone to a white patch, and I'll tell you what I can't get past: I've a bill in my book for cutting FIVE. Paid. In my own hand.
  slt_gravedigger: So somebody died, and was mourned, and paid for. And now even their stone's been took. That's hard. That's being dead twice.

[script slt_rub_grave]
script:
  * The back row of the graveyard. Where a fifth stone should stand there is a white square, and nothing grows near it. You rub the foot of the neighbouring stone, where the mason's chisel ran over.
  * Grey letters, cramped, the overflow of an inscription that had more to say than its own stone had room for: "...AND BESIDE HER, ROXANA, WHO WAS WATER-CARTER HERE THIRTY YEARS AND NEVER SPILLED. THE TOWN DRANK BY HER."
  if !slt_grave_seen
    set slt_grave_seen
    xp 120
    if party elowen
      elowen: Roxana. I will say it once aloud, since I am here and can. Roxana. There. It has been said this year.

[npc slt_serrak]
name = Vashti-of-the-Pans
sprite = char.serrak
face = face.folk.serrak.5
script:
  slt_serrak: I buy salt. I sell glass. I do not go in the mine. Softskins dig where the ground has forgotten itself, and are surprised.
  if q.slt_strike >= 20
    slt_serrak: Three gone. Yes. In the dunes, a name is said each dusk for every one who walked out and did not walk back. Said, not written. You cannot scrape breath.

[npc slt_overseer]
name = Overseer Jahangir
sprite = char.noble_m
face = face.folk.noble_m.3
script:
  if q.slt_strike == 30
    slt_overseer: Tally-tags. Found in the Lower Galleries. Yes? And? Men drop things.
    * You lay the three tags on the counter, one at a time. Then you ask to see the unclaimed-wages column.
    slt_overseer: That is a Company record. ...Very well. Eleven names on the roll draw no pay. They do not come to the window. It is a clerical surplus. Under the Saltreach Regulations, article nine, unclaimed wages revert to the Office at the year's end. I am the Office.
    slt_overseer: I have done nothing irregular. I have never met these men. Nobody has. Show me one person in this town who will swear that "Shapur" ever drew breath!
    choice
      "Somebody set a second place at breakfast this morning in eleven houses. Pay those houses."
        slt_overseer: On what authority? There is no claimant! A wage is owed to a man. Where there is no man...
        if party corwin
          corwin: There's a regulation I know better than you know yours. A man who goes down under orders and doesn't come up is the Company's dead. You pay his people. You don't get to keep the money because the grave's missing.
        if party brakka
          brakka: Article nine, is it? Unclaimed. And who posted the notice of claim? Nobody? Then the period never ran, you great pudding. You've not a clerical surplus. You've eleven counts of conversion and I'll draft the writ on your own counter.
        slt_overseer: (He looks at the tags. He looks at his new carpet. Something goes out of him, like air from a bellows.) ...My wife says I have been sleeping badly. I have. I did not know why. I have been signing for dead men and I did not know they were dead. I did not know they were MEN.
        slt_overseer: I shall pay. All eleven, to whichever house has an empty hook. And I shall wall the left gallery. Do not thank me. I should like, for once, not to be looked at.
        set slt_paid_families
        gold 250
        give seed_guard
        xp 400
        quest slt_strike 100
      "Keep your carpet. I know someone who'd like to read this column."
        slt_overseer: Read it. It is in order. Everything I have done is in order.
        * It is, too. That is rather the trouble. The quiet man at the Brine Cup will know what to call it.
      "You never wondered who they were?"
        slt_overseer: Why would I? They were a column. One does not wonder about a column. ...I see how that sounds. I heard it as I said it.
  elif slt_paid_families
    slt_overseer: I went down myself. To the left gallery, before they walled it. I stood at the white patch with a lamp. I wanted to see what I had been drawing a salary from. There was nothing to see. I have never been so frightened of nothing.
  elif q.slt_strike == 100
    * The Overseer's desk is bare. A paper seal of the Calligarchy's Audit is pasted across the drawers.
  elif q.slt_strike >= 10
    slt_overseer: The men are malingering and Rostam cannot count. I have written to Zahirat for a replacement foreman. I expect a reply within the year.
  else
    slt_overseer: Saltreach Works. Every block weighed, every weight recorded. If you have business, state it in writing. If you have no business, you may admire the regularity of the place from outside.

[npc slt_paymaster]
name = Paymaster Shokouh
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  if q.slt_strike >= 30
    slt_paymaster: I write what I am given. Eleven names with nothing against them but the Overseer's mark. I thought it odd. I made a small pencil query in the margin each ninth-day. Nobody reads the margins.
    slt_paymaster: I should have read them myself.
  else
    slt_paymaster: Wages on the ninth. Tag and face, both, or no pay. That's the rule. ...It's a good rule. I don't know why saying it just now made me feel cold.

[npc slt_innkeeper]
name = Golrokh of the Brine Cup
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  slt_innkeeper: The Brine Cup. The beer's flat, because of the salt in the air, and the beds are hard, because of the salt in everything. Twelve a night. Thirst is free.
  choice
    "A bed."
      inn 12
    "Who's the man with the ink on his cuffs?"
      if q.slt_strike == 100
        slt_innkeeper: Gone back to Zahirat with his ledgers. Tipped exactly one tenth. I've never been so precisely appreciated.
      else
        slt_innkeeper: Says he's a salt-buyer. Hasn't bought any. Reads the Company notices on the wall all the way through, including the small print, and moves his lips. I've put him down as either a poet or the law.
    "Nothing."

[npc slt_drunk]
name = Jamal, off shift
sprite = char.villager_m
face = face.folk.villager_m.4
script:
  if q.slt_strike == 100
    slt_drunk: To Shapur! To Mehrdad! To Little Abbas! Don't know 'em. Never met 'em. Best mates I ever had. Rostam says we drink to them every ninth-day now and I say that's the first sensible rule this town's passed.
  else
    slt_drunk: I'm drinking for four. Don't know why four. I come in, I say "four", she pours four, and I sit here with three too many and nobody to push them at.

[npc slt_auditor]
name = A quiet salt-buyer
sprite = char.scholar
face = face.folk.scholar.3
script:
  if q.slt_strike == 30
    slt_auditor: You have the look of people about to tell me something. Do sit. I am, as you have doubtless guessed, not a salt-buyer. Farid, of the Calligarch's Audit. The Saltreach books balance too well. Books that balance too well are hiding a remainder.
    choice
      "Eleven names on the roll that nobody remembers. The Overseer signs for their wages."
        slt_auditor: Ah. THERE is my remainder. (He writes for some time.) Dead men's pay, drawn by the living. We call it ghost-rolling, and it is as old as rolls. I have never before met a case where the ghosts were real.
        slt_auditor: I shall take him to Zahirat, and the pay-book with him. The left gallery will be sealed by order tonight; that much I can do at once. The wages are evidence, and evidence is impounded. The families will be paid when the case closes.
        choice
          "When is that?"
            slt_auditor: Honestly? Two years. Three. I shall push. I am telling you the truth because I think you would know if I did not.
          "They need it now."
            slt_auditor: I know. The law is not fast. It is only, on its best days, sure. I am sorry. I mean that; it is not a thing we are trained to say.
        slt_auditor: For the information. The Audit pays its informants; it is the one debt we settle promptly.
        gold 400
        rep calligarchy 6
        xp 400
        quest slt_strike 100
      "Nothing. Wrong table."
        slt_auditor: As you like. I am here until the ninth. I find people generally come back to the table.
  elif q.slt_strike == 100 and slt_paid_families
    slt_auditor: I hear the Overseer has discovered a conscience and paid out eleven purses. It has saved me a prosecution and cost me a remainder. I have decided to be pleased. The books no longer balance; they are, for the first time, correct.
  else
    slt_auditor: Salt. I am here to buy salt. I am considering which salt. Do not let me keep you.

[npc slt_storekeeper]
name = Company Storekeeper
sprite = char.merchant
face = face.folk.merchant.3
script:
  slt_storekeeper: Company Store. Prices fixed by the Works, posted on the wall, and audited. I couldn't cheat you if I wanted to. I've asked.
  shop slt_general

# ---------------------------------------------------------------- Clear Sand

[npc slt_glassblower]
name = Anoush
sprite = char.smith
face = face.folk.smith.7
script:
  if q.slt_glass == 0
    slt_glassblower: Mind the pipe; it's hot at both ends. I grind reading-lenses for the Library. Old copyists' eyes go at fifty, and a copyist at fifty is just getting good. A pair of my lenses is another twenty years of someone's hand.
    slt_glassblower: But I need dune sand, the pale stuff from the Singing Dunes. Pan sand's full of salt; it clouds. And the Serrak have stopped selling. They say the sand is "written" and I've been buying pages. I thought it was a haggle. It wasn't.
    choice
      "I'll ask at the dunes camp."
        slt_glassblower: Ask their trader. And ask nicely. I'm told I didn't.
        quest slt_glass 10
      "Written sand?"
        slt_glassblower: The wind writes on the dunes and they read it. Don't look at me; I only melt the stuff. Will you ask?
        quest slt_glass 10
      "Not now."
        slt_glassblower: Then mind the pipe on your way out as well.
  elif q.slt_glass == 10
    slt_glassblower: The camp's south of Zahirat, where the sand hums. Their trader sits at the east end.
  elif q.slt_glass == 20 and has slt_sand_clear
    slt_glassblower: Let me see. (She runs it through her fingers.) Clean as breath. Not a word on it. Where did... they GAVE it? The Serrak gave it?
    * She melts a pinch on the spot, draws it, and holds up a bead of glass so clear it is hard to find the edge of.
    slt_glassblower: Twenty pairs out of this sack, and the best I've ever ground. Here. This one's yours; I cut it last winter and never found eyes good enough for it.
    take slt_sand_clear
    give clear_lens
    gold 200
    xp 350
    quest slt_glass 100
  elif q.slt_glass == 20 and has slt_sand_torn
    slt_glassblower: Dune sand! At last. (She melts a pinch, draws it, holds the bead to the light, and stops.)
    slt_glassblower: There's something in it. Look. Through the glass: over my hand. Script. It's moving. That's not a flaw, I know every flaw there is. That's somebody's WRITING.
    slt_glassblower: I can't sell a copyist a lens with another text crawling across his page. I... no. I'll pay you for the sack; a bargain's a bargain. But I'm burying the rest of it in the pan. I'm not grinding somebody's grandmother into spectacles.
    take slt_sand_torn
    set slt_glass_torn
    gold 120
    xp 150
    quest slt_glass 100
  elif q.slt_glass == 100 and slt_glass_torn
    slt_glassblower: I kept one lens from that sack. I shouldn't have. Some nights I look through it at the wall and read a line or two. It's a history. I think it's about rain.
  elif q.slt_glass == 100
    if library_burned
      slt_glassblower: Every pair I can grind goes to Zahirat free. They've copyists working by candle sixteen hours a day to put back what burned. They'll need eyes more than they ever did.
    else
      slt_glassblower: Twenty pairs, gone up to the Library by the last cart. The Registrar wrote back. One line: "I can read the small print again. I am not sure I thank you."
  else
    slt_glassblower: Mind the pipe.

[npc slt_apprentice]
name = Roshanak, apprentice
sprite = char.child_f
face = face.folk.child_f.0
script:
  slt_apprentice: I'm allowed to blow beads. Not bottles yet. Mistress says a bottle is a bead that's learned patience. I've got a whole jar of impatient bottles.

[npc slt_parisa]
name = Parisa
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if slt_paid_families
    slt_parisa: The foreman gave me a tag. "Shapur." I said, who? And then I put it on. I don't know him. But the bed's got a dip on the far side, and the boy's got someone's nose, and I've been so ANGRY for a week with nobody to be angry at.
    slt_parisa: Now I've a name to be angry at. You've no idea what a kindness that is.
  elif q.slt_strike >= 20
    slt_parisa: Shapur. No. Say it again? ...No. But don't stop saying it. There's a dip in the bed. There's a second razor. My boy asked me last night where "he" was and I slapped him, and I've never slapped him, and I couldn't tell you why I did.
  else
    slt_parisa: Supper's for two. Me and the boy. I keep cooking for three. It's the heat; it's the strike; I don't know. There's a pair of boots by the door I keep falling over, and I'll not move them, and I can't tell you whose they are.

[npc slt_kid]
name = Kaveh, her son
sprite = char.child_m
face = face.folk.child_m.4
script:
  if slt_paid_families
    slt_kid: Mam wears a tag now. She says it's my father's. I said I haven't got one. She said, you have, we've only mislaid him. Can you mislay a person?
  else
    slt_kid: Somebody taught me to whistle through a blade of grass. I can do it. But I can't think who it was. Mam can't whistle.

[npc slt_behrouz]
name = Old Behrouz
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if q.slt_strike == 100
    slt_behrouz: They've walled the left gallery. Good. In my day we'd have left a lamp burning on this side of the wall. I've told Rostam. He's done it. Somebody ought to be able to find their way back, if they find their way at all.
  else
    slt_behrouz: Fifty years underground. I'll tell you what the young ones won't: the Lower Galleries were always wrong. Thirty years back we broke through into a chamber nobody cut. Smooth walls. Tall script on them, pale, like breath on a glass. The Company bricked it up and docked us the day.
    slt_behrouz: You dig far enough in this country and you hit somebody else's cellar.

[script slt_rub_tally]
script:
  * A tally-board cut into the gallery wall by the cage: rows of pegs, and over each peg a miner's mark. You rub the wall beside the last row, where the salt is smoother than it ought to be.
  * Three more marks come up, grey, where three more pegs once stood: a fish, a crooked star, and a very small hammer, as a boy might cut on his first day down.
  if !slt_tally_seen
    set slt_tally_seen
    xp 100

[script slt_mine_deep]
script:
  * The left gallery ends in a face of salt, glittering in your lamp like a frozen wave. All but one patch, a cart's length across, which does not glitter. Your light goes into it and does not come back.
  * In front of the patch stand three lamps, set down in a row, still burning. Beside each, a pick, laid neatly, as a man lays his tools when he steps away for a moment. On each pick-handle hangs a brass tag.
  * There are no footprints leading away. There are three sets leading in.
  if party corwin
    corwin: Lamps are still lit. Three days on a cutter's lamp-fill? That's not three days of oil. They've not been burning. They've been... waiting.
  if party elowen
    elowen: Three stood here. I can say that much. Do not ask me their names; the place where their names were is smooth.
  * The white patch stirs. Something comes out of it that is the colour of ink poured into milk, and the scarabs in the walls come boiling after it.
  battle ink_elemental tomb_scarab tomb_scarab tomb_scarab noflee
  * When it is over the patch is only a patch: flat, white, a little larger than it was. You take the three tags. They are cold, and each is stamped with a name.
  give slt_tags
  xp 300
  quest slt_strike 20
