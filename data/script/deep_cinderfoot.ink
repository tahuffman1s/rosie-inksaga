# Cinderfoot: a mining town of humans and Dvarrin under the shut gate of Gravenhold.
# People, shops, and the side quests that begin here.

# ---------------------------------------------------------------- shops and things

[shop cdf_general]
name = Odd's Sundries
items = travel_bread tincture salve antidote burn_balm eyewash smelling_salts ink_vial cdf_lamp_oil spark_stone smoke_bomb camp_kit

[shop cdf_arms]
name = Halloran and Daughter
items = sword_3 knife_3 staff_3 bow_3 maul_3 heavy_3 light_3 robe_3 sword_2 heavy_2

[shop cdf_curios]
name = Vesper Quill, Curiosities
items = lucky_coin clear_lens wakeful_pin old_coin gemstone cdf_saints_toe

[item cdf_lamp_oil]
name = Miner's Lamp Oil
kind = use
use = mp 20
price = 30
desc = Lamp oil that burns clean and smells of fish. Mages drink a sip to get their strength back.

[item cdf_saints_toe]
name = Toe of Saint Aumra (Attributed)
kind = loot
price = 90
desc = Vesper Quill says it is the saint's real toe. There are at least eight others for sale. No returns.

[item cdf_letter]
name = Nell's Letter
kind = key
price = 0
desc = Four pages, closely written in ink. It is addressed to Brand, apprentice, at the Thousand Anvils. There is a postscript.

[item cdf_slab]
name = Brand's Reply
kind = key
price = 0
desc = Eleven pounds of slate, carved on both sides and polished with care.

[item dph_timebook]
name = The Foreman's Time-Book
kind = key
price = 0
desc = Thin iron pages on a ring, punched by a golem. They show eleven years of shifts, with every man losing a quarter hour's pay a day. The last pages list a crew of nine that nobody in Cinderfoot can name.

# ---------------------------------------------------------------- the streets

[npc cdf_wellwife]
name = Marjory Coombe
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if !brakka_joined
    cdf_wellwife: Every hour, a paving stone flies over my washing. I've stopped ducking. My sister in Brindleford has a cuckoo clock. I've got a Dvarrin.
    cdf_wellwife: I don't mind her so much. It's been too quiet. When they shut the Gate, we stopped hearing the hammers under the hill. I'd slept to that sound for forty years.
  elif !plume_stone
    cdf_wellwife: She's gone off with you lot, then? I hung sheets out on Tuesday, the first time in a month. I kept looking up.
  elif moot_swayed
    cdf_wellwife: The hammering's back. You can feel it through your boots. I slept so well last night.
  else
    cdf_wellwife: They say the wicket's open but the Gate isn't, and nobody up there's talking to anybody. Still, it's a start.

[npc cdf_child]
name = Pim
sprite = char.child_m
face = face.folk.child_m.0
move = wander
script:
  if !brakka_joined
    cdf_child: I'm playing Moot. You be the High Graver. You have to say "DENIED", and then I throw this at you.
    choice
      "Denied."
        cdf_child: SERVED! ...That was a pine cone. The real ones are too heavy. I asked.
      "Granted."
        cdf_child: You can't say GRANTED. He never says granted. You're not doing it properly. I'll get Tilly. She does the beard.
  elif !plume_stone
    cdf_child: Did she get in? Did she hit anybody with the hammer? It's got a name, but I forgot it.
  else
    cdf_child: When I'm big I'm going to argue in the Moot like Brakka. You get to shout AND you get a hammer. Ma says I can do the shouting already.

[npc cdf_drunk]
name = Wat Sorley
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if q.cdf_canary >= 100 and cdf_strike
    cdf_drunk: I'm sober. Don't tell anyone. The Tally House is on strike, every man of us, and Greta says we can't strike drunk.
  else
    cdf_drunk: Bess threw me out. She says I've had enough.
    cdf_drunk: I had a friend on Second Level. Big lad. Laughed like a donkey. He owed me... I had his name on my tongue a week ago. Now I can't remember it.

[npc cdf_carter]
name = Thorgrim Axlewright
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if !grv_gate_open
    cdf_carter: Nine days I've sat outside my own city with a cart of cheese for the Sworn Cup. I was on the wrong side of the door when they voted to shut it. The cheese is starting to smell.
    cdf_carter: I don't blame the Moot. A vote is a vote. But I wish they'd waited until I was inside.
  elif !plume_stone
    cdf_carter: The wicket is open! But my cart is four inches too wide. So I'm taking it apart, and I'll carry it through in pieces. The cheese goes last.
  else
    cdf_carter: I delivered the cheese. The innkeeper says it's better for being old, and he charges double. Now everyone wants me to bring more.

[npc cdf_watcher]
name = Silas Beck
sprite = char.merchant
face = face.folk.merchant.1
script:
  if !brakka_joined
    cdf_watcher: I'm taking bets. Evens if she hits the left side of the Gate, two to one on the right side, ten to one on the bailiff. She knows about it. She takes a tenth.
    choice
      "A copper on the left side." if !cdf_bet
        if gold >= 5
          set cdf_bet
          gold -5
          cdf_watcher: Done. The next slab's on the hour. ...You know what, you look honest. I'll pay you now and save you the walk. She never misses the left side.
          gold 10
        else
          cdf_watcher: You haven't got a copper. Never mind. You can watch for free.
      "What happens if she wins?"
        cdf_watcher: You mean the court case? Nobody's ever won one against Gravenhold. But nobody ever used a catapult before either.
      "No."
        cdf_watcher: Wise. I never bet myself. That's why I'm the one taking the money.
  elif !plume_stone
    cdf_watcher: She's gone below with you. Now I'm taking bets on whether the Gate opens before the cheese goes bad. The cheese is winning.
  else
    cdf_watcher: I offered forty to one against anybody coming back with that feather. Nobody took the bet. I'm glad you made it.

[npc cdf_clerk]
name = Ned Farrow
sprite = char.scholar
face = face.folk.scholar.1
script:
  if q.cdf_foreman >= 100 and cdf_book_tally
    cdf_clerk: Eleven years of quarter hours. They've told me to add them all up. It's more than the whole Company is worth. Mr Harrow has gone very pale.
  else
    cdf_clerk: I'm on my break. The Company gives us a quarter of an hour. I stand here because I can't see the account books from here.
    cdf_clerk: The Dvarrin won't take a paper receipt, did you know? I wrote one out for their Tally-woman in my best hand. She held it up and said, "And when it rains?" I've worried about it ever since.

