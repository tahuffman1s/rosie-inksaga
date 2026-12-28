# Zahirat: its people, its shops, its side quests.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

# ================================================================ the streets

[npc zah_captain]
name = Captain Arash of the Gate
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.2
script:
  if q.mq04 == 70 or q.mq04 == 75
    zah_captain: My nephew's in the east room! I can't leave my post... Go, go! Never mind the count!
  elif library_saved
    zah_captain: My nephew got out, but his eyebrows are gone. The Library gave him a medal. His mother would rather have the eyebrows.
    zah_captain: I stopped counting carts for an hour that day. Please don't tell the Bureau.
  elif library_burned
    zah_captain: My nephew got out. He burned his hands on a book he wouldn't drop. He says he'll copy again. The bone-setter doesn't think so.
    zah_captain: Carts still come. Mostly they bring blank paper, for the rebuilding.
  else
    zah_captain: Four hundred and six carts came in, and three hundred and ninety went out. So there are sixteen carts I can't find. It keeps me awake.
    zah_captain: The palace is north. The Library is the building with the dome. The bazaar is south-west, through the arch. The Arena is north-east. You can win money there, if you're brave.

[npc zah_petitioner]
name = Goli, a petitioner
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if library_burned
    zah_petitioner: I have been in this queue since before the fire. I asked if I could go in sooner because of the fire. They said there is another queue for that.
  elif q.zah_forms == 100
    zah_petitioner: You are the one who got Marjan's Form Nine-B through! In a week! How did you do it? No, don't tell me.
  else
    zah_petitioner: I am here about a goat. They taxed my goat as a horse. I have been here nine days. Now the goat has died, and they say I need a different window.
    zah_petitioner: Don't sit on the third stool, please. We are keeping it for someone. Nobody remembers who.

[npc zah_tout]
name = Jamshid, arena tout
sprite = char.bard
face = face.folk.bard.3
script:
  if q.zah_arena == 100 and !zah_arena_thrown
    zah_tout: THE ONE WHO BEAT KHALID! Walk with me. No, slower. Let everyone see you.
  elif q.zah_arena == 100
    zah_tout: Good show. You fell in the third exchange, didn't you? It looked very real. Some of us noticed. We won't say anything.
  elif q.zah_arena >= 10
    zah_tout: You're on the ladder! I'm giving four to one on your next fight. Don't look so pleased. I gave the scorpion three to one.
  else
    zah_tout: The Arena of the Ledger! We write down every fight! Come and see Khalid the Unblotted, unbeaten for forty years!
    zah_tout: Or you can fight. Win five bouts, and then you meet the champion. Talk to the Master inside.

[npc zah_bookmaker]
name = Mahin the bookmaker
sprite = char.merchant
face = face.folk.merchant.5
script:
  if q.zah_arena == 100 and zah_arena_thrown
    zah_bookmaker: Thank you. Khalid's record stands, and nobody was hurt. If you want to earn more like that, you know my stall.
  elif q.zah_arena == 100
    zah_bookmaker: Forty years! Do you know how much money an unbeaten champion makes for me? And you've gone and beaten him.
    zah_bookmaker: ...He bought me a drink afterwards. I'd never seen him sit down before.
  elif q.zah_arena == 20
    if !zah_bribe_offered
      set zah_bribe_offered
      zah_bookmaker: A word, please. You're good. You might even beat Khalid, and that's a problem. People have bet four hundred thousand that he will never lose.
      zah_bookmaker: I'll pay you five hundred gold. Fight well for two exchanges, then slip in the third. Nobody gets hurt, and Khalid keeps his record.
      choice
        "I'll think about it."
          zah_bookmaker: Do. The offer is good until the fight starts.
        "Does Khalid know you do this?"
          zah_bookmaker: No. I've never had to do it before. He always won.
        "No."
          zah_bookmaker: Tell me that again when you're standing in front of him.
    else
      zah_bookmaker: Slip in the third exchange, and I'll pay you five hundred. I'm not a bad person. I just can't afford to lose this bet.
  else
    zah_bookmaker: I take bets on today's fights. I take bets on the weather too, and on which window at the Bureau will close for lunch first.

[npc zah_porter]
name = Niloufar, a student
sprite = char.scholar
face = face.folk.scholar.6
script:
  if q.mq04 == 70 or q.mq04 == 75
    zah_porter: They won't put it out, because there's no FORM for it! It's on FIRE!
  elif library_saved
    zah_porter: I was third in the line from the fountain. My thesis was in the east room, so three years of work are gone. But the Library is still here, so I can write it again.
  elif library_burned
    zah_porter: My thesis burned in the fire. It was called "How Long Paper Lasts". I'll have to change the title.
  elif q.mq04 >= 30
    zah_porter: They say the Calligarch's niece came back, and shouted at the physician in the throne hall! I wish I'd been there.
  else
    zah_porter: I need Stack Fourteen for my examination, and it went white on Tuesday. The round desk gave me my money back. But what do I study now?

[npc zah_child]
name = Kian
sprite = char.child_m
face = face.folk.child_m.3
move = wander
script:
  if library_burned
    zah_child: I caught a bit of ash and it said "river" on it. Then the word went away. I'm keeping it anyway.
  elif library_saved
    zah_child: I carried a bucket! A small one. A clerk counted all the buckets. Mine was number two thousand and six.
  else
    zah_child: The fountain's got writing on the bottom. If you throw a coin in, you get a wish. And a receipt.

[npc zah_serrak_trader]
name = Tessk, salt-carrier
sprite = char.serrak
face = face.folk.serrak.3
script:
  if library_saved and qas_trial_honour
    zah_serrak_trader: I pulled a sled into your paper-house. It was hot. I liked that part. The Elder says we have now paid what we owed you.
  elif library_burned
    zah_serrak_trader: Your books burned. Our writing blows away each night, and the wind writes more. I am sorry for you. Salt?
  else
    zah_serrak_trader: I carry salt and glass. I do not chat.
    zah_serrak_trader: ...You want to chat. Softskins always do. Our camp is a day south. The Elder does not read letters. You must go there yourself.

[npc zah_inkseller]
name = Dalia of the Black Stall
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.3
script:
  if library_burned
    zah_inkseller: The price of ink is up. So is paper. Every copyist in the country is writing day and night to replace the lost books. I've never sold so much. I wish it was for a better reason.
  elif night
    zah_inkseller: This is midnight black. I'm not really allowed to sell it, so by day I call it "dark grey".
  else
    zah_inkseller: I have black inks made from oak and lamp soot, squid ink from the Murkin, and a blue that the Sylvar make from a flower. They all last. If one washes off within nine days, I'll buy it back.
  choice
    "Let me see the inks."
      shop zah_scriv_shop
    "Not today."

[npc zah_spicer]
name = Soraya
sprite = char.merchant
face = face.folk.merchant.7
script:
  zah_spicer: Cinnamon, saffron, cumin, and these. Don't sniff these. The last man who did lost his moustache.
  if q.mq04 >= 80 and library_saved
    zah_spicer: On the day of the fire I threw all my frost-flasks at the east wall. I didn't charge anyone. Don't tell people, or they'll all want things for free.
  choice
    "Show me the ones I shouldn't sniff."
      shop zah_spice_shop
    "No, thank you."

[npc zah_curio]
name = Old Javad
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  zah_curio: Curiosities! Every one has a story. The story costs extra.
  if night
    zah_curio: After dark I have to tell you one true thing. It's the custom. So: the ring on the left is real, and I do not know what it does. That is why it is cheap.
  choice
    "Let's see."
      shop zah_curio_shop
    "Just looking."
      zah_curio: Look as long as you like. Almost.

