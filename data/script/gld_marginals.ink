# The Marginals: three dens, ten jobs, and the question of who signs with an asterisk.

# ================================================================ Highcalder: Loose Leaves

[npc gld_ibid]
name = Ibid Crane
sprite = char.scholar
face = face.folk.scholar.1
script:
  if !gld_met_ibid
    set gld_met_ibid
    gld_ibid: The shop is at the front. This is the back room. Did someone send you, or did you open the wrong door?
    gld_ibid: My name is Crane, but they call me Ibid. It is a bookish word for "same as before". I hate to say a thing twice. This is Loose Leaves. We bind books here. We also do other work.
  elif hesper_erased
    gld_ibid: There is fighting in the city, and I am hiding forty-one people in my cellar. The Redactors would erase them. This is what the Marginals are for.
  elif gld_footnote_known
    gld_ibid: You have met the Footnote. No, do not tell me who it is. I have run this den for sixteen years without knowing, and I feel safer that way.
  elif gld_marginal
    gld_ibid: {wren}. Please close the door. Some of these papers are secret.
  else
    gld_ibid: Still here? If you want a book bound, go to the front. If you want something else, it costs more.
  choice
    "Is there a job?"
      run gld_jobs_hcl
    "What have you to sell?" if gld_marginal
      gld_ibid: Odds and ends. The prices are marked. Please do not ask where any of it came from.
      shop gld_shop_fence_hcl
    "Who are the Marginals?"
      gld_ibid: We are the thieves' guild. A page has its text in the middle and an empty margin round the edge. Kings and rich men are the text. Poor people live in the margin, and so do we.
      gld_ibid: We have three rules. One: we steal from the rich, never from the poor. Two: every take is split in thirds. One third for whoever did the job, one for the den, and one for the poor. Three: the first coin goes to Nix, god of thieves. Drop it in a puddle.
      gld_ibid: Our leader is called the Footnote. Nobody knows who that is. Orders come on a slip of paper, signed with an asterisk, a little star. We do what the slip says. It has never been wrong.
    "Nothing."

