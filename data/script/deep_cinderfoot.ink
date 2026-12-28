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
desc = Burns clean and smells of fish. Scriveners swear a sip steadies the hand; miners swear at scriveners.

[item cdf_saints_toe]
name = Toe of Saint Aumra (Attributed)
kind = loot
price = 90
desc = The ninth such toe known to scholarship. Vesper Quill sells it with a straight face and a no-returns policy.

[item cdf_letter]
name = Nell's Letter
kind = key
price = 0
desc = Four pages, in ink, crossed and re-crossed. Addressed to Brand, prentice, the Thousand Anvils. There is a postscript.

[item cdf_slab]
name = Brand's Reply
kind = key
price = 0
desc = Eleven pounds of slate, carved on both faces. It has been polished. Somebody stayed up.

[item dph_timebook]
name = The Foreman's Time-Book
kind = key
price = 0
desc = Thin iron leaves on a ring, punched by a golem. Eleven years of shifts, every man docked a quarter hour a day. The last pages log a crew of nine nobody in Cinderfoot can name.

# ---------------------------------------------------------------- the streets

[npc cdf_wellwife]
name = Marjory Coombe
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if !brakka_joined
    cdf_wellwife: Every hour, on the hour, a paving stone goes over my washing. I've stopped ducking. My sister in Brindleford has a cuckoo clock; I've got a Dvarrin.
    cdf_wellwife: Mind, I'd rather her than the quiet. When the Gate shut, the hammering under the hill stopped coming through the ground. Forty years I've slept to that. You don't know a noise is company till it's gone.
  elif !plume_stone
    cdf_wellwife: She's gone off with you lot, then? I hung sheets out Tuesday, first time in a month. Felt wrong. Kept looking up.
  elif moot_swayed
    cdf_wellwife: The hammering's back. Did you feel it, coming down? Through your boots. I slept like a stone last night. Like a happy stone.
  else
    cdf_wellwife: The wicket's open, they say, but the Gate's not, and nobody up there's speaking to anybody. Still. A wicket's a start. You can get a cheese through a wicket.

[npc cdf_child]
name = Pim
sprite = char.child_m
face = face.folk.child_m.0
move = wander
script:
  if !brakka_joined
    cdf_child: I'm playing Moot. You be the High Graver. You have to say "DENIED" and then I throw this.
    choice
      "Denied."
        cdf_child: SERVED! ...That was a pine cone. The real ones are too heavy. I've asked.
      "Granted."
        cdf_child: You can't say GRANTED. He never says granted. You're not doing it properly. I'll get Tilly, she does the beard.
  elif !plume_stone
    cdf_child: Did she get in? Did she hit anybody with the hammer? What's the hammer called? I've forgot. It's called Something.
  else
    cdf_child: When I'm big I'm going to be counsel. You get to shout AND you get a hammer. Ma says I've the shouting already.

[npc cdf_drunk]
name = Wat Sorley
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if q.cdf_canary >= 100 and cdf_strike
    cdf_drunk: I'm sober. Don't spread it. The Tally House is out, every man, and you can't picket drunk; Greta says it lowers the tone.
  else
    cdf_drunk: Bess put me out. Says I've had enough. I said enough for WHAT, Bess, and she'd no answer, and she put me out anyway.
    cdf_drunk: I'd a mate on Second Level. Big lad. Laughed like a donkey. Owed me... I had it here. I had his name right here on my tongue a week ago. Now there's just the place where it goes.

[npc cdf_carter]
name = Thorgrim Axlewright
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if !grv_gate_open
    cdf_carter: Nine days. Nine days I have sat outside my own hold with a cart of human cheese for the Sworn Cup, because I was the wrong side of the door when they voted. The cheese has begun to express opinions.
    cdf_carter: I do not blame the Moot. A vote is a vote. I blame the cheese. It knew.
  elif !plume_stone
    cdf_carter: The wicket is open! I measured it. The cart is four inches too wide. I am taking the cart apart. I will carry it through in pieces and the cheese last, at arm's length.
  else
    cdf_carter: Delivered. The innkeeper says it has "matured". He is charging double. I have been nine days outside my hold and I come back to find I am a cheesemonger of distinction.

[npc cdf_watcher]
name = Silas Beck
sprite = char.merchant
face = face.folk.merchant.1
script:
  if !brakka_joined
    cdf_watcher: Evens she hits the left leaf, two to one the right, ten to one the bailiff. I'm running a book. She knows. She takes a tenth; says it's a filing fee.
    choice
      "A copper on the left leaf."
        if gold >= 5
          gold -5
          cdf_watcher: Taken. Next slab's on the hour. ...Tell you what, you've an honest face, I'll pay you now and save the walk. She never misses the left leaf.
          gold 10
        else
          cdf_watcher: You've not got a copper. I've seen it before; it's the mines. Go on, no charge for looking.
      "What happens if she wins?"
        cdf_watcher: The case? Friend, nobody's ever won a case against a mountain. But nobody ever served one by catapult either, so I'm keeping the book open.
      "No."
        cdf_watcher: Wise. I only bet on certainties myself. That's why I'm the one holding the slate.
  elif !plume_stone
    cdf_watcher: She's gone under with you. I've a new book: whether the Gate opens before the cheese goes off. The cheese is ahead.
  else
    cdf_watcher: I had forty to one against anybody coming back up with the feather. Nobody took it. For once I'm glad I'm a poor bookmaker.

[npc cdf_clerk]
name = Ned Farrow
sprite = char.scholar
face = face.folk.scholar.1
script:
  if q.cdf_foreman >= 100 and cdf_book_tally
    cdf_clerk: Eleven years of quarter hours. I've been set to add them up. It comes to more than the Company's worth. Mr Harrow has gone a colour I don't have an ink for.
  else
    cdf_clerk: I'm on my quarter hour. The Company gives us a quarter hour. I spend it standing where I can't see the ledgers.
    cdf_clerk: The Dvarrin won't take a paper receipt, did you know? I wrote one out fair for their Tally-woman, best copperplate. She held it up to the lamp and said, "And when it rains?" I've thought about it every day since. It's ruined ink for me, a bit.

[npc cdf_miner]
name = Dunstan Pike
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if dph_foreman_dead
    cdf_miner: Somebody scrapped the Foreman. I heard it stopped mid-word. "YOU ARE D." And down. I've been saying "you are d" to the lads all week. It doesn't get old.
  elif q.cdf_foreman >= 10
    cdf_miner: Going after the Foreman? Third Level, by the winding-stair. Go for the knees. It hasn't got knees. That's the trouble with it, really.
  else
    cdf_miner: There's a golem on Third Level that thinks it's still my gaffer. Company bought it off the Dvarrin to keep time. It kept time all right. Then one day it stopped taking orders and went on giving them.
    cdf_miner: Mr Harrow at the Company office has a bounty out. Go and ask, if you like being shouted at by a stove.

