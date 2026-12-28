# The Oasis of Tamar: its people and its two quests.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

[npc tmr_clerk]
name = Tariq, Clerk of Customs
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if has_writ and !tmr_clerk_met
    set tmr_clerk_met
    tmr_clerk: Halt. Do you have a Form of Entry? No? Then you must apply for one. To apply, you must first show me your Form of Entry.
    choice
      "Will a Royal Writ of Caldermark do?"
        tmr_clerk: A... (He takes it. He reads it. He reads the seal. He sits down slowly.) This opens every border in Aumeren. I have no form for this.
      "You've been out in the sun a long time, haven't you?"
        tmr_clerk: Eleven years. It is a responsible job. (He sees the Writ in your hand.) What is that? Is that a seal? Is that a ROYAL seal?
      "Just stamp something and let us through."
        tmr_clerk: I cannot just "stamp something". I must stamp the correct thing. What is that you are holding?
    tmr_clerk: I shall write you down as "Miscellaneous, Exalted". Welcome to the Sunscript Dominion. Do not drink from the pool without asking. Zahirat is two days south-east by the caravan road. Next!
    * There is nobody else waiting.
  elif !has_writ
    tmr_clerk: Do you have a Form of Entry? No? Then you may rest and shop here at the oasis, but nobody south of here will let you in.
  elif tmr_wells_truth and !tmr_wells_quiet
    tmr_clerk: Since the Warden told everyone the truth, they are all digging. I have made a new form, the "Declaration of Shovels". I am very proud of it.
  elif q.mq04 >= 100
    tmr_clerk: I have you in the book as "Miscellaneous, Exalted". They tell me it should now be "Friend of the Calligarch". I have asked for permission to change it.
  else
    tmr_clerk: "Miscellaneous, Exalted." I have underlined it. Nobody at head office will believe me.

[npc tmr_guard]
name = Dominion Spearman
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.3
script:
  if q.mq04 == 70 or q.mq04 == 75
    tmr_guard: There's been smoke in the south-east since yesterday. It's too big for a caravan. I've sent a rider to find out. I don't like it.
  elif library_burned
    tmr_guard: So the Library burned. I never went. I always meant to.
  else
    tmr_guard: The road goes south-east to Zahirat. Stay on it. Off the road there are scorpions as big as dogs, raiders in jackal masks, and sand devils.
    tmr_guard: North of here is Caldermark. They say it's green, and it rains all the time. I can't picture it.

[npc tmr_ostler]
name = Yasmin the ostler
sprite = char.farmer
face = face.folk.farmer.7
script:
  if q.tmr_wells == 100
    tmr_ostler: Forty mules watered, and they leave tomorrow. I'll miss them, but I won't miss the smell.
  else
    tmr_ostler: I've got forty of Idris Bey's mules in my yard, and the Warden won't give them enough water. They're thirsty. They keep staring at me.

[npc tmr_waterboy]
name = Navid
sprite = char.child_m
face = face.folk.child_m.2
move = wander
script:
  if tmr_wells_truth and !tmr_wells_quiet
    tmr_waterboy: We're digging by the grove! The lizard man said HERE, and the ground really was damp! I've got my own spade. It's a spoon.
  else
    tmr_waterboy: I hand out the water. One dipper for a person, two for a mule. Nobody gets three. I don't make the rules.

[npc tmr_washer]
name = Mahsa
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if tmr_wells_truth and !tmr_wells_quiet
    tmr_washer: "Well, I knew that!" Three years of true levels, and that's what old Samira says. I'm still laughing.
  elif q.tmr_wells == 100
    tmr_washer: The caravan can go at last, and the Warden's letting a bit more water out. She looks better. She hadn't been sleeping.
  else
    tmr_washer: See the stone step at the pool's edge? I've washed clothes there for twenty years. This spring I have to kneel one step lower to reach the water. But the Warden's ledger says the level hasn't changed.

[npc tmr_serrak]
name = Kessh, water-finder
sprite = char.serrak
face = face.folk.serrak.4
script:
  if tmr_wells_truth
    tmr_serrak: The water moved east. Under the palms. I said so when they asked. Nobody asked before.
  elif q.tmr_wells >= 10 and q.tmr_wells < 100
    tmr_serrak: You went to the old well. Dry. White at the bottom. Yes.
    tmr_serrak: The spring is not dead. The water has moved. I could find where. The Warden will not ask me. The Dominion does not ask lizards.
    set tmr_serrak_met
  else
    tmr_serrak: I trade glass for dates. I sit by the pool. I listen to it. There is less water than last year.
    set tmr_serrak_met

