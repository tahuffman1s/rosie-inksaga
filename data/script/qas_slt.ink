# Saltreach: a mining town in the pans, and what the salt forgot.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

[npc slt_foreman]
name = Foreman Rostam
sprite = char.smith
face = face.folk.smith.1
script:
  if q.slt_strike == 0
    slt_foreman: We've stopped work. The Overseer will tell you it's superstition. Ask me instead.
    slt_foreman: Three days ago I sent a gang to the Lower Galleries. I counted the lamps at the cage, same as every shift for twenty years. When they came up, I was three lamps short.
    slt_foreman: So three men should be missing. But I know the name of everyone on my shift, and they're all here. Nobody can say who carried those lamps. That's why forty men won't go down.
    slt_foreman: The Overseer says I counted wrong. I've not counted wrong since I was fourteen.
    choice
      "We'll go down and look."
        slt_foreman: Third level. Take the left gallery where it forks. And count yourselves at the cage. Count out loud.
        quest slt_strike 10
      "Three lamps. Maybe someone stole them."
        slt_foreman: Maybe. If so, I'll say sorry to the Overseer on my knees. Go down and find out. I hope you're right.
        quest slt_strike 10
      "That sounds like your problem."
        slt_foreman: It is. I was hoping for some help.
  elif q.slt_strike == 10
    slt_foreman: Third level, left at the fork. Count yourselves at the cage.
  elif q.slt_strike == 20
    slt_foreman: Tags! Give them here. They're from the Lower Galleries, this year's stamp. "Shapur." "Mehrdad." "Little Abbas."
    slt_foreman: (He turns them over and over.) I stamped these. See the nick in the S? That's my stamp. So I handed them to three men and looked each one in the face. And I can't remember them at all.
    slt_foreman: Wait. The pay-book! We may have forgotten them, but their names will still be in the book. And if they're still in it, somebody's been signing for their wages.
    slt_foreman: The Overseer signs for the wages nobody collects. He's done it every ninth-day for a year. His office is north-west. Or there's a quiet fellow at the Brine Cup who's been asking about the books. Talk to one of them. You choose.
    quest slt_strike 30
  elif q.slt_strike == 30
    slt_foreman: Try the Overseer's office, or the quiet fellow at the Brine Cup. And tell me what you find out. I want to know what happened to those three.
  elif slt_paid_families
    slt_foreman: He paid. Every one of those families got a purse. Parisa came to the mine mouth, and I gave her Shapur's tag. She said "Who?" Then she put it round her neck.
    slt_foreman: We've walled off the left gallery. And now I count tags and faces both, every shift, out loud. If the white comes for another of my men, it won't find it so easy.
  elif q.slt_strike == 100
    slt_foreman: The Overseer's been taken away in irons, and the gallery's sealed. The wages are being kept as evidence. The auditor says the families will get them when the case is over. He doesn't say when.
    slt_foreman: Still, the gallery's shut. And I call the names now, every shift. All of them. Even the three I can't remember.
  else
    slt_foreman: Salt. We cut it, weigh it and cart it.

[npc slt_striker]
name = Davud, a cutter
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.slt_strike == 100
    slt_striker: We're back at work, in the upper galleries only. Rostam calls every name, every shift, and we all shout back. I like it.
  else
    slt_striker: I'll cut salt till my arms drop, but not down there. Good salt glitters. There's a patch in the left gallery that doesn't. It's just white. It doesn't do ANYTHING.
    slt_striker: I licked it. Don't tell Rostam. It didn't taste of salt. It didn't taste of anything. I couldn't taste my supper either.

[npc slt_waterwoman]
name = Fereshteh at the well
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if slt_paid_families
    slt_waterwoman: Eleven purses went out, and I got one. They said it was my husband's back wages. I said I've never had a husband. They said sign here, so I signed. Then I went home and counted the coat hooks by the door. There are two.
  else
    slt_waterwoman: Our water comes by cart from Zahirat. This well is all brine. It's only good for pickling, but we like to stand round it and talk.
    slt_waterwoman: I set two cups out this morning. I live alone. I stood there holding the second one, and I didn't know why.