[script gld_jobs_hcl]
script:
  if q.gld_t01 == 0
    gld_ibid: You want to join? Then here is your first job.
    gld_ibid: A man called Gant is taking money from the stalls in the Low Wards. He says it is for "the Chancellor's lamp-tax". There is no such tax. He has a cudgel, and a little black book of who has paid.
    gld_ibid: I want that book. How you get it is up to you. He drinks at the Tun and Gavel, by the wall. Look for the ugly hat.
    quest gld_t01 10
  elif q.gld_t01 == 10
    run gld_till_dark
    scene visit gld_job_tun A
    scene hero 10,7
    * This is the Tun and Gavel. That is an ugly hat, all right. Gant has the book open at the corner table and is ticking off names. A very big friend sits next to him.
    choice
      "Buy him drinks until he falls asleep. (30 gold)" if gold >= 30
        gold -30
        time 120
        scene fall gld_gant
        * It took four rounds of drinks and a song about a goose. You put the book in your coat. His big friend is crying about his mother and does not notice.
        set gld_gant_quiet
        quest gld_t01 20
      "Brush past him and pick up the book."
        if rand < 55 or party nib
          scene hero 11,3
          scene hero 10,7
          * You have the book. Nobody has noticed.
          if party nib
            nib: Nib did that! The big one's hand was only there to hide Nib. It was a GOOD hand for hiding behind.
          set gld_gant_quiet
          quest gld_t01 20
        else
          scene hero 11,3
          * You take hold of the book, and Gant grabs your wrist. He is faster than he looks.
          battle toll_bully toll_bully
          if won
            scene fall gld_gant
            scene fall gld_gant_friend
            * You have the book. Everyone in the Tun and Gavel is looking at you. Somebody at the back claps.
            quest gld_t01 20
      "Punch him. There is no lamp-tax."
        scene hero 11,3
        battle toll_bully toll_bully
        if won
          scene fall gld_gant
          scene fall gld_gant_friend
          * You take the book out of his coat.
          quest gld_t01 20
      "Not tonight."
    scene back
  elif q.gld_t01 == 20
    gld_ibid: Let me see. ... Forty-three names. Cobblers, a pie-woman, two laundresses, a man who sells nails. And here is what each of them paid.
    if gld_gant_quiet
      gld_ibid: And nobody saw you. He will think he lost it. All forty-three will get their money back in an envelope, out of Gant's own strongbox. Keel is dealing with that.
    else
      gld_ibid: That was noisy. He will know it was taken. Well, let him. All forty-three will get their money back in an envelope, out of Gant's own strongbox.
    gld_ibid: You are one of us now. Mind the wet glue.
    set gld_marginal
    rep marginals 5
    gold 60
    give knife_2
    give smoke_bomb 2
    xp 200
    quest gld_t01 100
    * A slip of paper is lying on the table by the violets. Nobody saw who put it there. It says: "*Good. See below." There is nothing below. The five points of the asterisk are rounded, like petals.
  elif q.gld_t02 == 0
    gld_ibid: A slip came. "*The poet. Get his poem back. See note." The note is longer than the order. It always is.
    gld_ibid: A young man named Alaric Fenwick sold his only poem to Hobday and Daughter, Printers, for a pint of beer. Now he is sober and wants it back. Hobday will not sell. It is in her desk on Binders' Row, and she has two inkhounds to guard it.
    quest gld_t02 10
  elif q.gld_t02 == 10
    run gld_till_dark
    scene visit gld_job_row A
    scene hero 9,5
    * Hobday and Daughter. Through the keyhole you see a desk with a drawer. Two black inkhounds are asleep on the floor, dripping ink.
    choice
      "Climb in through the window. Fight the dogs."
        scene visit gld_job_print A
        scene hero 8,10
        battle inkhound inkhound
        if won
          scene hide gld_dog_a
          scene hide gld_dog_b
          scene hero 8,4
          * The drawer is not locked. Inside is the poem, tied with ribbon. It is four hundred lines long.
          give gld_poem
          quest gld_t02 20
      "Knock, and ask Mistress Hobday for it."
        scene hero 9,6
        scene here gld_hobday 9,5
        "Mistress Hobday": The ode? You WANT the ode? Wait there.
        scene hide gld_hobday
        scene wait 6
        scene here gld_hobday 9,5
        * She is in her nightcap. She puts a roll of paper in your hand.
        "Mistress Hobday": Read it before you do anything with it. That's all I ask.
        scene hide gld_hobday
        give gld_poem
        set gld_hobday_asked
        quest gld_t02 20
      "Come back later."
    scene back
  elif q.gld_t02 == 20
    * You have read the whole poem. It compares the moon to a cheese, a coin, a mother and a turnip. In line three hundred the poet asks the moon why it will not answer him. It is a very bad poem.
    gld_ibid: You have read it. I can tell from your face. Hobday did not buy it to print it. She bought it so that nobody would laugh at him. She knew his mother. It was a kind thing to do.
    gld_ibid: The slip says: "*Either ending will do." So you decide. Fenwick is waiting in the front shop.
    choice
      "Give it back to him. It's his."
        take gld_poem
        gld_ibid: Then he will pay to print it himself, and people will laugh. Perhaps he will learn to write better. Nix likes a brave fool.
        set gld_poem_returned
      "Tell him the Crown banned it. Too dangerous to print."
        take gld_poem
        gld_ibid: Oh, that is wicked. He will tell that story for forty years. I shall put the poem back in Hobday's drawer myself. The Footnote's note says this ending is funnier, and I agree.
      "I'll keep it myself."
        gld_ibid: Really? It is the only copy. I shall tell him it was lost in a fire. He will like that.
    gold 80
    give seed_luck
    rep marginals 3
    xp 260
    quest gld_t02 100
  elif q.gld_t03 == 0
    gld_ibid: A slip. "*Crale's weights. Not his money. Only his weights."
    gld_ibid: Osbert Crale sells corn in the Lanternmarket. His pound weighs only fourteen ounces, so he cheats everyone. Nobody can prove it. He keeps the false weights under the counter, and shows true ones to the inspector.
    gld_ibid: Keel has made a set that looks like the false ones but weighs true. Go in tonight and swap them. Tomorrow Crale will give everyone a fair pound, and his own count will come out wrong. He has two night guards. They are only hired, so do not be too hard on them.
    quest gld_t03 10
  elif q.gld_t03 == 10
    run gld_till_dark
    scene visit gld_job_crale A
    * Crale's warehouse. Two guards are playing cards on a barrel. They have not looked up.
    scene hero 9,9
    battle road_bandit bandit_archer
    if won
      scene hide gld_guard_a
      scene hide gld_guard_b
      scene hero 5,5
      * Under the counter is a box with seven brass weights, each a little too light. You take them out and put Keel's weights in their places. They look just the same.
      * Next to the box is Crale's strongbox. The lock is a simple kind. Osric used to open one like it with a lamp-hook when he had lost the key.
      choice
        "The job is the weights. Leave the box."
          * You leave it alone.
        "Open it. He stole every coin in there." 
          pick 1
          if won
            gold 200
            set gld_took_crale
          else
            * Somebody is coming down the street with a lantern. You leave the box.
      quest gld_t03 20
    scene back
  elif q.gld_t03 == 20
    gld_ibid: It worked. By noon Crale's count was eleven sacks short, and he was shouting at his clerk. By four the Market Reeve had found both sets of weights. A good day.
    if gld_took_crale
      * The slip on the table says: "*I can count too." Under it are two violets and a sum: 200, less a third, less a third. The last third is underlined.
      gld_ibid: Ah. You opened the strongbox. The order said not his money. I will take the two thirds now, please. The Footnote will not punish you. But the Footnote always knows.
      gold -133
      rep marginals 1
    else
      * The slip on the table says: "*You left the box. Noted." A pressed violet is stuck under the word "Noted".
      rep marginals 4
      give seed_luck
    gold 120
    give light_3
    xp 340
    quest gld_t03 100
  elif q.gld_t04 == 0
    gld_ibid: Now, a bigger job. The slip says: "*The Chancellery laundry. Thursday's cart. The parcel that is not linen."
    if pryce_exposed
      gld_ibid: Yes, the Chancellor is gone. But his laundry cart still runs on Thursdays, and it has guards. Whose laundry is it now?
    else
      gld_ibid: Chancellor Pryce sends his laundry out by cart on Thursdays. Lately the cart has guards. Nobody guards shirts.
    gld_ibid: It comes down Tanners' Hill at dusk. Stop it, find the parcel, and bring me what is in it. Leave the shirts.
    quest gld_t04 10
  elif q.gld_t04 == 10
    run gld_till_dark
    scene visit gld_job_hill A
    * You wait behind the crates on Tanners' Hill.
    scene here gld_cart_horse 8,1
    scene here gld_carter 7,1
    scene walk gld_cart_horse 8,6
    scene walk gld_carter 7,6
    scene foes 8,8 redactor_acolyte redactor_acolyte toll_bully
    * That is the laundry cart. One of its guards has an ugly hat. The other two have hoods, and there is something pale under them.
    scene hero 8,11
    battle redactor_acolyte redactor_acolyte toll_bully
    if won
      scene foes
      scene leave gld_carter
      scene hero 8,7
      * Under the laundry is a sealed parcel from a tailor. Inside are forty white felt masks with no eyes. The tailor's bill says: "As before. To the account of the Royal Archive, V.E.V., opened 1188."
      quest gld_t04 20
    scene back
  elif q.gld_t04 == 20
    gld_ibid: Forty masks for the Redactors. "As before", so there were more. And the account was opened eleven years ago, in the name of an archivist who vanished from court. Many people would pay well to read this.
    * A new slip is already on the table. "*Not for sale. Leave it where the Princess's maid buys her flowers. She will know what it is."
    choice
      "Do as the slip says."
        gld_ibid: The corner of the Lanternmarket, then. I shall have Passim drop it in the right basket. How does the Footnote know where a princess's maid buys flowers? I have never asked.
        rep marginals 4
        rep crown 3
        gold 150
      "Sell it to whoever pays the most."
        gld_ibid: I can get four hundred by morning, and you will have your third. But that parcel could have helped the poor for free. Now it will only help whoever pays. The Footnote will not be pleased.
        rep marginals -2
        gold 133
        set gld_sold_masks
      "Burn the masks. Send the bill."
        gld_ibid: Forty fewer masks for them to wear. I like it. It is not quite what the slip says, but I shall see that the bill gets to the right basket.
        rep marginals 3
        rep crown 2
        gold 150
    give knife_3
    xp 420
    quest gld_t04 100
    gld_ibid: That is all I have for you now. But Op Cit, who keeps our den under the Night Bazaar in Zahirat, has asked for "a foreign face, not stupid". I told him about you.
  elif q.gld_t08 >= 100 and q.gld_t09 == 0
    gld_ibid: Close the door and bolt it. ... Last night we found a hidden note at the Tanners' pump. It is not one of ours. It says: "The Footnote's true name, for a clean page. The binder's, on Thursday night."
    gld_ibid: Someone is selling the Footnote to the Redactors. "A clean page" is how the masks pay. They make you forget your sorrows. And "the binder's" is HERE, so it is one of us. Only three have been here long enough: Wat, Passim, and me.
    gld_ibid: I cannot look into it myself, because I might be the one. Talk to each of us, then tell me who you think it is. I will accept your answer, {wren}, even if it is me.
    quest gld_t09 10
  elif q.gld_t09 == 10
    if gld_ask_wat and gld_ask_passim
      gld_ibid: You have spoken to Wat and to Passim. Now it is my turn. Ask me.
      gld_ibid: Do I know the Footnote's name? No. In sixteen years I have never tried to find out. I am too afraid. The Redactors would do anything to someone who knew it.
      gld_ibid: Could I guess? ... Perhaps. I try not to. Now, who do you think it is?
      choice
        "Wat. I think he'd sell it."
          gld_ibid: Wat. ... He taught me about locks. Very well. I said I would accept it.
          set gld_accused 1
        "Passim, whichever one of them it is."
          gld_ibid: Passim carries every slip. If anyone had the chance... Very well.
          set gld_accused 2
        "You, Ibid. Nobody else is clever enough."
          gld_ibid: ... Well, I did ask. Very well. I shall sit here with my hands on the table until then, and you may watch me.
          set gld_accused 3
        "None of you. None of you knows the name."
          gld_ibid: None of us... Hm. HM! Wat does not know, Passim does not know, and I do not know. So the note is selling something the writer does not have. Then the writer is a fool, or the note is a trap.
          set gld_accused 0
      gld_ibid: It is Thursday tonight. Wait with me in the front shop. If a buyer comes, we shall at least learn who it is.
      quest gld_t09 20
    else
      gld_ibid: Wat is by the pillar, counting. Try the bed for Passim. Speak to both of them, and then to me.
  elif q.gld_t09 == 20
    run gld_till_dark
    scene visit gld_job_shop A
    * You wait behind the counter of the front shop. The door opens, but the bell does not ring.
    scene foes 7,12 redactor_scraper redactor_expurgator redactor_scraper
    scene face hero 7,12
    "Scraper": We have come for a name. We were told it would be here. We will pay the seller with a clean page. All your sorrows will be gone. You will not even remember being poor.
    battle redactor_scraper redactor_scraper redactor_expurgator noflee
    if won
      scene foes
      * The largest one had the same note on it that Ibid showed you. Then a slip of paper floats down from the roof beams and lands on the table.
      * "*I wrote the note. I wanted to see who would come to buy me. I also wanted to see whom you would blame. See below."
      * Below is a pressed violet. Under it is a second line, very small: "*Ibid will now have a headache. Tell him it was necessary."
      quest gld_t09 30
    scene back
  elif q.gld_t09 == 30
    gld_ibid: So it was a trap, and I was the bait! In my own shop! And I do have a headache. ... Necessary! It is always necessary. Sixteen years of this!
    if gld_accused == 1
      gld_ibid: Wat sat in that corner all night with his hands on the table, because you named him. I have said sorry. You should too. He will say it does not matter, but it does.
      rep marginals -1
    elif gld_accused == 2
      gld_ibid: And you called Passim a traitor. I hear that started an argument among... well, with himself. You should say sorry.
      rep marginals -1
    elif gld_accused == 3
      gld_ibid: And you accused ME! You said nobody else was clever enough. I have decided to take it as a compliment.
    else
      gld_ibid: You were the only one who got it right. None of us could sell a name we did not know. I am sure the Footnote noticed. I certainly did.
      rep marginals 4
    gold 700
    give seed_luck
    give smoke_bomb 3
    xp 1500
    quest gld_t09 100
    gld_ibid: There is one more slip. It came while you were cleaning your blade. It has your name on it. That has never happened before. I have not read it. Ask me when you are ready. I need to sit down first.
  elif q.gld_t09 >= 100 and q.gld_t10 == 0
    gld_ibid: Here is the slip. ... Well? What does it say? No, do not tell me. Well, perhaps a little.
    * "*{wren}. You have earned the bottom of the page. Come and see me. You know where footnotes are kept: look down."
    gld_ibid: "Look down." At what? The floor? The cellar? There are forty-one people hiding in my cellar, and none of them is the Footnote. I have asked.
    quest gld_t10 10
  elif q.gld_t10 == 10
    gld_ibid: "The bottom of the page." I have turned the slip upside down. I have looked under the table. I do not understand it at all.
  else
    gld_ibid: I have nothing for you at the moment.
    if q.gld_t04 >= 100 and q.gld_t05 == 0
      gld_ibid: Op Cit in Zahirat is expecting you. The door is in the Night Bazaar. It is shabbier than ours, and he is proud of that.
    elif q.gld_t06 >= 100 and q.gld_t07 == 0
      gld_ibid: I hear Short Sal at Port Sable has work. She is at the Net-loft, by the quay. Do not say anything about her height.