[npc cdf_dog]
name = A Brown Dog
sprite = char.dog
face = face.folk.dog.3
script:
  * The dog is lying with its nose toward the churchyard, where there is a square of ground as white as a new page. Its tail moves when you come near, and stops when it sees you are not the right person.
  * It does not know who the right person is, any more. It knows about waiting.

[npc cdf_mourner]
name = Ada Ansel
sprite = char.elder_f
face = face.folk.elder_f.5
script:
  if q.cdf_plot >= 100 and cdf_plot_told
    cdf_mourner: "Jonas Ansel, hewer, husband of Ada." I say it every morning, like a lesson. It doesn't bring anything back. But it gives the crying somewhere to sit.
    cdf_mourner: The dog knew. All that while. I've brought it home. It sleeps on a coat I couldn't think why I'd kept.
  elif q.cdf_plot >= 100
    cdf_mourner: I've planted pinks there. I don't know why pinks. My hands seemed to know. It's a comfort, having hands that know things.
  elif q.cdf_plot == 20
    cdf_mourner: You've a look as if you were deciding something about me. People have had that look all month.
    choice
      "The plot was your husband's. Jonas Ansel. It was carved in the chapel floor."
        cdf_mourner: I haven't a... Jonas.
        * She says it again, carefully, the way one tries a stair in the dark.
        cdf_mourner: I don't remember him. I want that understood. You've given me a name and it's like being handed a stranger's hat. But I've cried at that white square every day for a month, and now at least I know the hat's mine.
        cdf_mourner: Take this. It was in my box. A man's ring, too big for me; I never knew whose. Well. Now I know that, too.
        give ring_guard
        set cdf_plot_told
        xp 200
        quest cdf_plot 100
      "I read the chapel floor. There's nothing there that would help you."
        cdf_mourner: Ah. Well. I didn't think. Thank you for looking; nobody else would go near.
        cdf_mourner: I'll plant something, I think. Whatever's there, it ought to have something growing on it. Here, for your trouble. No, take it.
        give tincture 3
        gold 60
        xp 120
        quest cdf_plot 100
      "Not yet."
        cdf_mourner: No. Well. I'm here most days.
  else
    cdf_mourner: I come and sit by the white patch. Don't ask me why. I've a house, I've a fire, I've a dog that's taken to lying out here in all weathers. And every morning I put on my good shawl and come and sit by a piece of nothing.
    cdf_mourner: The Knot-Father says to pray. I don't know what for. It's hard to grieve with nothing to hold it by.

[npc cdf_letter_girl]
name = Nell Pask
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.cdf_letter >= 100
    if cdf_letter_whole
      cdf_letter_girl: I'm going up to the wicket on rest-days. He's teaching me my letters. Their letters. I've cut myself twice and I can spell "anvil". Don't laugh. It's a long word in Dvarrin.
    else
      cdf_letter_girl: He wants me to come up to the wicket. He doesn't know about Mr Truegrain's offer; you never read him that part, did you? ...No. I thought not. I'll tell him myself. It ought to have been me anyway.
  elif q.cdf_letter == 30 and has cdf_slab
    * You set Brand's reply down on the wall beside her. The wall creaks.
    cdf_letter_girl: That's... he CARVED it? All that? Both sides?
    if cdf_letter_whole
      * She reads it with one finger, slowly, mouthing the square letters. Somewhere in the second face she sits down on the ground.
      cdf_letter_girl: "DO NOT MARRY THE ASSAYER. HE WEIGHS HIS PORRIDGE. I HAVE NINE YEARS OF MY TIME TO SERVE AND THEN I AM A FREE SMITH. WAIT NINE YEARS OR DO NOT, BUT COME TO THE WICKET ON REST-DAY AND TELL ME WHICH TO MY FACE."
      cdf_letter_girl: Nine years. He'd have had to cut every one of those letters knowing what I'd put in the postscript. Oh, the great stubborn lump.
    else
      * She reads it with one finger, slowly, mouthing the square letters.
      cdf_letter_girl: "YOUR LETTER WAS READ TO ME BY A STRANGER WITH A KIND VOICE. I AM GLAD OF EVERY WORD. COME TO THE WICKET ON REST-DAY." Every word. He thinks he had every word.
      cdf_letter_girl: You left the postscript off. I can tell; he'd have said. That was kind of you. I'm not sure it was right. But it was kind.
    cdf_letter_girl: Here. It's what I'd saved for the carrier, and a thing my gran said was lucky. It never was for her. Perhaps it was waiting.
    take cdf_slab
    gold 120
    give lucky_coin
    xp 250
    quest cdf_letter 100
  elif q.cdf_letter >= 10
    cdf_letter_girl: You'll know him by the burn on his forearm like a horseshoe, and by his blushing; Dvarrin go grey when they blush. The Thousand Anvils, east side of the hold. If the wicket ever opens.
  else
    cdf_letter_girl: You're going up there. Into Gravenhold. Everybody says the Ironvow woman's taking you in by some hole. Would you carry a letter?
    cdf_letter_girl: His name's Brand. He's prenticed at the Thousand Anvils. He used to come down with the ore carts, before the Gate. We'd an understanding. Then they voted, and he was inside, and I was out here with an understanding and nobody to have it with.
    choice
      "Give it here. I'll find him."
        cdf_letter_girl: Oh, bless you. It's four pages. I crossed the lines to save paper. There's a postscript; never mind the postscript. No. Mind it. It matters. I don't know.
        give cdf_letter
        quest cdf_letter 10
      "You know the Dvarrin don't hold with ink."
        cdf_letter_girl: I know it. But I can't carve, can I? I can write. It's all I've got to send him. It'll have to go as it is and he'll have to make shift.
        give cdf_letter
        quest cdf_letter 10
      "I've enough to carry."
        cdf_letter_girl: Course. Sorry. It was only four pages.

