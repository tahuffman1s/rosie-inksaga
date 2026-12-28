# Zahirat: its people, its shops, its side quests.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

# ================================================================ the streets

[npc zah_captain]
name = Captain Arash of the Gate
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.2
script:
  if q.mq04 == 70 or q.mq04 == 75
    zah_captain: My nephew's in the east room! I've a post, I can't... Go, go, you're not on my count today!
  elif library_saved
    zah_captain: Nephew's got no eyebrows and a commendation. His mother wants the eyebrows back. I told her: form a queue.
    zah_captain: I stopped counting carts that day. For an hour. Don't mention it to the Bureau, they'll want the hour accounted for.
  elif library_burned
    zah_captain: Nephew got out. Burned his hands on a book he wouldn't drop. Says he'll copy again. The bone-setter says otherwise. We don't discuss it at supper.
    zah_captain: Carts still come. Paper, mostly, now. Blank. For the rebuilding. I count them twice.
  else
    zah_captain: Four hundred and six carts in, three hundred and ninety out. Somewhere in this city are sixteen carts I can't account for. That's what keeps a man up.
    zah_captain: Palace is north. Library's the dome. Bazaar's south-west, through the arch. The Arena's north-east, if you've more courage than sense; they pay for both.

[npc zah_petitioner]
name = Goli, a petitioner
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if library_burned
    zah_petitioner: I have been in this queue since before the fire. I asked if the fire changed my place in it. They said the fire was a separate matter with a separate queue.
  elif q.zah_forms == 100
    zah_petitioner: You are the one who got Marjan's Nine-B through! In a week! Tell me the secret. No, do not. If it is honest I cannot afford it, and if it is not I cannot afford to know.
  else
    zah_petitioner: I am here about a goat. The goat was assessed for tax as a horse. I have been here nine days. The goat has since died, which they tell me requires a different window.
    zah_petitioner: Do not sit on the third stool. It is being held for someone. Nobody remembers who. We hold it anyway. One has standards.

[npc zah_tout]
name = Jamshid, arena tout
sprite = char.bard
face = face.folk.bard.3
script:
  if q.zah_arena == 100 and !zah_arena_thrown
    zah_tout: THE ONE WHO BLOTTED THE UNBLOTTED! Walk with me. No, slower. Let them look. I am selling this walk by the pace.
  elif q.zah_arena == 100
    zah_tout: Good show, good show. Third exchange, wasn't it? Very artistic fall. One or two of us noticed how artistic. We're not paid to notice.
  elif q.zah_arena >= 10
    zah_tout: You're on the ladder! I've got you at four to one for the next rung. Don't look so pleased, I had the scorpion at three.
  else
    zah_tout: The Arena of the Ledger! Every blow recorded, every record published, every publication disputed! See Khalid the Unblotted, forty years without a mark against him!
    zah_tout: Or step in yourself. Five bouts to the champion. The Master's inside. Mind the sand; it's raked.

[npc zah_bookmaker]
name = Mahin the bookmaker
sprite = char.merchant
face = face.folk.merchant.5
script:
  if q.zah_arena == 100 and zah_arena_thrown
    zah_bookmaker: A pleasure doing business. The record stands, the book balances, and nobody was hurt who wasn't paid for it. If you ever tire of honest work, you know my stall.
  elif q.zah_arena == 100
    zah_bookmaker: Forty years of ledgers. Forty. Do you know what an unbeaten champion is worth to a house? He was not a fighter, he was a fixed asset. And you've gone and depreciated him.
    zah_bookmaker: ...He bought me a drink, after. First time in forty years I've seen him sit down. I've put it under "sundries".
  elif q.zah_arena == 20
    if !zah_bribe_offered
      set zah_bribe_offered
      zah_bookmaker: A word. You're good. You might even do it, and that is my difficulty. The city has four hundred thousand in standing bets that Khalid retires unblotted. Standing since before you were born.
      zah_bookmaker: Five hundred in gold. You fight well, for two exchanges; in the third you slip. Nobody is hurt. The record stands. A record like that is practically a public building.
      choice
        "I'll think about it."
          zah_bookmaker: Think. The offer's good until the gate goes up.
        "Does Khalid know you do this?"
          zah_bookmaker: Khalid has never needed it done. That is rather the point of Khalid.
        "No."
          zah_bookmaker: Say it again when you're standing in front of him. It's a different word in there.
    else
      zah_bookmaker: Third exchange. A slip. Five hundred. I'm not a villain; I'm an accountant with a view of the pit.
  else
    zah_bookmaker: Odds on the day's card. Odds on the weather. Odds on which window at the Bureau will close for lunch first. If it can be written down, I'll take a wager on it.

[npc zah_porter]
name = Niloufar, a student
sprite = char.scholar
face = face.folk.scholar.6
script:
  if q.mq04 == 70 or q.mq04 == 75
    zah_porter: There's no FORM! They keep saying there's no form! It's on FIRE!
  elif library_saved
    zah_porter: I was third in the line from the fountain. My thesis was in the east room. It's ash. Three years. And I keep catching myself smiling, because the catalogue desk is still there to tell me what I need to read to write it again.
  elif library_burned
    zah_porter: My thesis was "On the Durability of Paper". I'm thinking of changing the title.
  elif q.mq04 >= 30
    zah_porter: They say the Calligarch's niece walked into the throne hall and called the physician a physician, as an insult. I didn't know you could.
  else
    zah_porter: I've a ticket for Stack Fourteen and Stack Fourteen went white on Tuesday. The round desk gave me a refund. For a stack. I'm supposed to be reading for an examination in something I can no longer look up.

[npc zah_child]
name = Kian
sprite = char.child_m
face = face.folk.child_m.3
move = wander
script:
  if library_burned
    zah_child: I caught a bit of ash and it said "river" on it. Then it didn't. I'm keeping it anyway.
  elif library_saved
    zah_child: I carried a bucket! A small one. They said every bucket counts and then a clerk counted them. Mine was number two thousand and six.
  else
    zah_child: The fountain's got writing on the bottom. If you throw a coin in, you get a wish, and a receipt.

[npc zah_serrak_trader]
name = Tessk, salt-carrier
sprite = char.serrak
face = face.folk.serrak.3
script:
  if library_saved and qas_trial_honour
    zah_serrak_trader: I pulled a sled into your paper-house. It was hot. I liked that part. The Elder says we owed. Now we do not. This is tidy.
  elif library_burned
    zah_serrak_trader: Your archive burned. Ours blows away each night. In the morning we still have one. Think on it. Or do not. Salt?
  else
    zah_serrak_trader: Salt from the pans. Glass from the storms. I carry. I do not chat.
    zah_serrak_trader: ...You are going to chat. Softskins do. The camp is a day south. The Elder does not read ink. Bring your feet, not a letter.

[npc zah_inkseller]
name = Dalia of the Black Stall
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.3
script:
  if library_burned
    zah_inkseller: Ink's up. Paper's up. Every copyist in the Dominion is writing day and night to put back what was lost. I've never sold so much and I've never wanted to less.
  elif night
    zah_inkseller: Midnight black, pressed at midnight; you can tell by the bloom. By day I sell it as "dark grey" and nobody is deceived but the taxman.
  else
    zah_inkseller: Oak-gall, lamp-black, Murkin squid, and a blue the Sylvar make from a flower they won't name. Dip a finger. If it washes off before the ninth day, I'll buy it back.
  choice
    "Let me see the inks."
      shop zah_scriv_shop
    "Not today."

[npc zah_spicer]
name = Soraya
sprite = char.merchant
face = face.folk.merchant.7
script:
  zah_spicer: Cinnamon, saffron, cumin, and these. Don't sniff these. A gentleman sniffed these and the Bureau is still looking for his moustache.
  if q.mq04 >= 80 and library_saved
    zah_spicer: I threw my whole stock of frost-flasks at the east wall on the day. On the house. Tell no one; I have a reputation for meanness to keep up.
  choice
    "Show me the ones not to sniff."
      shop zah_spice_shop
    "I'll keep my eyebrows."