[quest gld_t01]
name = Below the Line
kind = guild
region = Caldermark
level = 8
stage 10 = A man called Gant is taking money in the Low Wards for a tax that does not exist. Ibid wants his little black book. Ask Ibid for the job again to go to the Tun and Gavel.
stage 20 = You have Gant's book. Take it to Ibid Crane at Loose Leaves.

[quest gld_t02]
name = Ode to an Unresponsive Moon
kind = guild
region = Caldermark
level = 9
stage 10 = A poet sold his ode to a printer for a pint and wants it back. It is in a desk on Binders' Row. Ask Ibid for the job again to go there after dark.
stage 20 = You have the poem, and you have read it. Decide with Ibid what to do with it.

[quest gld_t03]
name = Weights and Measures
kind = guild
region = Caldermark
level = 10
stage 10 = Swap the corn-seller Crale's false weights for a true set, so that he has to sell fairly for a day. The Footnote says: his weights, not his money. Ask Ibid for the job again to go to the warehouse.
stage 20 = The weights are swapped. Report to Ibid.

[quest gld_t04]
name = The Chancellor's Laundry
kind = guild
region = Caldermark
level = 11
stage 10 = The Chancellery laundry cart has guards, and a parcel that is not linen. Ask Ibid for the job again to wait for it on Tanners' Hill.
stage 20 = You found forty blank masks and a tailor's bill to the Royal Archive. Bring them to Ibid.