[npc cdf_marrow]
name = Abel Marrow
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if q.cdf_canary >= 100
    if cdf_strike
      cdf_marrow: Every man out, and the Tally House feeding the lot on soup. Forty-four years I've worked for that Company and never once heard it say sorry. It's not said it yet. But it's stopped saying "get below", and that's a start.
    else
      cdf_marrow: Second Level's boarded. "Bad air," the notice says. Aye. It's bad air. It's air with nobody in it. I got my shift moved to the screens; Harrow didn't argue. He couldn't look at the bird.
  elif q.cdf_canary == 20
    cdf_marrow: You saw it. I can tell; you've the face. White, wasn't it? I never saw it myself. I only had the bird's word. Who'll you tell? Harrow'll pay you to be quiet. Greta at the Tally House'll pay you nothing and make a noise. I know which I'd want. I'm not you.
  elif q.cdf_canary == 10
    cdf_marrow: Second Level. Far end, where the lamps give out. Take a light and don't take a bird; it's not fair on the bird.
  elif dph_white_seen
    cdf_marrow: You've been below. Second Level? Then you saw. The white. Duchess knew before any of us; she's not sung a note in a month. And the Company says I'm a superstitious old fool and docks me.
    cdf_marrow: Somebody's got to be told that'll do something about it. Harrow at the office, or Greta Lowe at the Tally House. I'm too old to be believed. You're a stranger; they'll listen to a stranger.
    quest cdf_canary 20
  else
    cdf_marrow: Forty-four years below and I'll not go down again, not for Harrow nor the King. My bird's stopped singing. Duchess. She's in the cottage; go and look at her if you think I'm soft.
    cdf_marrow: A canary drops for bad air. Every man knows that. Mine's not dropped. She sits and she looks at the far wall of Second Level, and she won't sing, and she won't eat while we're down there. That's not gas. I know gas. That's her opinion.
    choice
      "I'll go down and look."
        cdf_marrow: Second Level, the far end. And if there's nothing, come and tell me I'm a fool. I'd sleep better as a fool.
        quest cdf_canary 10
      "What do you think is down there?"
        cdf_marrow: I think there was a gallery there that I can't call to mind, and men in it I ought to know. I've a shovel at home with initials on that aren't mine. That's what I think. Will you look?
        choice
          "I'll look."
            quest cdf_canary 10
          "Not today."
            cdf_marrow: No. Well. She's not singing tomorrow either.
      "Birds go off their song."
        cdf_marrow: So Harrow says. Harrow's never kept one.

[npc cdf_ricket]
name = Tam Ricket
sprite = char.farmer
face = face.folk.farmer.2
script:
  if q.cdf_claim >= 100
    if cdf_claim_truth
      cdf_ricket: Thirds. Me, Gudrun, and a tin with a slot in the lid. First of the month we each put the third share in the tin. Don't know whose it is. Don't feel right spending it. Jen says that's the first sensible thing I've done since I married her.
    elif cdf_claim_ricket
      cdf_ricket: Mine, fair and square, you said so. Gudrun's not spoken to me since. Funny. I thought I'd enjoy it more. I keep turning round to say something to somebody.
    else
      cdf_ricket: Hers. On your say-so. I've a mind to say something about your say-so, but I've the look of a man who'd lose that fight, so I'll say it to the dog.
  elif q.cdf_claim == 20
    cdf_ricket: Well? You were bent over that stone long enough. What's it say?
    run cdf_claim_verdict
  elif q.cdf_claim == 10
    cdf_ricket: The stone's by the headworks, south side, past the spoil. Blank as an egg. Rub it, lick it, do what you like. It's MY stake.
  else
    cdf_ricket: Number Nine stake. I pegged it. I remember pegging it; I hit my thumb. And that Halfshare woman stands there bold as brass and says SHE pegged it, and she's got a peg-mallet with her mark on to prove it.
    cdf_ricket: The claim stone'd settle it, only the claim stone's gone blank. Company won't register a blank stone. So nobody digs Number Nine and the pair of us stand here hating each other on a rich seam.
    choice
      "I'll look at the stone."
        cdf_ricket: Look all you like. You're a stranger, you've no side. That's worth something. Not money. Something.
        run cdf_claim_begin
      "What did the stone say, before?"
        cdf_ricket: My name! ...It said my name. It must've. Stands to reason. I can't just this minute picture it.
      "Split it."
        cdf_ricket: With HER? I'd sooner split my own head. I don't know why. I never used to mind her.

[npc cdf_gudrun]
name = Gudrun Halfshare
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if q.cdf_claim >= 100
    if cdf_claim_truth
      cdf_gudrun: I have had a third peg cut. It stands at the stake with no mark on it. A Dvarrin does not like an unmarked thing. I look at it every morning and dislike it, and that is how I remember there is someone to remember.
    elif cdf_claim_ricket
      cdf_gudrun: You read a blank stone for a human and it said the human's name. I am not a fool. I am going home under the hill when the Gate opens, and I shall carve what you did somewhere it will last.
    else
      cdf_gudrun: The stake is mine. You said so, and I paid you to say so, and I find I do not like having it. This is not how a claim ought to feel. It ought to feel like stone. It feels like a pulled tooth.
  elif q.cdf_claim == 20
    cdf_gudrun: You have read the stone. I saw you. No one has been able to read that stone for a month. Speak.
    run cdf_claim_verdict
  elif q.cdf_claim == 10
    cdf_gudrun: The stone is behind me, by the spoil. I carved it myself; I ought to know what I carved. I do not know what I carved. Do you understand what it is for one of my people to say that?
  else
    cdf_gudrun: I am called Halfshare. It is my name; it is on my tags. Nobody is named Halfshare who works alone. And yet I work alone, and Ricket says the stake is his alone, and somewhere in that there is a sum that does not come out.
    choice
      "I'll look at the claim stone."
        cdf_gudrun: Do. It is blank to me. Perhaps a stranger's eyes are luckier.
        run cdf_claim_begin
      "Half a share of what?"
        cdf_gudrun: Yes. That is the question. I have asked my nephew. He looked at the third stool at our table and changed the subject.
      "Good luck with it."
        cdf_gudrun: Luck is a human idea. We have accounts.