[npc zah_curio]
name = Old Javad
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  zah_curio: Curiosities. Each one comes with a provenance. The provenance is extra.
  if night
    zah_curio: After dark I am obliged by custom to tell you one true thing. Here it is: the ring on the left is real, and I do not know what it does. That is why it is cheap.
  choice
    "Let's see."
      shop zah_curio_shop
    "Just looking."
      zah_curio: Looking is free. Lingering is by the quarter-hour.

[npc zah_teaseller]
name = Bibi Tea
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if q.mq04 == 70 or q.mq04 == 75
    zah_teaseller: Take the urn! Take the whole urn, it's water, isn't it? Go!
  elif library_burned
    zah_teaseller: Sit. You look like the whole city looks. Drink that. No charge today. No charge for anyone with ash in their hair, and that's all of us.
  else
    zah_teaseller: Sit, sit. Black as a clerk's cuff and sweet as a bribe. You'll take a glass; I've already poured it, and waste is a sin in the desert.
  choice
    "A glass, and whatever's on the tray."
      shop zah_tea_shop
    "Another time."

[npc zah_bookfence]
name = "A dealer in second readings"
sprite = char.thief
face = face.folk.thief.1
script:
  if q.tmr_overdue >= 10 and q.tmr_overdue < 30 and has tmr_overdue_book
    zah_bookfence: (without moving his eyes from your pack) Stack Nine, by the binding. There isn't any Stack Nine, since the spring. So that's the only one of its litter. A collector in Port Sable would pay my weight for it.
    zah_bookfence: I'll give you five hundred. Now. No forms, no fines, no questions.
    choice
      "It's going back to the Library."
        zah_bookfence: Then it'll sit on a shelf where anyone can read it for nothing. Criminal. On your conscience be it.
      "Five hundred. Done."
        take tmr_overdue_book
        gold 500
        rep marginals 3
        rep calligarchy -3
        set tmr_book_sold
        quest tmr_overdue 100
        zah_bookfence: A pleasure. It'll be well looked after. In a locked case, in a private house, by a man who can't read the dialect. Safest book in the world.
        if party saffi
          saffi: That was the last copy of an entire stack and you sold it by WEIGHT. I'm not speaking to you. I'm going to not speak to you at length, starting now.
      "I'd want it read, not owned."
        zah_bookfence: Sentiment. There's no market in it. Believe me, I've tried.
  elif library_burned
    zah_bookfence: You'll think I'm doing well out of it. Every book I ever sold out of that place is worth ten times, now. I've been carrying them back up the hill at night and leaving them on the Keeper's step. Don't tell the trade. I'd be finished.
  else
    zah_bookfence: Books that have left their libraries without the formalities. I rescue them. From shelves. It's lonely on a shelf.

# ================================================================ the Great Library

[npc zah_registrar]
name = Registrar Behnam
sprite = char.scholar
face = face.folk.scholar.0
script:
  if q.zah_forms == 20
    zah_registrar: A Certificate of Service. For Darius the copyist? Darius of the east room? (He does not consult anything.) Forty-one years, two months. Tax rolls of three Calligarchs. He never dropped a blot and he never once returned a pen-knife.
    zah_registrar: He used to hum. Under his breath, the same eight bars, for forty-one years. I wanted to strangle him. The east room has been unbearable since: nobody hums.
    * He writes the certificate from memory, seals it, and blots it with unnecessary care.
    zah_registrar: Window Three at the Bureau has the last seal. The Clerk of Small Pensions. I forget the fellow's name. Odd; I never forget a name.
    quest zah_forms 30
  elif q.mq04 == 70 or q.mq04 == 75
    zah_registrar: Left line full, right line empty! Keep the pace!
  elif library_saved
    zah_registrar: I performed an unauthorised act. In public. I have written myself a reprimand and placed it on my own file. Then I gave myself a commendation and filed that on top of it.
  elif library_burned
    zah_registrar: I stood there. Until she shouted, I stood there, waiting for Window Two. I shall hear that silence every day I live. The round desk burned. I am the Registrar of nothing. I come in at eight regardless.
  else
    zah_registrar: Tickets, returns, renewals, certificates. One reader at a time. The books have waited centuries; you can wait your turn.
    zah_registrar: Overdue items are not handled here. That is the Office of Overdue Accounts, north-west, beside the Bureau. Do not look at me like that. I do not set the fines. I only know them.

[npc zah_reader]
name = Doctor Farrokh
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if library_burned
    zah_reader: Fifty years I read in that chair. I can give them back perhaps forty books, word for word, if they will send me a fast scribe and a slow afternoon. One finds out what one was for.
  elif q.mq04 >= 80
    zah_reader: They moved my chair to form the line. I have asked for it to be moved back. I am told it is a hero's chair now and may have to go in a case.
  elif q.mq04 >= 30
    zah_reader: The physician came through here once, looking at the shelves as one looks at a ward. He stopped by me and said: "So much to carry. Does your head not ache?" And, do you know, it did, a little. It never had before.
  else
    zah_reader: Hush. I am two pages from the end of a history I began in my twenties. I do not want to know how it comes out from you.

[npc zah_copyist]
name = Shadi, a copyist
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  if library_saved and qas_copyists_saved
    zah_copyist: You came through the east room. I'd have stayed, you know. I had hold of the Third Itinerary and I'd have stayed with it. I'm told that's stupid. I've decided it's a calling.
  elif library_saved
    zah_copyist: We got ourselves out by the cloister window, in the end, passing the books along first. My sleeves caught. It's only sleeves.
  elif library_burned and qas_copyists_saved
    zah_copyist: You got us out. Twelve of us, and twelve books. Twelve. I say the number over at night. It's better than the other number.
  elif library_burned
    zah_copyist: Roya's hands are bandaged to the elbow. She held a door. She was the best line in the east room; you could have ruled by her margins. They say she'll hold a pen again. They say it very kindly.
  else
    zah_copyist: We copy the old ones before the ink gives out. I used to be half a year ahead of the rot. Now I copy a page and it goes white behind my hand. It's like writing on water.
    zah_copyist: Don't lean on that. It's drying.

[npc zah_parviz]
name = Parviz, under-librarian
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.zah_cat == 20
    zah_parviz: You found her? She's alive? And she won't... wait. Say that again. The books she sleeps on are still inked?
    zah_parviz: She sleeps on Agricultural Returns. Nobody has opened Agricultural Returns in two hundred years. But she LOOKS at them. She kneads them. She gives them her whole attention, twice a day.
    zah_parviz: It's attention. The white takes what nobody's minding! Keeper! KEEPER! We don't need a physician, we need READERS! A rota! Every shelf, every day, somebody just... looking at it!
    * He is already writing names on the back of his hand.
    set zah_watch
    give ink_flask 2
    gold 250
    xp 250
    quest zah_cat 100
    zah_parviz: The Readers' Watch. I'm founding it. Four hours on, four off, two to a floor. If you hear shouting in here from now on, it's us, reading at the shelves on purpose.
  elif q.mq04 == 70 or q.mq04 == 75
    zah_parviz: Sand! More sand, bay nine!
  elif q.mq04 >= 80 and zah_watch and library_saved
    zah_parviz: The Watch held the lower floors for half an hour before the line came in. Readers. With buckets. Ibid's been given a title. She's Sub-Keeper of Returns. She has not acknowledged it.
  elif q.mq04 >= 80 and library_burned
    zah_parviz: Ibid's all right. She came up the stair by herself with her tail on fire and an expression of complaint. She's sitting on the catalogue and nobody is permitted to move her. It's the only shelf we have.
    if q.zah_cat > 0 and q.zah_cat < 100
      zah_parviz: You went looking for her, before. I haven't forgotten. Here. It's what the cat-budget had left in it.
      gold 100
      quest zah_cat 100
  elif q.zah_cat == 100
    zah_parviz: Two hundred readers on the rota, and a waiting list. Stack Six hasn't lost a line since we began. The physician's men complain we disturb the patients. Good.
  elif q.zah_cat == 10
    zah_parviz: First floor down, I think. She goes after the silverfish. Grey, one torn ear, answers to nothing. If she's sitting on a book, don't try to take the book.
  elif q.mq04 >= 30
    zah_parviz: The Calligarch's leave? Then the stair's yours. Mind the third step, and the wyrms, in that order.
    zah_parviz: And... if you see a cat. Grey, one torn ear. Ibid. She went down three days ago after silverfish and I can't leave my post to look. She's the Library's cat. She's on the establishment. There's a line for her in the budget.
    choice
      "I'll look for her."
        zah_parviz: Thank you. She won't thank you. That's how you'll know it's her.
        quest zah_cat 10
      "A cat. In a library full of bookwyrms."
        zah_parviz: You don't know Ibid. I'm more worried for the wyrms. Will you look?
        quest zah_cat 10
      "I've enough to carry."
        zah_parviz: Of course. Of course. If you should trip over her.
  else
    zah_parviz: No one below without the Calligarch's leave. Physician's orders, countersigned. I don't like it either. I've a cat down there.