[npc slt_boy]
name = Arman
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  slt_boy: I'm going to be a cutter. You get a tag with your name on it. When you come up, you hang it on the board, so they know you're safe.
  if q.slt_strike >= 20
    slt_boy: There are three hooks on the board with no tags and no names. I asked whose they were. Rostam went a funny colour.

[npc slt_carter]
name = Sina's mate, a carter
sprite = char.farmer
face = face.folk.farmer.3
script:
  if library_burned
    slt_carter: I took salt to Zahirat the week of the fire, and came back with a cart full of singed books. The Keeper's sending them to any town with a dry cellar. There's eighty in the Company Store, behind the lamp-oil. We take turns reading them.
  else
    slt_carter: I take salt to Zahirat and bring water back. It's three days each way. The Bureau says it's two. The Bureau's never done it.

[npc slt_gossip]
name = Mahtab
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if q.slt_strike == 100 and slt_paid_families
    slt_gossip: The Overseer's still in his office, but he's a lot poorer. He says good morning to everyone now. It's strange.
  elif q.slt_strike == 100
    slt_gossip: They took him away in irons! Up the Zahirat road in the back of a salt-cart. Best day we've had here in years.
  else
    slt_gossip: The Overseer has a new carpet. Another one! On an overseer's pay. I'm not saying anything, but I do count his carpets.

[npc slt_peddler]
name = A glass peddler
sprite = char.merchant
face = face.folk.merchant.1
script:
  slt_peddler: Anoush's glass, second quality. Lenses, beads, bottles. They've got a few bubbles in them. The good lenses go to the Library for the old copyists.
  if q.slt_glass == 100 and slt_glass_torn
    slt_peddler: She made one lens from that last sack, and she won't sell it. If you look through it, there's writing over everything, and it moves. I didn't like it.

[npc slt_widow]
name = Grandmother Soheila
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  if q.slt_strike >= 20
    slt_widow: "Little Abbas." Say it again. ...No. I don't know him. But my knees went weak when you said it. There's a small coat in my chest that fits nobody in the family. I can't bring myself to give it away.
  else
    slt_widow: I've buried a husband and two sons in that yard. I know where each of them lies, and I can visit them. That's some comfort.

[npc slt_raker]
name = Hormoz the pan-raker
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  slt_raker: We let the brine into the pans, the sun dries it, and I rake up the salt. The best part is that I never have to fill in a form. My hands are always wet.
  if party brakka
    brakka: Mining by PUDDLE. Now I've seen everything. ...How much do you get from one pan? Hm. HM. That's a lot. Don't look so pleased, lad, it's still a puddle.

[npc slt_gravedigger]
name = Old Kambiz
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  slt_gravedigger: There were five stones in that row. The middle one at the back has gone, and there's a white patch there. I only remember cutting four. But my own book says I was paid for FIVE.
  slt_gravedigger: So somebody was buried there, and now even their stone's gone. Nobody can say who it was. That's hard.

[script slt_rub_grave]
script:
  * The back row of the graveyard. Where a fifth stone should stand there is a white square, and nothing grows near it. You rub the foot of the stone next to it.
  * Faint grey letters come up: "...AND BESIDE HER, ROXANA, WHO CARRIED WATER HERE FOR THIRTY YEARS AND NEVER SPILLED A DROP."
  if !slt_grave_seen
    set slt_grave_seen
    xp 120
    if party elowen
      elowen: Roxana. I will say it aloud, so that somebody has. Roxana.

[npc slt_serrak]
name = Vashti-of-the-Pans
sprite = char.serrak
face = face.folk.serrak.5
script:
  slt_serrak: I buy salt. I sell glass. I do not go in the mine. It is a bad place.
  if q.slt_strike >= 20
    slt_serrak: Three gone. Yes. In the dunes we say a name each dusk for everyone who walked out and did not come back. We say it. We do not write it. So it cannot be erased.