[quest gld_t09]
name = See Below
kind = guild
region = Caldermark
level = 24
stage 10 = Someone in the Highcalder den is offering to sell the Footnote's name to the Redactors. Speak to Nine-Fingers Wat and to Passim in the den, then tell Ibid who you think it is.
stage 20 = The buyer comes to the binder's on Thursday night. That is tonight. Ask Ibid for the job again to keep watch in the front shop.
stage 30 = The note was a trap, written by the Footnote. Speak to Ibid.

[quest gld_t10]
name = The Footnote
kind = guild
region = Caldermark
level = 26
stage 10 = "You have earned the bottom of the page. You know where footnotes are kept: look down." The Footnote is somewhere in the Highcalder den.

[npc gld_fingers]
name = Nine-Fingers Wat
sprite = char.thief
face = face.folk.thief.3
script:
  if q.gld_t09 == 10
    set gld_ask_wat
    gld_fingers: Me, sell the Footnote? I don't know the name! I'll tell you what I do know. The slips smell of flowers. And whoever it is can't climb. No slip was ever left anywhere higher than a table.
    gld_fingers: When I lost this finger, in the Calder Keep kitchens, there was a jar of ointment on my bunk before I got home. Only the cook and the cat knew. I'd never sell somebody who did that for me.
  elif gld_accused == 1 and q.gld_t09 >= 30
    gld_fingers: It doesn't matter. ... Well, it does a bit. But I'd have suspected me too.
    choice
      "I was wrong, Wat. I'm sorry."
        gld_fingers: Thank you. Not many people would say it. We're friends again. Go on, before I get soft.
        set gld_accused 0
      "It was a fair guess."
        gld_fingers: Maybe it was. My uncle was hanged for a fair guess.
  elif gld_footnote_known
    gld_fingers: You know who it is, don't you? I can tell. Don't say it. I like not knowing.
  elif gld_marginal
    gld_fingers: Nine fingers. Count them. People think it makes locks harder for me. It doesn't.
    gld_fingers: Here's a tip. When a slip says "see below" and there's nothing below, the Footnote's having a joke.
  else
    gld_fingers: This is the bookbinder's back room. We bind books. That's a book, there. This isn't my knife. I'm holding it for a friend.

[npc gld_passim]
name = Passim
sprite = char.thief
face = face.folk.thief.1
script:
  if q.gld_t09 == 10 and gld_den == 1
    set gld_ask_passim
    gld_passim: Do I know the Footnote's name? No. I carry every slip in three cities, and I pick them up where I'm told to. If I knew the name, everyone would be after me.
    gld_passim: Where? It's different each time. Under a loose cobble, or inside a hymn-book. Once it was at the bottom of a basket of violets, under the wet moss.
    gld_passim: And before you ask how I'm in Zahirat and Port Sable in the same week: I walk fast.
  elif gld_accused == 2 and q.gld_t09 >= 30 and gld_den == 1
    gld_passim: I heard that you named me. All of me heard. We argued about which of us you meant. I mean, I argued. With myself.
    choice
      "I'm sorry. To each of you."
        gld_passim: Each of... there is only one Passim! One. But we forgive you. I forgive you.
        set gld_accused 0
      "How many of you ARE there?"
        gld_passim: One. I walk fast. I told you.
  elif gld_den == 1
    gld_passim: I'm Passim. It means "here and there". I carry messages and parcels, and sometimes a slip of paper with a star on it.
    if q.gld_t05 >= 10
      gld_passim: I saw you in Zahirat, didn't I? Under the Bazaar. My hair was different? No, it wasn't. That must have been... me, on a different day.
  elif gld_den == 2
    gld_passim: I'm Passim. Yes, the same Passim. I got here before you. I walk fast, and I know a short cut through a mountain.
    if library_burned
      gld_passim: I used to carry notes for the porters at the Library. They hid them in the catalogue. It's all ash now. I still can't believe it.
    else
      gld_passim: The Highcalder den? It's nice, but damp. So I'm told. I mean, so I remember. My hair is a different colour here because of the sun.
  else
    gld_passim: Passim! Here and there, and right now, here. Are you counting me? Don't. It's rude.
    if q.gld_t08 >= 100
      gld_passim: I took the news to Highcalder myself, about the masks and Keel's ledger. I got there the same night. No, not by boat. I walk VERY fast.
    else
      gld_passim: Sal says I'm three people. If I were three people, would I have only one hat? ... We take turns with it. I mean, I take turns.