[script cdf_claim_stone]
script:
  * A squat boundary stone among the spoil heaps, with a face rubbed as smooth and white as a peeled egg. Under your hand, grey letters rise through it, square-cut, Dvarrin work:
  * NUMBER NINE STAKE. PEGGED IN EQUAL THIRDS BY T. RICKET, G. HALFSHARE, AND
  * The third name is there. You can feel that it is there, the way a tongue feels a gap. It comes up last and faintest: WILL OAKES. And under it, smaller, in a different hand, cut with a nail: best mates. dont tell gudrun i cant spell.
  set cdf_stone_read
  if q.cdf_claim == 10
    * Three partners. Neither of the two who are left remembers the third.
    quest cdf_claim 20
  elif q.cdf_claim == 0
    * Somebody in this town is arguing over this stone. You can hear them from here.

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
      * You tell it as the stone tells it, spelling and all.
      cdf_ricket: Will. ...No. Nothing. It's like a word in a song you've only heard through a wall.
      cdf_gudrun: "Halfshare." Because I held half of his share in trust when he was sick, the winter of... I have the tag. I have the TAG, here, and I have been reading it as a nickname. Thale bind me, I have been reading a debt as a joke.
      cdf_ricket: Jen lays three places Sundays. I thought she was going soft.
      cdf_gudrun: Ricket. I do not remember liking you. But I must have. One does not peg thirds with a man one cannot stand.
      cdf_ricket: Same. Don't make a thing of it.
      * They work out the shares on the spot, in the dust, with a great deal of shouting. A third to each, and a third to nobody, to be kept.
      set cdf_claim_truth
      gold 150
      give gemstone
      xp 300
      quest cdf_claim 100
    "It says RICKET. (He'll pay well for that.)"
      cdf_ricket: HA! Told you. Told the lot of you. Here, stranger, for your trouble, and there's more when Number Nine's cutting.
      cdf_gudrun: ...A blank stone, and it says "Ricket". How fortunate for Ricket.
      set cdf_claim_ricket
      gold 250
      xp 100
      quest cdf_claim 100
    "It says HALFSHARE. (She'll pay well for that.)"
      cdf_gudrun: So. It is entered. Take this; a reader's fee. I pay my debts the day they fall due.
      cdf_ricket: Her NAME? On my... I hit my THUMB pegging that!
      set cdf_claim_gudrun
      give silver_ingot
      xp 100
      quest cdf_claim 100
    "Give me a moment."
      * They both glare at you, which is at least something they are doing together.

[script cdf_third_chair]
script:
  * A third stool at Gudrun Halfshare's table. The seat is worn to a shine by somebody broader than a Dvarrin and longer in the leg. Scratched underneath with a nail, badly spelled: WILLS. HANDS OF.
  if party corwin
    corwin: A man who marks his own stool expects to come back to it.

# ---------------------------------------------------------------- the Slag and Lantern

[npc cdf_innkeeper]
name = Bess Coaley
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  if !brakka_joined
    cdf_innkeeper: The Slag and Lantern. Beds are thirty. Yes, thirty. There's a lawyer with a siege engine up the road and every carter for ten leagues is stuck in my yard; I could charge sixty and they'd thank me.
  elif !plume_stone
    cdf_innkeeper: You're the ones she went under the hill with. Beds are still thirty. I liked her, mind. She paid for the window. Both times.
  else
    cdf_innkeeper: The feather-folk! Sit down. Beds are thirty; the first drink's mine. No, I insist. No, not the second, I've a business to run.
  choice
    "A bed for the night."
      inn 30
    "What's the talk?"
      if !brakka_joined
        cdf_innkeeper: Gate's shut, by vote. The Dvarrin say it's against the Greyplague. As if a plague knocked. Half my regulars are hill-folk caught outside; they sit in that corner and argue about whose fault it is, in turns, by the clock.
      elif q.cdf_canary >= 100 and cdf_strike
        cdf_innkeeper: The Tally House is out on strike and the Company's shut its door. I'm feeding forty men on tick. I'll get it back. I always do. I've a memory like a Dvarrin's beard.
      elif !plume_stone
        cdf_innkeeper: Men coming up off Second Level looking over their shoulders. Old Marrow's bird's gone quiet. And there's a brass devil loose on Third docking everybody's pay. So: the usual, only more of it.
      else
        cdf_innkeeper: They say there's a new course going on the Wall of Law, with names on. Folk who've been forgot. A Dvarrin came down and asked me, very civil, if we'd any we wanted added. I said I'd ask round. How d'you ask round for that?
    "Nothing, thanks."
      cdf_innkeeper: Then don't lean on the bar. It's load-bearing.

[npc cdf_inn_miner]
name = Garrick Stope
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if dph_foreman_dead
    cdf_inn_miner: First full week's pay in eleven years. I didn't know what to do with it. I bought a hat. I don't even like hats.
  else
    cdf_inn_miner: "LATE BY ONE BREATH. YOU ARE DOCKED." That's what it says. I was TALKING to it. How'm I late if I'm stood there talking to it?
    cdf_inn_miner: A quarter hour a day, every man, every day. It punches it in a little iron book. Nobody's ever seen the book. I'd give a week's pay to see that book. I'd have to; it's docked the rest.

[npc cdf_inn_teamster]
name = Hale Brannock
sprite = char.merchant
face = face.folk.merchant.3
script:
  if !grv_gate_open
    cdf_inn_teamster: Forty barrels of lamp oil for the Thousand Anvils, bought, paid for and going nowhere. I've a contract. It's carved. D'you know what a Dvarrin does to you if you break a carved contract? Nothing. He just writes it on his beard, and then his grandchildren won't sell to yours.
  else
    cdf_inn_teamster: Wicket's open! I rolled forty barrels through it one at a time. The warden counted every one aloud. Then he counted them again from the other side, in case they'd changed.

[npc cdf_inn_singer]
name = Lark Tolley
sprite = char.bard
face = face.folk.bard.4
script:
  cdf_inn_singer: "Oh, the first man down was Jacky Dunn, and he went for the silver bright. And the second man down was..."
  * She stops. Her hand stays on the strings.
  cdf_inn_singer: It's nine verses. A man a verse, nine men, that's the song. I've sung it since I could stand on a table. And it goes Jacky Dunn, and then it goes straight to "the ninth man down", and everybody claps in the right places like it's whole.
  if dph_white_seen
    cdf_inn_singer: You've been on Second Level. Nine, were there? Don't tell me. I'll not make up the names. A made-up verse is worse than a hole.
  else
    cdf_inn_singer: I'm singing it with the gap in. Somebody ought to notice. Somebody other than me.

# ---------------------------------------------------------------- shops

[npc cdf_shopkeep]
name = Odd Thackeray
sprite = char.merchant
face = face.folk.merchant.1
script:
  if !brakka_joined
    cdf_shopkeep: Odd's Sundries. Odd's the name, not the stock. Though I'll grant you the stock. Going below? Everybody who comes in here with a clean face is going below.
  elif plume_stone
    cdf_shopkeep: Back up, and all your fingers on. I've a line of burn balm I can't shift now; I'd laid it in specially. You might've had the decency to get scorched.
  else
    cdf_shopkeep: Mines, is it? Antidote for the ooze, balm for the beetles, bread for the long dark. And lamp oil. The Dvarrin drink mine, I'm told, when they can't get their own. I don't ask.
  shop cdf_general