[npc tmr_dog]
name = A yellow dog
sprite = char.dog
face = face.folk.dog.2
script:
  * The dog is lying next to a patch of ground that has gone flat and white. There is a gap here in the row of palms.
  * It does not look at you. It wags its tail once. It is waiting for someone.
  if party elowen
    elowen: Something stood here, and it has been erased. I think it was a tree. I can still feel the gap.

[npc tmr_samira]
name = Samira the date-grower
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if tmr_wells_truth
    tmr_samira: They're digging at the end of my rows. I've told them not to cut a single root. But it's damp there, I felt it. My forty-one palms will have water this summer.
    tmr_samira: Forty-two. I keep saying forty-one, but the deed says forty-two.
  else
    tmr_samira: Forty-one palms. I count them every morning, north to south. But the deed says forty-two. My father planted them, and he could count.
    tmr_samira: And that dog isn't mine. It lies at the gap in the third row, day and night. I've started leaving water for it. I feel as if I owe it something, and I don't know why.
    choice
      "Whose dog is it?"
        tmr_samira: Nobody's. I've asked everyone. It sleeps at my door as if it had always lived here. And I've two dog bowls in the house, but I've only ever had a cat.
      "What was in the gap?"
        tmr_samira: A palm, you'd think. But I know every one of my palms, and I don't remember losing one. (She looks at the gap for some time.) I'd remember.
      "I'm sorry."
        tmr_samira: What for? Nothing's happened. I'm just tired all the time.

[script tmr_rub_chair]
script:
  * A table with two stools, and two bowls on the shelf. A man's dusty sandals are by the door, but only one woman lives here. You rub the doorpost, where the wood is pale.
  * There are notches in it, to mark a child's height. Beside the lowest, in faint grey letters: "Daryush, 3 summers." Beside the highest: "Daryush, taller than his mother, and very proud of it."
  * In Tamar, a palm is planted for a boy when he is born. One palm is missing from the grove, and so is Daryush.
  if !tmr_chair_seen
    set tmr_chair_seen
    xp 100
    if party corwin
      corwin: She had a son. He's been erased, and she doesn't know. ...Come away. If we told her, she wouldn't know who we meant.

[npc tmr_idris]
name = Idris Bey, caravan-master
sprite = char.merchant
face = face.folk.merchant.2
script:
  if q.tmr_wells == 0
    tmr_idris: I've got forty mules and eleven tons of paper and salt for Zahirat, and I'm stuck here. The Water-Warden won't give my animals enough water for the road.
    tmr_idris: She says something is nesting in the old well in the corner. Until it's cleared, she can't spare me any water from the pool. She sent for people to clear it. That was in the spring!
    tmr_idris: You look as if you can fight. It's in the south-east corner, past my tent. I'll pay fifty gold if I can water my mules by tomorrow.
    choice
      "We'll look at your well."
        tmr_idris: It's not MY well. If it were mine, it would work.
        quest tmr_wells 10
      "Fifty. And what's in the well?"
        tmr_idris: Serpents, the guide says. He won't go near it. All right, eighty, you thief.
        set tmr_idris_80
        quest tmr_wells 10
      "We don't do wells."
        tmr_idris: Then I'll go on sitting here.
  elif q.tmr_wells == 10
    tmr_idris: South-east corner, past my tent. You can't miss it.
  elif q.tmr_wells == 20
    tmr_idris: Dry? Not fouled, but dry? Then why did she say... Go and ask her. If I go, I'll only shout.
  elif tmr_wells_quiet
    tmr_idris: She says the well's cleared, and I've got my water. All of it. There were people digging in the date grove at midnight. I didn't ask.
  elif tmr_wells_truth
    tmr_idris: I was going to leave and never come back. An oasis with no water is no use to me. Then they started digging, and my drovers joined in, and I ended up lending them the mules.
    tmr_idris: We leave tomorrow. I'll be back in the autumn to see how it went.
  elif q.tmr_wells == 100
    tmr_idris: She's given me half my water. HALF. The mules will be thirsty all the way to Zahirat, but at least we can go.
  else
    tmr_idris: I carry paper and salt. The whole Dominion needs both.

[npc tmr_mule]
name = A mule
sprite = char.horse
face = face.folk.horse.1
script:
  if q.tmr_wells == 100
    * The mule has had its water. It does not look at you.
  else
    * The mule looks at you, then at the pool, then at you again. It is thirsty.

[npc tmr_drover]
name = Bijan the drover
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if q.mq04 >= 80 and library_burned
    tmr_drover: We were taking eleven tons of blank paper to the Library. When we got there, it had burned, and they needed every sheet.
  elif q.tmr_wells == 100
    tmr_drover: We're leaving at last. I thought we'd be here for ever.
  else
    tmr_drover: Nine days we've been stuck here. I've played stones with every man in the caravan. We keep winning the same six coins off each other.