[npc zah_cat]
name = Ibid
sprite = char.cat
face = face.folk.cat.2
script:
  if q.zah_cat == 100
    * Ibid has been brought a cushion, a saucer and a small brass plate reading SUB-KEEPER OF RETURNS. She is asleep on the bare shelf beside all three.
  elif q.zah_cat == 20
    * Ibid watches you with the patience of one who has seen many readers come and go, and has outlasted the due dates of all of them.
  else
    * A grey cat with one torn ear lies along a shelf of ledgers, paws tucked, regarding you. Around her, bay after bay, the spines are white. Under her, for exactly the length of one cat, they are not: "Agricultural Returns, Eastern Districts", volumes one to nine, the gilt as sharp as the day it was laid.
    choice
      "Pick her up."
        * She permits it for as long as it takes you to lift her one inch. Then you are bleeding, and she is back on Volume Four.
      "Look at the books she's lying on."
        * Every title on the shelf still inked. A dark, cat-shaped island in the white. She kneads Volume Six, turns round twice, and settles on it with great attention.
      "Sit with her a while."
        * You sit. After a time she extends one paw and rests it on your knee, without looking at you. The lamp seems to burn a little steadier. On the shelf nearest your shoulder, very faintly, half a title comes back.
    if party elowen
      elowen: She is minding them. That is all. Something that is looked at each day is harder to forget. I could have told the Reeve as much, if the Reeve could have remembered to ask.
    if party saffi
      saffi: It's not the cat. Is it the cat? It can't be the cat. ...Hypothesis: it's the attention. Corollary: I owe that animal an apology for the incident with the inkwell when I was six.
    if q.zah_cat == 10
      quest zah_cat 20
    else
      * She will not be moved. Somebody upstairs ought to hear about this shelf.

[npc zah_mirza]
name = Mirza, cistern-keeper
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if q.zah_requisition == 20
    zah_mirza: Approved? APPROVED? (He reads the seal. He turns it to the light. He bites it.) Eleven years. My wife said I would die with that form in my hand. I said I would be buried with it, so as to resubmit.
    zah_mirza: The foundry has had the wheel cast for nine of those years; they were only waiting on the paper. I shall have it fitted by nightfall. If I have to carry it up the stair in my teeth.
    set qas_cistern_fixed
    set qas_knows_cistern
    give draught 3
    gold 200
    xp 250
    rep calligarchy 3
    quest zah_requisition 100
    zah_mirza: Forty thousand gallons over the stacks, and now a wheel to let them down. I hope to Aumra we never turn it. But I shall sleep.
  elif q.mq04 >= 80 and library_saved and qas_cistern_fixed
    zah_mirza: It WORKED. Did you hear it? Like the end of the world, and then like rain. I have the paperwork. I am having the paperwork framed.
  elif q.mq04 >= 80 and library_burned
    zah_mirza: Forty thousand gallons, sitting over a fire, behind a wheel that would not turn. I told them. Eleven years I told them. There is no satisfaction in it. I looked for some. There is none.
    if q.zah_requisition == 10
      zah_mirza: You still have my form? Keep it. No. Give it here. I shall resubmit. There will be another Library, and it will want a cistern, and I intend to be pending when it does.
      take zah_requisition_form
      quest zah_requisition 100
  elif q.zah_requisition == 100
    zah_mirza: I go up and oil it every morning. I do not need to. I like to look at it.
  elif q.zah_requisition == 10
    zah_mirza: Window Two, at the Bureau of Seals. He will tell you it is pending. Everything in that building is pending; they put it over the door.
  else
    zah_mirza: You are looking at the ceiling. Good. Nobody does. Above that ceiling the Founder built a cistern: forty thousand gallons, against the day of fire. One wheel opens it. One.
    zah_mirza: The wheel is cracked through. It will shear if a man leans on it. I requisitioned a new one. Bronze, one. That was eleven years ago. Each spring I go over the word URGENT in fresh ink.
    set qas_knows_cistern
    choice
      "Give me the form. I'll take it to the Bureau."
        zah_mirza: You? They will eat you. ...They have eaten me for eleven years and I am still here. Take it. Window Two. Do not let him send you to Window Four. There is no Window Four.
        give zah_requisition_form
        quest zah_requisition 10
      "Eleven years. Have you tried shouting?"
        zah_mirza: In the fourth year. They sent me a form on which to apply for permission to raise my voice. Will you take it for me? You have a foreign face. They may not know which drawer to lose you in.
        give zah_requisition_form
        quest zah_requisition 10
      "I hope you never need it."
        zah_mirza: So do I. That is not a plan. But so do I.

# ================================================================ the Bureau of Seals

[npc zah_clerk_seals]
name = Clerk of Window One
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if q.zah_forms == 10
    zah_clerk_seals: Form Nine-B. Small Pensions, Widows of Servants of the Pen. (He reads it. He reads the back. He holds it to the window.) In order. First seal.
    * The stamp comes down like a small, exact guillotine.
    zah_clerk_seals: It now requires a Certificate of Service from the employing office. The deceased copied for the Library: see the Registrar there. Then Window Three, for the Clerk of Small Pensions' counter-seal. Next.
    quest zah_forms 20
  elif q.zah_forms == 30
    zah_clerk_seals: Two seals. The third is Window Three's: the end of this counter. You will observe that it is vacant. It has always been vacant.
    zah_clerk_seals: (lower) And yet somebody dusts it. If I were you, which I am not permitted to be, I should look at that desk very closely. Closely enough to take a rubbing.
  elif q.zah_forms == 40
    zah_clerk_seals: Window Three? It is vacant. It has always been vacant. And yet the Nine-B requires it; I have raised this, in writing, with Window Three.
    zah_clerk_seals: (lower) If a Nine-B were to come back across my desk bearing three seals, I should see three seals. I am not paid to see how they got there. I am paid very little, in fact.
  elif q.zah_forms == 100 and zah_forms_stamped
    zah_clerk_seals: I saw a properly sealed form. I entered it. That is the whole of my recollection, and I should repeat it under oath, slowly.
  elif q.mq04 >= 80 and library_burned
    zah_clerk_seals: Window Two "considered" the counter-order for forty minutes. I timed it. I have the figure written down. I do not know yet what I shall do with it.
  else
    zah_clerk_seals: Window One. Seals, first instance. If your matter is a second instance, you want Window Two. If you do not know which instance your matter is, you want Window One, and I shall tell you it is Window Two.