[npc gld_maud_den]
name = Maud
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.gld_t10 == 10
    run gld_footnote_reveal
  elif q.gld_t10 >= 100
    if aldric_dead
      gld_maud_den: There are forty-one people in the cellar here, sixty at the Lodge, and thirteen under the Athenaeum stair. Ottoline doesn't know that I know about those. We're getting them out of the city, dear, a few at a time.
    else
      gld_maud_den: Sit down, dear. Not there, I can't see the door. I'm writing a slip for Port Sable, and I can't think of a polite way to say "stop it". Violets?
    choice
      "A posy. Tuppence."
        if gold >= 2
          gold -2
        give gld_violet
        gld_maud_den: There you are. It's the same price for you as for a duchess.
      "How do you run three cities from a stool?"
        gld_maud_den: The same way I run a flower stall, dear. I watch, I listen, and I don't let anyone notice me. And I always have change.
      "I'll leave you to it."
        gld_maud_den: Take care, dear. I say that to everyone, and I do mean it.
  elif q.gld_t09 == 10
    gld_maud_den: Ooh, everyone's in a bad mood today. Has someone died? No? Then it's only men being suspicious of each other. It'll pass. Violets?
  elif gld_marginal
    gld_maud_den: Don't mind me, dear. I do the flowers for the tables. Thieves like a nice table, bless them. Mister Crane lets me rest my feet here. It's tuppence a posy, and I never hear a word that's said.
    choice
      "A posy."
        if gold >= 2
          gold -2
        give gld_violet
        gld_maud_den: There you are. You've a good face for this work, dear. Nobody will remember it. I mean that kindly.
      "Aren't you afraid, sitting here?"
        gld_maud_den: Of this lot? I've known Wat since he had all ten fingers. They're good boys. I'd worry more about the rich customers in the front shop.
      "No, thank you."
        gld_maud_den: Suit yourself, dear. They'll be cheaper by evening.
  else
    gld_maud_den: I'm just the flower-woman, dear, resting my feet. The binder's very kind. Violets? Tuppence. No? Well, never mind.

[script gld_footnote_reveal]
script:
  * Ibid is turning a slip of paper round and round. Wat is counting. Nobody looks at the old woman by the door. She is tying violets into bunches.
  * There are violets on this table. There were violets under the Night Bazaar and in the Net-loft, and forty-one bunches on the wall of names. The asterisk on the slips has five rounded points, like petals.
  gld_maud_den: Violets, dear?
  choice
    "... It's you."
      gld_maud_den: Of course it's me, dear. Keep your voice down. Mister Crane doesn't want to know.
    "The asterisk isn't a star. It's a flower."
      gld_maud_den: That's right. That man has been looking at my signature for sixteen years, and he never saw it. I thought a lamplighter might.
    "I'll take a posy. And an explanation."
      gld_maud_den: The posy's tuppence, but you can have it for nothing today. And I'll explain.
  give gld_violet
  gld_maud_den: Sit down here by me, dear. That's it. Nobody looks at us down here.
  gld_maud_den: I've been forty years on the corner of the Lanternmarket. The whole city walks past a flower-seller, and nobody lowers their voice. I knew who the bailiff was coming for before he did.
  gld_maud_den: It started small. A Mrs Garrow was going to be put out of her house on a Tuesday. On the Monday the bailiff bought flowers for his wife, and I took the list out of his pocket. Without it he couldn't find the house. She still lives there.
  gld_maud_den: Then I found a boy who was good with locks, and I gave him better work. Then there were two. Then there was a den. Then someone in Zahirat asked how it's done. Now I've a man in the Calligarch's laundry, and I still have to be at the stall by six.
  choice
    "Why 'the Footnote'?"
      gld_maud_den: Because nobody reads the footnotes, dear. The big print says "the King's Peace". The little print at the bottom says "*except in the Low Wards".
    "Why tell me?"
      gld_maud_den: Because I'm seventy-three, dear, and the Fading is eating the world. If it takes me, nobody will remember there was a Footnote. The slips will just stop. I wanted to tell someone who can't be made to forget. That's you. I asked about you.
    "Does the Princess know her maid buys from a spy?"
      gld_maud_den: Rosalind? Bless her, she comes herself on Thursdays, in a hood, and thinks nobody knows her. She tells me secrets. I haven't told her that I already know them.
  gld_maud_den: Now, this is for you. I had Wat's nephew make it. He thinks it's a christening present.
  give gld_asterisk_pin
  give knife_7
  give lucky_coin
  gold 1000
  rep marginals 15
  xp 2000
  set gld_footnote_known
  gld_maud_den: If anyone asks, it's a star. But you and I know it's a flower. One more thing, and then I must finish these bunches.
  gld_maud_den: You can tell people my name, or not. I won't make you do anything. So what will you do?
  choice
    "I'll keep it secret."
      gld_maud_den: Good. I can do more good that way. You could do this work yourself one day, dear.
    "If the Fading takes you, I'll tell everyone about you."
      gld_maud_den: ... Oh. Now you've made me drop my thread. Just say "Maud, who sold violets." That'll do.
    "Ibid deserves to know."
      gld_maud_den: He does, but it would make him miserable. He's so proud of not knowing. Tell him when I'm dead, dear, and not a day before.
  quest gld_t10 100
  * She goes back to her violets. Across the room Ibid looks up and sees you sitting on the floor by the flower-woman. He frowns, then looks down again.

# ================================================================ Zahirat: under the Night Bazaar