[npc tmr_girl]
name = Laleh-jan
sprite = char.child_f
face = face.folk.child_f.0
script:
  tmr_girl: I know a secret about the pool. If you look in it at noon you can see the sky. But if you look at night there's a different sky. It's got towers in it.
  if party saffi
    saffi: That's only a reflection. And imagination. ...How many towers?
    tmr_girl: Lots. They're upside down.

[npc tmr_innkeeper]
name = Zeynab of the Third Cup
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if library_burned
    tmr_innkeeper: Every caravan this month has been carrying books. People are sending the Library whatever they borrowed, to replace what burned. I never knew there were so many books in the desert. Ten for the night.
  else
    tmr_innkeeper: Welcome to the Third Cup. The first cup is for thirst, the second is for pleasure, and the third goes on your bill. A bed is ten for the night.
  choice
    "A bed."
      inn 10
    "Does anyone play cards?"
      tmr_innkeeper: Yusuf plays Blot while his camels rest. He likes high bets.
      cards yusuf
    "What are people talking about?"
      if q.mq04 < 30
        tmr_innkeeper: Zahirat. The Library's books have some kind of sickness, and the Calligarch has a new physician. He's as pale as a candle. The caravan men say even their mules were afraid of him.
      elif tmr_wells_truth and !tmr_wells_quiet
        tmr_innkeeper: They're digging, and I'm feeding the diggers. The whole oasis eats at one table now. It costs me a fortune, but I love it.
      else
        tmr_innkeeper: Water. It's always water here. The pool's low, whatever the ledger says. I can see it when I wash up.
    "Nothing."

[npc tmr_scholar]
name = Bahram
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if q.tmr_overdue == 0
    tmr_scholar: Are you going to Zahirat? Everyone who sits at that table is. For forty years I have wanted to ask one of them a favour, and I was always too shy.
    tmr_scholar: I was a student there. I borrowed a book, "On the Proper Margins of Rivers". I meant to take it back at the end of term. Then my father fell ill, and I came home to look after the dates.
    tmr_scholar: That was forty years ago last spring. The Library charges a fine for every day. I worked it out once, after twenty years, and I had to lie down.
    choice
      "Give it to me. I'll take it back for you."
        tmr_scholar: You would? (He takes it out from inside his robe.) Take it to the Office of Overdue Accounts. Do not give them my name. ...No. Give them my name. I am tired of hiding.
        give tmr_overdue_book
        quest tmr_overdue 10
      "Forty years. Did you ever finish it?"
        tmr_scholar: Eleven times. It is very dull, and I am very fond of it. Will you take it?
        give tmr_overdue_book
        quest tmr_overdue 10
      "You should take it yourself."
        tmr_scholar: I should. I have told myself that every day for forty years. I am too afraid.
  elif q.tmr_overdue == 30
    tmr_scholar: Well? How much is it? Tell me quickly.
    choice
      "There's no fine. They want you to come and read it aloud."
        tmr_scholar: Read it? To the copyists? Stack Nine has gone blank? And mine is the... (He takes off his spectacles and puts them back on.) I only kept it because I was a coward. And now it is the only one left.
        tmr_scholar: I shall go with the next caravan, and walk in at the front door. There is a joke on page ninety. I have waited forty years to read it to someone.
      "You owed them a fortune. Now you only owe them one afternoon."
        tmr_scholar: (He laughs until Zeynab comes to see what is wrong.) One afternoon! I had the biggest fine in the Dominion, and all they want is one afternoon!
    give seed_wit
    gold 200
    xp 300
    rep calligarchy 3
    quest tmr_overdue 100
  elif q.tmr_overdue == 100 and tmr_book_sold
    tmr_scholar: You sold it? To a collector? ...Then I need not worry about the fine. But nobody will read it now. I thought I would feel happier.
  elif q.tmr_overdue == 100 and library_burned
    tmr_scholar: I read it to the copyists, all of it. They made three copies, and they sent them to three different towns. They have learned to be careful.
  elif q.tmr_overdue == 100
    tmr_scholar: I read it to them. It took four afternoons. They laughed at the joke on page ninety. A whole room of them! They made me read it twice.
  else
    tmr_scholar: Is it safe? Keep it dry. I know there is no rain here. Keep it dry anyway.