[npc zah_teaseller]
name = Bibi Tea
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if q.mq04 == 70 or q.mq04 == 75
    zah_teaseller: Take the urn! Take the whole urn, it's full of water! Go!
  elif library_burned
    zah_teaseller: Sit down. You look tired. Drink that. Nobody pays today.
  else
    zah_teaseller: Sit, sit! My tea is black and very sweet. I've already poured you a glass, so you must drink it.
  choice
    "A glass, please. What else do you have?"
      shop zah_tea_shop
    "Another time."

[npc zah_bookfence]
name = "A dealer in second readings"
sprite = char.thief
face = face.folk.thief.1
script:
  if q.tmr_overdue >= 10 and q.tmr_overdue < 30 and has tmr_overdue_book
    zah_bookfence: (looking at your pack) That book is from Stack Nine. I know the binding. All of Stack Nine went white in the spring, so yours is the only one left. I know a collector in Port Sable who would pay a lot for it.
    zah_bookfence: I'll give you five hundred gold for it now. No forms, no fines, no questions.
    choice
      "It's going back to the Library."
        zah_bookfence: Where anyone can read it for nothing? What a waste. It's your choice.
      "Five hundred. Done."
        take tmr_overdue_book
        gold 500
        rep marginals 3
        rep calligarchy -3
        set tmr_book_sold
        quest tmr_overdue 100
        zah_bookfence: Thank you. The collector will keep it in a locked case. He can't even read it, but it will be safe.
        if party saffi
          saffi: That was the last book of a whole stack, and you SOLD it! I'm not speaking to you. I'm going to not speak to you for days!
      "No. People should be able to read it."
        zah_bookfence: Nobody pays for that. Believe me, I've tried.
  elif library_burned
    zah_bookfence: You'd think I'm getting rich now. Every book I took from the Library is worth ten times more. But I've been carrying them back at night and leaving them on the Keeper's step. Don't tell anyone.
  else
    zah_bookfence: I sell books from the Library. Nobody was reading them. No, I didn't ask first.

# ================================================================ the Great Library

[npc zah_registrar]
name = Registrar Behnam
sprite = char.scholar
face = face.folk.scholar.0
script:
  if q.zah_forms == 20
    zah_registrar: A Certificate of Service for Darius the copyist? From the east room? (He does not need to look anything up.) He worked here for forty-one years and two months. He copied tax rolls, and he never made a blot.
    zah_registrar: He used to hum the same tune all day, for forty-one years. It drove me mad. Now I miss it.
    * He writes the certificate from memory and seals it.
    zah_registrar: You need one more seal, from Window Three at the Bureau. That's the Clerk of Small Pensions. I forget his name. How odd. I never forget a name.
    quest zah_forms 30
  elif q.mq04 == 70 or q.mq04 == 75
    zah_registrar: Full buckets left, empty ones right! Keep going!
  elif library_saved
    zah_registrar: I broke the rules, in public! I have written myself a warning and put it in my file. Then I wrote myself a letter of thanks and put that in too.
  elif library_burned
    zah_registrar: I just stood there. I waited for Window Two until she shouted. I will always be sorry for that. The round desk burned, but I still come to work at eight.
  else
    zah_registrar: You can get tickets, returns and certificates here. One reader at a time, please. Wait your turn.
    zah_registrar: If your book is late, go to the Office of Overdue Accounts. It is north-west of here, beside the Bureau. Don't look at me like that. I don't decide the fines.

[npc zah_reader]
name = Doctor Farrokh
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if library_burned
    zah_reader: I read in that chair for fifty years. I know perhaps forty books by heart. If they send me a fast scribe, I can give those back.
  elif q.mq04 >= 80
    zah_reader: They moved my chair to make room for the bucket line. I asked for it back. They say it is a hero's chair now, and they want to put it in a glass case. I only want to sit in it.
  elif q.mq04 >= 30
    zah_reader: The physician came through here once. He stopped by me and said: "So much to remember. Does your head not ache?" And then it did, a little. It never had before.
  else
    zah_reader: Hush. I began this long history when I was a young man, and I have two pages left. Don't tell me the end.

[npc zah_copyist]
name = Shadi, a copyist
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  if library_saved and qas_copyists_saved
    zah_copyist: You got us out of the east room. I was holding the Third Itinerary and I didn't want to leave it. I know that was stupid. I would do it again.
  elif library_saved
    zah_copyist: We got out of a window in the end. We passed the books out first. My sleeves caught fire, but I'm all right.
  elif library_burned and qas_copyists_saved
    zah_copyist: You got us out. There were twelve of us, and we saved twelve books. I think about that at night. It helps.
  elif library_burned
    zah_copyist: Roya held a door open for us. Now both her hands are bandaged. She was the best copyist in the east room. They say she will hold a pen again, but I don't think they believe it.
  else
    zah_copyist: We copy the old books before the ink fades. I used to be half a year ahead. Now I copy a page, and it goes white while I am still writing.
    zah_copyist: Please don't lean on that. It's still wet.

[npc zah_parviz]
name = Parviz, under-librarian
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.zah_cat == 20 and !library_burned
    zah_parviz: You found her? She's alive? And she won't... wait. Say that again. The books she sleeps on still have their ink?
    zah_parviz: She sleeps on Agricultural Returns. Nobody has opened those books in two hundred years. But she sits on them and looks at them, every day.
    zah_parviz: That's it! The white only takes books that nobody looks at! Keeper! KEEPER! We don't need a physician, we need READERS! Somebody has to look at every shelf, every day!
    * He is already writing names on the back of his hand.
    set zah_watch
    give ink_flask 2
    gold 250
    xp 250
    quest zah_cat 100
    zah_parviz: I'll call it the Readers' Watch. Two people on every floor, day and night. If you hear loud voices in here, that's us, reading to the shelves.
  elif q.mq04 == 70 or q.mq04 == 75
    zah_parviz: Sand! More sand, bay nine!
  elif q.mq04 >= 80 and zah_watch and library_saved
    zah_parviz: The Watch held the lower floors for half an hour before you all came in. And Ibid has a title now. She's Sub-Keeper of Returns. She doesn't seem to care.
  elif q.mq04 >= 80 and library_burned
    zah_parviz: Ibid's all right. She came up the stair by herself, with her tail smoking. She's sitting on the catalogue now, and nobody is allowed to move her.
    if q.zah_cat > 0 and q.zah_cat < 100
      zah_parviz: You went looking for her, before the fire. I haven't forgotten. Here, take this. It was the money for her food.
      gold 100
      quest zah_cat 100
  elif q.zah_cat == 100
    zah_parviz: Two hundred readers have joined the Watch, and more want to. Stack Six hasn't lost a line since we began. The physician's men say we disturb the sick books. Good.
  elif q.zah_cat == 10
    zah_parviz: I think she's on the first floor down. She hunts silverfish. She's grey, with one torn ear. If she's sitting on a book, don't try to take it.
  elif q.mq04 >= 30
    zah_parviz: You have the Calligarch's leave? Then you can go down. Mind the third step. And the wyrms.
    zah_parviz: And... if you see a cat, she's ours. Her name is Ibid. She's grey, with one torn ear. She went down three days ago to hunt silverfish, and I can't leave my post to look for her.
    choice
      "I'll look for her."
        zah_parviz: Thank you. She'll probably scratch you. That's how you'll know it's her.
        quest zah_cat 10
      "A cat? Down there, with the bookwyrms?"
        zah_parviz: You don't know Ibid. I'm more worried about the wyrms. Will you look?
        quest zah_cat 10
      "I have too much to do."
        zah_parviz: Of course. But if you happen to see her...
  else
    zah_parviz: Nobody goes below without the Calligarch's leave. The physician asked for that, and she signed it. I don't like it either. My cat is down there.