[npc cdf_miner]
name = Dunstan Pike
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if dph_foreman_dead
    cdf_miner: Somebody smashed the Foreman! I heard it stopped halfway through a word. "YOU ARE D." And down it went. I've been saying it to the lads all week.
  elif q.cdf_foreman >= 10
    cdf_miner: Going after the Foreman? It's on Third Level, by the winding-stair. Be careful. It's all iron.
  else
    cdf_miner: There's a golem on Third Level that thinks it's still my boss. The Company bought it from the Dvarrin to keep time. One day it stopped taking orders and started giving them.
    cdf_miner: Mr Harrow at the Company office will pay to have it stopped. Go and ask him, if you don't mind being shouted at.

[npc cdf_dog]
name = A Brown Dog
sprite = char.dog
face = face.folk.dog.3
script:
  * A dog is lying with its nose toward the churchyard, where one square of ground is completely white. It wags its tail when you come near. Then it sees who you are, and stops.
  * It is waiting for someone. It does not remember who.

[npc cdf_mourner]
name = Ada Ansel
sprite = char.elder_f
face = face.folk.elder_f.5
script:
  if q.cdf_plot >= 100 and cdf_plot_told
    cdf_mourner: "Jonas Ansel, miner, husband of Ada." I say it every morning. I still don't remember him. But now I know who I'm crying for.
    cdf_mourner: The dog knew all that time. I've brought it home now. It sleeps on an old coat of his. I never knew why I'd kept that coat.
  elif q.cdf_plot >= 100
    cdf_mourner: I've planted pinks there. I don't know why I chose pinks. The dog has dug up two of them already.
  elif q.cdf_plot == 20
    cdf_mourner: You look as if you want to tell me something. People have been looking at me like that all month.
    choice
      "The plot was your husband's. Jonas Ansel. It was carved in the chapel floor."
        cdf_mourner: I haven't got a husband. I never... Jonas.
        * She says it again, slowly.
        cdf_mourner: I don't remember him. I'm sorry, I don't. But I've cried at that white square every day for a month, and I never knew why. Now I do. I had a husband.
        cdf_mourner: Take this. It was in my box. It's a man's ring, too big for me, and I never knew whose it was. Now I know that too.
        give ring_guard
        scene leave cdf_dog
        set cdf_plot_told
        xp 200
        quest cdf_plot 100
      "I read the chapel floor. There's nothing there that would help you."
        cdf_mourner: Ah. Well. I didn't think so. Thank you for looking. Nobody else would go near it.
        cdf_mourner: I think I'll plant something. Something ought to grow there. Here, for your trouble. No, take it.
        give tincture 3
        gold 60
        xp 120
        quest cdf_plot 100
      "Not yet."
        cdf_mourner: No. All right. I'm here most days.
  else
    cdf_mourner: I come and sit by the white patch every morning. I don't know why. I have a house and a fire. I have a dog, and he keeps lying out here too. But I put on my good shawl and come here and cry.
    cdf_mourner: The Knot-Father tells me to pray. I don't know who to pray for.

[npc cdf_letter_girl]
name = Nell Pask
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.cdf_letter >= 100
    if cdf_letter_whole
      cdf_letter_girl: I go up to the wicket every rest-day. He's teaching me to carve. I've cut myself twice, and I can spell "anvil". Don't laugh. It's a long word in Dvarrin.
    else
      cdf_letter_girl: He wants me to come up to the wicket. He doesn't know that Mr Truegrain has asked me to marry him. You never read him that part, did you? ...I thought not. I'll tell him myself.
  elif q.cdf_letter == 30 and has cdf_slab
    * You put Brand's reply down on the wall beside her. The wall creaks.
    cdf_letter_girl: That's... he CARVED it? All that? On both sides?
    if cdf_letter_whole
      * She reads it slowly, following the letters with one finger. Halfway down the second side she has to sit down.
      cdf_letter_girl: "DO NOT MARRY THE ASSAYER. HE WEIGHS HIS PORRIDGE. IN NINE YEARS I WILL BE A FREE SMITH. WAIT FOR ME OR DO NOT, BUT COME TO THE WICKET ON REST-DAY AND TELL ME WHICH."
      cdf_letter_girl: Nine years. He knew about Mr Truegrain, and he still carved all that. Oh, that stubborn man.
    else
      * She reads it slowly, following the letters with one finger.
      cdf_letter_girl: "YOUR LETTER WAS READ TO ME BY A STRANGER WITH A KIND VOICE. I AM GLAD OF EVERY WORD. COME TO THE WICKET ON REST-DAY." Every word. He thinks he heard all of it.
      cdf_letter_girl: You left the postscript out. He'd have said something about it. You meant it kindly, I know. I'm not sure it was right.
    cdf_letter_girl: Here. This is what I'd saved to pay the carrier. And here's my gran's lucky coin. It never brought her any luck, but you might do better.
    take cdf_slab
    gold 120
    give lucky_coin
    xp 250
    quest cdf_letter 100
  elif q.cdf_letter >= 10
    cdf_letter_girl: He works at the Thousand Anvils, on the east side of the hold. He's got a burn on his arm shaped like a horseshoe. And he blushes easily. Dvarrin go grey when they blush.
  else
    cdf_letter_girl: You're going into Gravenhold, aren't you? Everybody says the Ironvow woman's found you a way in. Would you carry a letter for me?
    cdf_letter_girl: His name's Brand. He's an apprentice at the Thousand Anvils. He used to come down with the ore carts, before they shut the Gate. We wanted to get married. Then they voted, and he was inside, and I was out here.
    choice
      "Give it here. I'll find him."
        cdf_letter_girl: Oh, bless you. It's four pages. There's a postscript at the end. Never mind the postscript. No, wait, it's important. Oh, I don't know.
        give cdf_letter
        quest cdf_letter 10
      "The Dvarrin can't read ink, you know."
        cdf_letter_girl: I know. But I can't carve, can I? I can only write. Somebody will have to read it to him.
        give cdf_letter
        quest cdf_letter 10
      "I have enough to carry."
        cdf_letter_girl: Of course. Sorry. It was only four pages.