[npc tmr_merchant]
name = Gorgin, a paper-factor
sprite = char.merchant
face = face.folk.merchant.2
script:
  if library_burned
    tmr_merchant: I sell blank paper. Since the fire I've never sold so much. I wish I hadn't had to. I'd give all the money back.
  else
    tmr_merchant: I sell paper to Zahirat, by the ton. The Library copies all its books every hundred years, before the ink fades. Lately they've ordered twice as much. They're in a great hurry about something.

[npc tmr_storekeeper]
name = Farouk
sprite = char.merchant
face = face.folk.merchant.2
script:
  tmr_storekeeper: Farouk's. Exact change only. I don't give change. If the price is eight and you only have a ten, buy something else for two.
  if party brakka
    brakka: A shopkeeper who won't round up. My uncle would adopt him.
  shop tmr_general

[npc tmr_priest]
name = Brother Jalal
sprite = char.monk
face = face.folk.monk.1
script:
  if library_burned
    tmr_priest: I light a lamp for the Library every evening. It won't bring the books back, but people like to see it.
  else
    tmr_priest: Welcome to the shrine. Aumra watches over travellers. Leave a prayer or a coin, whichever you like.
    tmr_priest: You have come from the north. The drovers say there are places there that have gone white, and nobody remembers what was in them. Is it true? We have a patch like that in the date grove. A dog guards it. I bless the dog. I do not know what else to do.
  choice
    "Please bless our journey."
      heal
      tmr_priest: Aumra go with you.
    "Not today."

[npc tmr_rafiq]
name = Rafiq the guide
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if tmr_wells_truth
    tmr_rafiq: I'm staying for a while. Idris can find another guide. I was born here, and I want to help them dig.
  elif q.tmr_wells >= 20
    tmr_rafiq: White at the bottom. I was afraid of that. A well that dries up leaves mud. It doesn't go clean and white.
  else
    tmr_rafiq: I'm Idris's guide. I've taken his caravan across thirty times. I won't go near that well. And I won't take forty mules into the desert on half their water. He can stop my pay if he likes.
    tmr_rafiq: Something's wrong here. The pool has gone down by a hand, and the ledger says it hasn't. I believe the pool.

# ---------------------------------------------------------------- The Third Well

[script tmr_well_scene]
script:
  * The old well. A thousand years of ropes have worn grooves in the stone. The bucket is gone. Something rustles down in the shaft, and there is a faint cold light.
  * There is a nest of glass serpents on the ledges, and a scorpion the size of a calf.
  battle glass_serpent glass_serpent dune_scorpion
  if won
    * You drop a stone down the shaft and listen. There is no splash, only a small, flat tap.
    * You lower a lamp. There is no water and no mud. The bottom of the well is blank white, with a frayed edge, as if it had been rubbed out. The white has begun to climb up the stones.
    if party saffi
      saffi: That's not fouled. It's been erased. There was a spring here, and now there's nothing.
      saffi: She could have a fouled well cleared. She can't clear this. That's why she lied.
    if party corwin
      corwin: The serpents didn't do this. They only moved in afterwards. The Warden must have looked down here before us. Let's ask what she wrote in her ledger.
    xp 250
    quest tmr_wells 20
  else
    * You back away from the well. The rustling stops. You can try again later.

[script tmr_rub_well]
script:
  * A boulder by the old well, worn smooth by sand. You rub it. Grey letters come through, in a tall script older than Qasreth.
  * "THIS WATER IS A GIFT. COUNT IT, SO THAT ALL MAY SHARE. BUT THE COUNT MUST BE TRUE."
  if !tmr_well_rubbed
    set tmr_well_rubbed
    xp 100

[script tmr_rub_ledger]
script:
  * A second ledger, hidden in the back room under a prayer-rug. The public one in the front hall gives the same water level every day for three years. You rub the worn cover of this one and open it.
  * These are the true figures. The pool drops by a finger every month, and the old well is failing. Then one line says: "East spring: gone. Not dry. GONE. I looked down and could not remember what I was looking for."
  * Below, in smaller writing: "If I write this in the front book, everyone will leave Tamar. Then the Dominion will take us off the caravan maps, and we will be forgotten. I have seen what happens to forgotten places."
  if !tmr_ledger_seen
    set tmr_ledger_seen
    xp 100