[npc zah_cat]
name = Ibid
sprite = char.cat
face = face.folk.cat.2
script:
  if q.zah_cat == 100
    * Ibid now has a cushion, a saucer and a small brass plate that says SUB-KEEPER OF RETURNS. She is asleep on the bare shelf beside them.
  elif q.zah_cat == 20
    * Ibid looks at you, and then goes back to sleep.
  else
    * A grey cat with one torn ear lies on a shelf of old books and looks at you. All the books around her are white. The ones under her are not. You can still read the titles: "Agricultural Returns, Eastern Districts", volumes one to nine.
    choice
      "Pick her up."
        * You lift her one inch. She scratches you and goes back to Volume Four.
      "Look at the books she's lying on."
        * Every title on this part of the shelf still has its ink. All the others are blank. She steps on Volume Six, turns round twice and lies down on it.
      "Sit with her a while."
        * You sit down. After a while she puts one paw on your knee. On the shelf next to you, half a title slowly comes back.
    if party elowen
      elowen: She is looking after them. Do not move her.
    if party saffi
      saffi: It's not the cat. Is it the cat? It can't be the cat. ...I think it's because she LOOKS at them. The white takes things that nobody looks at!
    if q.zah_cat == 10
      quest zah_cat 20
    else
      * She does not want to move. Someone upstairs should hear about this shelf.

[npc zah_mirza]
name = Mirza, cistern-keeper
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if q.zah_requisition == 20 and library_burned
    zah_mirza: Approved. (He reads the seal twice.) Eleven years. It came through after all.
    * He looks up at the ceiling. There is sky in it.
    zah_mirza: I will keep it. They will build another Library one day, and it will need a cistern. This time I will have the paper first.
    gold 200
    xp 250
    quest zah_requisition 100
  elif q.zah_requisition == 20
    zah_mirza: Approved? APPROVED? (He reads the seal twice.) Eleven years! My wife said I would die with that form in my hand.
    zah_mirza: The foundry made the wheel nine years ago. They were only waiting for the paper. I will have it fitted by tonight, if I have to carry it up the stair in my teeth!
    set qas_cistern_fixed
    set qas_knows_cistern
    give draught 3
    gold 200
    xp 250
    rep calligarchy 3
    quest zah_requisition 100
    zah_mirza: There are forty thousand gallons over the stacks, and now we can let them down. I hope to Aumra we never need to. But I will sleep better.
  elif q.mq04 >= 80 and library_saved and qas_cistern_fixed
    zah_mirza: It WORKED! Did you hear it? What a noise! I am going to frame that form and hang it on my wall.
  elif q.mq04 >= 80 and library_burned
    zah_mirza: There were forty thousand gallons right above the fire, and the wheel would not turn. I told them for eleven years. I wish I had been wrong.
    if q.zah_requisition == 10
      zah_mirza: Do you still have my form? Give it here, please. I will send it in again. There will be a new Library one day, and it will need a cistern.
      take zah_requisition_form
      quest zah_requisition 100
  elif q.zah_requisition == 100
    zah_mirza: I go up and oil the wheel every morning. It doesn't need it. I just like to look at it.
  elif q.zah_requisition == 10
    zah_mirza: Go to Window Two, at the Bureau of Seals. He will tell you the form is pending. They say that about everything.
  else
    zah_mirza: You are looking at the ceiling. Good! The Founder built a cistern up there. It holds forty thousand gallons of water, in case of fire. One wheel opens it.
    zah_mirza: But the wheel is cracked. It will break if anyone turns it. I asked for a new one, in bronze, eleven years ago. Every spring I write URGENT on the form again.
    set qas_knows_cistern
    choice
      "Give me the form. I'll take it to the Bureau."
        zah_mirza: You? Thank you! Take it to Window Two. Don't let him send you to Window Four. There is no Window Four.
        give zah_requisition_form
        quest zah_requisition 10
      "Eleven years? Have you tried shouting?"
        zah_mirza: Yes, in the fourth year. They sent me a form to ask for permission to shout. Will you take it for me? They might listen to a stranger.
        give zah_requisition_form
        quest zah_requisition 10
      "I hope you never need it."
        zah_mirza: So do I. But hoping won't put out a fire.

# ================================================================ the Bureau of Seals

[npc zah_clerk_seals]
name = Clerk of Window One
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if q.zah_forms == 10
    zah_clerk_seals: Form Nine-B. Small Pensions, for widows of copyists. (He reads the front and the back.) This is in order. Here is the first seal.
    * He stamps the form very hard.
    zah_clerk_seals: Now you need a Certificate of Service. The man worked for the Library, so ask the Registrar there. After that you need a seal from the Clerk of Small Pensions, at Window Three. Next!
    quest zah_forms 20
  elif q.zah_forms == 30
    zah_clerk_seals: You have two seals. The third comes from Window Three, at the end of this counter. But nobody works there. Nobody ever has.
    zah_clerk_seals: (whispering) And yet somebody dusts it. If I were you, I would look at that desk very closely. I would take a rubbing of it.
  elif q.zah_forms == 40
    zah_clerk_seals: Window Three? Nobody works there. Nobody ever has. But the Nine-B needs its seal. I wrote to Window Three about that. They did not answer.
    zah_clerk_seals: (whispering) If a Nine-B came back to me with three seals on it, I would not ask who stamped it.
  elif q.zah_forms == 100 and zah_forms_stamped
    zah_clerk_seals: I saw a form with three seals, and I wrote it down in my book. That is all I know.
  elif q.mq04 >= 80 and library_burned
    zah_clerk_seals: Window Two "thought about" the counter-order for forty minutes. I timed it. I don't know yet who I should tell.
  else
    zah_clerk_seals: This is Window One. You come here first. Then I send you to Window Two.

[npc zah_clerk_req]
name = Clerk of Window Two
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  if q.zah_requisition == 10
    zah_clerk_req: A valve-wheel, bronze, one. Sent in... dear me. This is one of ours. It is pending.
    zah_clerk_req: It needs a second seal from the Clerk of Small Works. But that office is now part of Small Pensions, at Window Three, and nobody works at Window Three. So it can't go through. It can only wait.
    choice
      "What does it cost to make it go faster?" if gold >= 150
        zah_clerk_req: There is a fee for that. It is one hundred and fifty. I did not invent it. I only collect it.
        gold -150
        * He stamps the form. Eleven years of waiting, and it takes one second.
        quest zah_requisition 20
      "The Calligarch's niece would like it sealed. She's standing here." if saffi_revealed and party saffi
        saffi: Safiya al-Zahir. Hello. Three things. One: this wheel is for putting out a fire in the Library. Two: I'm going to sit on this counter until you seal it. Three: I can sit here for a very long time.
        zah_clerk_req: (he stamps it at once) I'm so sorry, my lady. It was a mistake. It is not pending any more.
        quest zah_requisition 20
      "If the Library burns, whose fault will it be?"
        zah_clerk_req: ...That is not in the rules.
        zah_clerk_req: (He looks at the form. Then he looks at the empty window beside him.) No. But you are right.
        * He seals it. Then he seals it again in the space for Window Three.
        zah_clerk_req: I didn't see anything. I'm good at that.
        rep calligarchy 2
        quest zah_requisition 20
      "I'll come back."
        zah_clerk_req: It will still be here.
  elif q.mq04 == 70 or q.mq04 == 75
    zah_clerk_req: They want a counter-order to put out a legal fire. I'm thinking about it! It isn't simple! You can't just... is that smoke?
  elif q.mq04 >= 80 and library_burned
    zah_clerk_req: I thought about it for forty minutes. It was a difficult order. I was right to think about it. (He has been saying this to everyone for days.) I was right.
  elif q.mq04 >= 80 and library_saved
    zah_clerk_req: I was still thinking about the counter-order when they told me the fire was out. So I closed the file. What a relief.
  else
    zah_clerk_req: This is Window Two. You can get a number here. But you need a number to come to this window. Yes, I know. Someone has complained about it. It is pending.