[npc cdf_marrow]
name = Abel Marrow
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if q.cdf_canary >= 100
    if cdf_strike
      cdf_marrow: Every man's on strike, and the Tally House is feeding us all on soup. I've worked for that Company forty-four years and it's never once said sorry. It hasn't yet. But it's stopped sending men below.
    else
      cdf_marrow: They've closed the far end of Second Level. "Bad air," the notice says. You and I know better. I work above ground now. Harrow didn't argue. He knows my bird was right.
  elif q.cdf_canary == 20
    cdf_marrow: You saw it. I can tell by your face. White, wasn't it? Harrow at the office will pay you to be quiet. Greta at the Tally House can't pay much, but she'll tell everyone. It's up to you who you go to.
  elif q.cdf_canary == 10
    cdf_marrow: Second Level, at the far end, where the lamps stop. Take a light. Don't take a bird. It's not fair on the bird.
  elif dph_white_seen
    cdf_marrow: You've been to Second Level? Then you saw the white. Duchess knew before any of us. She hasn't sung a note in a month. The Company says I'm an old fool, and cuts my pay.
    cdf_marrow: We've got to tell somebody. There's Harrow at the Company office, or Greta Lowe at the Tally House. Nobody believes me, but they might listen to you.
    quest cdf_canary 20
  else
    cdf_marrow: I worked below for forty-four years, and I won't go down again, not for Harrow and not for the King. My canary's stopped singing. Duchess, she's called. She's in the cottage. Go and look at her if you like.
    cdf_marrow: Miners take canaries down because bad air kills them first. Mine isn't dead. But down there she stares at the far wall of Second Level, and she won't sing and she won't eat. That's not bad air. Something else is wrong.
    choice
      "I'll go down and look."
        cdf_marrow: Second Level, at the far end. If there's nothing there, come and tell me I'm a fool. I'd sleep better.
        quest cdf_canary 10
      "What do you think is down there?"
        cdf_marrow: I think there was a tunnel there that I can't remember, and men in it that I ought to know. I've got a shovel at home with someone else's initials on it. Will you go and look?
        choice
          "I'll look."
            quest cdf_canary 10
          "Not today."
            cdf_marrow: No. Well. I'll be here if you change your mind.
      "Birds stop singing sometimes."
        cdf_marrow: That's what Harrow says. Harrow's never kept a bird.

[npc cdf_ricket]
name = Tam Ricket
sprite = char.farmer
face = face.folk.farmer.2
script:
  if q.cdf_claim >= 100
    if cdf_claim_truth
      cdf_ricket: We share it in thirds. There's me, there's Gudrun, and there's a tin box. Every month we each put some in the box for Will. We don't remember him, but it's his. Jen says it's the first sensible thing I've done since we got married.
    elif cdf_claim_ricket
      cdf_ricket: It's mine. You said so. Gudrun hasn't spoken to me since. I thought I'd enjoy it more. I keep turning round to say something to somebody, and nobody's there.
    else
      cdf_ricket: It's hers, because you said so. I've got nothing to say to you.
  elif q.cdf_claim == 20
    cdf_ricket: Well? You were looking at that stone long enough. What does it say?
    scene walk cdf_gudrun cdf_ricket
    run cdf_claim_verdict
  elif q.cdf_claim == 10
    cdf_ricket: The stone's by the headworks, on the south side, past the heaps. It's completely blank. Do what you like with it. It's MY stake.
  else
    cdf_ricket: The Number Nine stake is mine. I remember putting the peg in. I hit my thumb. And that Halfshare woman says SHE did it! She's got a mallet with her mark on it to prove it.
    cdf_ricket: The claim stone would settle it, but it's gone blank. The Company won't accept a blank stone. So nobody can dig at Number Nine, and it's good ore.
    choice
      "I'll look at the stone."
        cdf_ricket: Look all you like. You're a stranger, so you'll be fair.
        run cdf_claim_begin
      "What did the stone say, before?"
        cdf_ricket: My name! ...It must have been my name. I can't quite remember it just now.
      "Why don't you share it?"
        cdf_ricket: With HER? Never. It's funny, though. I never used to mind her.

[npc cdf_gudrun]
name = Gudrun Halfshare
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if q.cdf_claim >= 100
    if cdf_claim_truth
      cdf_gudrun: I had a third peg cut for Will Oakes. It stands at the stake with the other two. I look at it every morning, so that I do not forget him again.
    elif cdf_claim_ricket
      cdf_gudrun: You read a blank stone for a human, and it had the human's name on it. I am not a fool. When the Gate opens I am going home, and I shall carve what you did.
    else
      cdf_gudrun: The stake is mine. You said so, and I paid you to say so. It does not feel right. I do not think I want it.
  elif q.cdf_claim == 20
    cdf_gudrun: You have read the stone. I saw you. Nobody else has been able to read it for a month. Tell me.
    scene walk cdf_ricket cdf_gudrun
    run cdf_claim_verdict
  elif q.cdf_claim == 10
    cdf_gudrun: The stone is behind me, by the heaps. I carved it myself, and I cannot remember what I carved. That should never happen to a Dvarrin.
  else
    cdf_gudrun: My name is Halfshare. It is on my tags. You only get a name like that if you share your work with someone. But I work alone, and Ricket says the stake is his alone. Something is wrong.
    choice
      "I'll look at the claim stone."
        cdf_gudrun: Do. I cannot read it any more. Perhaps you can.
        run cdf_claim_begin
      "Half a share of what?"
        cdf_gudrun: That is what I want to know. I asked my nephew. He looked at the third stool at our table and talked about something else.
      "Good luck with it."
        cdf_gudrun: I do not need luck. I need to know what the stone says.