[npc zah_clerk_req]
name = Clerk of Window Two
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  if q.zah_requisition == 10
    zah_clerk_req: A requisition. Valve-wheel, bronze, one. Submitted... dear me. This is one of ours. It is pending.
    zah_clerk_req: It is pending the counter-seal of the Clerk of Small Works, which office was merged with Small Pensions, which sits at Window Three, which is vacant. So you see it cannot proceed. It can only pend.
    choice
      "What does 'expediting' cost?" if gold >= 150
        zah_clerk_req: There is an Expedition Fee. One hundred and fifty. I did not invent it. I merely collect it, and it would be a discourtesy to my predecessors to stop.
        gold -150
        * The seal comes down. Eleven years, and it takes the time of a sneeze.
        quest zah_requisition 20
      "The Calligarch's niece would like it sealed. She's standing here." if saffi_revealed and party saffi
        saffi: Safiya al-Zahir. Hello. Three things. One: that is a fire-cistern over four hundred thousand books. Two: I will sit on this counter until it's sealed. Three: I can sit for a very long time. I was raised at court.
        zah_clerk_req: (the seal comes down with great speed and no ceremony) An oversight, lady. A pending oversight. It is unpended.
        quest zah_requisition 20
      "If that library burns, whose seal is missing from the wheel?"
        zah_clerk_req: ...That is not a procedural argument.
        zah_clerk_req: (He looks at the form for some time. He looks at the empty window beside him. He looks, briefly, like a man instead of a clerk.) No. But it is an argument.
        * He seals it, and then seals it again in the space for Window Three, in a hand that is not quite his own.
        zah_clerk_req: I saw nothing. You will find I am good at it.
        rep calligarchy 2
        quest zah_requisition 20
      "I'll come back."
        zah_clerk_req: It will be here. That is the one thing I can promise of anything.
  elif q.mq04 == 70 or q.mq04 == 75
    zah_clerk_req: A counter-order to extinguish a lawful fire. I am considering it! There are implications! One does not simply... is that smoke?
  elif q.mq04 >= 80 and library_burned
    zah_clerk_req: I considered it for forty minutes. It was a complex instrument. I was correct to consider it. (He has said this, you understand, to everyone, for days.) I was correct.
  elif q.mq04 >= 80 and library_saved
    zah_clerk_req: I was still considering the counter-order when I was informed that the fire was out. I have marked the file "overtaken by events". It is the most restful phrase in the language.
  else
    zah_clerk_req: Window Two. Numbers are issued here. You require a number to approach this window. Yes, I am aware. It was raised. It is pending.

[script zah_rub_desk]
script:
  * Window Three: a desk, a stool pushed neatly in, an inkwell dried to a black crust. No dust on the stool. You rub the bare wood of the counter, where a brass plate has left four screw-holes and a paler oblong.
  * Ghost-letters come up under your fingers, grey on grey, the way a name comes back to you an hour after you needed it.
  * "KAVEH. CLERK OF SMALL PENSIONS. THIRTY-ONE YEARS AT THIS WINDOW. HE WAS NEVER KNOWN TO HURRY A WIDOW."
  if !zah_desk_rubbed
    set zah_desk_rubbed
    xp 120
    * The drawer is unlocked. In it: a seal, a pad still faintly damp, and half a pistachio cake wrapped in a cancelled form.
    if party corwin
      corwin: Somebody sat here thirty-one years and the whole building's forgotten him between one day and the next. And they still pull his stool out to sweep under it. They don't know why. That's the part that gets me.
  if q.zah_forms == 30
    * The Nine-B wants this window's seal, and there is nobody at this window. There has, everyone agrees, never been.
    quest zah_forms 40
  if q.zah_forms == 40
    choice
      "Stamp the form with Kaveh's seal."
        * You ink the seal and bring it down in the third space. It fits the box exactly. It is, in every particular a clerk could check, in order.
        set zah_forms_stamped
        quest zah_forms 50
      "Leave the seal. This should go to the Auditor."
        * You close the drawer. Across the room a woman with a ledger and a very level gaze is watching you do it.
      "Not yet."

[npc zah_auditor]
name = Auditor Golnar
sprite = char.noble_f
face = face.folk.noble_f.4
script:
  if q.zah_hand == 10
    zah_auditor: You wish to know whether I have found irregularities in the Register of Clemency. That is a question a guilty person sends a friend to ask. Sit down. He has a good friend.
    zah_auditor: Six years. Some three hundred small pardons: a market fine, a debt of five dirhams, a widow's arrears. All in the Calligarch's hand. All of them forged. The hand is excellent, but he dots as a scribe dots, from the wrist.
    zah_auditor: I found that on my first morning. On my second I found this.
    * She turns the register. Beside each forged signature, small, in a different and more expensive ink, is a second mark: an N with a ring about it.
    zah_auditor: Her Eminence's own countersign. Every one. Added afterwards, some of them years afterwards. She reads everything she signs. It seems she also reads what she did not.
    zah_auditor: So I have three hundred forgeries, each ratified by the forged. I do not know what to call that. I have decided to call it a filing convention. You may tell your friend the audit found the register in order.
    quest zah_hand 20
  elif q.zah_forms == 40
    zah_auditor: You were at Window Three. Nobody goes to Window Three. I have been in this building four days and it is the only desk that makes my neck prickle.
    choice
      "There was a clerk there. Kaveh. Thirty-one years. He's been erased."
        zah_auditor: (She does not laugh. She opens the ledger.) Small Pensions has issued nothing for seven months and there is no vacancy on the rolls. A post nobody holds and nobody left. I have been looking for the error in the arithmetic.
        zah_auditor: It is not in the arithmetic. Very well. I open an inquiry in the name of Kaveh, Clerk, missing. It will take a year. But his name will be on a file, with a number, and someone will be paid to look for him. It is the only immortality this building has to offer.
        zah_auditor: As to the widow: an inquiry freezes the window. Her form cannot proceed. (She takes out her own purse, counts, and sets a small stack on the Nine-B.) The first quarter. From the Auditor's contingency. Which is me. Tell her it is official.
        set zah_forms_reported
        rep calligarchy 5
        quest zah_forms 50
      "Nothing. Looking for a number."
        zah_auditor: Then you are the only honest petitioner in Zahirat, or the worst liar. Window Two for numbers.
  elif q.zah_forms == 100 and zah_forms_reported
    zah_auditor: The Kaveh inquiry has a number now: four hundred and twelve. I have a clerk doing nothing but asking people what they do not remember. You would be surprised what a blank in someone's week can tell you.
  elif q.mq04 >= 80 and library_burned
    zah_auditor: I am auditing the fire. Who signed, who stayed, who waited, for how many minutes. Nobody has asked me to. It will be the most exact document I ever write and I do not think anyone will want to read it.
  elif q.mq04 >= 80
    zah_auditor: A verbal order from a fountain. Not one supporting document. I have reviewed it thoroughly and find it the soundest act of government this year.
  else
    zah_auditor: I audit for the Calligarch. Not this Bureau in particular. Everything in particular. Please go on with what you were doing; it is how I learn the most.

[npc zah_queuer]
name = Man with number 406
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if library_burned
    zah_queuer: They closed the windows for a day of mourning. Then reopened them an hour later to issue permits for the mourning. I am four hundred and six for a permit.
  else
    zah_queuer: Four hundred and six. They are serving eleven. I was eleven once. I let a woman with a baby go ahead of me. The baby is now in the queue behind me, about some land.

[npc zah_queuer2]
name = Shirazi the caravan-factor
sprite = char.merchant
face = face.folk.merchant.2
script:
  if q.tmr_wells == 100 and tmr_wells_truth
    zah_queuer2: You've heard about Tamar? Spring failing, and the Warden stood up and SAID so. And instead of everybody running, they dug. With the lizard-folk reading the ground for them. I've routed my caravans through there twice since. One likes to trade with people who tell you the level.
  elif q.mq04 >= 80 and library_burned
    zah_queuer2: I'm here to donate forty camel-loads of paper to the rebuilding. They want to know under which heading. I said "decency". There is no such heading. I am waiting while they create one.
  else
    zah_queuer2: I move paper and salt across the Dominion. Do you know what moves slower than a camel? A manifest. I have a load at Tamar that has been "in transit" for so long it has acquired residency.

# ================================================================ the Office of Overdue Accounts