[script zah_rub_desk]
script:
  * Window Three has a desk, a stool and a dried-up inkwell. There is no dust on the stool. Four screw-holes show where a brass plate used to be. You rub the bare wood there.
  * Grey letters appear under your fingers.
  * "KAVEH. CLERK OF SMALL PENSIONS. THIRTY-ONE YEARS AT THIS WINDOW. HE WAS NEVER KNOWN TO HURRY A WIDOW."
  if !zah_desk_rubbed
    set zah_desk_rubbed
    xp 120
    * The drawer is unlocked. Inside are a seal, an ink pad that is still damp, and half a pistachio cake wrapped in an old form.
    if party corwin
      corwin: Somebody sat here for thirty-one years, and then he was erased, and they all forgot him. But they still dust his stool. They don't know why. Poor man.
  if q.zah_forms == 30
    * The Nine-B needs a seal from this window. Nobody works here, and everyone says nobody ever has.
    quest zah_forms 40
  if q.zah_forms == 40
    choice
      "Stamp the form with Kaveh's seal."
        * You put ink on the seal and stamp the third space. It fits the box exactly. Nobody will be able to tell.
        set zah_forms_stamped
        quest zah_forms 50
      "Leave the seal. The Auditor should know about this."
        * You close the drawer. Across the room, a woman with a ledger is watching you.
      "Not yet."

[npc zah_auditor]
name = Auditor Golnar
sprite = char.noble_f
face = face.folk.noble_f.4
script:
  if q.zah_hand == 10
    zah_auditor: You want to know if I found anything wrong in the Register of Clemency. I think a friend sent you to ask. Sit down.
    zah_auditor: For six years somebody has been signing small pardons. There are about three hundred. A market fine, a debt of five dirhams, a poor widow's rent. They are all in the Calligarch's handwriting, and they are all forged. They are very good, but he makes his dots like a scribe.
    zah_auditor: I found that out on my first morning. On my second I found this.
    * She turns the register round. Beside each forged signature is a second, smaller mark in better ink. It is an N in a ring.
    zah_auditor: That is the Calligarch's own mark. It is on every one. She added it later, sometimes years later. So she knew, and she let them stand.
    zah_auditor: So all three hundred pardons are good. You may tell your friend that I found the register in order.
    quest zah_hand 20
  elif q.zah_forms == 40
    zah_auditor: You were at Window Three. Nobody goes there. I have been in this building for four days, and that desk makes me nervous. I don't know why.
    choice
      "A clerk named Kaveh worked there for thirty-one years. He's been erased."
        zah_auditor: (She does not laugh. She opens the ledger.) Small Pensions has paid nobody for seven months. But the rolls don't say that anyone left. I thought it was a mistake in the numbers.
        zah_auditor: So it was a man. Very well. I will open an inquiry: Kaveh, Clerk, missing. It will take a year. But his name will be on a file, and someone will be paid to look for him.
        zah_auditor: While I do that, nobody may use the window's seal, so the widow's form has to wait. (She takes out her own purse and puts some coins on the Nine-B.) This is her first payment. It comes from me, but tell her it is official.
        set zah_forms_reported
        rep calligarchy 5
        quest zah_forms 50
      "Nothing. I'm looking for a number."
        zah_auditor: Are you? You can get a number at Window Two.
  elif q.zah_forms == 100 and zah_forms_reported
    zah_auditor: The Kaveh inquiry has a number now. It is four hundred and twelve. One of my clerks goes round asking people what they have forgotten. We are learning a lot.
  elif q.mq04 >= 80 and library_burned
    zah_auditor: I am writing a report on the fire. Who signed, who waited, and for how many minutes. Nobody asked me to. I don't think anyone will want to read it.
  elif q.mq04 >= 80
    zah_auditor: She gave an order from a fountain, with no papers at all. I have looked into it carefully. It was the best order anyone gave this year.
  else
    zah_auditor: I check the accounts for the Calligarch. I check everyone's. Please go on with what you were doing.

[npc zah_queuer]
name = Man with number 406
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if library_burned
    zah_queuer: They closed the windows for a day of mourning. Then they opened them again, because you need a permit to mourn. I am number four hundred and six.
  else
    zah_queuer: I'm number four hundred and six. They are serving number eleven. I was eleven once, but I let a woman with a baby go first. The baby has grown up now, and he's in the queue behind me.

[npc zah_queuer2]
name = Shirazi the caravan-factor
sprite = char.merchant
face = face.folk.merchant.2
script:
  if q.tmr_wells == 100 and tmr_wells_truth and !tmr_wells_quiet
    zah_queuer2: Have you heard about Tamar? The spring is failing, and the Warden stood up and SAID so. Nobody ran away. They started digging, and the Serrak are showing them where. I've sent my caravans there twice since. I like to trade with honest people.
  elif q.mq04 >= 80 and library_burned
    zah_queuer2: I want to give forty camel-loads of paper for the rebuilding. They don't have a form for gifts. I am waiting while they make one.
  else
    zah_queuer2: I sell paper and salt all over the country. My camels are quick. The papers are slow. I have a load that has been stuck at Tamar for months.

# ================================================================ the Office of Overdue Accounts

[npc zah_fines_clerk]
name = Clerk of Overdue Accounts
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.2
script:
  if q.tmr_overdue == 10 and has tmr_overdue_book
    zah_fines_clerk: You are bringing a book back? Yourself? Most people send a cousin. Give it to me.
    zah_fines_clerk: "On the Proper Margins of Rivers." It was due... (She runs a finger down a list and stops.) It was due forty years ago last spring. That is fourteen thousand six hundred and ten days. One copper a day, and the fine grows every year...
    * She works it out on an abacus. Then she needs a second abacus. Then she sits back.
    zah_fines_clerk: The fine is more than the whole town of Saltreach is worth. With the salt.
    choice
      "He's an old man in Tamar. He used a date-flower as a bookmark."
        zah_fines_clerk: I'm sorry. The rule is the same for everyone.
      "Then he was right to be frightened."
        zah_fines_clerk: Everyone is frightened of us. It works very well.
      "Look at the shelf-mark first."
        zah_fines_clerk: I always look at the... oh.
    zah_fines_clerk: Stack Nine. Bay Four. (Very quietly.) Stack Nine went white in the spring. All of it.
    zah_fines_clerk: But this book was not on the shelf. It is the only one left from Stack Nine. We still have it because a man was too ashamed to bring it back.
    zah_fines_clerk: I can't fine him for that. I should thank him. Take it to Keeper Yusra in the Great Library. Go now, and be careful with it.
    quest tmr_overdue 20
  elif q.mq04 >= 80 and library_saved
    zah_fines_clerk: The Keeper has cancelled all the fines. People can bring back any book for free. I have nothing to do. I've put the abacuses in order of size.
  elif q.mq04 >= 80 and library_burned
    zah_fines_clerk: Every overdue book was safe at home when the Library burned. That is eleven thousand books. I am writing to everyone who has one. For the first time, my letters begin with "Thank you".
  else
    zah_fines_clerk: This is Overdue Accounts. If you are here to pay, sit down. You will need to. If you want to complain, the forms are on the left.