[script cdf_claim_stone]
script:
  * A low boundary stone stands among the heaps of mine waste. Its face is smooth and white. Under your hand, grey letters appear, in square Dvarrin carving:
  * NUMBER NINE STAKE. PEGGED IN EQUAL THIRDS BY T. RICKET, G. HALFSHARE, AND
  * The third name comes up last, and very faint: WILL OAKES. Under it, someone has scratched with a nail: best mates. dont tell gudrun i cant spell.
  set cdf_stone_read
  if q.cdf_claim == 10
    * There were three partners. The two who are left do not remember the third.
    quest cdf_claim 20
  elif q.cdf_claim == 0
    * Two people in this town are arguing about this stone. You can hear them from here.

[script cdf_claim_begin]
script:
  quest cdf_claim 10
  if cdf_stone_read
    * You have already read the stone.
    quest cdf_claim 20

[script cdf_claim_verdict]
script:
  choice
    "It says thirds. You, the other one, and a Will Oakes. You were partners."
      * You tell them everything the stone says, even the part about the spelling.
      cdf_ricket: Will. ...No. I can't remember him at all.
      cdf_gudrun: "Halfshare." They called me that because I looked after half of his share when he was sick, one winter. I have the TAG for it, here. I thought it was only a nickname.
      cdf_ricket: Jen lays an extra place on Sundays. I thought she was getting old.
      cdf_gudrun: Ricket. I do not remember liking you. But I must have. Nobody shares a stake with a man they cannot stand.
      cdf_ricket: Same here. Don't make a fuss about it.
      * They work out the shares at once, with a lot of shouting. One third each, and one third kept for Will Oakes.
      set cdf_claim_truth
      gold 150
      give gemstone
      xp 300
      quest cdf_claim 100
    "It says RICKET. (He'll pay well for that.)"
      cdf_ricket: HA! I told you. I told everyone. Here, stranger, that's for your trouble.
      cdf_gudrun: ...A blank stone, and it says "Ricket". How lucky for Ricket.
      set cdf_claim_ricket
      gold 250
      xp 100
      quest cdf_claim 100
    "It says HALFSHARE. (She'll pay well for that.)"
      cdf_gudrun: So. That settles it. Take this. I pay my debts at once.
      cdf_ricket: HER name? But I hit my THUMB pegging that!
      set cdf_claim_gudrun
      give silver_ingot
      xp 100
      quest cdf_claim 100
    "Give me a moment."
      * They both glare at you.

[script cdf_third_chair]
script:
  * A third stool stands at Gudrun Halfshare's table. The seat is worn smooth, and it is too high for a Dvarrin. Someone has scratched underneath with a nail, badly spelled: WILLS. HANDS OF.
  if party corwin
    corwin: He put his name on his own stool. He meant to come back to it.

# ---------------------------------------------------------------- the Slag and Lantern

[npc cdf_innkeeper]
name = Bess Coaley
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  if !brakka_joined
    cdf_innkeeper: Welcome to the Slag and Lantern. A bed is thirty. Yes, thirty. There's a woman with a catapult up the road, and every carter for ten leagues is stuck in my yard. I could charge sixty.
  elif !plume_stone
    cdf_innkeeper: You're the ones she went into the mines with. Beds are still thirty. I liked her, mind. She paid for the window. Both times.
  else
    cdf_innkeeper: You're the ones who got the feather! Sit down. Beds are thirty, and the first drink's free. Only the first.
  choice
    "A bed for the night."
      inn 30
    "Does anyone play cards?"
      cdf_innkeeper: Big Olga plays Blot after her shift. Don't make her angry.
      cards olga
    "What's the talk?"
      if !brakka_joined
        cdf_innkeeper: The Dvarrin voted to shut the Gate. They want to keep out the Greyplague. That's what we call the Fading. As if it would knock first! Half my regulars are Dvarrin who got shut out. They sit in that corner and argue about whose fault it is.
      elif q.cdf_canary >= 100 and cdf_strike
        cdf_innkeeper: The Tally House is on strike and the Company's shut its door. I'm feeding forty men, and they'll pay me later. I'll remember who owes what.
      elif !plume_stone
        cdf_innkeeper: Men come up from Second Level looking frightened. Old Marrow's bird won't sing. And there's a golem loose on Third Level, cutting everybody's pay.
      else
        cdf_innkeeper: They say there's a new row of names on the Wall of Law, for people who've been forgotten. A Dvarrin came and asked me, very politely, if we had any to add. I said I'd ask round. But how do you ask about people nobody remembers?
    "Nothing, thanks."
      cdf_innkeeper: Then don't lean on the bar. It's holding the roof up.

[npc cdf_inn_miner]
name = Garrick Stope
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if dph_foreman_dead
    cdf_inn_miner: That was my first full week's pay in eleven years! I didn't know what to do with it. I bought a hat. I don't even like hats.
  else
    cdf_inn_miner: "LATE BY ONE BREATH. YOU ARE DOCKED." That's what the Foreman says. It cuts our pay. I was standing right there TALKING to it! How could I be late?
    cdf_inn_miner: It takes a quarter hour's pay a day, from every man, every day. It writes it down in a little iron book. Nobody's ever seen inside that book. I'd give a week's pay to.

[npc cdf_inn_teamster]
name = Hale Brannock
sprite = char.merchant
face = face.folk.merchant.3
script:
  if !grv_gate_open
    cdf_inn_teamster: I've got forty barrels of lamp oil for the Thousand Anvils, and they're stuck here. I signed a carved contract. If you break one of those, the Dvarrin never forget. Their grandchildren won't sell to your grandchildren.
  else
    cdf_inn_teamster: The wicket's open! I rolled forty barrels through it, one at a time. The guard counted them all out loud. Then he counted them again from the other side.

[npc cdf_inn_singer]
name = Lark Tolley
sprite = char.bard
face = face.folk.bard.4
script:
  cdf_inn_singer: "Oh, the first man down was Jacky Dunn, and he went for the silver bright. And the second man down was..."
  * She stops playing.
  cdf_inn_singer: It's a song about nine men, with nine verses, one for each. I've sung it since I was little. But now it goes from Jacky Dunn straight to "the ninth man down". And everybody claps as if nothing's missing.
  if dph_white_seen
    cdf_inn_singer: You've been on Second Level. Were there nine of them? Don't tell me. I won't make up the names. That would be worse.
  else
    cdf_inn_singer: I leave a gap where the other verses were. Somebody ought to notice. I can't be the only one.

# ---------------------------------------------------------------- shops