[npc zah_fines_clerk]
name = Clerk of Overdue Accounts
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.2
script:
  if q.tmr_overdue == 10 and has tmr_overdue_book
    zah_fines_clerk: A return? Here? People do not return things here. They send a cousin. Give it to me.
    zah_fines_clerk: "On the Proper Margins of Rivers." Due... (She runs a finger down a column. The finger slows.) Due forty years ago last spring. Fourteen thousand six hundred and ten days. At one copper the day, compounding at the Founder's rate...
    * She works it on an abacus. Then on a second abacus. Then she sits back.
    zah_fines_clerk: The fine is somewhat more than the assessed value of Saltreach. Including the salt.
    choice
      "He's an old man in Tamar with a date-flower for a bookmark."
        zah_fines_clerk: The Founder's rate does not recognise date-flowers.
      "Then he was right to be frightened."
        zah_fines_clerk: Everyone is. It is the only office in the Dominion that works by reputation alone.
      "Check the shelf-mark before you send for the bailiffs."
        zah_fines_clerk: I always check the... oh.
    zah_fines_clerk: Stack Nine. Bay Four. (Very quietly.) Stack Nine went white in the spring. All of it. I have the list; I had to cancel the fines of the dead.
    zah_fines_clerk: This was out. It was not on the shelf, so it was not... This is the only book left from Stack Nine. It is here because a man was too ashamed to bring it back.
    zah_fines_clerk: There is no form for this. I cannot fine him; I ought to pension him. Take it to the Keeper. Take it now. Walk carefully. Do not let it get rained on. It has never rained here, but do not.
    quest tmr_overdue 20
  elif q.mq04 >= 80 and library_saved
    zah_fines_clerk: The Keeper has declared an amnesty. All fines. Every overdue book in Aumeren may come home free. I have nothing to do. I have alphabetised the abacuses.
  elif q.mq04 >= 80 and library_burned
    zah_fines_clerk: Every book that was overdue on the day of the fire is a book that did not burn. I have the list. Eleven thousand titles, saved by negligence. I am writing to each borrower. For the first time in the history of this office the letter begins "Thank you".
  else
    zah_fines_clerk: Overdue Accounts. If you are here to pay, sit down; you will want to be sitting. If you are here to dispute, the forms are on the left. They are also overdue.

# ================================================================ inn and shops

[npc zah_innkeeper]
name = Homa of the Folded Page
sprite = char.innkeeper
face = face.folk.innkeeper.5
script:
  if library_burned
    zah_innkeeper: The rooms are full of scribes come from every town to help recopy. They pay in promises. I've a drawer of promises. Yours I'll take in coin: fifteen.
  elif q.mq04 >= 80
    zah_innkeeper: The lady Safiya's company sleeps here at the house's own rate, which is the usual rate, because the lady Safiya's aunt audits me. Fifteen.
  else
    zah_innkeeper: The Folded Page. Clean sheets, in both senses. Fifteen the night, a receipt with it, and a second receipt for the first.
  choice
    "A room."
      inn 15
    "What do people say?"
      if q.mq04 < 30
        zah_innkeeper: That the Library's sick and the physician wants to bleed it. That the Calligarch hasn't laughed since her niece went north. That Khalid will retire unbeaten. People say a great deal; I only fold the sheets.
      elif q.mq04 < 70
        zah_innkeeper: That the niece is back, with a foreign knife-boy and a knight out of a ballad, and went down the stacks like a ferret. That the physician has not been seen at court. I'd count that as good news and still bolt my door.
      elif library_saved
        zah_innkeeper: That a girl stood on a fountain. I was there. I'll be saying I was there until they bury me, and it will be true every time.
      else
        zah_innkeeper: Very little, since the fire. It's a quiet city, for the first time. I never knew how much of the noise was pages.
    "Nothing."

[npc zah_merchant_guest]
name = Master Aldous of Brindleford
sprite = char.merchant
face = face.folk.merchant.0
script:
  if library_burned
    zah_merchant_guest: I came to sell wool. I've stayed to carry bricks. Don't ask me why; they're not my bricks. A man sees a thing like that and his hands want something to do.
  else
    zah_merchant_guest: A Caldermark voice! Thank Aumra. I came to sell forty bales of wool. I have filled in a form for each bale. The forms want to know the name of each sheep.
    zah_merchant_guest: At home a deal's a handshake. Here it's a handshake, countersigned, with a copy for the hand.

[npc zah_old_fighter]
name = Rustam One-Ear
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.zah_arena == 100 and !zah_arena_thrown
    zah_old_fighter: You beat him. Clean. I fought him nineteen times and lost nineteen and I'd have given the other ear to see his face. They say he laughed. He would. Forty years waiting for someone to let him put it down.
  elif q.zah_arena == 100
    zah_old_fighter: I've lost to Khalid nineteen times. I know what it looks like when a man's beaten by him. That wasn't it. Whatever they paid you, he'd have paid double to be hit properly.
  else
    zah_old_fighter: Nineteen bouts against Khalid. Nineteen losses. All in the ledger, in a very fair hand. You know the worst of an unblotted champion? He can't stop. The city won't let him. A record like that isn't his any more. He's the janitor of it.

[npc zah_storekeeper]
name = Daoud
sprite = char.merchant
face = face.folk.merchant.1
script:
  if library_burned
    zah_storekeeper: Burn-balm's at cost. Don't thank me. I can't sell it at a profit and look at myself.
  else
    zah_storekeeper: Necessaries. If you need it and it isn't here, you only want it. Bread, balm, tea, salts. Everything weighed in front of you, and the weights weighed monthly.
  shop zah_general

[npc zah_smith]
name = Tahmasp
sprite = char.smith
face = face.folk.smith.1
script:
  zah_smith: Qasrethi steel. Folded, quenched in oil, and inscribed along the fuller with its own certificate of temper. If it breaks, you may sue the blade.
  shop zah_weapons

[npc zah_armourer]
name = Golshan
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.5
script:
  if party corwin
    zah_armourer: That mail. No, don't tell me. Caldermark ring, three repairs in different hands, rust under the oil. It's kept you alive out of spite. I've nothing here it would thank me for replacing. I'll show you anyway.
  else
    zah_armourer: Scale for the desert, mail for those who insist, quilted robes for scriveners who think a glyph will stop a spear. It will not. The quilting sometimes does.
  shop zah_armour

[npc zah_scrivener]
name = Master Anvari
sprite = char.mage
face = face.folk.mage.0
script:
  if library_burned
    zah_scrivener: Paper at cost, ink at cost, pens free to any copyist with soot on them. I shall be ruined by spring, and I have never been so busy or so little sorry.
  else
    zah_scrivener: Inks, nibs, wards and authorities. The inks are permanent. The wards are reliable. The authorities are sundry.
    if party saffi and saffi_revealed
      zah_scrivener: Lady Safiya! Your account. From before. One alembic, three retorts, one ceiling. I only mention it.
      saffi: The ceiling was already cracked. I merely established how badly.
  shop zah_scriv_shop

[npc zah_apprentice]
name = Pouya, apprentice
sprite = char.child_m
face = face.folk.child_m.1
script:
  if library_saved
    zah_apprentice: Master let me take every ward in the shop to the fire. Ember-wards, forty of them, hung on the doors like washing. They all cracked. He says that's what they're for. He only cried a bit.
  else
    zah_apprentice: I'm learning the Thirty Authorised Hands. I can do six. Master says my seventh looks like a spider's will.

# ================================================================ the Arena

[npc zah_arena_master]
name = Arena Master Bahador
sprite = char.knight
face = face.folk.knight.1
script:
  if q.zah_arena == 0
    zah_arena_master: The Arena of the Ledger. Nobody dies here; it spoils the books. You fight until one side cannot, the bone-setter sees to the rest, and the clerk writes it down. Five rungs on the ladder. Then Khalid.
    zah_arena_master: Purse on every rung, rising. Lose, and you may try again when you can stand. Will you sign?
    choice
      "I'll sign."
        zah_arena_master: Read it first. They all say that here; the old man on the statue started it. ...Good. Sand's raked. Speak to me when you want your first bout.
        quest zah_arena 10
      "What's Khalid like?"
        zah_arena_master: Tired. Don't let it fool you. He's been tired for ten years and nobody's touched him yet.
      "Not today."
        zah_arena_master: The ladder will be here. So will he. That's rather his trouble.
  elif q.zah_arena == 10
    choice
      "I'm ready for the next bout."
        run zah_arena_bout
      "Not yet."
        zah_arena_master: Rest. See the bone-setter. I don't send tired people in; that's Khalid's job.
  elif q.zah_arena == 20
    choice
      "I'm ready for Khalid."
        run zah_arena_final
      "Not yet."
        zah_arena_master: Take your time. He has.
  elif zah_arena_thrown
    zah_arena_master: The record stands. The clerk wrote it very neatly. I watched you slip. I have watched a great many people slip, and that was the best-rehearsed I ever saw.
  else
    zah_arena_master: I have had the ledger rebound. Forty years of blank in the loss column, and then one line, in red. People come to look at the page. I charge a copper.