[npc gld_opcit]
name = Op Cit
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if !gld_met_opcit
    set gld_met_opcit
    gld_opcit: You must be the foreigner from Highcalder. Crane's letter says you are "not stupid". We shall see. Sit on the rug. Not in that corner, it is a trapdoor.
    gld_opcit: I was a clerk of the Calligarchy for nineteen years, in the Third Bureau of Weights. I told them the truth, and they dismissed me. They call me Op Cit. It is a clerk's word for "I have said this already".
  elif library_burned
    gld_opcit: We saved what we could from the Library. Eleven hundred scrolls, out through that trapdoor, on the backs of pickpockets. Nobody will thank us, but I am proud of it.
  elif saffi_revealed
    gld_opcit: The Calligarch's niece is travelling with a Marginal! I wrote that down, read it twice, and burned it. It is too dangerous to keep.
  else
    gld_opcit: It is you. Please close the door.
  choice
    "Is there a job?"
      run gld_jobs_zah
    "What's on the rug?" if gld_marginal
      gld_opcit: Things that people have lost. The prices are fixed. I do not haggle.
      shop gld_shop_fence_zah
    "Why were you dismissed?"
      gld_opcit: I reported that the bureau's official pound weighed a little less each year. Nobody had filed it down. It was fading. They told me brass cannot fade. I told them to weigh it. They dismissed me instead.
    "Nothing."

[script gld_jobs_zah]
script:
  if !gld_marginal
    gld_opcit: You are not one of us yet. See Crane, at the bookbinder's in Highcalder. He will give you a small job first.
  elif q.gld_t04 < 100
    gld_opcit: Crane has not finished with you. Come back when you have done all his jobs.
  elif q.gld_t05 == 0
    gld_opcit: A slip has come, with a violet as usual. I do not know how violets reach Zahirat alive. I have stopped asking.
    gld_opcit: "*The blank scroll. Do not let the physician have it. Swap it for another blank one."
    gld_opcit: I will explain. A dealer in the Night Bazaar is selling a blank scroll that belonged to the First Calligarch. The buyer works for the Calligarch's new doctor, the pale one with the gloves. He is paying the price of a house for it.
    gld_opcit: Our forger has made a second blank scroll. Go to the sale tonight and swap the two.
    quest gld_t05 10
  elif q.gld_t05 == 10
    run gld_till_dark
    scene visit zah_city 9,35
    scene here gld_scroll_buyer 13,34
    scene hero 14,34
    * The Night Bazaar smells of cumin. A clerk in gloves is counting out gold at the scroll-dealer's stall. The blank scroll lies on a cushion between them.
    choice
      "Pay the snake-charmer to lose a snake. (40 gold)" if gold >= 40
        gold -40
        scene here gld_snake 12,35
        scene shake
        scene leave gld_scroll_buyer
        * Everyone screams. You swap the two scrolls. Yours is a little whiter, but nobody notices.
        quest gld_t05 20
      "Lean in to look at it, and swap it."
        if rand < 50 or party nib
          * You lean in close to look at the scroll. When you stand up again, the forgery is on the cushion and the real one is in your sleeve.
          if party nib
            nib: Nib has stolen many things. But Nib never stole a scroll with NOTHING on it before! It is Nib's best work.
          quest gld_t05 20
        else
          * The clerk's hand comes down on yours. It is very cold. "The physician," he says softly, "does not like people touching his things."
          scene foes 13,36 jackal_raider jackal_raider censer_priest
          battle jackal_raider jackal_raider censer_priest
          if won
            scene foes
            scene hide gld_scroll_buyer
            * Two blank scrolls are lying in the wrecked stall. One of them is cold to the touch. You take that one.
            quest gld_t05 20
      "Snatch it and run."
        scene foes 13,36 jackal_raider jackal_raider censer_priest
        battle jackal_raider jackal_raider censer_priest
        if won
          scene foes
          * You have the scroll. The clerk has the forgery and a bruise. He does not know the difference.
          quest gld_t05 20
      "Not tonight."
    scene back
  elif q.gld_t05 == 20
    * Op Cit unrolls the scroll on the rug. He lays a sheet of paper over it and rubs it with charcoal.
    * Writing shows up: names, trades, houses, and the name of a district. It is a page of the city census. But Zahirat has no district with that name.
    gld_opcit: The Potters' Quarter, between the Dyers and the river. There is no such quarter. There is only a wide empty street there.
    gld_opcit: ... My mother was a potter. I have her bowl. I never asked myself where she made it.
    gld_opcit: So that is what the physician is buying. This is the last record of a place that was erased. If he destroys it, the place is gone for good. And the Footnote knew. Take your third. I need to sit and think about this.
    gold 200
    give seed_haste
    rep marginals 4
    xp 520
    quest gld_t05 100
  elif q.gld_t06 == 0
    gld_opcit: A slip. "*Ibn-Wahab's family have plenty of money. See the tomb."
    gld_opcit: Rashid ibn-Wahab collects taxes in the southern wards. For every ten he collects, he keeps three. He hides the money in his grandfather's tomb in the old necropolis, behind the name-stone.
    gld_opcit: When I was a clerk, I found out that money was missing, but I could not find where it went. I never thought of a tomb. Be careful. There are guardians, and they are good ones.
    quest gld_t06 10
  elif q.gld_t06 == 10
    run gld_till_dark
    scene visit gld_job_tomb A
    scene hero 7,5
    * There is fresh mortar round the old name-stone of the ibn-Wahabs. You put your knife to it.
    scene walk gld_mirror 6,5
    scene foes 8,8 tomb_scarab tomb_scarab tomb_scarab
    * The statue has turned its shining shield toward you. The ground is clicking.
    battle mirror_guardian tomb_scarab tomb_scarab tomb_scarab
    if won
      scene foes
      scene hide gld_mirror
      * Behind the name-stone are nine bags with a hundred gold in each. Every bag has a tag with the name of the ward it was taken from.
      quest gld_t06 20
    scene back
  elif q.gld_t06 == 20
    gld_opcit: Nine hundred, and every bag marked with its ward! He kept ACCOUNTS of it! I could kiss him.
    gld_opcit: Remember rule two. One third for you, one for the den, and one for the poor. This time that means back to those wards, at night, under the doors. But it is your take. You decide.
    choice
      "Thirds. As the rule says."
        gold 300
        rep marginals 5
        gld_opcit: Three hundred, three hundred, three hundred. The sum is exactly right. That makes me very happy.
      "Give all of it back to the wards. They paid it."
        rep marginals 8
        give lucky_coin
        gld_opcit: The whole nine hundred, under the doors. That is more than the rule asks. It is very good of you. Here, this fell out of one of the bags. I did not see it.
        * There is a slip under the coin. "*You have a soft heart. I like that. But don't do it every time. The dens need money too."
      "I opened the tomb. I'll keep what was in it."
        gold 900
        rep marginals -6
        set gld_greedy
        gld_opcit: Nine hundred for you. Nothing for the den, and nothing for the wards. I will write it down exactly like that.
        * There is a slip on the rug. "*Then you are only a thief. A pity. I had hopes for you. See below." There is nothing below, not even a flower.
    give boots_swift
    xp 640
    quest gld_t06 100
    gld_opcit: That is my last job for you. Short Sal keeps the Net-loft at Port Sable. She has asked Crane for "someone who can carry something heavy and keep their mouth shut".
  else
    gld_opcit: I have nothing more. It is quiet. Try the other dens.