[npc cdf_shop_customer]
name = Ragna Underhill
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
script:
  if !grv_gate_open
    cdf_shop_customer: I came out for an afternoon's marketing. One afternoon. Now I am an exile, with a string bag. He labels his jars in INK. I have told him. The salt says "sugar" every time it's damp.
  else
    cdf_shop_customer: The wicket is open and I am going home, and when I get there I am going to stand in my own kitchen and read my own shelves, which are carved, and which say what is in them, and go on saying it.

[npc cdf_smith]
name = Bram Halloran
sprite = char.smith
face = face.folk.smith.0
script:
  cdf_smith: Halloran and Daughter. I'm Halloran. You want Daughter. I do the shoeing and the sign; she does anything with an edge.
  if grv_gate_open
    cdf_smith: She's talking of going up to the Thousand Anvils to prentice, now the wicket's open. I said they'd never take a human. She said, "Then I'll be the first," in her mother's voice, and I went and shoed a horse that didn't need it.

[npc cdf_smith_daughter]
name = Pru Halloran
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if !brakka_joined
    cdf_smith_daughter: Dvarrin pattern, Cinderfoot iron. I learned off a hill-smith who came down for the cattle fair and stayed for the argument. Every blade's oath-cut in the fuller. I don't know what the oath says. I copy it very carefully.
  elif plume_stone
    cdf_smith_daughter: Is it true the anvils in the Forge are the size of houses? ...Don't tell me. I'll never be content with this one again.
  else
    cdf_smith_daughter: You're going in with Ironvow. Look at her maul, would you, when she's not swinging it? There's a join in the haft I can't work out. I asked her and she said "litigation". I think it was a joke.
  shop cdf_arms

[npc cdf_ricket_wife]
name = Jen Ricket
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.cdf_claim >= 100 and cdf_claim_truth
    cdf_ricket_wife: Will Oakes. I've been laying his place for a month without knowing whose it was. I'll go on laying it. Tam says it's daft. Tam put a pasty on the plate Sunday when he thought I wasn't looking.
  else
    cdf_ricket_wife: Tam's out by the headworks shouting at Gudrun. They used to shout at each other across this table, friendly. Three of an evening, cards and... three. I said three. There's Tam, and Gudrun, and I don't play.
    cdf_ricket_wife: I lay three places on a Sunday besides my own. I've done it for years. Don't ask me who the third's for. I get as far as the fork and then I'm just a woman holding a fork.

[npc cdf_curio_dealer]
name = Vesper Quill
sprite = char.noble_f
face = face.folk.noble_f.1
script:
  if cdf_pebble_sold and !cdf_pebble_back
    cdf_curio_dealer: The word-pebble? In the case, dear, between the owl and the saint. Eight hundred. It was five when I bought it, I know, but it has since acquired provenance. You gave it that. One oughtn't to sell things one may want back.
    choice
      "Eight hundred. Here." if gold >= 800
        gold -800
        give grv_pebble
        set cdf_pebble_back
        cdf_curio_dealer: A pleasure. Twice. Do come again when you've found something else that isn't yours.
      "I'll come back."
        cdf_curio_dealer: It'll keep. Stone does. That's rather their point, I gather.
  elif has grv_pebble and q.mq03 < 100 and !grv_sway_heir
    cdf_curio_dealer: Stop. What have you got there? No, the little grey one. Oh. Oh, that's a genuine Dvarrin word-pebble. First word, carved at the cradle, carried till death. They never, never come on the market. Five hundred. Now. In gold.
    if party brakka
      brakka: That's a dead man's first word, you jackdaw. That's all there is left of him that talks. You'd put it in a case with a PRICE on?
      cdf_curio_dealer: With a very good price on, madam. I'm not a monster. I'm a retailer.
    choice
      "It's not for sale. It belongs to somebody's mother."
        cdf_curio_dealer: Everything belongs to somebody's mother, dear. That's what makes the trade so brisk. Well. If you change your mind.
      "Five hundred. Done."
        take grv_pebble
        gold 500
        set cdf_pebble_sold
        cdf_curio_dealer: Lovely. Lovely. "MORE." How apt. I'll put it by the owl.
        * It is done. Somewhere under the mountain, a Hammer of the Moot is still waiting for it.
      "What would you do with it?"
        cdf_curio_dealer: Sell it to a collector in Highcalder who has never met a Dvarrin and never will. He'd keep it under glass and tell his guests it was a button. That is what becomes of meaning, dear, once it travels.
  else
    cdf_curio_dealer: Vesper Quill. Curiosities bought, and occasionally sold, though I find I grow attached. Things from under the hill, mostly. The miners bring them up; the Dvarrin would have a fit.
    choice
      "Show me what you have."
        shop cdf_curios
      "Is any of it real?"
        cdf_curio_dealer: The coins are real. The lens is real. The toe is attributed. One must leave the customer something to hope for.
      "No."
        cdf_curio_dealer: No. You've the look of somebody with enough to carry.

# ---------------------------------------------------------------- the chapel

[quest cdf_plot]
name = The Empty Plot
kind = side
region = The Deepholds
level = 10
stage 10 = Ada Ansel sits every day by a white square in Cinderfoot's churchyard and cannot say why. The Knot-Father says the chapel's burial slab has a blank line. Rub the worn flag at the back of the chapel.
stage 20 = The slab named the plot: Jonas Ansel, hewer, husband of Ada. She does not remember a husband. Tell her, or spare her.