[script zah_arena_bout]
script:
  if zah_rank == 0
    zah_arena_master: First rung. Two Jackal Raiders, taken on the south road, working off their sentence. They would rather work it off on you.
    battle jackal_raider jackal_raider nolose
    if won
      gold 80
  elif zah_rank == 1
    zah_arena_master: Second rung. The beast-master's pride: two dune scorpions, and a dust devil he swears is trained.
    battle dune_scorpion dune_scorpion dust_devil nolose
    if won
      gold 120
  elif zah_rank == 2
    zah_arena_master: Third rung. Glass serpents, a matched pair, and the thing that came in with them from the dunes. We don't know what it is. It's on the books as "attendant".
    battle glass_serpent glass_serpent sand_wraith nolose
    if won
      gold 160
  elif zah_rank == 3
    zah_arena_master: Fourth rung. Two Serrak exiles, here by their own choice, and a paper golem folded by the Bureau from condemned ledgers. Mind the edges. They're tax law.
    battle paper_golem serrak_exile serrak_exile nolose
    if won
      gold 220
  else
    zah_arena_master: Fifth rung. A tomb-guardian the Calligarch's grandfather had dug up for his bath-house, and the ink of forty years of scorebooks, which got up one night and has been angry since.
    battle mirror_guardian ink_elemental nolose
    if won
      gold 300
  if won
    add zah_rank 1
    xp 150
    heal
    if zah_rank >= 5
      zah_arena_master: Five rungs. It's in the ledger. That leaves the top of the page.
      * A very large old man has come to the rail of the pit. He looks you over the way a carpenter looks at a plank.
      zah_khalid: You. After. A word. Not here; they take bets on my conversations.
      zah_khalid: Don't hold back. That's the word. Forty years I've been waiting for someone who wouldn't. Don't you dare be polite to me.
      quest zah_arena 20
    else
      zah_arena_master: Recorded. The bone-setter's had a look at you. Next rung when you like.
  else
    heal
    zah_arena_master: Recorded. In pencil; a first loss on a rung may be struck out by a win. The bone-setter's done what she can. Come back when the ringing stops.

[script zah_arena_final]
script:
  * The pit. Raked sand, a ring of faces, the clerk with his pen up. Khalid the Unblotted comes down the steps with a scimitar in each hand, not hurrying, as a man comes downstairs in his own house.
  zah_khalid: Forty years. Eleven hundred bouts. Do you know what I wanted to be? A baker. My father had an oven. Then I won once, and they wrote it down.
  zah_khalid: Now then. Properly.
  choice
    "Properly."
      battle arena_champion nolose
      if won
        * He is on his back in the sand, looking at the sky. The Arena is so quiet you can hear the clerk's pen. Then Khalid begins to laugh: a great, rusty, forty-years-unused laugh, and the whole ring comes down in a roar.
        zah_khalid: THERE it is! Write it down! In red! Khalid the Blotted! Oh, that's better. Oh, I can feel my knees again.
        zah_khalid: Here. The left one. I've no more use for a pair; I'm going to have my hands in dough by the end of the month. Come by for bread. It'll be bad at first.
        give zah_unblotted_blade
        gold 600
        xp 800
        rep lodge 5
        quest zah_arena 100
      else
        heal
        * You come round on the bone-setter's table. Khalid is sitting beside it, peeling an orange.
        zah_khalid: Close. No: not close, I'm being kind. But you didn't hold back, and I thank you for it. Again, when you're able. I'll be here. I'm always here.
    "(Take the bookmaker's gold: slip, in the third exchange.)" if zah_bribe_offered
      * Two exchanges, and they are good ones. In the third your foot turns on the raked sand, exactly as a foot might. The flat of a scimitar taps you on the collarbone, quite gently. The ring roars. The clerk writes.
      * Khalid does not raise his arms. He stands looking down at you, and what is on his face is not triumph.
      zah_khalid: (low; for you alone) How much? No. Don't tell me. I hope it was a great deal. I hope it keeps you warm.
      zah_khalid: Forty-one years, then. Get up. Bow to them. They've paid.
      gold 500
      set zah_arena_thrown
      rep marginals 2
      quest zah_arena 100
    "Not yet."
      zah_khalid: No? Go and breathe, then. I'll keep.

[npc zah_khalid]
name = Khalid the Unblotted
sprite = char.knight
face = face.folk.knight.2
script:
  if q.zah_arena == 100 and zah_arena_thrown
    zah_khalid: You again. I've nothing to say to you that the ledger hasn't. Forty-one years. I'll be here.
  elif q.zah_arena == 100
    if q.mq04 >= 80 and library_saved
      zah_khalid: Carried barrels till my back went. First honest sweat in forty years that nobody had a wager on. The Blotted, they call me, in the bread-queue. I've had it painted over the oven.
    else
      zah_khalid: Khalid the Blotted. Say it. Go on. I never get tired of it. I only come here now to sit in the cheap seats and shout advice.
  elif q.zah_arena == 20
    zah_khalid: Speak to the Master when you're ready. And remember what I asked.
  else
    zah_khalid: You're looking at the record, not the man. Everyone does. Forty years, no defeats. It's like being a monument. Pigeons and all.

[npc zah_spectator]
name = Mitra, a regular
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if q.zah_arena == 100 and !zah_arena_thrown
    zah_spectator: I had a standing bet with my late husband that Khalid would never lose. He's won it, the old goat, and he isn't even here to collect. I put the stake on his grave. Seemed only fair.
  else
    zah_spectator: I've sat in this seat every ninth-day for thirty years. I knit. A row for every bout. I've a scarf at home you could wrap twice round the palace.

[npc zah_arena_healer]
name = Bone-setter Zari
sprite = char.priest
face = face.folk.priest.4
script:
  zah_arena_healer: Sit. Follow my finger. How many clerks? Good. You'll live; I haven't lost one yet, and the Master would dock me.
  heal
  zah_arena_healer: There. No charge; it comes out of the gate. Try to bleed on the sand next time and not on my floor.

# ================================================================ the temple

[npc zah_priest]
name = Mother Parvaneh
sprite = char.priest
face = face.folk.priest.7
script:
  if library_burned
    zah_priest: Aumra is the First Hand: she named things, and so they were. I have been asked all week whether a thing un-named is un-made. I say: go and name it, then. Loudly. Start with what you lost.
  elif q.mq04 >= 40
    zah_priest: The physician sat in this house once. Third bench. He did not pray. He watched the others, as a man watches a queue he intends to shorten. I should have known him then. One is always wise about the third bench afterwards.
  else
    zah_priest: The House of the Open Eye. Aumra sees; that is her whole commandment to us. See what is there. It is harder than it sounds, and this city would mostly rather read about it.
    zah_priest: There is a man on the west benches I would have you look at, and not speak to. The court physician "eased his grief". Look, and tell me if that is ease.

[npc zah_cured]
name = A calm man
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if q.mq04 >= 80
    zah_cured: There was smoke. People ran about. I watched from the step. I felt that I ought to mind. I waited to mind. It was a nice day, apart from that.
  else
    zah_cured: Good day. Is it? I think it is. I had a daughter, they tell me. The physician came, and held a little smoke under my nose, and now there is a pleasant white place where that was.
    zah_cured: My wife cries at me. I pat her hand. I do not know what else one does. Brother Sallow says I am his best result.
    if party elowen
      elowen: A house with the lamps lit, and no one home. I have seen this before. I had hoped never to see it twice.
    if party corwin
      corwin: (turning away) I've seen men come back from battles looking like that. We didn't call it cured.