[quest gld_t05]
name = A Nothing for a Nothing
kind = guild
region = Qasreth
level = 14
stage 10 = The court physician's agent is buying a blank scroll in the Night Bazaar for the price of a house. Swap it for a forgery. Ask Op Cit for the job again to go to the sale.
stage 20 = You have the real blank scroll. Bring it to Op Cit under the Night Bazaar.

[quest gld_t06]
name = A Tomb Is a Bank
kind = guild
region = Qasreth
level = 16
stage 10 = A tax-collector hides stolen money in his grandfather's tomb. Ask Op Cit for the job again to go to the necropolis.
stage 20 = You have nine hundred gold, tagged with the wards it was taken from. Decide with Op Cit how to share it.

[npc gld_dalila]
name = Dalila Quickhenna
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.0
script:
  if gld_greedy
    gld_dalila: You kept all nine hundred, and gave nothing back. I paint the brides in those wards. I know how poor they are. Don't sit near me.
  elif q.gld_t05 >= 100
    gld_dalila: Op Cit told me about the Potters' Quarter. I have a henna pattern, a wheel with a thumbprint in it. I never knew where it came from. It must have been theirs.
  else
    gld_dalila: I paint henna on brides' hands. Their families say anything in front of the henna-woman. I listen, and I tell Op Cit.
    gld_dalila: The Highcalder people send violets with every slip. They come all the way across the desert, and they arrive alive! I don't know how it's done.

# ================================================================ Port Sable: the Net-loft

[npc gld_sal]
name = Short Sal
sprite = char.pirate
face = face.folk.pirate.4
script:
  if !gld_met_sal
    set gld_met_sal
    gld_sal: Bend down so I can see your face. ... Right. I'm Sal. I keep the Net-loft. Go on, say it. "Short". Everyone gets to say it once.
    choice
      "I wasn't going to say anything."
        gld_sal: Liar. But a polite one. You'll do.
      "Short for what?"
        gld_sal: Ha! Short for "Sal". ... That's better than most. Sit down.
      "You're short."
        gld_sal: There it is. Well, you're honest. That was your one time. Say it again and I'll break your kneecap. I can reach those fine.
  elif has_ship
    gld_sal: So you've got your own ship. Then you should know who's cheating you on supplies. Everyone. That advice was free.
  elif gld_marginal
    gld_sal: You again. Good. Mind the nets, they're drying.
  else
    gld_sal: This is the Net-loft. We mend nets. You've got a net? No? Then you're in the wrong place.
  choice
    "Is there a job?"
      run gld_jobs_psb
    "Show me the goods." if gld_marginal
      gld_sal: It all fell off a boat. That's what I tell people.
      shop gld_shop_fence_psb
    "Nothing."