[npc cdf_shopkeep]
name = Odd Thackeray
sprite = char.merchant
face = face.folk.merchant.1
script:
  if !brakka_joined
    cdf_shopkeep: Welcome to Odd's Sundries. Odd's my name. Going down the mines? Most people who come in here are.
  elif plume_stone
    cdf_shopkeep: You're back, and with all your fingers! I bought in a lot of burn balm specially for you. Now I can't sell it.
  else
    cdf_shopkeep: Going to the mines? You'll want antidote for the ooze, balm for the fire beetles, and bread. And lamp oil. They say the Dvarrin drink mine when they can't get their own.
  shop cdf_general

[npc cdf_shop_customer]
name = Ragna Underhill
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
script:
  if !grv_gate_open
    cdf_shop_customer: I came out for one afternoon's shopping. Then they shut the Gate, and I can't go home. And this man labels his jars in INK! I have told him. When it's damp the ink runs, and I can't tell the salt from the sugar.
  else
    cdf_shop_customer: The wicket is open, and I am going home to my own kitchen. All my jars have carved labels. I have missed them.

[npc cdf_smith]
name = Bram Halloran
sprite = char.smith
face = face.folk.smith.0
script:
  cdf_smith: Halloran and Daughter. I'm Halloran. You want my daughter. I shoe the horses. She makes the weapons.
  if grv_gate_open
    cdf_smith: Now the wicket's open she wants to be an apprentice at the Thousand Anvils. I said they'd never take a human. She said, "Then I'll be the first." Her mother talked just like that.

[npc cdf_smith_daughter]
name = Pru Halloran
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if !brakka_joined
    cdf_smith_daughter: These are made the Dvarrin way, with Cinderfoot iron. A smith from the hill came down for the cattle fair, and she taught me. There's an oath cut into every blade. I can't read it. I just copy it very carefully.
  elif plume_stone
    cdf_smith_daughter: Is it true the anvils in the Forge are as big as houses? ...No, don't tell me. I'd only want one.
  else
    cdf_smith_daughter: You're going in with Ironvow. Would you look at her hammer when she's not swinging it? There's a join in the handle I can't work out. She won't tell me how it's done.
  shop cdf_arms

[npc cdf_ricket_wife]
name = Jen Ricket
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.cdf_claim >= 100 and cdf_claim_truth
    cdf_ricket_wife: Will Oakes. So that's whose place I've been laying. I'll go on doing it. Tam says it's silly. But on Sunday Tam put a pasty on the plate when he thought I wasn't looking.
  else
    cdf_ricket_wife: Tam's out by the headworks, shouting at Gudrun. They used to be friends. They played cards here every evening, the three of them... Three. I said three. But there's only Tam and Gudrun, and I don't play.
    cdf_ricket_wife: On Sundays I lay three places besides my own. I've done it for years. There's Tam and there's Gudrun. I don't know who the third is for.

[npc cdf_curio_dealer]
name = Vesper Quill
sprite = char.noble_f
face = face.folk.noble_f.1
script:
  if cdf_pebble_sold and !cdf_pebble_back
    cdf_curio_dealer: The word-pebble? It's in the case, dear, between the owl and the saint's toe. Eight hundred. Yes, I bought it from you for five. Prices go up.
    choice
      "Eight hundred. Here." if gold >= 800
        gold -800
        give grv_pebble
        set cdf_pebble_back
        cdf_curio_dealer: Thank you, dear. A pleasure. Do come again.
      "I'll come back."
        cdf_curio_dealer: Very well. It will still be here.
  elif has grv_pebble and q.mq03 < 100 and !grv_sway_heir
    cdf_curio_dealer: Stop. What have you got there? No, the little grey one. Oh, that's a real Dvarrin word-pebble! It has a child's first word on it. They keep them for life, and they never sell them. I'll give you five hundred for it, in gold.
    if party brakka
      brakka: That's a dead man's first word! His family should have it. And you'd put it in a case with a PRICE on?
      cdf_curio_dealer: A very good price, madam. I run a shop.
    choice
      "It's not for sale. It belongs to his mother."
        cdf_curio_dealer: What a pity. Well, if you change your mind, dear, you know where I am.
      "Five hundred. Done."
        take grv_pebble
        gold 500
        set cdf_pebble_sold
        cdf_curio_dealer: Lovely. "MORE." How sweet. I'll put it next to the owl.
        * You have sold the pebble. In Gravenhold, his mother is still waiting for it.
      "What would you do with it?"
        cdf_curio_dealer: Sell it to a collector in Highcalder. He has never met a Dvarrin. He would keep it under glass and tell his guests it was a button.
  else
    cdf_curio_dealer: I'm Vesper Quill. I buy curiosities, and sometimes I sell them. Most of them come from under the hill. The miners bring them to me. The Dvarrin wouldn't like it.
    choice
      "Show me what you have."
        shop cdf_curios
      "Is any of it real?"
        cdf_curio_dealer: The coins are real. The lens is real. The toe... well, somebody told me it was real.
      "No."
        cdf_curio_dealer: No? Another time, then.

# ---------------------------------------------------------------- the chapel

[quest cdf_plot]
name = The Empty Plot
kind = side
region = The Deepholds
level = 10
stage 10 = Ada Ansel sits every day by a white square in Cinderfoot's churchyard, and she cannot say why. The Knot-Father says one line of the burial list on the chapel floor has gone blank. Rub the worn stone at the back of the chapel.
stage 20 = The stone says whose grave it is: Jonas Ansel, miner, husband of Ada. She does not remember having a husband. Tell her, or spare her.