[npc zah_mourner]
name = Ziba
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.4
script:
  if q.mq04 >= 80
    zah_mourner: He still doesn't know her name. But yesterday he stood a long time at her little bed, with his hand on the rail, and I didn't say anything. I'll not say he's coming back. I'll say he stood there.
  else
    zah_mourner: That's my husband on the west bench. Our girl died at the turn of the year. A fever; an ordinary one. He couldn't sleep, so I asked the physician. I ASKED.
    zah_mourner: Now I grieve for two, and one of them is sitting there smiling at me. Don't let that priest near anyone you love. He'll help.

# ================================================================ the bazaar tent

[npc zah_shirin]
name = Madam Shirin
sprite = char.elder_f
face = face.folk.elder_f.5
script:
  if zah_shirin_read
    zah_shirin: No. I told you. I do not read the same page twice, and yours I could not read once. Go away and be a mystery somewhere it is not bad for business.
  else
    zah_shirin: Sit. Give me the hand you write with. I read the Margin: who you are is written there before you are born, in a small clear hand, and I can see it as you see a sign across a street.
    * She takes your hand. She looks. She turns it over. She looks at the tent wall behind you, and then, with some care, at you.
    zah_shirin: ...There is a space. There is a space the shape of a person, and good clean paper all round it. In forty years I have seen the Margin smudged, and torn, and once on fire. I have never seen it left out.
    choice
      "What does that mean?"
        zah_shirin: It means I cannot tell you that you will meet a stranger and cross water. It means nobody can tell you anything. I should find that frightening. You look as if you find it Tuesday.
      "I get that a lot."
        zah_shirin: Do you. And you sit there. Child, do you understand that everyone else in this bazaar is walking down a line that is already written? You are the only one of us making it up.
      "Keep it to yourself."
        zah_shirin: Who would I tell? "I met a hole." They would take my licence.
    zah_shirin: No fee. I cannot charge for a reading I did not give. Take this instead, and do not come back; you make the cards go quiet.
    give lucky_coin
    set zah_shirin_read
    if party saffi
      saffi: Margin-reading isn't a recognised discipline. ...She's right, though. Hesper said the same. I checked her working.

# ================================================================ Form Nine-B