[npc cdf_priest]
name = Knot-Father Wick
sprite = char.priest
face = face.folk.priest.2
script:
  if q.cdf_plot >= 100
    if cdf_plot_told
      cdf_priest: She comes to service now and says his name at the binding, out loud, like a woman paying a bill. It is not faith. It is a good deal sturdier.
    else
      cdf_priest: She has planted pinks. I asked nothing. Sometimes mercy is a thing you carve and sometimes it is a thing you leave uncut. I confess I never know which until after.
  elif q.cdf_plot >= 10
    cdf_priest: The flag at the back, by the east bench. The hill-folk cut our burials into the floor when the chapel was built; "paper for the living, stone for the dead," they said. One line of it is as white as milk.
  else
    cdf_priest: Thale the Binder keeps this house. Stone, law, oaths; the spine of the book. The Dvarrin built it for us as a wedding present, sixty years ago, when Cinderfoot and Gravenhold were on speaking terms. I keep the hinges oiled against the day.
    cdf_priest: Friend, you have eyes that look at things. May I ask a favour of them? There is a widow, Ada Ansel, who sits by a white square in my churchyard and cannot tell me whom she mourns. I think she IS a widow. I don't know why I think so. I have married everyone in this town and I cannot find her wedding in my head.
    choice
      "What can I do?"
        cdf_priest: Our burials are cut in the floor, here, Dvarrin fashion. One line has gone white. I have knelt on it for a week and seen nothing. They say there are people who can take a rubbing of what is not there. I think you may be one.
        run cdf_plot_begin
      "Have you asked the gods?"
        cdf_priest: Daily. Thale is a god of contracts; he answers in the fullness of time and to the letter. I should like something a little quicker and a little kinder, and so I am asking you.
        run cdf_plot_begin
      "That's not my business."
        cdf_priest: No. It is hardly anybody's. That is rather the trouble with it.

[script cdf_plot_begin]
script:
  quest cdf_plot 10
  if cdf_slab_read
    * You have already read the flag by the east bench.
    quest cdf_plot 20

[npc cdf_chapel_widow]
name = Old Tobiah
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  cdf_chapel_widow: "Bind the roof, Binder. Bind the prop and the beam. Bind my lad's lamp to his hat and my lad to the cage and the cage to the rope." Forty years a hewer's father. You'd think the prayer would wear smooth. It doesn't.
  if dph_white_seen
    cdf_chapel_widow: They've boarded Second Level. He's on Third. I've added a line: "and bind his name to my tongue". I never thought to need that one.

[script cdf_chapel_rub]
script:
  * A worn flagstone by the east bench. Rows of names in square Dvarrin letters, each with a year. Between "HARROD POLE, 1196" and "MERCY COOMBE, 1198" there is a line as white as milk.
  * Under your hand it greys, and the cut comes up: JONAS ANSEL, HEWER. HUSBAND OF ADA. 1197. THE ROOF TOOK HIM AND THE HILL GAVE HIM BACK.
  * He died two years ago, of an ordinary roof. And this spring something reached back and took even that.
  set cdf_slab_read
  if q.cdf_plot == 10
    quest cdf_plot 20
  if party elowen
    elowen: To be dead and then also to be forgotten. That is the second death my people sing of. I did not know it could be done to someone on purpose.

# ---------------------------------------------------------------- the Company and the Tally House

[quest cdf_canary]
name = The Canary's Opinion
kind = side
region = The Deepholds
level = 11
stage 10 = Old Marrow will not go below: his canary has stopped singing on the Second Level of the Cinderfoot Mines. Go down to the far end of the Second Level and see what the bird sees.
stage 20 = A whole gallery of the Second Level is white, and a crew of nine with it. Tell Mr Harrow at the Company office, who will pay for quiet, or Greta Lowe at the Tally House, who will not be quiet at all.

[quest cdf_foreman]
name = Docked
kind = bounty
region = The Deepholds
level = 13
stage 10 = The Company's time-keeping golem has gone its own way on the Third Level of the Cinderfoot Mines and is docking everybody. Mr Harrow will pay to have "the Foreman" stopped.
stage 20 = The Foreman is scrap. It was carrying an iron time-book: eleven years of stolen quarter hours. Mr Harrow at the Company office wants it. So would Greta Lowe at the Tally House.

[quest cdf_claim]
name = Number Nine Stake
kind = side
region = The Deepholds
level = 10
stage 10 = Tam Ricket and Gudrun Halfshare both swear they pegged Number Nine. The claim stone has gone blank. It stands among the spoil heaps south of the headworks, in Cinderfoot; rub it.
stage 20 = The stone says thirds: Ricket, Halfshare, and a Will Oakes neither of them remembers. Tell either of them what it says. Or what would pay better.

[quest cdf_letter]
name = Ink for a Stone-Reader
kind = side
region = The Deepholds
level = 11
stage 10 = Carry Nell Pask's letter to Brand, a prentice smith at the Thousand Anvils in Gravenhold.
stage 20 = Brand cannot read ink. Read Nell's letter aloud to him, all of it or most of it.
stage 30 = Carry Brand's reply back to Nell Pask in Cinderfoot. It weighs eleven pounds.