[npc slt_overseer]
name = Overseer Jahangir
sprite = char.noble_m
face = face.folk.noble_m.3
script:
  if q.slt_strike == 30
    slt_overseer: Tally-tags, from the Lower Galleries. Yes? What about them? Men drop things.
    * You lay the three tags on the counter, one at a time. Then you ask to see the list of unclaimed wages.
    slt_overseer: That is a Company record. ...Very well. There are eleven names in the book who never come for their pay. By article nine of the Saltreach Regulations, unclaimed wages go to the Office. I am the Office.
    slt_overseer: I have done nothing wrong. I have never met these men. Nobody has. Find me one person in this town who will swear that "Shapur" was ever alive!
    choice
      "Eleven families lost somebody, and they don't even know it. Pay them."
        slt_overseer: Who says so? Nobody has claimed it! I can't pay a man who isn't there...
        if party corwin
          corwin: Here's a rule I do know. If a man goes down on your orders and doesn't come back, you pay his family. You don't keep the money because you can't find a body.
        if party brakka
          brakka: Article nine, is it? You have to put up a notice before wages count as unclaimed. Did you? No? Then you've stolen from eleven men, you great pudding, and I can prove it.
        slt_overseer: (He looks at the tags. He looks at his new carpet.) ...I have been sleeping badly. I did not know why. I have been taking dead men's pay. I thought they were only names. I never thought they were MEN.
        slt_overseer: I shall pay. All eleven families. And I shall wall up the left gallery. Please don't thank me.
        set slt_paid_families
        gold 250
        give seed_guard
        xp 400
        quest slt_strike 100
      "Keep your carpet. I know someone who'd like to see this list."
        slt_overseer: Show it to anyone you like. Every line of it follows the rules.
        * That may be true. The quiet man at the Brine Cup will know what to do about it.
      "Did you never wonder who they were?"
        slt_overseer: Why would I? They were just names on a list. ...I hear how that sounds.
  elif slt_paid_families
    slt_overseer: I went down to the left gallery myself, before they walled it. I stood at the white patch with a lamp. I wanted to see where those men had gone. There was nothing there at all. I have never been so frightened.
  elif q.slt_strike == 100
    * The Overseer's desk is bare. A paper seal of the Calligarch's Audit is pasted across the drawers.
  elif q.slt_strike >= 10
    slt_overseer: The men are lazy, and Rostam cannot count. I have written to Zahirat for a new foreman. I expect an answer within the year.
  else
    slt_overseer: Saltreach Works. We weigh every block and write it all down. If you have business here, put it in writing. If not, good day.

[npc slt_paymaster]
name = Paymaster Shokouh
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  if q.slt_strike >= 30
    slt_paymaster: Eleven names had nobody's mark against them but the Overseer's. I thought it was odd. I wrote a small note about it in the margin each ninth-day. Nobody reads the margins.
    slt_paymaster: I should have said something out loud.
  else
    slt_paymaster: Wages on the ninth. I need to see your tag and your face, both, or there's no pay. That's the rule. ...Why does saying that make me feel cold?

[npc slt_innkeeper]
name = Golrokh of the Brine Cup
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  slt_innkeeper: Welcome to the Brine Cup. The beer's flat and the beds are hard. It's the salt, it gets into everything. Twelve a night.
  choice
    "A bed."
      inn 12
    "Who's the man with the ink on his cuffs?"
      if q.slt_strike == 100
        slt_innkeeper: He's gone back to Zahirat with his ledgers. He tipped me exactly one tenth.
      else
        slt_innkeeper: He says he's here to buy salt, but he hasn't bought any. And he read every Company notice on that wall, even the small print. I think he's from the law.
    "Nothing."

[npc slt_drunk]
name = Jamal, off shift
sprite = char.villager_m
face = face.folk.villager_m.4
script:
  if q.slt_strike == 100
    slt_drunk: To Shapur! To Mehrdad! To Little Abbas! I don't remember them, but we drink to them every ninth-day now. Rostam says so. It's a good rule.
  else
    slt_drunk: I always ask for four cups. I don't know why. I come in, I say "four", she pours four, and then I sit here on my own with three too many.