[npc zah_marjan]
name = Marjan
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  if q.zah_forms == 0
    zah_marjan: You are strangers, so I can ask you. Everyone I know has already said no, and I should like a fresh no.
    zah_marjan: My Darius copied for the Library forty-one years. He died in the winter, at his desk, in the middle of a tax roll; they say he finished the line. There is a pension. Form Nine-B. It wants three seals from three desks, and my legs will do one desk a day and the desks are open two days a month.
    choice
      "Give me the form. I'll walk it round."
        zah_marjan: You will regret it by the second window. But here. Begin at Window One of the Bureau; it is the only one that admits to being a beginning.
        give zah_form_9b
        quest zah_forms 10
      "Three seals. How bad can it be?"
        zah_marjan: (she laughs until she has to sit down) Oh, child. Oh, I needed that. Here. Window One. Go and find out.
        give zah_form_9b
        quest zah_forms 10
      "I'm sorry. Not now."
        zah_marjan: There. A fresh no. It is rather like the old ones.
  elif q.zah_forms == 50 and zah_forms_stamped
    zah_marjan: Three seals. Three! (She holds it at arm's length, as one holds a grandchild.) First, Certificate, and Small Pensions. I shall not ask how. Darius always said: never ask a sealed form where it has been.
    zah_marjan: He would want you to have this. His pen. Forty-one years; the reed has the shape of his fingers. I can't use it, I've a hand like a hen. Somebody ought to write with it.
    take zah_form_9b
    give zah_darius_pen
    gold 150
    xp 300
    quest zah_forms 100
  elif q.zah_forms == 50
    zah_marjan: An inquiry. A year. And the Auditor paid the first quarter from her own... and there was a clerk? At the third window? Kaveh. Kaveh. No. I can't find him. But I remember that the third window was always kind to me, and I never wondered who was being kind.
    zah_marjan: Then I can wait a year. I'd wait two, for that: to have him looked for. Here. Darius's pen. No, take it. A man who is looked for and a pen that is used. That's a good day's work.
    take zah_form_9b
    give zah_darius_pen
    gold 300
    xp 300
    quest zah_forms 100
  elif q.zah_forms == 100
    if library_burned
      zah_marjan: The rolls Darius copied are ash. Forty-one years of his hand. But the tax office still has the fair copies he sent across each quarter. I went and looked. They let me hold one. It still doesn't have a blot on it.
    else
      zah_marjan: I've bought a chair with the first quarter. A proper one, with arms. I sit in it and do nothing at all. Darius would be scandalised.
  else
    zah_marjan: Any luck? No, don't tell me which window you're at. I'd rather not know how far there is to go.

[npc zah_marjan_son]
name = Sina
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if q.zah_forms == 100
    zah_marjan_son: You did in a week what I couldn't in four months. I'd be ashamed, but I'm too relieved. I've stopped dreaming about queues.
  elif q.mq04 >= 80 and library_burned
    zah_marjan_son: Father's desk burned. I'm glad he wasn't there to see it. That's a wicked thing to be glad of, and I am.
  else
    zah_marjan_son: I drive a salt-cart to Saltreach and back. I'm home two days in the month, and they're never the two days the windows are open. I think they know.

# ================================================================ The Missing Verse

[npc zah_poet]
name = Omid the poet
sprite = char.bard
face = face.folk.bard.1
script:
  if q.zah_verse == 0
    zah_poet: "City of scrolls, where even the sparrows are lettered..." You know it? Everyone knows it. My Ode. Seven verses. Children are made to learn it. I apologise to them individually.
    zah_poet: Seven. And I can give you six. One, two, three; five, six, seven. Where the fourth should be I come to a step that isn't there. I wrote it. It is my poem. And everyone who "knows" it skips from three to five and never notices.
    zah_poet: When I was a student I cut the whole Ode into a wall, down in the lower stacks. One did that sort of thing. I was in love with... with the Library, I suppose. If the wall still stands, the fourth verse is on it.
    choice
      "If I'm down there, I'll look."
        zah_poet: Second floor down, I think. One rubs it: the cuts are shallow. I was a poet, not a mason.
        quest zah_verse 10
      "You could write a new fourth verse."
        zah_poet: I've tried. Everything I write for that gap comes out as a description of a gap. Will you look?
        quest zah_verse 10
      "Poets."
        zah_poet: Quite. We're a trial. Mind the pigeons.
  elif q.zah_verse == 10
    zah_poet: Three; then a step that isn't there; then five. I've started dreaming the rhythm of it. Not the words. Only where the stresses fell.
  elif q.zah_verse == 20
    zah_poet: You found the wall? It stood? And the fourth... You have it. I can see by your face that you have it, and that it isn't simple.
    choice
      "Read him the verse."
        * "Ten thousand scrolls, and one I could not read: the way she turned a page. Let scholars heed. Laila, who shelved the stars in Stack Nineteen, was all the Library I have ever seen."
        zah_poet: ...Laila.
        zah_poet: I don't... there's no one. I don't know a Laila. (He has put his hand flat on his chest, as if something there had knocked.) There are two cups on my table. I set out two cups every morning and I have never once asked myself why.
        zah_poet: I don't remember her. Do you understand? I'm crying and I don't know who for. It's the worst thing that's ever happened to me, and I'm so glad of it I can hardly stand.
        zah_poet: Seven verses. I shall recite it with the fourth, at this fountain, every evening until they stop me. Somebody should know her name. Even if it isn't me.
        if party elowen
          elowen: That was well done. It hurt him, and it was his. I would ask the same, when my turn comes. Read me the verse.
        set zah_verse_true
        give seed_will
        gold 200
        xp 350
        quest zah_verse 100
      "(Lie.) The fourth was worn away. I'm sorry."
        zah_poet: Worn away. Ah. Well. Forty years of damp. (He lets out a long breath, and something in his shoulders comes down.) Do you know, I'm almost relieved? I was afraid of it, somehow. I couldn't have told you why.
        zah_poet: Then I shall write a new one. About the fountain, perhaps. Something light. Here: for your trouble. You went a long way down for nothing.
        if party elowen
          elowen: (when you are out of his hearing) You have left her erased, to spare him an hour's grief. I will walk with you still. I will not pretend I think it kind.
        if party saffi
          saffi: (quietly) I'd have wanted to know. I think. ...No. I'd have wanted to know.
        gold 300
        xp 150
        quest zah_verse 100
  elif zah_verse_true
    zah_poet: "...Laila, who shelved the stars in Stack Nineteen." A woman stopped yesterday and said: I knew a Laila at the Library. Small, quick, laughed like a dropped tray. I wrote that down. I'm building her out of strangers. It's slow. It's the best work I've done.
  else
    zah_poet: The new fourth verse is about the fountain. People say it's charming. I still set out two cups. I've decided it's a habit.

[script zah_rub_verse]
script:
  * A stretch of bare wall between two bays, at about the height a young man might reach with a penknife. Your fingers find the cuts before your eyes do. You rub.
  * The Ode to Zahirat comes up, verse by verse, in a neat vain hand: one, two, three. And then, where everyone who knows the poem goes straight to five:
  * "TEN THOUSAND SCROLLS, AND ONE I COULD NOT READ: THE WAY SHE TURNED A PAGE. LET SCHOLARS HEED. LAILA, WHO SHELVED THE STARS IN STACK NINETEEN, WAS ALL THE LIBRARY I HAVE EVER SEEN."
  * Below it, smaller, in a different and quicker hand: "Vain boy. Yes. L."
  if q.zah_verse == 10
    quest zah_verse 20
  elif !zah_verse_seen
    * A verse nobody recites. Somebody above must be missing it.
  set zah_verse_seen

[npc zah_poet_servant]
name = Old Nasim
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if zah_verse_true
    zah_poet_servant: He came home and asked me who Laila was. Forty years I've kept this house and I could not tell him. But I went to the linen press, and there are two of everything. I showed him. We stood there like fools, the pair of us, looking at pillowcases.
  else
    zah_poet_servant: I keep house for the poet. He's at the fountain; he's always at the fountain. I lay the table for two each morning. He tells me to. I've never asked. In a good house you don't ask about the second cup.

[script zah_rub_chair]
script:
  * A table laid for two: two cups, two plates, one chair worn and one chair not. You rub the back of the unworn chair, where the varnish is oddly pale.
  * Grey letters, very small, as if scratched with a hairpin by someone waiting for someone else to finish a stanza: "L. sat here. He will say it was his idea to marry. It was not."
  if !zah_chair_seen
    set zah_chair_seen
    xp 80

# ================================================================ The Calligarch's Hand

[npc zah_underscribe]
name = Kourosh, under-scribe
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.zah_hand == 0 and q.mq04 >= 30
    zah_underscribe: (he does not look up from his copying; his lips barely move) You are foreigners. You carry another crown's seal. You are outside the count. I must tell someone who is outside the count or I shall be sick on the carpet.
    zah_underscribe: I write the Calligarch's fair copies. I have her hand: every scribe of the Presence learns it, so that her drafts and our copies are one. Six years ago a widow was fined four dirhams for selling figs without a licence. She had no four dirhams. The pardon would have taken a year to reach the Presence.
    zah_underscribe: So I signed it. In her hand. Then another. Three hundred, in six years, none above five dirhams. And this week Auditor Golnar is reading the Register of Clemency, line by line, at the Bureau.
    choice
      "I'll find out what she knows."
        zah_underscribe: She has eyes like a set of scales. Do not lie to her. I do not think it can be done.
        quest zah_hand 10
      "Three hundred forged pardons. And you're still copying?"
        zah_underscribe: I have a tax roll to finish. If I am to be hanged I should like to be hanged up to date. Will you ask her?
        quest zah_hand 10
      "That's between you and your Calligarch."
        zah_underscribe: Yes. That is exactly my fear.
  elif q.zah_hand == 10
    zah_underscribe: The Auditor sits at the Bureau, north-west. Go casually. I am told foreigners can do things casually.
  elif q.zah_hand == 20
    zah_underscribe: Well? You have a face like a sealed envelope. Open it.
    choice
      "She knew. Nasrin countersigned every one. For years."
        zah_underscribe: (the pen stops; a blot, the first of his career, spreads across the tax roll, and he watches it) ...She read them. She read my forgeries. And she...
        zah_underscribe: I thought I was the only merciful thing in this palace. I thought I was stealing it from her. And all that time she was leaving the door on the latch. Six years I have been afraid of the kindest woman I know.
        zah_underscribe: I shall go on. Not in her hand. In mine. I shall put the small pardons on her desk, on top, signed "Kourosh, under-scribe, recommends", and see what she does. I think I know what she will do.
        set zah_hand_true
        give ring_will
        xp 350
        rep calligarchy 5
        quest zah_hand 100
      "The audit found the register in order. Stop while you're ahead."
        zah_underscribe: In order. In ORDER? She has eyes like... (He breathes out for what seems the first time in a week.) Then I am the luckiest forger in the Dominion. And I shall stop. I shall. There is a fig-seller on the list for next month, but I shall stop.
        * He will not, you think. But he will go on being afraid, and perhaps that is what keeps the pardons small.
        give gemstone
        xp 200
        quest zah_hand 100
  elif q.zah_hand == 100 and zah_hand_true
    if q.mq04 >= 80
      zah_underscribe: She was the same with the Library, you know. She knew it was wrong, and waited for someone else to do the right thing so that she could countersign it. I say this with love. One day I shall say it to her face. In writing.
    else
      zah_underscribe: "Kourosh, under-scribe, recommends." Eleven this week. All of them came back sealed, and one of them had a note in the margin: "Dot from the fingers, not the wrist."
  elif q.zah_hand == 100
    zah_underscribe: I have stopped. Almost entirely. One does not simply abandon a fig-seller.
  elif q.mq04 < 30
    zah_underscribe: (copying; he does not look up) The Presence is not to be addressed from this side of the hall.
  else
    zah_underscribe: (copying) I have a tax roll to finish.

# ================================================================ the cistern-keeper's house

[npc zah_laleh]
name = Laleh
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if qas_cistern_fixed and library_saved
    zah_laleh: Forty years married to a man with one subject. A valve-wheel. I have heard about that wheel at breakfast. I have heard about it in his sleep. And then it saved the Library, and now I shall have to hear about it for forty more, and this time he'll be RIGHT.
  elif library_burned
    zah_laleh: He sits and looks at his hands. He says: I told them. Then he says: I should have told them louder. I've no answer. Forty years I've had an answer for everything that man said.
  elif qas_cistern_fixed
    zah_laleh: You're the ones who got his form through. He came home and danced. Mirza. Danced. With his knees. I've hidden the good plates.
  else
    zah_laleh: You'll want my husband. He's at the Library, staring at a ceiling. He's been staring at that ceiling for eleven years. I've asked him what he'd do if they ever gave him his wheel. He said: "Worry about the pipe."

# ================================================================ rubbings

[script zah_rub_wall]
script:
  * The city wall, in the corner of the water-garden, where the whitewash is thin. You rub, and letters older than the wall come through from the stone it was built of: tall, graceful, nothing like Qasrethi script.
  * "...AND WE OF ASTERANE SET THIS WELL-HOUSE HERE, THAT THE DESERT MIGHT READ ITSELF IN WATER. WE WHO NEED NOT DRINK. REMEMBER US KINDLY, YOU WHO MUST."
  if !zah_wall_seen
    set zah_wall_seen
    xp 150
    if party saffi
      saffi: That's not in any history of the city. The official account says the Founder struck the rock and water came. There was a well here already. Somebody else's. ...We built Zahirat on a borrowed book and never returned it.