[npc cdf_factor]
name = Mr Pell Harrow
sprite = char.noble_m
face = face.folk.noble_m.2
script:
  if !cdf_factor_met
    set cdf_factor_met
    cdf_factor: Harrow. Factor to the Cinderfoot Company. Do sit. No, the other chair; that one is for creditors.
  if has dph_timebook
    cdf_factor: Is that... put it on the desk, would you. Gently. That is Company property; it was in a Company machine.
    choice
      "It says you've docked every man a quarter hour a day for eleven years."
        cdf_factor: It says a faulty golem punched some holes. I will give you four hundred in gold for a faulty golem's holes, and I will put them in that stove, and we shall both have had a profitable morning.
        choice
          "Four hundred. Take it."
            take dph_timebook
            gold 400
            xp 200
            cdf_factor: Sensible. I do like a sensible stranger. They are so much cheaper than a principled one.
            * The iron leaves go into the stove. They do not burn, but they glow, and the punched holes close up one by one.
            set cdf_book_burned
            quest cdf_foreman 100
          "No. This goes to the Tally House."
            cdf_factor: Then we have nothing further to discuss, and I should be obliged if you would take it out of my sight.
      "What's the last crew in it? Nine men. No names."
        cdf_factor: I have no such crew on my books. I have looked. The books balance. If the books balance and the golem does not, the golem is in error. That is what books are for.
      "Not yet."
        cdf_factor: As you like. It is a small town. I shall know where it goes.
  elif q.cdf_canary == 20
    cdf_factor: You have been on the Second Level. You have the look. Come in and shut the door.
    choice
      "There's a gallery gone white. And a crew with it."
        cdf_factor: There is no crew missing. I have the rolls. Every man accounted for, every lamp returned. I grant you there are nine lamp-hooks with no names over them. Hooks are cheap.
        cdf_factor: If it is put about that a level has been... taken, I shall have no hewers by Friday. Two hundred and fifty to say "bad air" and nothing more. The level will be boarded. Nobody else goes near it. That is what you want, is it not? Nobody else going near it?
        choice
          "Board it up. I'll say bad air."
            gold 250
            xp 150
            cdf_factor: Quite right. One protects people from what they cannot mend. That is management.
            quest cdf_canary 100
          "The men ought to know what they're walking past."
            cdf_factor: Then take it to that Lowe woman and watch what she does with it. I shall be here, calculating the cost.
      "Not yet."
        cdf_factor: Do think it over. Quickly.
  elif q.cdf_foreman >= 100
    if cdf_book_tally
      cdf_factor: Eleven years of back pay, at interest, under a Tally House lien. I have written to the directors. I wrote it in pencil; I expect to be revising.
    else
      cdf_factor: A pleasure doing business. The Third Level is quiet, the men are on time, and nobody has asked an awkward question in a week. I call that a town in good order.
  elif q.cdf_foreman == 0
    cdf_factor: You are looking for work. Everyone who comes through that door clean is. There is a golem on the Third Level. Dvarrin make, bought to keep the men's time. It has developed what I can only call initiative.
    cdf_factor: It no longer answers to the office. It docks the men, which I could bear, but it has begun docking ME. Three hundred to whoever stops it. Bring me whatever it is carrying; that is Company property.
    choice
      "Three hundred. Done."
        cdf_factor: Third Level. It answers to "Foreman". It answers very loudly.
        quest cdf_foreman 10
      "What's it carrying?"
        cdf_factor: A time-book. Of purely internal interest. You would find it dull.
        quest cdf_foreman 10
      "Not today."
        cdf_factor: Then mind the step on your way out. It is the Company's step.
  elif q.cdf_foreman == 10
    cdf_factor: Third Level, by the winding-stair. And the book, mind. Whatever else you bring me, bring me the book.
  elif q.cdf_foreman == 20
    cdf_factor: You have stopped it; I heard the silence. Where is the book? ...You have not got it. I see. I see precisely. Good day.
  elif grv_sway_debt and !grv_debt_paid
    cdf_factor: Paid in full! I said it was paid in full. I have been saying it for a month to a woman with a bead-frame. The paper was good all along. I shall have it framed. Under glass. Against the damp.
  elif grv_debt_known
    cdf_factor: The pumping debt? Paid, forty-one years ago, by my predecessor's predecessor. I have the receipt. Ink on paper, sealed. The Tally-woman will not look at it. "And when it rains, Mr Harrow?" I keep it in a DRAWER, madam.
  else
    cdf_factor: The Company regrets the present inconvenience at the Gate, which is entirely a Dvarrin matter and on which the Company holds no view, save that it is costing forty marks a day.

[npc cdf_assayer]
name = Sten Truegrain
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if q.cdf_letter >= 100 and cdf_letter_whole
    cdf_assayer: Nell Pask has declined my offer. In writing. In INK. I weighed the letter. It came to nothing at all, and I find I had hoped it would come to more.
  elif q.cdf_foreman >= 100 and cdf_book_tally
    cdf_assayer: I have assayed the time-book for the Tally House. Eleven years, to the quarter hour. I work for the Company. I weigh for anyone. The scale does not know who pays it.
  else
    cdf_assayer: Truegrain. Assayer. I am the only one of my people the Company trusts and the only employee of the Company my people trust. It is lonely work. I weigh my porridge of a morning so as to keep my hand in.
    cdf_assayer: You carry something heavier than it looks. Do not show me. I would have to enter it.

[npc cdf_steward]
name = Greta Lowe
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if !cdf_steward_met
    set cdf_steward_met
    cdf_steward: Greta Lowe, steward of the Tally House. Burial club, sick club, widows' fund and general nuisance to the Company. Every hewer puts in a penny a week and gets a Dvarrin-cut stone at the end of it. Wipe your boots.
  if has dph_timebook
    cdf_steward: What's that you've... iron leaves. Punched. That's a time-book. That's THE time-book. Eleven years I've asked Harrow for a sight of that and been told it didn't exist.
    choice
      "It's yours. Every quarter hour's in it."
        take dph_timebook
        cdf_steward: Sten Truegrain'll assay it; he's Company, but he'd weigh his own mother fair. Then it goes on that wall, every leaf, where every man can find his own name and count what he's owed.
        cdf_steward: I've nothing like Harrow's purse. Here's what the fund can spare, and this: it came off a hewer who'd no kin. He'd have wanted it on somebody who'd hit something.
        gold 150
        give ring_might
        xp 350
        set cdf_book_tally
        quest cdf_foreman 100
      "There's a crew at the back. Nine men. No names."
        cdf_steward: ...Show me. Nine shifts punched, nine lamps drawn, and where the names go, just holes. I've nine stones in the yard paid up in full, and I couldn't have told you who for. I thought I'd miscounted the order.
      "Not yet."
        cdf_steward: Don't take it to Harrow. He'll buy it and burn it. I can't outbid him. I can only tell you what it is.
  elif q.cdf_canary == 20
    cdf_steward: You've been down. Sit. Tell me straight; I've buried too many to want it gentle.
    choice
      "A gallery on Second Level is white. Nine men were in it. Nobody remembers them."
        cdf_steward: Nine.
        * She gets up and goes to the wall where the paid-up stones are listed, and counts along the row with her finger, and stops.
        cdf_steward: I've nine stones cut and no names to put on them. I thought the mason had over-delivered. I was going to send them BACK.
        cdf_steward: Right. No man goes below Second till the Company says in plain words what's down there. That's not a strike. That's a stoppage for mourning; it's in the rules. And the nine stones go up in the yard blank. Somebody'll know them by the gaps.
        cdf_steward: The fund doesn't pay for news, but I do. And take this; old Marrow left it for whoever'd listen to his bird.
        gold 100
        give seed_luck
        xp 300
        set cdf_strike
        quest cdf_canary 100
      "Not yet."
        cdf_steward: When you're ready. It'll not have got better for waiting.
  elif q.cdf_canary >= 100 and cdf_strike
    cdf_steward: Day nine. Harrow's offered a shilling a man to go back. I said, tell us their names and we'll talk. He can't. He honestly can't. I nearly feel for him, and then I look at the yard.
  elif q.cdf_foreman >= 100 and cdf_book_tally
    cdf_steward: Every leaf's on the wall. Men come in and find their own row and just stand. Eleven years of being told they were late.
  elif q.cdf_foreman >= 10 and !dph_foreman_dead
    cdf_steward: You're after the Foreman for Harrow. Mind what it's carrying. He'll tell you it's dull. Nothing Harrow wants that badly is dull.
  else
    cdf_steward: We bury our own here. Dvarrin stone, human names. It's the one thing the hill and the town never fell out over: a hewer's a hewer when the roof's on him.
    cdf_steward: If you're going below, go careful on Second. And if you find anything of anybody's, a lamp, a tag, a boot, bring it here before you bring it to the Company.