[script gld_jobs_psb]
script:
  if !gld_marginal
    gld_sal: You're not one of ours. Go and see Crane at the binder's in Highcalder. Do a job for him first, and then come back.
  elif q.gld_t06 < 100
    gld_sal: You've still got work to do for Op Cit. Finish under the Bazaar in Zahirat first.
  elif q.gld_t07 == 0
    gld_sal: Here's the slip. "*The True Pound. Weigh it in public." I'll explain, because the Footnote never does.
    gld_sal: Every scale on this coast is checked against one brass weight in the Harbourmoot Assay House. That's the True Pound. For six years the Assay Master has let merchants use light weights, and they pay him to keep quiet. So everyone who buys fish or flour gets cheated.
    gld_sal: He keeps the real Pound locked in his cellars, because it would prove what he's done. I want it on the fish quay at noon, with a crowd watching. That trapdoor in the corner leads into his cellar. My grandmother dug the tunnel. The Pound's three levels down, by the back wall, in a cage.
    quest gld_t07 10
  elif q.gld_t07 == 10
    gld_sal: The trapdoor's in the corner, by the sign. Go down three levels. There are guards. The Pound's a brass lump the size of a loaf, with a crown on it.
  elif q.gld_t07 == 20
    gld_sal: Give it here. It's the fish quay at noon, and I want a crowd.
    time until 12
    scene visit psb_city 13,20
    scene here gld_sal 13,17
    scene here psb_fishwife 14,18
    scene here psb_porter 11,18
    scene here psb_old_salt 15,20
    scene here psb_child_pip 11,20
    scene here psb_quarter_watch 12,21
    scene hero 13,19
    * It is noon on the fish quay. Sal puts the True Pound in one pan of Marrable the fishmonger's scale. In the other she puts Marrable's own pound, with the Assay stamp on it.
    * The True Pound goes straight down. The crowd goes quiet. Then every fishwife on the quay turns toward the Assay House.
    scene leave psb_fishwife
    scene back
    take gld_true_pound
    gld_sal: They've been paying for a pound and getting nine-tenths of one, for six years! The Assay Master had better run. I think that was his back door I just heard.
    gld_sal: Good work. That thing's heavy. Here's your third, and something of my own: an iron tongue. It's for people who can keep a secret.
    gold 600
    give iron_tongue
    give seed_might
    rep marginals 5
    rep flag 2
    xp 1000
    quest gld_t07 100
  elif q.gld_t08 == 0
    gld_sal: Sit down. This one's not from a slip. No slip has come this week. Passim swears it, and for once I believe all of them.
    if dele_dead
      gld_sal: One of the Redactors came to the loft, in a white mask. Very polite. Put two thousand gold on that table.
    else
      gld_sal: A man in motley came to the loft. Black and white, with bells and a nasty grin. He put two thousand gold on that table and said "stet", and laughed. That's a printer's word. It means "let it stay".
    gld_sal: They want Keel's ledger. Keel's our forger. For thirty years he's given false names to runaway wives, debtors and deserters. Four hundred people on this coast are living under a name from that book.
    gld_sal: The masks want to know who those people are. And I haven't said no. My roof leaks, I've got nine people to feed, and two thousand is a lot of money. Talk me out of it, or don't.
    quest gld_t08 10
  elif q.gld_t08 == 10
    gld_sal: Well? They're coming back tonight for an answer.
    choice
      "Those four hundred are our people. Remember rule one."
        gld_sal: Rule one. We never steal from the poor. ... I KNOW rule one. I taught it to half this loft.
        gld_sal: Damn it, you're right. I was going to do it. I'd have told myself I had no choice.
        rep marginals 3
      "I'll mend your roof for five hundred. Say no to them." if gold >= 500
        gold -500
        gld_sal: You'd pay for that yourself? For four hundred strangers? ... Put it in the den box. Don't give it to me. I'm ashamed enough already.
        rep marginals 6
      "Sell that book and I'll tell the Footnote myself."
        gld_sal: Now you're threatening me? ... Well, it works. I can face a white mask. I can't face the Footnote.
        rep marginals 1
    gld_sal: Right. When they come, the answer's no, and they won't like it. Stay here. Keel's already under the table. He says he's guarding the ledger.
    time until 0
    scene hero 6,6
    scene foes 6,8 press_ganger corsair corsair smuggler
    scene here gld_redactor 7,9
    * Midnight. They are hired fighters from the harbour. The Redactor stays behind them.
    battle press_ganger corsair corsair smuggler
    if won
      scene foes
      scene hide gld_redactor
      * The Redactor has gone. The floor where they stood looks clean and new, as if no one had ever walked on it.
      quest gld_t08 20
  elif q.gld_t08 == 20
    gld_sal: They'll come back for the book. Keel wants to hide it in the Assay cellars. I'm not sure we should keep it at all.
    choice
      "Burn it. Then nobody can ever find those names."
        gld_sal: It's burning. Keel's crying. That's thirty years of his work. He once gave a runaway bride the name "Fairweather", just to be kind.
        set gld_ledger_burned
      "Hide it. One day they may need to prove who they were."
        gld_sal: I hadn't thought of that. ... Aye. Keel's taken it down the trapdoor. If things ever get better, some of those people will want their first names back.
      "Give it to me. The Redactors can't read my name."
        gld_sal: You? ... People do forget your face. I noticed that the first day. All right. Keel will copy the list in very small writing and sew it into your coat. Don't tell me where.
        set gld_ledger_kept
    gold 500
    give wakeful_pin
    give seed_haste
    rep marginals 5
    xp 1300
    quest gld_t08 100
    gld_sal: That's all I have. Crane wants you back in Highcalder. Passim brought word, so it's urgent. There's trouble inside the den. He wouldn't write down what.
  else
    gld_sal: I've got nothing for you now. Try the other dens.

[quest gld_t07]
name = The True Pound
kind = guild
region = Tidewrit Coast
level = 20
stage 10 = The Assay Master lets merchants on the coast use light weights. The True Pound would prove it. It is in a cage on the third level of his cellars. Get there by the trapdoor in the corner of the Net-loft.
stage 20 = You have the True Pound. Carry it up to Short Sal in the Net-loft.

[quest gld_t08]
name = A Second Coat
kind = guild
region = Tidewrit Coast
level = 22
stage 10 = The Redactors have offered two thousand gold for the forger Keel's ledger of false names. Short Sal has not said no. Speak to her again.
stage 20 = The den said no. Decide with Sal what to do with the ledger.

[script gld_vault_boss]
script:
  if gld_vault_done or q.gld_t07 < 10
    end
  scene visit gld_room_vault A
  scene hero 8,8
  * There is a brass weight in the iron cage, the size of a loaf, with a crown stamped on top. The three men in front of it are playing dice.
  "Assay guard": Oi! Nobody touches that. You need a note from the Master, and he isn't giving any.
  battle press_ganger corsair_gunner corsair_gunner
  if won
    set gld_vault_done
    scene hide gld_dicer_a
    scene hide gld_dicer_b
    scene hide gld_dicer_c
    scene hero 8,4
    scene hide gld_pound
    * The cage key was on the big one's belt. The True Pound is very heavy, and there are three flights of stairs.
    give gld_true_pound
    quest gld_t07 20
  scene back

[script gld_vault_poster]
script:
  * Behind a rack of test weights is a notice-board. On it is an old Harbourmoot wanted bill, too faded to read. You rub it with charcoal, and the words show up:
  * "WANTED: the person called THE FOOTNOTE. Sex: not known. Age: not known. Height: not known. NOTE: three people say they 'smelled of flowers'. We do not believe this."
  * The face on the bill is an empty oval. Somebody has drawn a small star in it. Or it may be a small flower.

[npc gld_keel]
name = Keel
sprite = char.scholar
face = face.folk.scholar.2
script:
  if gld_ledger_burned
    gld_keel: I can still remember some of the names. "Fairweather." "Goodenough." I called one deserter "Standfast", and he cried. It's all ash now. They're safer, I know. But I miss that book.
  elif q.gld_t08 >= 100
    gld_keel: The ledger's safe. I'm not saying where. I go and visit it. Don't look at me like that.
  elif gld_marginal
    gld_keel: I forge papers. Births, marriages, army discharges. If someone needs a new name, I give them a good one.
    gld_keel: The hardest thing I ever forged was a blank scroll, for Op Cit. It's hard to make nothing look old. I threw away nine sheets before I got it right.
  else
    gld_keel: I mend nets. These inks are for... mending nets.