[npc slt_auditor]
name = A quiet salt-buyer
sprite = char.scholar
face = face.folk.scholar.3
script:
  if q.slt_strike == 30
    slt_auditor: You look as if you want to tell me something. Do sit. I am not really a salt-buyer. My name is Farid, and I work for the Calligarch's Audit. The Saltreach books are too perfect. Somebody is hiding something.
    choice
      "There are eleven names in the pay-book that nobody remembers. The Overseer signs for their wages."
        slt_auditor: Ah. So THAT is it. (He writes for some time.) People do steal dead men's pay. But I have never seen a case where the whole town had forgotten the men.
        slt_auditor: I shall take him to Zahirat, and the pay-book too. The left gallery will be sealed tonight. The wages are evidence, so I must keep them for now. The families will be paid when the case is over.
        choice
          "When is that?"
            slt_auditor: Honestly? Two years. Perhaps three. I will do what I can to hurry it.
          "They need it now."
            slt_auditor: I know. The law is slow, and I cannot change that. I am sorry.
        slt_auditor: This is for your help. The Audit always pays for information.
        gold 400
        rep calligarchy 6
        xp 400
        quest slt_strike 100
      "Nothing. Wrong table."
        slt_auditor: As you like. I am here until the ninth, if you change your mind.
  elif q.slt_strike == 100 and slt_paid_families
    slt_auditor: I hear the Overseer has paid out eleven purses. So I have nobody to arrest. I don't mind. The families have their money, and that is better.
  else
    slt_auditor: Salt. I am here to buy salt. I am choosing which salt. Don't let me keep you.

[npc slt_storekeeper]
name = Company Storekeeper
sprite = char.merchant
face = face.folk.merchant.3
script:
  slt_storekeeper: Company Store. The prices are fixed and posted on the wall. I couldn't cheat you if I wanted to.
  shop slt_general

# ---------------------------------------------------------------- Clear Sand

[npc slt_glassblower]
name = Anoush
sprite = char.smith
face = face.folk.smith.7
script:
  if q.slt_glass == 0
    slt_glassblower: Mind the pipe, it's hot. I make reading-lenses for the Library. The old copyists' eyes start to go at fifty. With a pair of my lenses they can work for another twenty years.
    slt_glassblower: But I need the pale sand from the Singing Dunes. The sand here is full of salt, and the glass comes out cloudy. The Serrak have stopped selling it to me. They say the sand is "written", and I've been buying pages of their history.
    choice
      "I'll ask at the dunes camp."
        slt_glassblower: Ask their trader. And be polite. They say I wasn't.
        quest slt_glass 10
      "Written sand?"
        slt_glassblower: The wind makes marks on the dunes, and the Serrak read them. That's all I know about it. Will you ask?
        quest slt_glass 10
      "Not now."
        slt_glassblower: All right. Mind the pipe on your way out.
  elif q.slt_glass == 10
    slt_glassblower: The camp's south of Zahirat, where the sand hums. Their trader sits at the east end.
  elif q.slt_glass == 20 and has slt_sand_clear
    slt_glassblower: Let me see. (She runs it through her fingers.) It's perfectly clean. No marks on it at all. Where did... they GAVE it to you? The Serrak gave it?
    * She melts a pinch of it and holds up a bead of glass. It is so clear that you can hardly see it.
    slt_glassblower: I'll get twenty pairs out of this sack, and they'll be the best I've ever made. Here, this lens is for you. I made it last winter and was saving it for someone.
    take slt_sand_clear
    give clear_lens
    gold 200
    xp 350
    quest slt_glass 100
  elif q.slt_glass == 20 and has slt_sand_torn
    slt_glassblower: Dune sand! At last. (She melts a pinch, holds the bead up to the light, and stops.)
    slt_glassblower: There's something in it. Look at my hand through the glass. There are letters, and they're moving. That's not a fault in the glass. That's somebody's WRITING.
    slt_glassblower: I can't sell a copyist a lens with writing crawling about in it. I'll pay you for the sack, because I said I would. But I'm burying the rest. This was part of somebody's history.
    take slt_sand_torn
    set slt_glass_torn
    gold 120
    xp 150
    quest slt_glass 100
  elif q.slt_glass == 100 and slt_glass_torn
    slt_glassblower: I kept one lens from that sack. I shouldn't have. Some nights I look through it at the wall and read a line or two. I think it's about rain.
  elif q.slt_glass == 100
    if library_burned
      slt_glassblower: Every pair I make goes to Zahirat now, free. The copyists are working sixteen hours a day to replace what burned.
    else
      slt_glassblower: Twenty pairs went up to the Library on the last cart. The Registrar wrote back: "I can read the small print again. There is more of it than I remembered."
  else
    slt_glassblower: Mind the pipe. It's hot.