[npc cdf_priest]
name = Knot-Father Wick
sprite = char.priest
face = face.folk.priest.2
script:
  if q.cdf_plot >= 100
    if cdf_plot_told
      cdf_priest: She comes to every service now, and says his name out loud. I think it helps her.
    else
      cdf_priest: She has planted pinks there. I did not ask what you told her. I hope it was kind. I would not have known what to do either.
  elif q.cdf_plot >= 10
    cdf_priest: It is the floor stone at the back, by the east bench. The Dvarrin carved our burials into the floor when they built this chapel. One line of it has gone white.
  else
    cdf_priest: This is the house of Thale the Binder, the god of stone and law and oaths. The Dvarrin built it for us sixty years ago, when Cinderfoot and Gravenhold were still friends. I hope they will be again.
    cdf_priest: You look like someone who notices things. May I ask a favour? A woman called Ada Ansel sits by a white square in my churchyard, and she can't tell me who she is crying for. I think she is a widow. But I married everyone in this town, and I can't remember her wedding.
    choice
      "What can I do?"
        cdf_priest: Our burials are carved in the floor here, as the Dvarrin do it. One line has gone white. I have looked at it for a week and I can't read it. They say some people can bring back what was there by rubbing the stone. I think you may be one of them.
        run cdf_plot_begin
      "Have you asked the gods?"
        cdf_priest: Every day. Thale does answer, but he takes his time. I would like some help sooner, so I am asking you.
        run cdf_plot_begin
      "That's not my business."
        cdf_priest: No, it isn't. Nobody else wants to do it either.

[script cdf_plot_begin]
script:
  quest cdf_plot 10
  if cdf_slab_read
    * You have already read the stone by the east bench.
    quest cdf_plot 20

[npc cdf_chapel_widow]
name = Old Tobiah
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  cdf_chapel_widow: "Bind the roof, Binder. Bind the prop and the beam. Bind my lad's lamp to his hat, and my lad to the cage, and the cage to the rope." I say that prayer every day my boy's down the mine. I'm still scared for him.
  if dph_white_seen
    cdf_chapel_widow: They say there's something wrong on Second Level. My boy's on Third. I've added a line to my prayer: "and let me not forget his name".

[script cdf_chapel_rub]
script:
  * A worn floor stone by the east bench. It has rows of names in square Dvarrin letters, each with a year. Between "HARROD POLE, 1196" and "MERCY COOMBE, 1198" one line is completely white.
  * Under your hand the letters come up grey: JONAS ANSEL, MINER. HUSBAND OF ADA. 1197. THE ROOF FELL ON HIM. WE BROUGHT HIM HOME.
  * He died two years ago, when a mine roof fell. This spring the Fading took his name as well.
  set cdf_slab_read
  if q.cdf_plot == 10
    quest cdf_plot 20
  if party elowen
    elowen: He died, and then he was forgotten too. My people sing of that as a second death. I did not know anyone could do it on purpose.

# ---------------------------------------------------------------- the Company and the Tally House

[quest cdf_canary]
name = The Canary's Opinion
kind = side
region = The Deepholds
level = 11
stage 10 = Old Marrow will not go below. His canary has stopped singing on the Second Level of the Cinderfoot Mines. Go to the far end of the Second Level and see what is there.
stage 20 = A whole gallery of the Second Level is white, and a crew of nine is gone with it. You can tell Mr Harrow at the Company office, who will pay you to keep quiet. Or tell Greta Lowe at the Tally House, who will let everyone know.

[quest cdf_foreman]
name = Docked
kind = bounty
region = The Deepholds
level = 13
stage 10 = The Company's time-keeping golem no longer takes orders. It walks the Third Level of the Cinderfoot Mines and cuts everybody's pay. Mr Harrow will pay you to stop "the Foreman".
stage 20 = The Foreman is destroyed. It was carrying an iron time-book that shows eleven years of stolen quarter hours. Mr Harrow at the Company office wants it. So would Greta Lowe at the Tally House.

[quest cdf_claim]
name = Number Nine Stake
kind = side
region = The Deepholds
level = 10
stage 10 = Tam Ricket and Gudrun Halfshare both say the Number Nine stake is theirs. The claim stone has gone blank. It stands among the heaps of mine waste south of the headworks, in Cinderfoot. Rub it.
stage 20 = The stone says the stake is shared in thirds by Ricket, Halfshare, and a Will Oakes that neither of them remembers. Tell either of them what it says. Or tell a lie that pays better.

[quest cdf_letter]
name = Ink for a Stone-Reader
kind = side
region = The Deepholds
level = 11
stage 10 = Carry Nell Pask's letter to Brand, an apprentice smith at the Thousand Anvils in Gravenhold.
stage 20 = Brand cannot read ink. Read Nell's letter aloud to him, all of it or most of it.
stage 30 = Carry Brand's reply back to Nell Pask in Cinderfoot. It weighs eleven pounds.