# ================================================================ inn and shops

[npc zah_innkeeper]
name = Homa of the Folded Page
sprite = char.innkeeper
face = face.folk.innkeeper.5
script:
  if library_burned
    zah_innkeeper: My rooms are full of scribes who came to help copy the books again. They can't pay me yet. You can, I hope. Fifteen for the night.
  elif q.mq04 >= 80
    zah_innkeeper: Lady Safiya's friends are always welcome. You pay the same as everyone, though. Her aunt checks my accounts. Fifteen for the night.
  else
    zah_innkeeper: Welcome to the Folded Page. The sheets are clean. It's fifteen for the night, and you get a receipt.
  choice
    "A room."
      inn 15
    "Does anyone play cards?"
      zah_innkeeper: Yusuf the caravan master is here. He always wants a game of Blot.
      cards yusuf
    "What do people say?"
      if q.mq04 < 30
        zah_innkeeper: They say the Library is sick, and the physician wants to burn part of it. They say the Calligarch hasn't laughed since her niece went north. And they say Khalid will never be beaten.
      elif q.mq04 < 70
        zah_innkeeper: They say the niece is back, with a lamplighter and a crowd of foreigners, and that she went down into the stacks. Nobody has seen the physician lately. I'm glad, but I still lock my door at night.
      elif library_saved
        zah_innkeeper: They talk about Lady Safiya on the fountain. I was there! I'm going to tell that story for the rest of my life.
      else
        zah_innkeeper: Not much, since the fire. The city is very quiet.
    "Nothing."

[npc zah_merchant_guest]
name = Master Aldous of Brindleford
sprite = char.merchant
face = face.folk.merchant.0
script:
  if library_burned
    zah_merchant_guest: I came to sell wool. I stayed to carry bricks. Don't ask me why. I saw the fire, and I wanted to help.
  else
    zah_merchant_guest: Someone else from Caldermark! Thank Aumra. I came to sell forty bales of wool. They want a form for each bale, with the names of the sheep.
    zah_merchant_guest: At home you just shake hands on a deal. Here you have to sign for the handshake.

[npc zah_old_fighter]
name = Rustam One-Ear
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.zah_arena == 100 and !zah_arena_thrown
    zah_old_fighter: You beat him, fair and square! I fought him nineteen times and lost every time. They say he laughed. I think he's been waiting forty years for that.
  elif q.zah_arena == 100
    zah_old_fighter: I've lost to Khalid nineteen times. I know what it looks like when he beats someone, and that wasn't it. They paid you, didn't they? He wanted a real fight.
  else
    zah_old_fighter: I fought Khalid nineteen times and lost nineteen times. Do you know the worst thing about never losing? He can't stop. The city won't let him.

[npc zah_storekeeper]
name = Daoud
sprite = char.merchant
face = face.folk.merchant.1
script:
  if library_burned
    zah_storekeeper: Burn-balm is cheap today. I'm not making money on it. Not now.
  else
    zah_storekeeper: I sell useful things. Bread, balm, tea, salts. I weigh everything in front of you, and I check my weights every month.
  shop zah_general

[npc zah_smith]
name = Tahmasp
sprite = char.smith
face = face.folk.smith.1
script:
  zah_smith: This is good Qasrethi steel, quenched in oil. Every blade has its papers. If it breaks, bring it back.
  shop zah_weapons

[npc zah_armourer]
name = Golshan
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.5
script:
  if party corwin
    zah_armourer: That mail! It's from Caldermark, isn't it? Three people have mended it, and there's rust under the oil. I can see you won't give it up. Have a look at mine anyway.
  else
    zah_armourer: Scale is good for the desert. Mail is heavier. Mages like the quilted robes. They think a ward will stop a spear. It won't, but the quilting might.
  shop zah_armour

[npc zah_scrivener]
name = Master Anvari
sprite = char.mage
face = face.folk.mage.0
script:
  if library_burned
    zah_scrivener: I sell paper and ink for what they cost me, and copyists get their pens for free. I won't make any money this year. I don't mind.
  else
    zah_scrivener: I sell inks, pens and wards. The ink doesn't fade, and the wards work.
    if party saffi and saffi_revealed
      zah_scrivener: Lady Safiya! You still owe me from before you left. For some glass jars, and one ceiling. I just thought I'd mention it.
      saffi: That ceiling was already cracked! I only made it worse.
  shop zah_scriv_shop

[npc zah_apprentice]
name = Pouya, apprentice
sprite = char.child_m
face = face.folk.child_m.1
script:
  if library_saved
    zah_apprentice: Master let me take every fire ward in the shop to the Library! We hung forty of them on the doors. They all broke. He says that's what they're for. He only cried a bit.
  else
    zah_apprentice: I'm learning the Thirty Authorised Hands. They're kinds of handwriting. I can do six. Master says my seventh looks like a spider fell in the ink.

# ================================================================ the Arena

[npc zah_arena_master]
name = Arena Master Bahador
sprite = char.knight
face = face.folk.knight.1
script:
  if q.zah_arena == 0
    zah_arena_master: Welcome to the Arena of the Ledger. Nobody dies here. You fight until one side has to stop. Then the bone-setter patches you up, and the clerk writes it down. There are five bouts on the ladder. After that you fight Khalid.
    zah_arena_master: You win money for every bout, and more each time. If you lose, you can try again. Will you sign?
    choice
      "I'll sign."
        zah_arena_master: Read it first. ...Good. Speak to me when you want your first bout.
        quest zah_arena 10
      "What's Khalid like?"
        zah_arena_master: He's tired. Don't let it fool you. He's been tired for ten years, and nobody has beaten him yet.
      "Not today."
        zah_arena_master: Come back any time. Khalid isn't going anywhere.
  elif q.zah_arena == 10
    choice
      "I'm ready for the next bout."
        run zah_arena_bout
      "Not yet."
        zah_arena_master: Then rest. See the bone-setter if you're hurt.
  elif q.zah_arena == 20
    choice
      "I'm ready for Khalid."
        run zah_arena_final
      "Not yet."
        zah_arena_master: Take your time.
  elif zah_arena_thrown
    zah_arena_master: Khalid's record stands. The clerk has written it down. But I saw you slip, and I know what a real slip looks like.
  else
    zah_arena_master: For forty years there was nothing on the page for Khalid's losses. Now there is one line, in red. People come to look at it. I charge a copper.