[script tmr_pool_reading]
script:
  fx dark
  time until 12
  warp tmr_oasis 12,9
  scene cross tmr_halima 14,9 14,9
  scene cross tmr_waterboy 15,8 15,8
  scene cross tmr_samira 11,8 11,8
  scene cross tmr_serrak 9,9 9,9
  scene face hero 14,9
  scene face tmr_samira 14,8
  scene face tmr_serrak 14,9
  scene face tmr_waterboy 15,9
  * Halima reads from the true book, one line after another. It takes a long time. Nobody says a word.
  tmr_halima: "Level: down a finger." "Level: down a finger." And the last. "East spring: gone."
  tmr_samira: Well, I knew that.
  * Everybody laughs.
  tmr_waterboy: Do I still use the same dipper?
  tmr_halima: ...Yes, Navid. The same dipper.
  if tmr_serrak_met
    tmr_halima: Kessh. I should have asked you three years ago. Where is the water?
  else
    tmr_halima: There is a man here who sits by the pool and listens to it. Kessh, I have never asked you. Where did the water go?
  tmr_serrak: East. Come.
  warp tmr_oasis 11,23
  scene cross tmr_halima 10,22 10,22
  scene cross tmr_serrak 10,24 13,24
  * Kessh walks round the grove with his eyes shut. At the gap in the third row he stops.
  tmr_serrak: Here.
  scene cross tmr_waterboy 9,23 12,24
  tile tmr_oasis 14,24 -
  * Nobody leaves Tamar. They have all gone to fetch spades.

[npc tmr_halima]
name = Water-Warden Halima
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.2
script:
  if q.tmr_wells == 20
    tmr_halima: You have been down the old well. Yes. I can see it in your faces.
    tmr_halima: Sit down. I am too tired to go on lying.
    tmr_halima: The east spring went in my second year as Warden. It did not dry up. It was erased. Now the pool only has the west spring, and that is not enough. I have written "level: unchanged" in the public ledger thirty-four times.
    tmr_halima: If I write the truth, people will leave. The caravans will go another way, and the Bureau will take us off the maps. Then everyone will forget Tamar, and forgotten places get erased. You have seen the patch in the grove.
    choice
      "Tell them. They already know. They've been kneeling a step lower all spring."
        tmr_halima: ...Mahsa. At the washing-step. Yes. (She closes her eyes.) I worked so hard to hide it, and they knew all along.
        if tmr_serrak_met
          tmr_halima: And the Serrak says the water has only moved, and he could find it. For three years I never asked him.
        tmr_halima: Very well. I shall stand at the pool at noon and read out the true book, all of it. Then they can choose. If they stay, we dig.
        set tmr_wells_truth
        run tmr_pool_reading
        give tmr_water_token
        gold 120
        xp 350
        rep calligarchy 3
        quest tmr_wells 100
      "Keep your secret. But ask the Serrak where the water went." if tmr_serrak_met
        tmr_halima: Ask the... The Dominion does not ask. It sends surveyors. (A long breath.) And they have found nothing in three years, while he sat by the pool and knew. Very well. Quietly. Tonight.
        tmr_halima: I shall give Idris his water and say the well is "cleared". If the Serrak finds water, I can write that the level has risen, and it will be true. You are asking me to lie for one more week. I can do that.
        set tmr_wells_truth
        set tmr_wells_quiet
        give tmr_water_token
        gold 100
        xp 300
        quest tmr_wells 100
      "It's your oasis. I'll tell Idris the well is cleared."
        tmr_halima: You would do that? ...Then I can give him half of what he needs. I shall have to take it from the date grove, and Samira will shout at me. And I shall write "level: unchanged".
        tmr_halima: Take this for keeping quiet. I am not proud of it.
        gold 200
        xp 200
        quest tmr_wells 100
    scene near tmr_idris
    * Idris Bey pays you what he promised. He counts it twice.
    if tmr_idris_80
      gold 80
    else
      gold 50
  elif tmr_wells_truth and !tmr_wells_quiet
    tmr_halima: I read out the true book. Thirty-four false entries, aloud, to the whole oasis. When I finished, the dipper-boy asked if he should go on using the same dipper. I said yes. That was the only question. I had been afraid of it for three years.
    tmr_halima: We struck damp sand by the grove on the second day. I have written it in the ledger.
  elif tmr_wells_quiet
    tmr_halima: Kessh walked round the grove with his eyes shut and stopped at the gap in Samira's third row. We dig there at night. It is damp. I have written "level: rising", and it is true.
  elif q.tmr_wells == 100
    tmr_halima: "Level: unchanged." That makes thirty-five times now. You kept your word. I almost wish you had not.
  elif q.tmr_wells == 10
    tmr_halima: The old well is fouled. It says so in the ledger. If Idris Bey wants to complain, he can get the forms in Zahirat.
  else
    tmr_halima: I am the Water-Warden of Tamar. We have written down every dipper from this pool for nine hundred years. One for each person, two for each animal. Please do not ask for three.
    tmr_halima: Are you going to Zahirat? The first Calligarch's grant is kept there. It gives Tamar its water "while the spring runs". I used to like those words. Lately they worry me.