[npc slt_apprentice]
name = Roshanak, apprentice
sprite = char.child_f
face = face.folk.child_f.0
script:
  slt_apprentice: I'm allowed to blow beads. Not bottles yet. I've tried. I've got a whole box of bottles that went wrong.

[npc slt_parisa]
name = Parisa
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if slt_paid_families
    slt_parisa: The foreman gave me a tag that says "Shapur". I asked who that was, and then I put it on. I don't remember him. But there's a dip on the other side of my bed, and my boy has somebody's nose.
    slt_parisa: I've been so ANGRY all week, and I didn't know who with. At least now I know his name.
  elif q.slt_strike >= 20
    slt_parisa: Shapur. No. Say it again? ...No. But don't stop saying it. There's a dip in the bed. There's a second razor. Last night my boy asked me where "he" was, and I slapped him. I've never slapped him before.
  else
    slt_parisa: There's just me and the boy, but I keep cooking for three. And there's a pair of boots by the door that I keep falling over. I don't know whose they are. I don't want to move them.

[npc slt_kid]
name = Kaveh, her son
sprite = char.child_m
face = face.folk.child_m.4
script:
  if slt_paid_families
    slt_kid: Mam wears a tag now. She says it's my father's. I said I haven't got a father. She says I had one, and we've forgotten him. How can you forget a person?
  else
    slt_kid: Somebody taught me to whistle through a blade of grass. I can't remember who it was. Mam can't whistle.

[npc slt_behrouz]
name = Old Behrouz
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if q.slt_strike == 100
    slt_behrouz: They've walled up the left gallery. Good. I told Rostam to leave a lamp burning on this side of the wall, and he's done it. If those lads ever find their way back, they'll have a light.
  else
    slt_behrouz: I worked fifty years underground, and the Lower Galleries were always wrong. Thirty years ago we broke through into a room that no miner had cut. Smooth walls, with tall, pale writing on them. The Company bricked it up and took a day off our pay.
    slt_behrouz: Somebody lived down there, long before us.

[script slt_rub_tally]
script:
  * A tally-board is cut into the gallery wall by the cage. There are rows of pegs, and a miner's mark over each one. You rub the wall beside the last row, where the salt is strangely smooth.
  * Three more marks come up, grey, where three more pegs once were. There is a fish, a crooked star, and a very small hammer.
  if !slt_tally_seen
    set slt_tally_seen
    xp 100

[script slt_mine_deep]
script:
  * The left gallery ends in a wall of salt that glitters in your lamp. One patch, as long as a cart, does not glitter. It is pure white, and your light does not show on it.
  * In front of the patch stand three lamps in a row, still burning. A pick lies neatly beside each one. A brass tag hangs on each pick.
  * Three sets of footprints lead in. None lead out.
  if party corwin
    corwin: These lamps are still lit. They only hold oil for one shift, and it's been three days. That's not right.
  if party elowen
    elowen: Three people stood here. That is all I can tell. Their names are gone.
  * The white patch moves. Something pale and inky comes out of it, and scarabs pour out of the walls.
  battle ink_elemental tomb_scarab tomb_scarab tomb_scarab noflee
  * The fight is over. The white patch is still there, a little larger than before. You take the three tags. Each one is stamped with a name.
  give slt_tags
  xp 300
  quest slt_strike 20