[script zah_arena_bout]
script:
  if zah_rank == 0
    zah_arena_master: First bout. Two Jackal Raiders. We caught them on the south road, and this is their punishment.
    battle jackal_raider jackal_raider nolose
    if won
      gold 80
  elif zah_rank == 1
    zah_arena_master: Second bout. Two dune scorpions and a dust devil. The beast-master swears it's trained.
    battle dune_scorpion dune_scorpion dust_devil nolose
    if won
      gold 120
  elif zah_rank == 2
    zah_arena_master: Third bout. Two glass serpents, and a thing that followed them in from the dunes. We don't know what it is.
    battle glass_serpent glass_serpent sand_wraith nolose
    if won
      gold 160
  elif zah_rank == 3
    zah_arena_master: Fourth bout. Two Serrak exiles who asked to fight, and a paper golem. The Bureau made it from old tax books. The edges are sharp.
    battle paper_golem serrak_exile serrak_exile nolose
    if won
      gold 220
  else
    zah_arena_master: Fifth bout. A stone guardian from an old tomb, and a monster made of ink. It came out of our old scorebooks one night, and it's been angry ever since.
    battle mirror_guardian ink_elemental nolose
    if won
      gold 300
  if won
    add zah_rank 1
    xp 150
    heal
    if zah_rank >= 5
      zah_arena_master: That's five wins. It's in the ledger. Only Khalid is left.
      scene near zah_khalid
      * A very big old man looks you up and down.
      zah_khalid: You. I want a word. Quietly, or they'll start betting on it.
      zah_khalid: Don't hold back. I've waited forty years for someone who won't. Don't you dare go easy on me.
      quest zah_arena 20
    else
      zah_arena_master: You won. It's in the ledger. The bone-setter has patched you up. Come back when you want the next bout.
  else
    heal
    zah_arena_master: You lost. It's only in pencil, so you can still win and change it. The bone-setter has patched you up. Come back when you're ready.

[script zah_arena_final]
script:
  scene hero 7,10
  scene face hero 7,7
  * There are people on every side. Khalid the Unblotted has a scimitar in each hand.
  zah_khalid: Forty years, and eleven hundred fights. Do you know what I wanted to be? A baker. My father had an oven. Then I won once, and they wrote it down.
  zah_khalid: Now then. Fight me properly.
  choice
    "I will."
      battle arena_champion nolose
      if won
        scene fall zah_khalid
        * The Arena is silent. Then Khalid begins to laugh, and the whole crowd cheers.
        zah_khalid: THERE it is! Write it down! In red! Khalid the Blotted! Oh, that's better.
        scene rise zah_khalid
        zah_khalid: Here, take my left sword. I don't need two any more. I'm going to open a bakery. Come by for some bread. It'll be bad at first.
        give zah_unblotted_blade
        gold 600
        xp 800
        rep lodge 5
        quest zah_arena 100
      else
        heal
        scene hero 4,13
        scene cross zah_khalid 5,12 5,12
        * You wake up beside the bone-setter. Khalid is sitting with you, peeling an orange.
        zah_khalid: That was close. No, it wasn't. I'm being kind. But you didn't hold back, and I thank you for that. Try again when you can. I'll be here.
    "(Take the bookmaker's gold: slip in the third exchange.)" if zah_bribe_offered
      * You fight two good exchanges. In the third you slip on the sand, just as you were told to. Khalid taps your shoulder with his sword. The crowd roars, and the clerk writes it down.
      * Khalid does not raise his arms. He stands looking down at you.
      zah_khalid: (quietly) How much did they pay you? No, don't tell me. I hope it was a lot.
      zah_khalid: Forty-one years, then. Get up. Bow to them. They've paid.
      gold 500
      set zah_arena_thrown
      rep marginals 2
      quest zah_arena 100
    "Not yet."
      zah_khalid: No? Come back when you're ready, then.

[npc zah_khalid]
name = Khalid the Unblotted
sprite = char.knight
face = face.folk.knight.2
script:
  if q.zah_arena == 100 and zah_arena_thrown
    zah_khalid: You again. I have nothing to say to you. I'll be here for another year.
  elif q.zah_arena == 100
    if q.mq04 >= 80 and library_saved
      zah_khalid: I carried barrels at the fire till my back gave out. It felt good. Everyone at the bakery calls me Khalid the Blotted. I've had it painted over the oven.
    else
      zah_khalid: Khalid the Blotted. Go on, say it. I love to hear it. These days I only come here to sit in the cheap seats and shout.
  elif q.zah_arena == 20
    zah_khalid: Speak to the Master when you're ready. And remember what I asked.
  else
    zah_khalid: Forty years, and I've never lost. People come to look at me, but nobody talks to me.

[npc zah_spectator]
name = Mitra, a regular
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if q.zah_arena == 100 and !zah_arena_thrown
    zah_spectator: My late husband always bet that Khalid would lose one day. I always bet that he wouldn't. So my husband won in the end! I put the money on his grave.
  else
    zah_spectator: I've come here every week for thirty years. I knit a row for every fight. My scarf would go twice round the palace.

[npc zah_arena_healer]
name = Bone-setter Zari
sprite = char.priest
face = face.folk.priest.4
script:
  zah_arena_healer: Sit. Follow my finger. How many clerks can you see? Good. You'll live.
  heal
  zah_arena_healer: There. You don't have to pay. Next time, please bleed on the sand and not on my floor.

# ================================================================ the temple

[npc zah_priest]
name = Mother Parvaneh
sprite = char.priest
face = face.folk.priest.7
script:
  if library_burned
    zah_priest: Aumra made things by naming them. People ask me if a thing is gone for ever when its name is lost. I tell them to say the name aloud, every day. Start with what you lost.
  elif q.mq04 >= 40
    zah_priest: The physician came here once. He sat on the third bench. He did not pray. He just watched the others. I should have guessed then what he was.
  else
    zah_priest: This is the House of the Open Eye. Aumra asks us to do one thing: to see what is there. It is harder than it sounds.
    zah_priest: Look at the man on the west benches. The court physician took away his grief. Look at him, and tell me if you think he is better.

[npc zah_cured]
name = A calm man
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if q.mq04 >= 80
    zah_cured: There was smoke. People ran about. I watched from the step. I felt that I should be upset, but I wasn't. It was a nice day.
  else
    zah_cured: Good day. Is it? I think it is. They tell me I had a daughter. The physician held a little smoke under my nose, and now I don't remember her. It is very peaceful.
    zah_cured: My wife cries at me. I pat her hand. I don't know what else to do. Brother Sallow says I am his best patient.
    if party elowen
      elowen: I have seen this before, in my own mother. I hoped I would never see it again.
    if party corwin
      corwin: (turning away) I've seen men come back from battles looking like that. We didn't call it cured.

[npc zah_mourner]
name = Ziba
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.4
script:
  if q.mq04 >= 80
    zah_mourner: He still doesn't know her name. But yesterday he stood by her little bed with his hand on the rail, till the soup was cold. I didn't say anything. I don't know if he's getting better. But he stood there.
  else
    zah_mourner: That's my husband on the west bench. Our little girl died of a fever this winter. He couldn't sleep, so I asked the physician to help him. I ASKED.
    zah_mourner: Now I've lost them both, and one of them sits there smiling at me. Don't let that priest near anyone you love.

# ================================================================ the bazaar tent

[npc zah_shirin]
name = Madam Shirin
sprite = char.elder_f
face = face.folk.elder_f.5
script:
  if zah_shirin_read
    zah_shirin: No. I told you. I can't read you, and I don't want to try again. Go away, please. You're bad for business.
  else
    zah_shirin: Sit. Give me the hand you write with. I read the Margin. That is where everyone's life is written before they are born. I can see it as clearly as a shop sign.
    * She takes your hand and looks at it. She turns it over. She looks at the wall behind you, and then at you.
    zah_shirin: ...There is nothing there. Only an empty space, the shape of a person. I have done this for forty years. I have never seen anyone left out.
    choice
      "What does that mean?"
        zah_shirin: It means I can't tell you your future. Nobody can. I would be frightened. You don't look frightened.
      "I get that a lot."
        zah_shirin: Do you? And you just sit there! Everyone else in this bazaar has a life that is already written. In your place I would go and buy a hat.
      "Keep it to yourself."
        zah_shirin: Who would I tell? They would take away my licence.
    zah_shirin: You don't have to pay. I didn't read anything. Take this, and please don't come back. You make my cards go quiet.
    give lucky_coin
    set zah_shirin_read
    if party saffi
      saffi: Margin-reading isn't real magic. ...She's right, though. Hesper said the same thing about you, and I checked.