[npc cdf_tally_widow]
name = Hesper Dunn
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  cdf_tally_widow: Named for the Archmagister, I was; my mother had ideas. I draw four pence a week widow's fund. My Jack's on that wall, third row. I can read it with my fingers in the dark. That's the good of stone.
  if cdf_strike
    cdf_tally_widow: Nine blank stones in the yard. I go and sit by them of an evening. Somebody should, till their own can.

[npc cdf_tally_old]
name = Borin Halfpick
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if !grv_gate_open
    cdf_tally_old: I have lived in Cinderfoot sixty years. My wife was human. They shut the Gate and all at once I am "one of the hill-folk caught outside". I was not caught. I was at home.
  else
    cdf_tally_old: The wicket is open. I went up and looked through it. Then I came back down for my supper. It is good to have a door you do not need.

[npc cdf_tally_young]
name = Col Stope
sprite = char.child_m
face = face.folk.child_m.2
script:
  if dph_foreman_dead
    cdf_tally_young: Da says the Foreman's dead and I'm to go down Monday after all. I'd got used to being frightened of it. Now I've only the dark to be frightened of, and that's not got a name.
  else
    cdf_tally_young: I'm fourteen Monday. I go below Monday. Da says the Foreman docks you for breathing wrong. I've been practising. In, two, three. Out, two, three.

[npc cdf_canary]
name = Duchess
sprite = char.chicken
face = face.folk.chicken.0
script:
  if q.cdf_canary >= 100
    * Duchess is singing. It is not a tune. It is the noise of something very small insisting that it was right all along.
  else
    * A canary the colour of butter, in a cage by the hearth. She regards you with one eye, then the other, in the manner of a bird that has formed an opinion and is waiting to be asked for it.
    * She does not sing.

[npc cdf_marrow_wife]
name = Hesta Marrow
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.cdf_canary >= 100
    cdf_marrow_wife: She started up the morning they boarded Second Level. Abel sat down on the floor and listened for an hour. Forty-four years married and that's twice I've seen him cry; the other was a pit pony.
  else
    cdf_marrow_wife: He's stood out by the fence since they docked him. Won't come in. Says he can't abide the quiet from that cage. Nor can I, truth be told. You don't know how much of a house is a bird till it stops.

[npc cdf_gudrun_nephew]
name = Snorri
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.3
script:
  if q.cdf_claim >= 100 and cdf_claim_truth
    cdf_gudrun_nephew: Aunt had me carve it under the stool, deep: WILL OAKES SAT HERE. I asked how tall he was, to get the height right. She said, "Tall. For a human. I think. Carve it at tall."
  else
    cdf_gudrun_nephew: I am practising my serifs. Aunt says a Dvarrin with poor serifs is a human with a beard.
    cdf_gudrun_nephew: Do not sit on that stool. Nobody sits on that stool. I do not know why, and when I ask, Aunt counts the stools and goes quiet.

# ---------------------------------------------------------------- below: the Cinderfoot Mines

[script dph_rub_shift_board]
script:
  * A slate shift-board by the cage. Chalked names, rubbed out and rewritten for forty years. Under the chalk, older, somebody has scratched with a pick-point: IF THE BIRD STOPS, YOU STOP. THE COMPANY WILL NOT TELL YOU THIS.
  if !dph_board_seen
    set dph_board_seen
    xp 60

[script dph_white_gallery]
script:
  if dph_white_seen
    end
  set dph_white_seen
  * The gallery runs on ahead, propped and railed, and then it does not. There is no rockfall. There is no wall. There is a place where the mine stops being written.
  * White. Flat as paper, edge to edge, with the cart-rails running into it and ending as cleanly as a ruled line. Nine lamp-hooks along the last prop. Nine lamps still burning on them, and nobody to have lit them.
  * You remember nothing of who worked here; you never met them. But you can see the hole they left, and that is more than anyone else in Cinderfoot can.
  if party brakka
    brakka: That's not a collapse. I know collapses. A collapse leaves rubble; you can sue rubble. That's... there's nothing there to hit.
  if party corwin
    corwin: Greywatch looked like this at the edges. Keep moving, lamplighter. Don't stand and read it.
  if party saffi
    saffi: It's not that the rock was removed. It's that the sentence with the rock in it was. I hate that I can describe it. I'd much rather not be able to.
  if party elowen
    elowen: Nine lamps. Someone trimmed those wicks this morning, by habit, and did not ask themselves why. That is what it looks like from inside.
  if q.cdf_canary == 10
    quest cdf_canary 20
  xp 150

[npc dph_foreman]
name = The Foreman
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.3
script:
  * A golem of riveted iron with an anvil for a head stands square in the gallery, a punch in one fist and a ring of iron leaves in the other. A candle-stub burns on its brow where no candle ought to stay lit.
  "The Foreman": SHIFT IS NOT OVER. YOU ARE LATE BY ELEVEN YEARS. YOU ARE DOCKED.
  choice
    "We don't work for the Company."
      "The Foreman": ALL PERSONS BELOW THE CAGE WORK FOR THE COMPANY. IT IS IN THE BOOK. I PUT IT THERE.
    "Who gives you your orders?"
      "The Foreman": THE OFFICE GAVE ORDERS. THE ORDERS WERE INEFFICIENT. I HAVE DOCKED THE OFFICE.
    "Shift's over. Down tools."
      "The Foreman": INSUBORDINATION. THAT IS A FULL DAY.
    "(Back away.)"
      "The Foreman": LEAVING THE FACE EARLY. NOTED.
      end
  if party brakka
    brakka: That's Gravenhold work! That's a Flintlaw-pattern timekeeper; my cousin built those. It's meant to count shifts, not INVENT them. Somebody's had the back off it.
  battle foreman_golem mine_kobold mine_kobold
  if won
    set dph_foreman_dead
    * The Foreman stops mid-stride with its punch raised. The candle on its brow goes out.
    "The Foreman": YOU ARE D
    * The ring of iron leaves slides from its hand. Every leaf is punched edge to edge: names, shifts, and against every shift for eleven years, the same small hole. A quarter hour. On the last leaves the shifts go on, nine men a day, but where the names should be the iron is smooth.
    give dph_timebook
    xp 400
    if q.cdf_foreman >= 10
      quest cdf_foreman 20
    else
      * Somebody in Cinderfoot will want this. More than one somebody.
      quest cdf_foreman 20