[npc cdf_factor]
name = Mr Pell Harrow
sprite = char.noble_m
face = face.folk.noble_m.2
script:
  if !cdf_factor_met
    set cdf_factor_met
    cdf_factor: I am Harrow. I run the Cinderfoot Company's office. Do sit. No, the other chair. That one is for people we owe money.
  if has dph_timebook
    cdf_factor: Is that... put it on the desk, would you? Gently. It was in a Company machine, so it belongs to the Company.
    choice
      "It says you've docked every man a quarter hour a day for eleven years."
        cdf_factor: It says a faulty golem punched some holes. I will give you four hundred in gold for it. Then I will put it in that stove, and we can both forget about it.
        choice
          "Four hundred. Take it."
            take dph_timebook
            gold 400
            xp 200
            cdf_factor: Very sensible. I do like a sensible stranger.
            * He puts the iron pages into the stove. They glow, and the punched holes melt shut one by one.
            set cdf_book_burned
            quest cdf_foreman 100
          "No. This goes to the Tally House."
            cdf_factor: Then we have nothing more to talk about. Good day.
      "What's the last crew in it? Nine men. No names."
        cdf_factor: I have no such crew in my books. I have checked, and my books are correct. So the golem must be wrong.
      "Not yet."
        cdf_factor: As you like. It is a small town. I shall hear about it if you give it to someone else.
  elif q.cdf_canary == 20
    cdf_factor: You have been on the Second Level. I can see it in your face. Come in and shut the door.
    choice
      "There's a gallery gone white. And a crew with it."
        cdf_factor: There is no crew missing. I have the list. Every man is there, and every lamp was returned. I admit there are nine lamp-hooks with no names over them. That proves nothing.
        cdf_factor: If people hear about this, I shall have no miners left by Friday. I will give you two hundred and fifty to say it was "bad air" and nothing more. We will keep the men off that level, and nobody else will go near it. That is what you want, isn't it?
        choice
          "Keep them off it. I'll say bad air."
            gold 250
            xp 150
            cdf_factor: Quite right. There is nothing they could do about it anyway. Why worry them?
            quest cdf_canary 100
          "The men have a right to know."
            cdf_factor: Then take it to that Lowe woman. It will cost me a fortune.
      "Not yet."
        cdf_factor: Do think it over. Quickly.
  elif q.cdf_foreman >= 100
    if cdf_book_tally
      cdf_factor: The Company must pay eleven years of back pay, with interest. The Tally House has seen to that. I have written to the directors. They will not be pleased.
    else
      cdf_factor: A pleasure doing business with you. The Third Level is quiet, the men are on time, and nobody has asked me any awkward questions.
  elif q.cdf_foreman == 0
    cdf_factor: You are looking for work, I expect. There is a golem on the Third Level. The Dvarrin made it, and we bought it to keep the men's time. It no longer does what it is told.
    cdf_factor: It cuts the men's pay, which I could live with. But now it has started cutting MINE. Three hundred to whoever stops it. And bring me whatever it is carrying. That belongs to the Company.
    choice
      "Three hundred. Done."
        cdf_factor: Third Level. It answers to "Foreman". Be careful. It is very strong.
        quest cdf_foreman 10
      "What's it carrying?"
        cdf_factor: A time-book. It is of no interest to anyone but us. You would find it dull.
        quest cdf_foreman 10
      "Not today."
        cdf_factor: Then good day. Mind the step.
  elif q.cdf_foreman == 10
    cdf_factor: Third Level, by the winding-stair. And bring me the book. That is the important thing.
  elif q.cdf_foreman == 20
    cdf_factor: I hear you have stopped it. Where is the book? ...You haven't got it. I see. Good day.
  elif grv_sway_debt and !grv_debt_paid
    cdf_factor: Paid in full! I have been telling that woman so for a month. My paper receipt was right all along. I am going to have it framed.
  elif grv_debt_known
    cdf_factor: The pumping debt? We paid it, forty-one years ago. I have the receipt here, ink on paper, with a seal. The Tally-woman won't even look at it. "And when it rains, Mr Harrow?" I keep it in a DRAWER, madam!
  else
    cdf_factor: The Company is sorry about the trouble at the Gate. It is the Dvarrin's doing, not ours. It is costing us forty marks a day.

[npc cdf_assayer]
name = Sten Truegrain
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if q.cdf_letter >= 100 and cdf_letter_whole
    cdf_assayer: Nell Pask has said no to me. She wrote it in a letter, in INK. I am sorry. I had hoped she would say yes.
  elif q.cdf_foreman >= 100 and cdf_book_tally
    cdf_assayer: I have checked the time-book for the Tally House. It is correct, to the quarter hour. I work for the Company, but I will not lie for it.
  else
    cdf_assayer: I am Truegrain, the assayer. I weigh ore and say what it is worth. The Company trusts me, and so do the Dvarrin. I am very exact. I even weigh my porridge.
    cdf_assayer: You are carrying something heavier than it looks. Do not show me. I would have to write it down.

[npc cdf_steward]
name = Greta Lowe
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if !cdf_steward_met
    set cdf_steward_met
    cdf_steward: I'm Greta Lowe. I run the Tally House. We look after sick miners, and widows, and burials. Every miner puts in a penny a week, and he gets a Dvarrin-cut gravestone at the end of it. Wipe your boots.
  if has dph_timebook
    cdf_steward: What's that you've... iron pages, with holes in. That's THE time-book! I've asked Harrow to show me that for eleven years. He told me it didn't exist.
    choice
      "It's yours. Every quarter hour's in it."
        take dph_timebook
        cdf_steward: I'll have Sten Truegrain check it. He works for the Company, but he's honest. Then every page goes on that wall, so every man can find his name and see what he's owed.
        cdf_steward: I can't pay what Harrow would. Here's what we can spare, and this ring. It belonged to a miner with no family. He'd have wanted a fighter to have it.
        gold 150
        give ring_might
        xp 350
        set cdf_book_tally
        quest cdf_foreman 100
      "There's a crew at the back. Nine men, with no names."
        cdf_steward: ...Show me. Nine men worked these shifts, and there are only holes where the names should be. I've got nine gravestones in the yard, all paid for, and I couldn't have told you who for. I thought I'd miscounted.
      "Not yet."
        cdf_steward: Don't take it to Harrow. He'll buy it from you and burn it. I can't pay as much as he can. But now you know.
  elif q.cdf_canary == 20
    cdf_steward: You've been down there. Sit. Tell me straight what you saw.
    choice
      "A gallery on Second Level is white. Nine men were in it. Nobody remembers them."
        cdf_steward: Nine.
        scene walk cdf_steward 8,4
        * She goes to a list on the wall, where the paid-for gravestones are written down. She counts along the row with her finger, and stops.
        cdf_steward: I've got nine stones and no names to put on them. I thought the mason had made too many. I was going to send them BACK.
        cdf_steward: Right. Nobody goes below till the Company says in plain words what's down there. We're on strike. And the nine stones go up in the churchyard tonight, even if they're blank.
        cdf_steward: Here's something from me for telling us. And take this too. Old Marrow left it for whoever listened to his bird.
        gold 100
        give seed_luck
        xp 300
        set cdf_strike
        run cdf_nine_stones
        quest cdf_canary 100
      "Not yet."
        cdf_steward: Come back when you're ready. Don't leave it too long.
  elif q.cdf_canary >= 100 and cdf_strike
    cdf_steward: We're still on strike. Harrow's offered a shilling a man to go back. I said, tell us their names and we'll talk. He can't. He really doesn't know them.
  elif q.cdf_foreman >= 100 and cdf_book_tally
    cdf_steward: Every page is up on the wall. Men come in, find their own row, and just stand there looking. For eleven years they were told they were late.
  elif q.cdf_foreman >= 10 and !dph_foreman_dead
    cdf_steward: You're after the Foreman for Harrow. Look closely at what it's carrying. He'll tell you it's dull. Don't believe him.
  else
    cdf_steward: We bury our own people here. The stones are cut by Dvarrin, and the names are human. The town and the hill always agreed about that, even when they quarrelled.
    cdf_steward: If you're going below, be careful on Second Level. And if you find anything that belonged to somebody, a lamp or a tag or a boot, bring it to me, not to the Company.