# ================================================================ Form Nine-B

[npc zah_marjan]
name = Marjan
sprite = char.elder_f
face = face.folk.elder_f.2
script:
  if q.zah_forms == 0
    zah_marjan: You are strangers, so I can ask you. Everyone I know has already said no.
    zah_marjan: My husband Darius copied books for the Library for forty-one years. He died this winter, at his desk. I should get a pension. But I need three seals on Form Nine-B, from three different desks, and I can't walk that far. The desks are only open two days a month.
    choice
      "Give me the form. I'll get the seals."
        zah_marjan: Thank you! You may be sorry you offered. Here it is. Start at Window One of the Bureau.
        give zah_form_9b
        quest zah_forms 10
      "Three seals? That sounds easy."
        zah_marjan: (she laughs until she has to sit down) Oh, my dear. I needed that. Here. Start at Window One of the Bureau.
        give zah_form_9b
        quest zah_forms 10
      "I'm sorry. Not now."
        zah_marjan: That's all right. I'm used to it.
  elif q.zah_forms == 50 and zah_forms_stamped
    zah_marjan: Three seals! (She holds the form in both hands.) The First Seal, the Certificate, and Small Pensions. I won't ask how you did it.
    zah_marjan: Darius would want you to have his pen. He used it for forty-one years. I can't write well enough for it. Somebody should use it.
    take zah_form_9b
    give zah_darius_pen
    gold 150
    xp 300
    quest zah_forms 100
  elif q.zah_forms == 50
    zah_marjan: An inquiry. And the Auditor paid me herself... and there was a clerk at the third window? Kaveh? No. I can't remember him. But I do remember that somebody at that window was always kind to me.
    zah_marjan: Then I can wait a year. I'm glad someone is looking for him. Here, this is Darius's pen. No, take it. I want someone to use it.
    take zah_form_9b
    give zah_darius_pen
    gold 300
    xp 300
    quest zah_forms 100
  elif q.zah_forms == 100
    if library_burned
      zah_marjan: The rolls Darius copied are all burned. But the tax office still has some of his copies. They let me hold one. There isn't a single blot on it.
    else
      zah_marjan: I bought a chair with the first payment. A good one, with arms. I sit in it and do nothing at all. Darius would be shocked.
  else
    zah_marjan: Any luck? No, don't tell me how many windows are left. I'd rather not know.

[npc zah_marjan_son]
name = Sina
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if q.zah_forms == 100
    zah_marjan_son: You did in a week what I couldn't do in four months. Thank you. I've stopped dreaming about queues.
  elif q.mq04 >= 80 and library_burned
    zah_marjan_son: Father's desk burned. I'm glad he wasn't here to see it.
  else
    zah_marjan_son: I drive a salt-cart to Saltreach and back. I'm only home two days a month. The windows are always closed on those days.

# ================================================================ The Missing Verse

[npc zah_poet]
name = Omid the poet
sprite = char.bard
face = face.folk.bard.1
script:
  if q.hq_page == 20
    zah_poet: You found it! You didn't read it, did you?
    choice
      "It's the best thing I've read in years."
        zah_poet: Truly? ...Would you say that again, slowly?
      "I read it. The third line doesn't rhyme."
        zah_poet: It isn't SUPPOSED to rhyme! ...Does it not rhyme? Oh no.
    take hq_page
    zah_poet: A poet has no money. But my mother sells medicine.
    give salve 3
    xp 500
    quest hq_page 100
    end
  if q.zah_verse == 0
    zah_poet: "City of scrolls, where even the sparrows are lettered..." Do you know it? It's my Ode. It has seven verses. All the children have to learn it, poor things.
    zah_poet: Seven verses, but I only know six. One, two, three, then five, six, seven. The fourth is missing. I wrote it, and I can't remember it. Nobody else can either. They don't even notice.
    zah_poet: When I was a student I scratched the whole Ode into a wall, down in the lower stacks. I was in love with... with the Library, I suppose. If the wall is still there, the fourth verse is on it.
    choice
      "If I'm down there, I'll look."
        zah_poet: I think it's on the second floor down. You'll have to take a rubbing. I didn't cut the letters very deep.
        quest zah_verse 10
      "You could write a new fourth verse."
        zah_poet: I've tried. I can't do it. Will you look for the old one?
        quest zah_verse 10
      "I don't have time for poems."
        zah_poet: No, I suppose not. Mind the pigeons.
  elif q.zah_verse == 10
    zah_poet: Verse three, and then verse five. I've started to dream about the fourth. I can hear the rhythm, but not the words.
  elif q.zah_verse == 20
    zah_poet: You found the wall? Is it still there? And the fourth verse... You have it. I can see it in your face.
    choice
      "Read him the verse."
        * "Ten thousand scrolls, and one I could not read: the way she turned a page. Let scholars heed. Laila, who shelved the stars in Stack Nineteen, was all the Library I have ever seen."
        zah_poet: ...Laila.
        zah_poet: I don't know anyone called Laila. (He puts his hand on his chest.) But there are two cups on my table. I put out two cups every morning, and I never asked myself why.
        zah_poet: I don't remember her. I'm crying, and I don't know who for. Read it again, please. Slowly.
        zah_poet: Seven verses. I'll say them all here at this fountain every evening, with the fourth one. Somebody should know her name, even if I don't.
        if party elowen
          elowen: That was well done. It hurt him, but he had a right to know. If I ever forget someone, please tell me too.
        set zah_verse_true
        give seed_will
        gold 200
        xp 350
        quest zah_verse 100
      "(Lie.) The fourth verse was worn away. I'm sorry."
        zah_poet: Worn away. Ah. Well, it's damp down there. (He lets out a long breath.) Do you know, I'm almost glad. I was a little afraid of it. I don't know why.
        zah_poet: Then I'll write a new one. Something cheerful, about the fountain perhaps. Here, take this for your trouble. I'm sorry you went all that way for nothing.
        if party elowen
          elowen: (when he can't hear you) Laila is still erased, and he will never know. I will still walk with you. But that was not kind.
        if party saffi
          saffi: (quietly) I'd have wanted to know. I think. ...No. I'd have wanted to know.
        gold 300
        xp 150
        quest zah_verse 100
  elif zah_verse_true
    zah_poet: "...Laila, who shelved the stars in Stack Nineteen." Yesterday a woman told me she knew a Laila at the Library. She was small and quick, and she had a loud laugh. I wrote that down. I'm asking everyone about her.
  else
    zah_poet: My new fourth verse is about the fountain. People like it. I still put out two cups in the morning. It's just a habit, I think.

[script zah_rub_verse]
script:
  * There is a bare piece of wall between two bays. Someone has scratched letters into it with a penknife. You take a rubbing.
  * It is the Ode to Zahirat, in neat writing. Verse one, two, three. Then comes a fourth verse, the one that everyone leaves out:
  * "TEN THOUSAND SCROLLS, AND ONE I COULD NOT READ: THE WAY SHE TURNED A PAGE. LET SCHOLARS HEED. LAILA, WHO SHELVED THE STARS IN STACK NINETEEN, WAS ALL THE LIBRARY I HAVE EVER SEEN."
  * Below it, in smaller writing, someone else has added: "Vain boy. Yes. L."
  if q.zah_verse == 10
    quest zah_verse 20
  elif !zah_verse_seen
    * Nobody ever says this verse. Someone upstairs must be missing it.
  set zah_verse_seen

[npc zah_poet_servant]
name = Old Nasim
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if zah_verse_true
    zah_poet_servant: He came home and asked me who Laila was. I've worked here for forty years, and I couldn't tell him. But I looked in the cupboard, and there are two of everything. We both stood there and looked at the pillowcases.
  else
    zah_poet_servant: I keep house for the poet. He's always at the fountain. Every morning I lay the table for two, because he tells me to. I don't know who the second cup is for.

[script zah_rub_chair]
script:
  * The table is laid for two. There are two cups, two plates and two chairs. One chair is worn and the other is not. You rub the back of the unworn one, where the varnish is pale.
  * Very small grey letters appear, scratched with a hairpin: "L. sat here. He will say it was his idea to marry. It was not."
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
    zah_underscribe: (whispering, without looking up) You are foreigners, so you won't tell anyone here. I have to tell somebody, or I will be sick on the carpet.
    zah_underscribe: I write out the Calligarch's papers for her, so I have learned her handwriting. Six years ago a widow was fined four dirhams for selling figs without a licence. She could not pay. A pardon would have taken a year.
    zah_underscribe: So I signed one myself, in the Calligarch's handwriting. Then I signed another. In six years I have forged three hundred pardons, all for tiny sums. And this week Auditor Golnar is at the Bureau, reading every one of them.
    choice
      "I'll find out what she knows."
        zah_underscribe: Thank you. Don't lie to her. She will know.
        quest zah_hand 10
      "You forged three hundred pardons? And you're still working?"
        zah_underscribe: I have a tax roll to finish. If they hang me, I want to finish it first. Will you ask her?
        quest zah_hand 10
      "That's between you and your Calligarch."
        zah_underscribe: Yes. That is what I'm afraid of.
  elif q.zah_hand == 10
    zah_underscribe: The Auditor is at the Bureau, in the north-west of the city. Please don't look as if I sent you.
  elif q.zah_hand == 20
    zah_underscribe: Well? What did she say? Tell me!
    choice
      "The Calligarch knew. She put her own mark on every one, for years."
        zah_underscribe: (he stops writing, and a blot spreads across the tax roll) ...She read them. She read my forgeries. And she...
        zah_underscribe: I was afraid of her for six years. And all that time she knew, and she was helping me.
        zah_underscribe: I'll go on, but I'll sign my own name. I'll put the small pardons on top of her papers with a note: "Kourosh, under-scribe, recommends." I think I know what she will do.
        set zah_hand_true
        give ring_will
        xp 350
        rep calligarchy 5
        quest zah_hand 100
      "The Auditor found the register in order. You should stop now."
        zah_underscribe: In order? In ORDER? But she sees everything... (He lets out a long breath.) Then I am very lucky. And I will stop. I will. There is a fig-seller on the list for next month, but I will stop.
        * You don't think he will stop.
        give gemstone
        xp 200
        quest zah_hand 100
  elif q.zah_hand == 100 and zah_hand_true
    if q.mq04 >= 80
      zah_underscribe: The Calligarch knew that burning the Library was wrong too. She waited for someone else to stop it. I love her, but I'm going to tell her that one day. In writing.
    else
      zah_underscribe: "Kourosh, under-scribe, recommends." I sent her eleven this week, and she sealed them all. On one of them she wrote: "Dot from the fingers, not the wrist."
  elif q.zah_hand == 100
    zah_underscribe: I have stopped. Almost. I just had to help the fig-seller.
  elif q.mq04 < 30
    zah_underscribe: (copying, without looking up) You may not speak to the Calligarch from this side of the hall.
  else
    zah_underscribe: (copying) I have a tax roll to finish.

# ================================================================ the cistern-keeper's house

[npc zah_laleh]
name = Laleh
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if qas_cistern_fixed and library_saved
    zah_laleh: My husband has talked about that wheel for years. At breakfast. In his sleep. And then it saved the Library! Now he'll never stop, and this time he's RIGHT.
  elif library_burned
    zah_laleh: He sits and looks at his hands. He says: I told them. Then he says: I should have told them louder. I don't know what to say to him.
  elif qas_cistern_fixed
    zah_laleh: You're the ones who got his form through! Mirza came home and danced. With his bad knees! I've hidden the good plates.
  else
    zah_laleh: Are you looking for my husband? He's at the Library, staring at the ceiling. He's been worrying about it for eleven years. I asked him what he'll do if they ever give him his wheel. He said: "Worry about the pipe."

# ================================================================ rubbings

[script zah_rub_wall]
script:
  * This is the city wall, in the corner of the water-garden. The whitewash is thin here. You take a rubbing, and tall, graceful letters appear. The stones are older than the wall. This is not Qasrethi writing.
  * "...AND WE OF ASTERANE SET THIS WELL-HOUSE HERE, THAT THE DESERT MIGHT READ ITSELF IN WATER. WE WHO NEED NOT DRINK. REMEMBER US KINDLY, YOU WHO MUST."
  if !zah_wall_seen
    set zah_wall_seen
    xp 150
    if party saffi
      saffi: That's not in any history book! They always told us that the Founder struck the rock and water came out. But there was already a well here, and the people of Asterane built it. ...We took it, and we never said thank you.

# ================================================================ the day of the fire

[npc zah_watch_fire_a]
name = A clerk of the Library
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.mq04 == 70
    zah_watch_fire_a: It's a legal fire. There's a seal on it. We can't.
  else
    zah_watch_fire_a: Full ones left! Mind your feet!

[npc zah_watch_fire_b]
name = A reader
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.3
script:
  if q.mq04 == 70
    zah_watch_fire_b: I was on the last chapter.
  else
    zah_watch_fire_b: Next bucket! Next!

[npc zah_watch_fire_c]
name = A copyist
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  if q.mq04 == 70
    zah_watch_fire_c: The east room has gone up. There are people in there!
  else
    zah_watch_fire_c: Don't stop, it's hotter if you stop.

[npc zah_watch_fire_d]
name = A door clerk
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if q.mq04 == 70
    zah_watch_fire_d: Somebody has gone to ask at Window Two.
  else
    zah_watch_fire_d: I've got a bucket. It has a hole in it. I'm running faster.

[npc zah_watch_fire_guard]
name = Inkguard
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.2
script:
  zah_watch_fire_guard: Stand back, please.

[npc zah_watch_fire_sled]
name = A Serrak with a sand-sled
sprite = char.serrak
face = face.folk.serrak.3
script:
  zah_watch_fire_sled: Sand. Move.

[npc zah_watch_copyist_a]
name = A young copyist
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.1
script:
  zah_watch_copyist_a: Take the books first!

[npc zah_watch_copyist_b]
name = A young copyist
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  zah_watch_copyist_b: I can't feel my eyebrows.

[npc zah_cat_above]
name = Ibid
sprite = char.cat
face = face.folk.cat.2
script:
  * Ibid is asleep on the catalogue. The end of her tail is singed.

[npc zah_watch_reader]
name = A reader of the Watch
sprite = char.scholar
face = face.folk.scholar.4
script:
  zah_watch_reader: (loudly, to a shelf) "Barley, eastern districts. The harvest was poor. Barley, western districts. The harvest was also poor."