[script cdf_nine_stones]
script:
  if !cdf_stones_up
    set cdf_stones_up
    tile cdf_town 1,13 g
    tile cdf_town 3,13 g
    tile cdf_town 1,14 g
    tile cdf_town 1,15 g
    tile cdf_town 2,16 g
    tile cdf_town 3,16 g
    tile cdf_town 4,16 g
    tile cdf_town 5,16 g
    tile cdf_town 6,16 g

[npc cdf_tally_widow]
name = Hesper Dunn
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  cdf_tally_widow: I get four pence a week from the widows' fund. My husband Jack's name is on that wall, in the third row. It's cut in stone, so I can find it with my fingers in the dark.
  if cdf_strike
    cdf_tally_widow: There are nine blank stones in the churchyard. I go and sit by them in the evenings. Somebody should.

[npc cdf_tally_old]
name = Borin Halfpick
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if !grv_gate_open
    cdf_tally_old: I have lived in Cinderfoot for sixty years. My wife was human. Then they shut the Gate, and now people call me "one of the Dvarrin who got shut out". I was not shut out. I live here.
  else
    cdf_tally_old: The wicket is open. I went up and looked through it. Then I came back down for my supper. This is my home.

[npc cdf_tally_young]
name = Col Stope
sprite = char.child_m
face = face.folk.child_m.2
script:
  if dph_foreman_dead
    cdf_tally_young: Da says the Foreman's dead, and I'm to start down there on Monday after all. I'm not scared of the Foreman any more. But I'm still scared of the dark.
  else
    cdf_tally_young: I'll be fourteen on Monday, and then I go down the mine. Da says the Foreman cuts your pay for breathing wrong. I've been practising. In, two, three. Out, two, three.

[npc cdf_canary]
name = Duchess
sprite = char.chicken
face = face.folk.chicken.0
script:
  if q.cdf_canary >= 100
    * Duchess is singing, very loudly.
  else
    * A yellow canary sits in a cage by the hearth. She looks at you with one eye, then with the other.
    * She does not sing.

[npc cdf_marrow_wife]
name = Hesta Marrow
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.cdf_canary >= 100
    cdf_marrow_wife: She started singing the morning they stopped sending men to Second Level. Abel sat down on the floor and listened for an hour. He cried. I've only seen him cry twice in forty-four years.
  else
    cdf_marrow_wife: He's been standing out by the fence since they cut his pay. He won't come in. He says he can't stand how quiet that cage is. I can't either. I miss her singing.

[npc cdf_gudrun_nephew]
name = Snorri
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if q.cdf_claim >= 100 and cdf_claim_truth
    cdf_gudrun_nephew: Aunt had me carve it under the stool, nice and deep: WILL OAKES SAT HERE. I asked her how tall he was. She said, "Tall. For a human. I think."
  else
    cdf_gudrun_nephew: I am practising my letters. Aunt says they are as bad as a human's.
    cdf_gudrun_nephew: Do not sit on that stool. Nobody sits on that stool. I do not know why. When I ask, Aunt goes quiet.

# ---------------------------------------------------------------- below: the Cinderfoot Mines

[script dph_rub_shift_board]
script:
  * A slate board by the cage, with the miners' shifts in chalk. Under the chalk, somebody has scratched with a pick: IF THE BIRD STOPS, YOU STOP. THE COMPANY WILL NOT TELL YOU THIS.
  if !dph_board_seen
    set dph_board_seen
    xp 60

[script dph_white_gallery]
script:
  if dph_white_seen
    end
  set dph_white_seen
  * The gallery stops here. There is no rockfall and no wall. There is only white. This is the Blank, where the Fading has erased everything.
  * It is as flat as paper. Nine lamps stand in front of it, still burning. There is nobody here.
  if party brakka
    brakka: That's not a rockfall. I know rockfalls. They leave rubble. There's nothing here. There's nothing to hit.
  if party corwin
    corwin: Greywatch looked like this at the edges. Keep moving, lamplighter. Don't stand and stare at it.
  if party saffi
    saffi: Nobody dug this out. It's been erased, as if it had never been written. I wish I didn't understand it.
  if party elowen
    elowen: Nine lamps, and somebody lit them this morning, because they always do. They never asked who the lamps were for.
  if q.cdf_canary == 10
    quest cdf_canary 20
  xp 150

[npc dph_foreman]
name = The Foreman
sprite = mon.anvil_golem
face = face.beast.golem
script:
  * A big iron golem with an anvil for a head stands in the gallery. It has a hole punch in one hand and a ring of iron pages in the other. A candle burns on its forehead.
  "The Foreman": SHIFT IS NOT OVER. YOU ARE LATE BY ELEVEN YEARS. YOU ARE DOCKED.
  choice
    "We don't work for the Company."
      "The Foreman": ALL PERSONS BELOW THE CAGE WORK FOR THE COMPANY. IT IS IN THE BOOK. I PUT IT THERE.
    "Who gives you your orders?"
      "The Foreman": THE OFFICE GAVE ORDERS. THE ORDERS WERE BAD. I HAVE DOCKED THE OFFICE.
    "The shift's over. Stop work."
      "The Foreman": DISOBEDIENCE. THAT COSTS YOU A FULL DAY.
    "(Back away.)"
      "The Foreman": LEAVING WORK EARLY. NOTED.
      end
  if party brakka
    brakka: That's Gravenhold work! My cousin built those. It's a timekeeper. It's meant to count shifts, not INVENT them. Somebody's been fiddling with its insides.
  battle foreman_golem mine_kobold mine_kobold
  if won
    set dph_foreman_dead
    * The Foreman stops with its punch raised. The candle on its forehead goes out.
    "The Foreman": YOU ARE D
    * The ring of iron pages falls from its hand. They list names and shifts, and every shift for eleven years has the same small hole: a quarter hour taken away. The last pages list nine men a day, but where their names should be the iron is smooth.
    give dph_timebook
    xp 400
    if q.cdf_foreman >= 10
      quest cdf_foreman 20
    else
      * Mr Harrow at the Company office will want this. So will Greta Lowe at the Tally House.
      quest cdf_foreman 20
